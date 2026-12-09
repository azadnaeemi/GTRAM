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
use POSIX;

my $xpitch = 0.084;
my $ypitch = 0.288;
my $nrow = 256;
my $ncol = 256;

# Usage: perl gen_sram_lef.pl <no. of rows> <no. of cols> [output directory]
# rows = words/4 (even, 4..256), cols = 4*bits (multiple of 8, 16..256)
my $usage = "Usage: perl $0 <no. of rows> <no. of cols> [output directory]\n";
if (@ARGV < 2) {
    die "Error: Missing argument.\n$usage";
}

$nrow = $ARGV[0];
$ncol = $ARGV[1];
my $outdir = defined $ARGV[2] ? $ARGV[2] : ".";

if ($nrow !~ /^\d+$/ or $ncol !~ /^\d+$/) {
    die "Error: no. of rows and cols must be positive integers (got '$nrow', '$ncol').\n$usage";
}
if ($nrow < 4 or $nrow > 256 or $nrow % 2 != 0) {
    die "Error: no. of rows must be even, from 4 to 256 (rows = words/4; got $nrow).\n";
}
if ($ncol < 16 or $ncol > 256 or $ncol % 8 != 0) {
    die "Error: no. of cols must be a multiple of 8 from 16 to 256 (cols = 4 x word size; got $ncol).\n";
}
die "Error: output directory '$outdir' does not exist.\n" unless -d $outdir;


my $sizeX = $nrow*$xpitch + 0.882;
my $sizeY = $ncol*$ypitch + 0.288*2;

my $lef_file = "${outdir}/gt3_sram_array_${nrow}x${ncol}.lef";
if (-e $lef_file) {unlink($lef_file) or die "$!"};
open(LEF,">$lef_file") or die "Couldn't open the file, $!";

print LEF "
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
";


print LEF "
VERSION 5.8 ;
BUSBITCHARS \"[]\" ;
DIVIDERCHAR \"/\" ;

SITE gt3v1
 CLASS CORE ;
 SIZE 0.042 BY 0.144 ;
 SYMMETRY X Y ;
END gt3v1
";

print LEF "
MACRO gt3_sram_array_${nrow}x${ncol}
  CLASS BLOCK ;
  ORIGIN 0 0 ;
  SYMMETRY X Y ;
  SITE gt3v1 ;
  FOREIGN gt3_sram_array_${nrow}x${ncol} 0 0 ;
  SIZE $sizeX BY $sizeY ;
";


#if (-e "create_wl_pin.tcl") {unlink("create_wl_pin.tcl") or die "$!"};
#open(TCL,">create_wl_pin.tcl") or die "Couldn't open the file, $!";
#print TCL "set design [ed]\n";

my $llx0 = 0.056;
my $lly0 = $ncol/2*$ypitch + 0.054;
my $urx0 = $llx0 + 0.014;
my $ury0 = $lly0 + 0.468;

my $i = 0;

for $i (0..$nrow/2-1) {
    my $llx1 = $llx0 + $i*$xpitch;
    my $lly1 = $lly0;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.468;
    print LEF "  PIN wl[$i]\n";
    print LEF "    DIRECTION INPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M3 ;\n";
    print LEF "        RECT $llx1 $lly1 $urx1 $ury1 ;\n";
    print LEF "    END\n";
    print LEF "  END wl[$i]\n";
}

for $i ($nrow/2..$nrow-1) {
    my $llx1 = $llx0 + $i*$xpitch+0.84;
    my $lly1 = $lly0;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.468;
    print LEF "  PIN wl[$i]\n";
    print LEF "    DIRECTION INPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M3 ;\n";
    print LEF "        RECT $llx1 $lly1 $urx1 $ury1 ;\n";
    print LEF "    END\n";
    print LEF "  END wl[$i]\n";
}

$llx0 = $nrow*$xpitch/2 + 0.455;
$lly0 = 0.005;
$urx0 = $llx0 + 0.014;
$ury0 = $lly0 + 0.2;

