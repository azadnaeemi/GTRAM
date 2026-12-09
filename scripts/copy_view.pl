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


# Usage: perl copy_view.pl <source> <destination>
# Copies a tool-written text view (LEF, Liberty, Verilog), removes the host
# identification that the tools write into their header comments, and adds the
# BSD 3-Clause License block above (taken from this file) at the top of the copy
# in the comment syntax of the view (by the extension of <destination>: .lef,
# .lib, .v), unless the source already carries it.

use strict;
use warnings;

die "Usage: perl $0 <source> <destination>\n" if @ARGV != 2;
open(my $in, "<", $ARGV[0]) or die "Error: cannot read '$ARGV[0]': $!\n";
open(my $out, ">", $ARGV[1]) or die "Error: cannot write '$ARGV[1]': $!\n";

# licence block of this file, without the comment marker
my @lic;
open(my $self, "<:encoding(UTF-8)", __FILE__) or die "Error: cannot read '" . __FILE__ . "': $!\n";
while (my $l = <$self>) {
    chomp $l;
    push @lic, $l if (@lic or $l eq "# BSD 3-Clause License");
    last if @lic and $l =~ /^# SOFTWARE, EVEN IF ADVISED/;
}
close($self);
s/^# ?// for @lic;
my @src = <$in>;
my $has_lic = grep { /BSD 3-Clause License/ } @src[0 .. ($#src < 40 ? $#src : 40)];
if (!$has_lic) {
    my $hdr;
    if ($ARGV[1] =~ /\.lef$/) {
        $hdr = join("", map { $_ eq "" ? "#\n" : "# $_\n" } @lic) . "\n";
    } elsif ($ARGV[1] =~ /\.lib$/) {
        my $bar = "/" . ("*" x 78) . "/\n";
        $hdr = $bar . join("", map { $_ eq "" ? "/*\n" : "/* $_\n" } @lic) . $bar . "\n";
    } elsif ($ARGV[1] =~ /\.v$/) {
        $hdr = join("", map { $_ eq "" ? "//\n" : "// $_\n" } @lic) . "\n";
    }
    if (defined $hdr) { binmode($out, ":encoding(UTF-8)"); print $out $hdr; binmode($out, ":raw"); }
}
for my $line (@src) {
    if ($line =~ /^\s*(#|\/\/|\/\*|\*)/) {
        $line =~ s/\s*\(Host ID [^)]*\)//g;
        $line =~ s/(Host(?: name)?\s*:\s*)\S+/$1-/gi;
        $line =~ s/(User(?: name)?\s*:\s*)\S+/$1-/gi;
    }
    print $out $line;
}
close($in);
close($out);
