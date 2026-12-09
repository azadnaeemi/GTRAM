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


# GTRAMMeas.pm - reads and checks the HSPICE measurement file (.mt0.csv) of a
# GTRAM full-array characterization deck (hspice/gen_sram_array.pl).
#
# read_mt0(<file>)      -> hash ref, lower-case measure name -> value (undef if 'failed')
# array_timing(<file>)  -> hash ref with the values used by the array Liberty model;
#                          dies with a message if a measure is missing or implausible.
#
# Values used:
#   pleak_dc  settled DC leakage power before the first event (W)       -> cell_leakage_power
#   tdiff     wordline 50 % to 200 mV at the sense-amplifier inputs (s)
#   tsa1      sae 50 % to dout 90 % for the read of a stored '1' (s)    -> sae -> dout arc
#   read      tdiff + tsa1                                               -> wl/ysel/yseln -> dout arcs
#   twrite1/2 wordline 50 % to the flipping cell node at 90 % / 10 % (s) -> write budget (comment)
# The operation checks chk_* confirm that the written cell flipped and that
# dout_3 makes its 0 -> 1 transition in the measured read (tsa1 is a real edge).

package GTRAMMeas;

use strict;
use warnings;
use Exporter qw(import);
use File::Basename qw(basename);
use List::Util qw(max);

our @EXPORT_OK = qw(read_mt0 array_timing);

my $VDD = 0.7;

sub _trim {
    my ($v) = @_;
    $v = "" unless defined $v;
    $v =~ s/^\s+//;
    $v =~ s/\s+$//;
    return $v;
}

sub read_mt0 {
    my ($path) = @_;
    open(my $fh, "<", $path) or die "Error: cannot open HSPICE measurement file '$path': $!\n";
    my (@header, @row);
    while (my $line = <$fh>) {
        chomp($line);
        $line = _trim($line);
        next if $line eq "" or $line =~ /^\$/ or $line =~ /^\.TITLE/i;
        if (!@header) {
            @header = map { lc(_trim($_)) } split(/,/, $line);
        } else {
            push(@row, map { _trim($_) } split(/,/, $line));
            last if @row >= @header;
        }
    }
    close($fh);
    die "Error: no measurement header/data in '$path'.\n" if !@header || @row < @header;
    my %m;
    for (my $i = 0; $i < @header; $i++) {
        my $v = $row[$i];
        if ($v =~ /^[-+]?(?:\d+\.?\d*|\.\d+)(?:[eE][-+]?\d+)?$/) {
            $m{$header[$i]} = $v + 0.0;
        } else {
            $m{$header[$i]} = undef;    # 'failed'
        }
    }
    return \%m;
}

sub array_timing {
    my ($path) = @_;
    my $m = read_mt0($path);
    my $name = basename($path);
    my @err;

    my %need = (
        pleak_dc => [1e-9, 1e-4, "settled DC leakage (W)"],
        twrite1  => [5e-12, 3e-9, "write delay to 90 % (s)"],
        twrite2  => [5e-12, 3e-9, "write delay to 10 % (s)"],
        tdiff    => [5e-12, 3e-9, "bitline development to 200 mV (s)"],
        tsa1     => [40e-12, 150e-12, "sense-amplifier delay, read of a stored '1' (s)"],
    );
    foreach my $k (sort keys %need) {
        my ($lo, $hi, $what) = @{$need{$k}};
        if (!exists $m->{$k}) {
            push(@err, "measure '$k' ($what) is not in $name");
        } elsif (!defined $m->{$k}) {
            push(@err, "measure '$k' ($what) failed in $name");
        } elsif ($m->{$k} < $lo or $m->{$k} > $hi) {
            push(@err, sprintf("measure '%s' (%s) = %.4g is outside the plausible range %.3g .. %.3g", $k, $what, $m->{$k}, $lo, $hi));
        }
    }
    my %chk = (
        # the written cell holds its new state after the wordline closes (nodes on the
        # correct side of mid-supply; the 90 %/10 % points are the write-delay measures)
        chk_q          => [">", 0.5, "written cell node ln_5 after the write"],
        chk_qb         => ["<", 0.5, "written cell node ln_6 after the write"],
        chk_dout3_pre  => ["<", 0.1, "dout_3 just before sae of the measured read"],
        chk_dout3_post => [">", 0.9, "dout_3 after the read of the stored '1'"],
        chk_dout0_post => ["<", 0.1, "dout_0 after the read of the stored '0'"],
    );
    foreach my $k (sort keys %chk) {
        my ($op, $frac, $what) = @{$chk{$k}};
        if (!defined $m->{$k}) {
            push(@err, "operation check '$k' ($what) is missing or failed in $name");
            next;
        }
        my $ok = ($op eq ">") ? ($m->{$k} > $frac*$VDD) : ($m->{$k} < $frac*$VDD);
        push(@err, sprintf("operation check '%s' failed: %s = %.4g V, expected %s %.3g V", $k, $what, $m->{$k}, $op, $frac*$VDD)) unless $ok;
    }
    die "Error: invalid HSPICE characterization result:\n  " . join("\n  ", @err) . "\n" if @err;

    return {
        source      => $name,
        pleak_uw    => $m->{pleak_dc} * 1e6,
        pleak_win_uw => defined $m->{pleak_win} ? $m->{pleak_win} * 1e6 : undef,
        tdiff_ps    => $m->{tdiff} * 1e12,
        tsa_ps      => $m->{tsa1} * 1e12,
        read_ps     => ($m->{tdiff} + $m->{tsa1}) * 1e12,
        twrite1_ps  => $m->{twrite1} * 1e12,
        twrite2_ps  => $m->{twrite2} * 1e12,
        twrite_ps   => max($m->{twrite1}, $m->{twrite2}) * 1e12,
    };
}

1;