for $i (0..$ncol/8-1) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + 4*$i*$ypitch;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.2;
    my $cx1 = ($llx1+$urx1)/2;
    my $cy1 = ($lly1+$ury1)/2;

    my $m4_llx = 0;
    my $m4_lly = $cy1 - 0.0105;
    my $m4_urx = $m4_llx + $nrow*$xpitch + 0.882;
    my $m4_ury = $cy1 + 0.0105;

    print LEF "  PIN din[$i]\n";
    print LEF "    DIRECTION INPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M4 ;\n";
    print LEF "        RECT $m4_llx $m4_lly $m4_urx $m4_ury ;\n";
    print LEF "    END\n";
    print LEF "  END din[$i]\n";
}

for $i ($ncol/8..$ncol/4-1) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + 4*$i*$ypitch + 0.288*2;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.2;
    my $cx1 = ($llx1+$urx1)/2;
    my $cy1 = ($lly1+$ury1)/2;

    my $m4_llx = 0;
    my $m4_lly = $cy1 - 0.0105;
    my $m4_urx = $m4_llx + $nrow*$xpitch + 0.882;
    my $m4_ury = $cy1 + 0.0105;

    print LEF "  PIN din[$i]\n";
    print LEF "    DIRECTION INPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M4 ;\n";
    print LEF "        RECT $m4_llx $m4_lly $m4_urx $m4_ury ;\n";
    print LEF "    END\n";
    print LEF "  END din[$i]\n";
}


$llx0 = $nrow*$xpitch/2 + 0.428;
$lly0 = 0.727;
$urx0 = $llx0 + 0.014;
$ury0 = $lly0 + 0.2;

for $i (0..$ncol/8-1) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + 4*$i*$ypitch;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.2;
    my $cx1 = ($llx1+$urx1)/2;
    my $cy1 = ($lly1+$ury1)/2;

    my $v3_llx = $cx1 - 0.007;
    my $v3_lly = $cy1 - 0.0105;
    my $v3_urx = $cx1 + 0.007;
    my $v3_ury = $cy1 + 0.0105;

    my $m4_llx = 0;
    my $m4_lly = $v3_lly;
    my $m4_urx = $m4_llx + $nrow*$xpitch + 0.882;
    my $m4_ury = $v3_ury;

    print LEF "  PIN dout[$i]\n";
    print LEF "    DIRECTION OUTPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M4 ;\n";
    print LEF "        RECT $m4_llx $m4_lly $m4_urx $m4_ury ;\n";
    print LEF "    END\n";
    print LEF "  END dout[$i]\n";

}

for $i ($ncol/8..$ncol/4-1) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + 4*$i*$ypitch + 0.288*2;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.2;
    my $cx1 = ($llx1+$urx1)/2;
    my $cy1 = ($lly1+$ury1)/2;

    my $v3_llx = $cx1 - 0.007;
    my $v3_lly = $cy1 - 0.0105;
    my $v3_urx = $cx1 + 0.007;
    my $v3_ury = $cy1 + 0.0105;

    my $m4_llx = 0;
    my $m4_lly = $v3_lly;
    my $m4_urx = $m4_llx + $nrow*$xpitch + 0.882;
    my $m4_ury = $v3_ury;

    print LEF "  PIN dout[$i]\n";
    print LEF "    DIRECTION OUTPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M4 ;\n";
    print LEF "        RECT $m4_llx $m4_lly $m4_urx $m4_ury ;\n";
    print LEF "    END\n";
    print LEF "  END dout[$i]\n";

}


$llx0 = $nrow*$xpitch/2 + 0.434;
$lly0 = 0.4;
$urx0 = $llx0 + 0.014;
$ury0 = $lly0 + 0.2;

my $v4_llx = 0; 
my $v4_lly = 0;
my $v4_urx = 0;
my $v4_ury = 0;

