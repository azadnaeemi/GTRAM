#!/usr/bin/perl

# BSD 3-Clause License
#
# Copyright 2026 Piyush Kumar, Dongwon Jang, Azad Naeemi, or Georgia Institute of Technology
#
# Redistribution and use in source and binary forms, with or without 
# modification, are permitted provided that the following conditions are met:
#
# 1. Redistributions of source code must retain the above copyright notice, 
# this list of conditions and the following disclaimer.
#
# 2. Redistributions in binary form must reproduce the above copyright notice, 
# this list of conditions and the following disclaimer in the documentation 
# and/or other materials provided with the distribution.
#
# 3. Neither the name of the copyright holder nor the names of its contributors 
# may be used to endorse or promote products derived from this software without 
# specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
# THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
# FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
# (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
# LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
# ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
# (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
# SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


use strict;
use warnings;
use FindBin qw($Bin);
use File::Path qw(make_path);

# Usage: perl gen_sram_array.pl <no. of rows> <no. of cols> [hspice directory]
# Writes <hspice directory>/<rows>x<cols>/{sram_array_<rows>x<cols>.sp, col_full_*.sp, col_grp_*.sp}.
# The deck includes ../models/*.mod and ../subckt/*.sp relative to its own directory.
my $usage = "Usage: perl $0 <no. of rows> <no. of cols> [hspice directory]\n";

my $nrow = 64;
my $ncol = 64;

if (@ARGV < 2) {
    die "Error: Missing argument.\n$usage";
}


$nrow = $ARGV[0];
$ncol = $ARGV[1];
my $hsdir = defined $ARGV[2] ? $ARGV[2] : ".";

if ($nrow !~ /^\d+$/ or $ncol !~ /^\d+$/) {
    die "Error: no. of rows and cols must be positive integers (got '$nrow', '$ncol').\n$usage";
}
if ($nrow < 4 or $nrow > 256 or $nrow % 2 != 0) {
    die "Error: no. of rows must be even, from 4 to 256 (rows = words/4; got $nrow).\n";
}
if ($ncol < 16 or $ncol > 256 or $ncol % 8 != 0) {
    die "Error: no. of cols must be a multiple of 8 from 16 to 256 (cols = 4 x word size; got $ncol).\n";
}
die "Error: hspice directory '$hsdir' does not exist.\n" unless -d $hsdir;

my $run_dir = "${hsdir}/${nrow}x${ncol}";
make_path($run_dir) unless -d $run_dir;

foreach my $gen ("gen_full_col.pl", "gen_col_grp.pl") {
    system($^X, "$Bin/$gen", $nrow, $ncol, $hsdir) == 0
        or die "Error: $gen failed for ${nrow}x${ncol}.\n";
}

my $nrow_half = $nrow/2;


