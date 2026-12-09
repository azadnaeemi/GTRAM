#!/usr/bin/perl

# BSD 3-Clause License
#
# Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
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

# Usage: perl summarize_run.pl <words> <bits> <period ps> <run directory>
# Prints the dimensions, the array characterization and the synthesis and
# post-route areas of one GTRAM bank run.

use strict;
use warnings;
use FindBin qw($Bin);
use lib "$Bin/../lib";
use GTRAMMeas qw(array_timing);

die "Usage: perl $0 <words> <bits> <period ps> <run directory>\n" if @ARGV != 4;
my ($w, $b, $period, $run) = @ARGV;
my ($nrow, $ncol) = ($w/4, $b*4);
my $bank = "${w}x${b}";
my $array = "${nrow}x${ncol}";
my $top = "gt3_sram_bank_${bank}";

sub lef_size {
    my ($f) = @_;
    open(my $fh, "<", $f) or return ();
    my $in = 0;
    while (my $l = <$fh>) {
        $in = 1 if $l =~ /^\s*MACRO\s/;
        return ($1 + 0, $2 + 0) if $in && $l =~ /^\s*SIZE\s+([0-9.]+)\s+BY\s+([0-9.]+)/;
    }
    return ();
}
sub grep_first {
    my ($f, $re) = @_;
    open(my $fh, "<", $f) or return undef;
    while (my $l = <$fh>) { if ($l =~ $re) { close($fh); return $1; } }
    close($fh);
    return undef;
}
sub v { return defined $_[0] ? $_[0] : "n/a"; }

my @o;
push(@o, sprintf("%-34s %s", "bank (words x bits)", $bank));
push(@o, sprintf("%-34s %s", "array (rows x cols)", $array));
push(@o, sprintf("%-34s %d", "capacity (bits)", $w*$b));
push(@o, sprintf("%-34s %s", "clock period (ps)", $period));

my @a = lef_size("$run/lef/gt3_sram_array_${array}.lef");
push(@o, sprintf("%-34s %.3f x %.3f (%.2f um2)", "array LEF size (um)", $a[0], $a[1], $a[0]*$a[1])) if @a;

my $mt0 = "$run/hspice/$array/sram_array_${array}.out.mt0.csv";
if (-f $mt0) {
    my $t = array_timing($mt0);
    push(@o, sprintf("%-34s %.4g", "array leakage, settled DC (uW)", $t->{pleak_uw}));
    push(@o, sprintf("%-34s %.4g", "array read wl->dout (ps)", $t->{read_ps}));
    push(@o, sprintf("%-34s %.4g", "array sae->dout (ps)", $t->{tsa_ps}));
    push(@o, sprintf("%-34s %.4g", "array bitline development (ps)", $t->{tdiff_ps}));
    push(@o, sprintf("%-34s %.4g", "array write (ps)", $t->{twrite_ps}));
}

my $ar = "$run/syn/report/area.rpt";
push(@o, sprintf("%-34s %s", "synthesis cell area (um2)", v(grep_first($ar, qr/^Total cell area:\s+([0-9.]+)/))));
push(@o, sprintf("%-34s %s", "synthesis logic area (um2)",
    v(eval { my $c = grep_first($ar, qr/^Combinational area:\s+([0-9.]+)/);
             my $n = grep_first($ar, qr/^Noncombinational area:\s+([0-9.]+)/);
             (defined $c && defined $n) ? sprintf("%.4f", $c + $n) : undef })));

my @bk = lef_size("$run/pnr/${top}.lef");
if (@bk) {
    my $area = $bk[0]*$bk[1];
    push(@o, sprintf("%-34s %.3f x %.3f", "bank LEF size (um)", $bk[0], $bk[1]));
    push(@o, sprintf("%-34s %.2f", "bank area (um2)", $area));
    push(@o, sprintf("%-34s %.2f", "bit density (Mb/mm2, Mb = 2^20)", $w*$b/$area*1e6/1048576));
}
my $sr = "$run/pnr/report/summary.rpt";
push(@o, sprintf("%-34s %s", "post-route std-cell area (um2)", v(grep_first($sr, qr/Total area of Standard cells\(Subtracting Physical Cells\):\s+([0-9.]+)/))));
print join("\n", @o), "\n";