for $i (0..$ncol/4-1) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + 4*$i*$ypitch;
    my $urx1 = $llx1 + 0.014;
    my $ury1 = $lly1 + 0.2;
    my $cx1 = ($llx1+$urx1)/2;
    my $cy1 = ($lly1+$ury1)/2;

    my $v3_llx = $cx1 - 0.007;
    my $v3_lly = $cy1 - 0.0105;
    my $v3_urx = $cx1 + 0.007;
    my $v3_ury = $cy1 + 0.0105;


    $v3_llx = $cx1 - 0.007 - 0.034;
    $v3_lly = $cy1 - 0.0105;
    $v3_urx = $cx1 + 0.007 - 0.034;
    $v3_ury = $cy1 + 0.0105;


    my $m4_llx = $v3_llx - 0.005;
    my $m4_lly = $v3_lly;
    my $m4_urx = $v3_urx + 0.039;
    my $m4_ury = $v3_ury;


    $v4_llx = ($m4_llx+$m4_urx)/2 - 0.0105;
    $v4_lly = $m4_lly;
    $v4_urx = ($m4_llx+$m4_urx)/2 + 0.0105;
    $v4_ury = $m4_ury;

}
my $m5_llx = $v4_llx;
my $m5_lly = 0;
my $m5_urx = $v4_urx;
my $m5_ury = $ncol*$ypitch + 0.288*2;

print LEF "  PIN sae\n";
print LEF "    DIRECTION INPUT ;\n";
print LEF "    USE SIGNAL ;\n";
print LEF "    PORT\n";
print LEF "      LAYER M5 ;\n";
print LEF "        RECT $m5_llx $m5_lly $m5_urx $m5_ury ;\n";
print LEF "    END\n";
print LEF "  END sae\n";


$llx0 = $nrow*$xpitch/2 + 0.028;
$lly0 = 0;
$urx0 = $llx0 + 0.021;
$ury0 = $lly0 + $ncol*$ypitch + 0.288*2;


for $i (0..3) {
    my $j = 3-$i;
    my $llx1 = $llx0 + $i*0.042;
    my $lly1 = $lly0;
    my $urx1 = $llx1 + 0.021;
    my $ury1 = $ury0;
    my $cx1 = ($llx1+$urx1)/2;
    my $cy1 = ($lly1+$ury1)/2;

    print LEF "  PIN ysel[$j]\n";
    print LEF "    DIRECTION INPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M5 ;\n";
    print LEF "        RECT $llx1 $lly1 $urx1 $ury1 ;\n";
    print LEF "    END\n";
    print LEF "  END ysel[$j]\n";

    $llx1 = $llx0 + 0.679 + $i*0.042;
    $lly1 = $lly0;
    $urx1 = $llx1 + 0.021;
    $ury1 = $ury0;
    $cx1 = ($llx1+$urx1)/2;
    $cy1 = ($lly1+$ury1)/2;

    print LEF "  PIN yseln[$i]\n";
    print LEF "    DIRECTION INPUT ;\n";
    print LEF "    USE SIGNAL ;\n";
    print LEF "    PORT\n";
    print LEF "      LAYER M5 ;\n";
    print LEF "        RECT $llx1 $lly1 $urx1 $ury1 ;\n";
    print LEF "    END\n";
    print LEF "  END yseln[$i]\n";
}


$llx0 = $nrow*$xpitch/2 + 0.028 + 0.1925;
$lly0 = 0;
$urx0 = $llx0 + 0.021;
$ury0 = $lly0 + $ncol*$ypitch + 0.288*2;

print LEF "  PIN wrenan\n";
print LEF "    DIRECTION INPUT ;\n";
print LEF "    USE SIGNAL ;\n";
print LEF "    PORT\n";
print LEF "      LAYER M5 ;\n";
print LEF "        RECT $llx0 $lly0 $urx0 $ury0 ;\n";
print LEF "    END\n";
print LEF "  END wrenan\n";