if (-e "${run_dir}/sram_array_${nrow}x${ncol}.sp") {unlink("${run_dir}/sram_array_${nrow}x${ncol}.sp") or die "$!"};
open(SP_FILE,">${run_dir}/sram_array_${nrow}x${ncol}.sp") or die "Couldn't open the file, $!";
print SP_FILE "\n";
my @lic_hdr; { open(my $self_fh, "<", __FILE__) or die "Error: cannot read " . __FILE__ . ": $!\n";
  while (my $l = <$self_fh>) { chomp $l; push @lic_hdr, $l if (@lic_hdr or $l eq "# BSD 3-Clause License");
    last if @lic_hdr and $l =~ /^# SOFTWARE, EVEN IF ADVISED/; } close($self_fh); s/^#/*/ for @lic_hdr; }
print SP_FILE map { "$_\n" } @lic_hdr;   # licence block of this generator


print SP_FILE "* GTRAM full-array characterization deck, ${nrow} rows x ${ncol} columns\n";
print SP_FILE "* ${nrow} rows x ${ncol} columns = " . ($nrow*4) . " words x " . ($ncol/4) . " bits (4:1 column mux)\n";
# no waveform output (POST=0), no model listing, no operating-point save file
print SP_FILE ".OPTION POST=0 measform=3 ACCURATE=1\n";
print SP_FILE ".OPTION NOMOD\n";
print SP_FILE ".SAVE LEVEL=NONE\n\n";
print SP_FILE ".INCLUDE \"../models/gt3_rvt_gaafet.mod\"\n";
print SP_FILE ".INCLUDE \"../models/gt3_lvt_gaafet.mod\"\n";
print SP_FILE ".INCLUDE \"../models/gt3_hvt_gaafet.mod\"\n\n";
print SP_FILE ".INCLUDE \"../subckt/gt3_6t_sram122.sp\"\n";
print SP_FILE ".INCLUDE \"../subckt/sram_prech_ymux_v2.sp\"\n";
print SP_FILE ".INCLUDE \"../subckt/sram_senseamp_v2.sp\"\n";
print SP_FILE ".INCLUDE \"../subckt/sram_srlatch_v2.sp\"\n";
print SP_FILE ".INCLUDE \"../subckt/sram_write_driver_v2.sp\"\n";
print SP_FILE ".INCLUDE \"../subckt/sram_wl_driver_x4.sp\"\n";

print SP_FILE ".INCLUDE \"col_full_${nrow_half}x1.sp\"\n";
print SP_FILE ".INCLUDE \"col_grp_${nrow}x4.sp\"\n\n";

print SP_FILE "\n";
#my $tp = 1.5;
print SP_FILE ".param rwl='196*0.288'\n";
print SP_FILE ".param rbl='296*0.084'\n";
print SP_FILE ".param RM5=166\n";
print SP_FILE ".param vdd=0.7\n";
print SP_FILE ".param twl=0.0n tsw=0.8n tp=3.5n\n";
print SP_FILE "\n";

my $i;
my $j;
my $j_;

# wl drivers
for $j (0..$nrow-1) {
    print SP_FILE "x_wl_drv_${j} wl_${j} wl_${j}_con1 wl_${j}_con2 vdd vss sram_wl_driver_x4\n";
}
print SP_FILE "\n\n";

#for $j (0..$nrow-1) {
#    print SP_FILE "rwl_${j} wl_${j}_t n_wl_${j}_0_t 'rwl/2'\n";
#}
print SP_FILE "\n\n";
my $hcell = 0.288;
for $i (0..$ncol/8-1){
    my $inext = $i+1;
    print SP_FILE "x_col_grp_${i}\n";
    print SP_FILE "+ bl_l_${i}_1 bl_l_${i}_2 bl_l_${i}_3 bl_l_${i}_4\n";
    print SP_FILE "+ bl_r_${i}_1 bl_r_${i}_2 bl_r_${i}_3 bl_r_${i}_4\n";
    print SP_FILE "+ blb_l_${i}_1 blb_l_${i}_2 blb_l_${i}_3 blb_l_${i}_4\n";
    print SP_FILE "+ blb_r_${i}_1 blb_r_${i}_2 blb_r_${i}_3 blb_r_${i}_4\n+";
    for $j (0..$nrow-1) {
        if ($j!=0 && $j%16==0) {
            print SP_FILE "\n+";
        }
        if ($i==0) {
            print SP_FILE " wl_${j}_t";
        } else {
            print SP_FILE " n_wl_${j}_${i}_t";
        }
    }
    print SP_FILE "\n+";
    for $j (0..$nrow-1) {
        if ($j!=0 && $j%16==0) {
            print SP_FILE "\n+";
        }
        if ($i!=$ncol/8-1){
            print SP_FILE " n_wl_${j}_${inext}_t";
        }else{
            print SP_FILE " wl_${j}_con1";
        }
    }
    print SP_FILE "\n+ blprechn_${i} wd_${i} wrena_${i} wrenan_${i} sae_${i} dout_${i}";
    print SP_FILE "\n+ yseln_1_${i} yseln_2_${i} yseln_3_${i} yseln_4_${i} ysel_1_${i} ysel_2_${i} ysel_3_${i} ysel_4_${i}";
    print SP_FILE "\n+ vdd vss";
    print SP_FILE "\n+ col_grp_${nrow}x4\n\n";
    print SP_FILE "rwd_${i} wd_${i} wdata_${i} 500\n";
    print SP_FILE "rwrena_${i} wrena wrena_${i} '(${i}+1)*4*$hcell*RM5+100'\n";
    print SP_FILE "rwrenan_${i} wrenan wrenan_${i} '(${i}+1)*4*$hcell*RM5+100'\n";
    print SP_FILE "rsae_${i} sae sae_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rblprechn_${i} blprechn blprechn_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_1_${i} ysel_1 ysel_1_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_2_${i} ysel_2 ysel_2_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_3_${i} ysel_3 ysel_3_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_4_${i} ysel_4 ysel_4_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_1_${i} yseln_1 yseln_1_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_2_${i} yseln_2 yseln_2_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_3_${i} yseln_3 yseln_3_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_4_${i} yseln_4 yseln_4_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "cdout_${i} dout_${i} 0 '10f'\n";
    print SP_FILE "\n\n";
}


print SP_FILE "\n\n";
for $i ($ncol/8..$ncol/4-1){
    my $inext = $i+1;
    print SP_FILE "x_col_grp_${i}\n";
    print SP_FILE "+ bl_l_${i}_1 bl_l_${i}_2 bl_l_${i}_3 bl_l_${i}_4\n";
    print SP_FILE "+ bl_r_${i}_1 bl_r_${i}_2 bl_r_${i}_3 bl_r_${i}_4\n";
    print SP_FILE "+ blb_l_${i}_1 blb_l_${i}_2 blb_l_${i}_3 blb_l_${i}_4\n";
    print SP_FILE "+ blb_r_${i}_1 blb_r_${i}_2 blb_r_${i}_3 blb_r_${i}_4\n+";
    for $j (0..$nrow-1) {
        if ($j!=0 && $j%16==0) {
            print SP_FILE "\n+";
        }
        if ($i!=$ncol/8){
            print SP_FILE " n_wl_${j}_${i}_t";
        }else{
            print SP_FILE " wl_${j}_con2";
        }
    }
    print SP_FILE "\n+";
    for $j (0..$nrow-1) {
        if ($j!=0 && $j%16==0) {
            print SP_FILE "\n+";
        }
        if ($i==$ncol/4-1) {
            print SP_FILE " wl_${j}_b";
        }else{
            print SP_FILE " n_wl_${j}_${inext}_t";
        }
    }
    print SP_FILE "\n+ blprechn_${i} wd_${i} wrena_${i} wrenan_${i} sae_${i} dout_${i}";
    print SP_FILE "\n+ yseln_1_${i} yseln_2_${i} yseln_3_${i} yseln_4_${i} ysel_1_${i} ysel_2_${i} ysel_3_${i} ysel_4_${i}";
    print SP_FILE "\n+ vdd vss";
    print SP_FILE "\n+ col_grp_${nrow}x4\n\n";
    print SP_FILE "rwd_${i} wd_${i} wdata_${i} 500\n";
    print SP_FILE "rwrena_${i} wrena wrena_${i} '(${i}+1)*4*$hcell*RM5+100'\n";
    print SP_FILE "rwrenan_${i} wrenan wrenan_${i} '(${i}+1)*4*$hcell*RM5+100'\n";
    print SP_FILE "rsae_${i} sae sae_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rblprechn_${i} blprechn blprechn_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_1_${i} ysel_1 ysel_1_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_2_${i} ysel_2 ysel_2_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_3_${i} ysel_3 ysel_3_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "rysel_4_${i} ysel_4 ysel_4_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_1_${i} yseln_1 yseln_1_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_2_${i} yseln_2 yseln_2_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_3_${i} yseln_3 yseln_3_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "ryseln_4_${i} yseln_4 yseln_4_${i} '(${i}+0.5)*4*$hcell*RM5+100'\n";
    print SP_FILE "cdout_${i} dout_${i} 0 '10f'\n";
    print SP_FILE "\n\n";
}



print SP_FILE "\n\n";

#print SP_FILE "rvss vss 0 1\n\n\n";


# add voltage signals
print SP_FILE "* voltage signals\n";
print SP_FILE "vvdd vdd 0 vdd\n";
print SP_FILE "vvss vss 0 0\n";
print SP_FILE "\n";

# Stimulus schedule (ns). All pulses keep the shapes of the single-access
# bench: 0.02 ns edges, wordline/write-enable pulses of twl+tsw = 0.8 ns,
# column-select/precharge-release pulses of 0.9 ns, sense-enable pulse 0.4 ns.
#   0     .. 3.2   idle from the DC operating point; settled DC leakage is
#                  averaged over 0.8-3.04 ns (pleak_dc)
#   3.5   .. 7.0   pre-write of row 0 with all data 0
#   7.0   .. 10.5  pre-read of row 0: every output latch is set to 0 by a read,
#                  independent of the state the DC solution gives the latches
#   14.0  .. 19.0  measured write and read of row nrow-1 (the bench of the
#                  single-access deck shifted by 14 ns; same measurement
#                  definitions)
my $tpre_w = 3.5;
my $tpre_r = 7.0;
my $t0 = 14.0;
my $tstop = $t0 + 5.0;
my $tr = 0.02;

sub fmt_t { return sprintf("%.4gn", $_[0]); }

# PWL source: idle level $lo, active level $hi, list of [start, width] pulses
sub pwl {
    my ($lo, $hi, @pulses) = @_;
    my @pts = ("0n $lo");
    foreach my $p (@pulses) {
        my ($a, $w) = @$p;
        push(@pts, fmt_t($a) . " $lo", fmt_t($a + $tr) . " $hi",
             fmt_t($a + $tr + $w) . " $hi", fmt_t($a + 2*$tr + $w) . " $lo");
    }
    return "PWL(" . join(" ", @pts) . ")";
}

my $row_sel = $nrow-1;
for $i (0..$nrow-1) {
    if ($i==$row_sel) {
        print SP_FILE "vwl_${i} wl_${i} 0 PULSE vdd 0 " . fmt_t($t0+0.5) . " 0.02n 0.02n 'twl+tsw' tp\n";
    } elsif ($i==0) {
        print SP_FILE "vwl_${i} wl_${i} 0 " . pwl("vdd", 0, [$tpre_w+0.5, 0.8], [$tpre_r+0.5, 0.8]) . "\n";
    } else {
        print SP_FILE "vwl_${i} wl_${i} 0 vdd\n";
    }
}
print SP_FILE "\n";

# data pattern of the measured write: '1' in column groups 3, 8, 11; the
# pre-write stores '0' in every group of row 0
for $i (0..$ncol/4-1) {
    if ($i==3 or $i==8 or $i==11) {
        print SP_FILE "vwdata_${i} wdata_${i} 0 PWL(0n vdd 3.2n vdd 3.22n 0 10n 0 10.02n vdd)\n";
    } else {
        print SP_FILE "vwdata_${i} wdata_${i} 0 0\n";
    }
}

print SP_FILE "vwreana wrena 0 " . pwl(0, "vdd", [$tpre_w+0.5, 0.8], [$t0+0.5, 0.8]) . "\n";
print SP_FILE "vwrenan wrenan 0 " . pwl("vdd", 0, [$tpre_w+0.5, 0.8], [$t0+0.5, 0.8]) . "\n";
print SP_FILE "vsae sae 0 " . pwl(0, "vdd", [$tpre_r+0.9, 0.4], [$t0+4.4, 0.4]) . "\n";
my @acc = ($tpre_w, $tpre_r, $t0, $t0+3.5);
print SP_FILE "vblprechn blprechn 0 " . pwl(0, "vdd", map { [$_+0.45, 0.9] } @acc) . "\n";
print SP_FILE "vysel_1 ysel_1 0 0\n";
print SP_FILE "vysel_2 ysel_2 0 " . pwl(0, "vdd", map { [$_+0.4, 0.9] } @acc) . "\n";
print SP_FILE "vysel_3 ysel_3 0 0\n";
print SP_FILE "vysel_4 ysel_4 0 0\n";
print SP_FILE "vyseln_1 yseln_1 0 vdd\n";
print SP_FILE "vyseln_2 yseln_2 0 " . pwl("vdd", 0, map { [$_+0.4, 0.9] } @acc) . "\n";
print SP_FILE "vyseln_3 yseln_3 0 vdd\n";
print SP_FILE "vyseln_4 yseln_4 0 vdd\n\n";

# Output latches start at dout = 0. The two cross-coupled nodes of each SR latch
# (sram_srlatch_v2: dout follows net21; net23 is its complement) get initial
# conditions as well, so that the DC operating point is the stable latch state
# and not the metastable mid-supply point, which carries a crowbar current.
for ($i=0;$i<$ncol/4;$i++){
    print SP_FILE ".ic v(dout_${i})=0 v(x_col_grp_${i}.x_read_latch.net21:F57)=0 v(x_col_grp_${i}.x_read_latch.net23:F60)=0.7\n";
}
print SP_FILE "\n";

# TSTEP 0.25 ns and DELMAX 0.1 ns keep the time-step limits of the 5-ns
# single-access bench (TSTOP/20 and TSTOP/50 of that bench)
print SP_FILE ".option DELMAX=0.1n\n";
print SP_FILE ".tran 0.25n " . fmt_t($tstop) . " 0.01n\n\n";

my $wl_id1 = $nrow-1;
my $wl_id2 = $nrow/2-1;
my $cell = "x_col_grp_0.x_col_r_2.x_mem_cell_${wl_id2}";

# leakage: settled DC leakage before the first event (Liberty value), and the
# window average in the idle time between the measured write and read
print SP_FILE ".measure tran pleak_dc avg 'abs(vdd*I(vvdd))' from=0.8n to=3.04n\n";
print SP_FILE ".measure tran pleak_win avg 'abs(vdd*I(vvdd))' from=" . fmt_t($t0+3.0) . " to=" . fmt_t($t0+3.5) . "\n";
# write: wordline 50 % to the flipping cell node at 90 % / 10 %
print SP_FILE ".measure tran twrite1 trig V(wl_${wl_id1}) val='0.5*vdd' fall=1 targ V(${cell}.ln_5:13) val='0.9*vdd' td=" . fmt_t($t0+0.55) . " rise=1\n";
print SP_FILE ".measure tran twrite2 trig V(wl_${wl_id1}) val='0.5*vdd' fall=1 targ V(${cell}.ln_6:12) val='0.1*vdd' td=" . fmt_t($t0+0.55) . " fall=1\n";
# read: wordline 50 % to 200 mV at the sense-amplifier inputs, and sae 50 % to
# dout_3 at 90 % for the read of the stored '1' (column group 3)
print SP_FILE ".measure tran tdiff trig V(wl_${wl_id1}) val='0.5*vdd' fall=2 targ V(x_col_grp_0.san,x_col_grp_0.sa) val=0.2 val=0.2 td=" . fmt_t($t0+4.0) . " rise=1\n";
print SP_FILE ".measure tran tsa1 trig V(sae) val='0.5*vdd' rise=2 targ V(dout_3) val='0.9*vdd' td=" . fmt_t($t0+4.0) . " rise=1\n";
# operation checks: written cell flipped; dout_3 low before and high after the
# read of the stored '1'; dout_0 low after the read of the stored '0'
print SP_FILE ".measure tran chk_q find V(${cell}.ln_5:13) at=" . fmt_t($t0+1.4) . "\n";
print SP_FILE ".measure tran chk_qb find V(${cell}.ln_6:12) at=" . fmt_t($t0+1.4) . "\n";
print SP_FILE ".measure tran chk_dout3_pre find V(dout_3) at=" . fmt_t($t0+4.39) . "\n";
print SP_FILE ".measure tran chk_dout3_post find V(dout_3) at=" . fmt_t($t0+4.95) . "\n";
print SP_FILE ".measure tran chk_dout0_post find V(dout_0) at=" . fmt_t($t0+4.95) . "\n";

print SP_FILE "\n.end";

close(SP_FILE);
