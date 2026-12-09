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


# Usage: perl report_mt0.pl <sram_array_<rows>x<cols>.out.mt0.csv> [summary file]
# Prints the leakage power and the write and read delays of a full-array run and
# checks the run (see lib/GTRAMMeas.pm). Exits with an error if the run is invalid.

use strict;
use warnings;
use FindBin qw($Bin);
use lib "$Bin/../lib";
use GTRAMMeas qw(array_timing);

die "Usage: perl $0 <mt0.csv> [summary file]\n" if @ARGV < 1;
my $t = array_timing($ARGV[0]);
my $txt = sprintf(
    "source            %s\n" .
    "leakage_uW        %.6g\n" .
    "write_ps          %.6g   (twrite1 %.6g, twrite2 %.6g)\n" .
    "tdiff_ps          %.6g\n" .
    "tsa_ps            %.6g\n" .
    "read_ps           %.6g   (tdiff + tsa)\n",
    $t->{source}, $t->{pleak_uw}, $t->{twrite_ps}, $t->{twrite1_ps}, $t->{twrite2_ps},
    $t->{tdiff_ps}, $t->{tsa_ps}, $t->{read_ps});
print $txt;
if (defined $ARGV[1]) {
    open(my $fh, ">", $ARGV[1]) or die "Error: cannot write '$ARGV[1]': $!\n";
    print $fh $txt;
    close($fh);
}