$llx0 = $nrow*$xpitch/2 + 0.028 + 0.1925 + 0.042;
$lly0 = 0;
$urx0 = $llx0 + 0.021;
$ury0 = $lly0 + $ncol*$ypitch + 0.288*2;

print LEF "  PIN wrena\n";
print LEF "    DIRECTION INPUT ;\n";
print LEF "    USE SIGNAL ;\n";
print LEF "    PORT\n";
print LEF "      LAYER M5 ;\n";
print LEF "        RECT $llx0 $lly0 $urx0 $ury0 ;\n";
print LEF "    END\n";
print LEF "  END wrena\n";

$llx0 = $nrow*$xpitch/2 + 0.028 + 0.1925 + 0.084;
$lly0 = 0;
$urx0 = $llx0 + 0.021;
$ury0 = $lly0 + $ncol*$ypitch + 0.288*2;

print LEF "  PIN blprechn\n";
print LEF "    DIRECTION INPUT ;\n";
print LEF "    USE SIGNAL ;\n";
print LEF "    PORT\n";
print LEF "      LAYER M5 ;\n";
print LEF "        RECT $llx0 $lly0 $urx0 $ury0 ;\n";
print LEF "    END\n";
print LEF "  END blprechn\n";


print LEF "  PIN vss\n";
print LEF "    DIRECTION INOUT ;\n";
print LEF "    USE GROUND ;\n";
print LEF "    PORT\n";
print LEF "      LAYER BPR ;\n";

$llx0 = 0;
$lly0 = -0.016;
$urx0 = $nrow*$xpitch + 0.882;
$ury0 = 0.016;
for $i (0..$ncol+2) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + $i*0.288;
    my $urx1 = $urx0;
    my $ury1 = $lly1 + 0.032;
    print LEF "        RECT $llx1 $lly1 $urx1 $ury1 ;\n";
}
print LEF "    END\n";
print LEF "  END vss\n";


print LEF "  PIN vdd\n";
print LEF "    DIRECTION INOUT ;\n";
print LEF "    USE POWER ;\n";
print LEF "    PORT\n";
print LEF "      LAYER BPR ;\n";

$llx0 = 0;
$lly0 = 0.128;
$urx0 = $nrow*$xpitch + 0.882;
$ury0 = 0.160;

for $i (0..$ncol+1) {
    my $llx1 = $llx0;
    my $lly1 = $lly0 + $i*0.288;
    my $urx1 = $urx0;
    my $ury1 = $lly1 + 0.032;
    print LEF "        RECT $llx1 $lly1 $urx1 $ury1 ;\n";
}
print LEF "    END\n";
print LEF "  END vdd\n";

my $m4_blk_llx = ($nrow/2)*$xpitch+0.021;
my $m4_blk_lly = 0;
my $m4_blk_urx = ($nrow/2)*$xpitch+0.840;
my $m4_blk_ury = $sizeY;

print LEF "  OBS\n";
print LEF "    LAYER M5 ;\n";
print LEF "      RECT ${m4_blk_llx} ${m4_blk_lly} ${m4_blk_urx} ${m4_blk_ury} ;\n";
print LEF "    LAYER M4 ;\n";
print LEF "      RECT ${m4_blk_llx} ${m4_blk_lly} ${m4_blk_urx} ${m4_blk_ury} ;\n";
print LEF "    LAYER M3 ;\n";
print LEF "      RECT 0 0 ${sizeX} ${sizeY} ;\n";
print LEF "    LAYER M2 ;\n";
print LEF "      RECT 0 0 ${sizeX} ${sizeY} ;\n";
print LEF "    LAYER M1 ;\n";
print LEF "      RECT 0 0 ${sizeX} ${sizeY} ;\n";
print LEF "  END\n";
print LEF "END gt3_sram_array_${nrow}x${ncol}\n\n";
print LEF "END LIBRARY";

close(LEF);
