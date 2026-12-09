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

# Usage: perl gen_full_col.pl <no. of rows> <no. of cols> [hspice directory]
# (called by gen_sram_array.pl; writes <hspice directory>/<rows>x<cols>/col_full_<rows/2>x1.sp)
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

my $run_dir = "${hsdir}/${nrow}x${ncol}";
die "Error: directory '$run_dir' does not exist.\n" unless -d $run_dir;

$nrow = $nrow/2;

if (-e "${run_dir}/col_full_${nrow}x1.sp") {unlink("${run_dir}/col_full_${nrow}x1.sp") or die "$!"};
open(SP_FILE,">${run_dir}/col_full_${nrow}x1.sp") or die "Couldn't open the file, $!";
my @lic_hdr; { open(my $self_fh, "<", __FILE__) or die "Error: cannot read " . __FILE__ . ": $!\n";
  while (my $l = <$self_fh>) { chomp $l; push @lic_hdr, $l if (@lic_hdr or $l eq "# BSD 3-Clause License");
    last if @lic_hdr and $l =~ /^# SOFTWARE, EVEN IF ADVISED/; } close($self_fh); s/^#/*/ for @lic_hdr; }
print SP_FILE map { "$_\n" } @lic_hdr;   # licence block of this generator
print SP_FILE "\n";
print SP_FILE ".subckt col_full_${nrow}x1\n";
print SP_FILE "+ bl_l bl_r blb_l blb_r\n+";
for my $m (0..$nrow-1) {
    if ($m!=0 && $m%16==0) {
        print SP_FILE "\n+";
    }
    print SP_FILE " wl_${m}";
}
print SP_FILE "\n+ vdd vss";
print SP_FILE "\n\n\n";

print SP_FILE "rbl_l_0  bl_l  n_bl_0  Rbl/2\n";
print SP_FILE "rblb_l_0 blb_l n_blb_0 Rbl/2\n";

my $i = 0;
my $j = 0;
for $i (0..$nrow-1) {
    $j = $i+1;
    my $row = $i;
    print SP_FILE "\n* row = $row\n";
    print SP_FILE "x_mem_cell_$i wl_$row n_blb_$i n_bl_$i vdd vss gt3_6t_sram122\n";
    if ($i!=$nrow-1) {
        print SP_FILE "rbl_${i}_${j}  n_bl_$i  n_bl_$j  Rbl\n";
        print SP_FILE "rblb_${i}_${j} n_blb_$i n_blb_$j Rbl\n";
    }
}

print SP_FILE "\n";
$i = $j-1;
# print "$i, $j\n";
print SP_FILE "rbl_${i}_r  bl_r  n_bl_${i}  Rbl/2\n";
print SP_FILE "rblb_${i}_r blb_r n_blb_${i} Rbl/2\n";

print SP_FILE "\n\n.ends";

close(SP_FILE);

