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


# Usage: perl fill_template.pl <template> <output file> KEY=VALUE [KEY=VALUE ...]
# Replaces every @KEY@ field in the template; fails if a field is left unfilled.

use strict;
use warnings;

die "Usage: perl $0 <template> <output file> KEY=VALUE ...\n" if @ARGV < 2;
my ($tpl, $out, @kv) = @ARGV;
my %val;
foreach my $a (@kv) {
    my ($k, $v) = split(/=/, $a, 2);
    die "Error: bad argument '$a' (expected KEY=VALUE)\n" unless defined $v && $k =~ /^[A-Z0-9_]+$/;
    $val{$k} = $v;
}
open(my $in, "<", $tpl) or die "Error: cannot read template '$tpl': $!\n";
my $text = do { local $/; <$in> };
close($in);
$text =~ s/\@([A-Z0-9_]+)\@/exists $val{$1} ? $val{$1} : "\@$1\@"/ge;
if ($text =~ /\@([A-Z0-9_]+)\@/) {
    die "Error: field \@$1\@ in '$tpl' has no value\n";
}
open(my $fh, ">", $out) or die "Error: cannot write '$out': $!\n";
print $fh $text;
close($fh);
