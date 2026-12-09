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

# Usage: perl floorplan.pl <array LEF>
# Prints the bank floorplan "<x> <y>" in um: the SIZE of the array MACRO plus
# 50 placement sites (50 x 0.042 um) in x and 12 rows (12 x 0.144 um) in y,
# on the 0.001-um grid.


use strict;
use warnings;

die "Usage: perl $0 <array LEF>\n" if @ARGV < 1;
open(my $fh, "<", $ARGV[0]) or die "Error: cannot read '$ARGV[0]': $!\n";
my ($in_macro, $x, $y) = (0, undef, undef);
while (my $line = <$fh>) {
    $in_macro = 1 if $line =~ /^\s*MACRO\s/;
    if ($in_macro && $line =~ /^\s*SIZE\s+([0-9.]+)\s+BY\s+([0-9.]+)\s*;/) {
        ($x, $y) = ($1, $2);
        last;
    }
}
close($fh);
die "Error: no MACRO SIZE found in '$ARGV[0]'\n" unless defined $y;
printf("%.3f %.3f\n", $x + 50*0.042, $y + 12*0.144);
