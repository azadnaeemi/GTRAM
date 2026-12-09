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

# Usage: perl gen_col_grp.pl <no. of rows> <no. of cols> [hspice directory]
# (called by gen_sram_array.pl; writes <hspice directory>/<rows>x<cols>/col_grp_<rows>x4.sp)
my $nrow=64;
my $ncol=64;
die "Usage: perl $0 <no. of rows> <no. of cols> [hspice directory]\n" if (@ARGV < 2);
$nrow = $ARGV[0];
$ncol = $ARGV[1];
my $hsdir = defined $ARGV[2] ? $ARGV[2] : ".";
die "Error: no. of rows must be even, from 4 to 256 (got $nrow).\n"
    unless ($nrow =~ /^\d+$/ && $nrow >= 4 && $nrow <= 256 && $nrow % 2 == 0);
die "Error: no. of cols must be a multiple of 8 from 16 to 256 (got $ncol).\n"
    unless ($ncol =~ /^\d+$/ && $ncol >= 16 && $ncol <= 256 && $ncol % 8 == 0);

my $nrow_half = $nrow/2;

my $run_dir = "${hsdir}/${nrow}x${ncol}";
die "Error: directory '$run_dir' does not exist.\n" unless -d $run_dir;
if (-e "${run_dir}/col_grp_${nrow}x4.sp") {unlink("${run_dir}/col_grp_${nrow}x4.sp") or die "$!"};
open(SP_FILE,">${run_dir}/col_grp_${nrow}x4.sp") or die "Couldn't open the file, $!";
my @lic_hdr; { open(my $self_fh, "<", __FILE__) or die "Error: cannot read " . __FILE__ . ": $!\n";
  while (my $l = <$self_fh>) { chomp $l; push @lic_hdr, $l if (@lic_hdr or $l eq "# BSD 3-Clause License");
    last if @lic_hdr and $l =~ /^# SOFTWARE, EVEN IF ADVISED/; } close($self_fh); s/^#/*/ for @lic_hdr; }
print SP_FILE map { "$_\n" } @lic_hdr;   # licence block of this generator
print SP_FILE "\n";
print SP_FILE ".subckt col_grp_${nrow}x4\n";
print SP_FILE "+ bl_l_1 bl_l_2 bl_l_3 bl_l_4 bl_r_1 bl_r_2 bl_r_3 bl_r_4\n";
print SP_FILE "+ blb_l_1 blb_l_2 blb_l_3 blb_l_4 blb_r_1 blb_r_2 blb_r_3 blb_r_4\n+";
for my $m (0..$nrow-1) {
    if ($m!=0 && $m%16==0) {
        print SP_FILE "\n+";
    }
    print SP_FILE " wl_${m}_t";
}
print SP_FILE "\n+";
for my $m (0..$nrow-1) {
    if ($m!=0 && $m%16==0) {
        print SP_FILE "\n+";
    }
    print SP_FILE " wl_${m}_b";
}
print SP_FILE "\n+ blprechn wd wrena wrenan sae dout\n";
print SP_FILE "+ yseln_1 yseln_2 yseln_3 yseln_4 ysel_1 ysel_2 ysel_3 ysel_4\n";
print SP_FILE "+ vdd vss";
print SP_FILE "\n\n\n";

print SP_FILE "x_prech_ymux_l_1 blb_mux_r_1 yseln_1 blprechn bl_mux_r_1 san sa ysel_1 vdd vss sram_prech_ymux_v2\n";
print SP_FILE "x_prech_ymux_l_2 blb_mux_r_2 yseln_2 blprechn bl_mux_r_2 san sa ysel_2 vdd vss sram_prech_ymux_v2\n";
print SP_FILE "x_prech_ymux_l_3 blb_mux_r_3 yseln_3 blprechn bl_mux_r_3 san sa ysel_3 vdd vss sram_prech_ymux_v2\n";
print SP_FILE "x_prech_ymux_l_4 blb_mux_r_4 yseln_4 blprechn bl_mux_r_4 san sa ysel_4 vdd vss sram_prech_ymux_v2\n";

print SP_FILE "x_prech_ymux_r_1 blb_mux_l_1 yseln_1 blprechn bl_mux_l_1 san sa ysel_1 vdd vss sram_prech_ymux_v2\n";
print SP_FILE "x_prech_ymux_r_2 blb_mux_l_2 yseln_2 blprechn bl_mux_l_2 san sa ysel_2 vdd vss sram_prech_ymux_v2\n";
print SP_FILE "x_prech_ymux_r_3 blb_mux_l_3 yseln_3 blprechn bl_mux_l_3 san sa ysel_3 vdd vss sram_prech_ymux_v2\n";
print SP_FILE "x_prech_ymux_r_4 blb_mux_l_4 yseln_4 blprechn bl_mux_l_4 san sa ysel_4 vdd vss sram_prech_ymux_v2\n";


print SP_FILE "x_senseamp san sa sae sae saon_1 sao_1 vss vdd sram_senseamp_v2\n";

print SP_FILE "x_wr_drv wd wrena wrenan san sa vss vdd sram_write_driver_v2\n";

print SP_FILE "x_read_latch sao_2 saon_2 dout vdd vss sram_srlatch_v2\n";


# SA to latch res
print SP_FILE "rsao sao_1 sao_2 300\n";
print SP_FILE "rsaon saon_1 saon_2 300\n";

# connections to wl_t and wl_b
print SP_FILE "\n\n";
my $n = 0;
for $n (0..$nrow-1) {
    print SP_FILE "rwl_t_${n} wl_${n}_t n_wl_1_${n} 'rwl/2'\n";
}
print SP_FILE "\n\n";

# add columns, 2 group of 4 columns
my $i=0;
my $j=0;
for $i (1..4) {
    my $inext = $i+1;
    print SP_FILE "\n\n* Left column $i\n";
    print SP_FILE "x_col_l_${i} bl_l_${i} bl_mux_r_${i} blb_l_${i} blb_mux_r_${i}\n+";
    for $j (0..$nrow/2-1) {
        if ($j!=0 && $j%16==0) {
            print SP_FILE "\n+";
        }
        print SP_FILE " n_wl_${i}_${j}";
    }
    print SP_FILE "\n+ vdd vss";
    print SP_FILE "\n+ col_full_${nrow_half}x1\n\n\n";
    if ($i!=4){
        for $j (0..$nrow/2-1) {
            print SP_FILE "rwl_${i}_${j} n_wl_${i}_${j} n_wl_${inext}_${j} rwl\n";
        }
    }
    print SP_FILE "\n\n\n";
}

for $i (1..4) {
    my $inext = $i+1;
    print SP_FILE "\n\n* Right column $i\n";
    print SP_FILE "x_col_r_${i} bl_mux_l_${i} bl_r_${i} blb_mux_l_${i} blb_r_${i}";
    for $j ($nrow/2..$nrow-1) {
        if ($j!=0 && $j%16==0) {
            print SP_FILE "\n+";
        }
        print SP_FILE " n_wl_${i}_${j}";
    }
    print SP_FILE "\n+ vdd vss";
    print SP_FILE "\n+ col_full_${nrow_half}x1\n\n\n";
    if ($i!=4){
        for $j ($nrow/2..$nrow-1) {
            print SP_FILE "rwl_${i}_${j} n_wl_${i}_${j} n_wl_${inext}_${j} rwl\n";
        }
    }
    print SP_FILE "\n\n\n";
}

# connections to wl_t and wl_b
print SP_FILE "\n\n";
for $n (0..$nrow-1) {
    print SP_FILE "rwl_b_${n} wl_${n}_b n_wl_4_${n} 'rwl/2'\n";
}
print SP_FILE "\n\n";

print SP_FILE "\n.ends";

close(SP_FILE);

