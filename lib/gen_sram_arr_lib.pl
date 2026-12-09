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
use lib $Bin;
use File::Basename qw(basename);
use List::Util qw(max);
use GTRAMMeas qw(array_timing);

# Usage: perl gen_sram_arr_lib.pl <no. of rows> <no. of cols> <hspice mt0 csv> [output directory]
# The leakage power and the timing arcs are read from the HSPICE measurement
# file of the full-array deck written by hspice/gen_sram_array.pl.

sub fmt_ps {
    my ($value) = @_;
    return sprintf("%.6g", $value);
}

sub print_timing_template {
    my ($LIB) = @_;
    print $LIB "
  /* HSPICE-measured SRAM timing templates.
   * These 2x2 constant tables make the measured array delay visible to
   * synthesis, P&R, and STA without running full PrimeLib characterization.
   */
  lu_table_template(sram_delay_template_1x1) {
    variable_1 : input_net_transition;
    variable_2 : total_output_net_capacitance;
    index_1(\"20, 100\");
    index_2(\"0.01, 0.10\");
  }

  lu_table_template(sram_transition_template_1x1) {
    variable_1 : input_net_transition;
    variable_2 : total_output_net_capacitance;
    index_1(\"20, 100\");
    index_2(\"0.01, 0.10\");
  }
";
}

sub print_timing_arc {
    my ($LIB, $indent, $related_pin, $delay_ps, $transition_ps, $note) = @_;
    my $delay = fmt_ps($delay_ps);
    my $transition = fmt_ps($transition_ps);

    print $LIB "
${indent}timing() {
${indent}  related_pin : \"$related_pin\" ;
${indent}  timing_type : combinational ;
${indent}  timing_sense : non_unate ;
${indent}  /* $note */
${indent}  cell_rise(sram_delay_template_1x1) {
${indent}    values(\"$delay, $delay\", \"$delay, $delay\");
${indent}  }
${indent}  cell_fall(sram_delay_template_1x1) {
${indent}    values(\"$delay, $delay\", \"$delay, $delay\");
${indent}  }
${indent}  rise_transition(sram_transition_template_1x1) {
${indent}    values(\"$transition, $transition\", \"$transition, $transition\");
${indent}  }
${indent}  fall_transition(sram_transition_template_1x1) {
${indent}    values(\"$transition, $transition\", \"$transition, $transition\");
${indent}  }
${indent}}";
}


my $usage = "Usage: perl $0 <no. of rows> <no. of cols> <hspice mt0 csv> [output directory]\n";
if (@ARGV < 3) {
    die "Error: Missing argument.\n$usage";
}

my $nrow = $ARGV[0];
my $ncol = $ARGV[1];
my $mt0_csv = $ARGV[2];
my $outdir = defined $ARGV[3] ? $ARGV[3] : ".";

if ($nrow !~ /^\d+$/ or $ncol !~ /^\d+$/) {
    die "Error: no. of rows and cols must be positive integers (got '$nrow', '$ncol').\n$usage";
}
if ($nrow < 4 or $nrow > 256 or $nrow % 2 != 0) {
    die "Error: no. of rows must be even, from 4 to 256 (rows = words/4; got $nrow).\n";
}
if ($ncol < 16 or $ncol > 256 or $ncol % 8 != 0) {
    die "Error: no. of cols must be a multiple of 8 from 16 to 256 (cols = 4 x word size; got $ncol).\n";
}
die "Error: HSPICE measurement file '$mt0_csv' not found.\n" unless -f $mt0_csv;
die "Error: output directory '$outdir' does not exist.\n" unless -d $outdir;
if (basename($mt0_csv) ne "sram_array_${nrow}x${ncol}.out.mt0.csv") {
    warn "Warning: '$mt0_csv' does not have the name of the ${nrow}x${ncol} deck output (sram_array_${nrow}x${ncol}.out.mt0.csv).\n";
}

my $timing = array_timing($mt0_csv);
my $Pleak = sprintf("%.6g", $timing->{pleak_uw});

my $wordSize = $ncol/4;
my $c_blprechn = (0.07499/32)*$wordSize;
my $c_sae = (0.03943/32)*$wordSize;
my $c_wrena = (0.02065/32)*$wordSize;
my $c_wrenan = (0.03265/32)*$wordSize;
my $c_wl = 0.0006668*4;
my $c_din = 0.000875;
my $c_ysel = (0.02823/32)*$wordSize;
my $c_yseln = (0.02874/32)*$wordSize;
my $area = ($nrow*0.084+0.882)*($ncol*0.288+0.576);


my $lib_file = "${outdir}/gt3_sram_array_${nrow}x${ncol}.lib";
if (-e $lib_file) {unlink($lib_file) or die "$!"};
open(LIB,">$lib_file") or die "Couldn't open the file, $!";

print LIB "
/******************************************************************************/
/* BSD 3-Clause License
/*
/* Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
/*
/* Redistribution and use in source and binary forms, with or without 
/* modification, are permitted provided that the following conditions are met:
/*
/* 1. Redistributions of source code must retain the above copyright notice, 
/* this list of conditions and the following disclaimer.
/*
/* 2. Redistributions in binary form must reproduce the above copyright notice, 
/* this list of conditions and the following disclaimer in the documentation 
/* and/or other materials provided with the distribution.
/*
/* 3. Neither the name of the copyright holder nor the names of its contributors 
/* may be used to endorse or promote products derived from this software without 
/* specific prior written permission.
/*
/* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
/* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
/* THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
/* ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
/* FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
/* (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
/* LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
/* ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
/* (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
/* SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
/******************************************************************************/
";



print LIB "
library(gt3_sram_array_${nrow}x${ncol}) {
  delay_model : table_lookup ; 
  library_features(report_delay_calculation, report_power_calculation);
  time_unit : 1ps ; 
  voltage_unit : 1V ; 
  current_unit : 1mA ; 
  capacitive_load_unit(1, pf);
  pulling_resistance_unit : 1ohm ; 
  leakage_power_unit : 1uW ; 
  input_threshold_pct_fall : 50 ; 
  input_threshold_pct_rise : 50 ; 
  output_threshold_pct_fall : 50 ; 
  output_threshold_pct_rise : 50 ; 
  slew_derate_from_library : 1 ; 
  slew_lower_threshold_pct_fall : 20 ; 
  slew_lower_threshold_pct_rise : 20 ; 
  slew_upper_threshold_pct_fall : 90 ; 
  slew_upper_threshold_pct_rise : 90 ; 
  nom_process : 1 ; 
  nom_temperature : 25 ; 
  nom_voltage : 0.7 ; 
  voltage_map (VDD, 0.7);
  voltage_map (VSS, 0.0);
  default_cell_leakage_power : 0 ; 
  default_fanout_load : 0 ; 
  default_inout_pin_cap : 0 ; 
  default_input_pin_cap : 0 ; 
  default_leakage_power_density : 0 ; 
  default_max_transition : 1000 ; 
  default_output_pin_cap : 0 ; 

  operating_conditions(0p7v25c) { 
    process : 1 ; 
    temperature : 25 ; 
    voltage : 0.7 ; 
  }
  default_operating_conditions : 0p7v25c;

  input_voltage(default) { 
    vil : 0 ; 
    vih : 0.7 ; 
    vimin : 0 ; 
    vimax : 0.7 ; 
  }
  output_voltage(default) { 
    vol : 0 ; 
    voh : 0.7 ; 
    vomin : 0 ; 
    vomax : 0.7 ; 
  }
  bus_naming_style : \"%s[%d]\";
";

print_timing_template(\*LIB);

my $nrow_1 = $nrow-1;
my $wordSize_1 = $wordSize-1;

# one bus type per distinct width (the row count, the word size and the 4:1
# column select can have equal widths)
my %bus_seen = ();
foreach my $width ($nrow, $wordSize, 4) {
    next if $bus_seen{$width}++;
    my $msb = $width-1;
    print LIB "
  type (bus_${msb}_0) {
    base_type : array;
    data_type : bit;
    bit_width : ${width};
    bit_from : ${msb};
    bit_to : 0;
    downto : true;
  }
";
}

print LIB "
  cell(gt3_sram_array_${nrow}x${ncol}) {
    is_macro_cell : true ;
    cell_leakage_power : $Pleak ;
    area : $area ;
    dont_use : true ;
    interface_timing : true ;";

my $read_txt = fmt_ps($timing->{read_ps}) . " ps";
my $sae_txt = fmt_ps($timing->{tsa_ps}) . " ps";
my $write_txt = fmt_ps($timing->{twrite_ps}) . " ps";
my $tdiff_txt = fmt_ps($timing->{tdiff_ps}) . " ps";
print LIB "
    /* HSPICE full-array simulation at 0.70 V, 25 C: $timing->{source}
     * Leakage power: settled DC supply power of the idle array, $Pleak uW
     * Read wl/ysel/yseln -> dout delay: $read_txt (bitline development $tdiff_txt + sense amplifier $sae_txt)
     * SAE -> dout delay: $sae_txt
     * Conservative write delay: $write_txt
     * Write delay is a cycle/pulse-width budget, not emitted as din/wrena -> dout.
     */";

print LIB "
    pg_pin (vdd) {
      direction : inout;
      pg_type : primary_power;
      voltage_name : \"VDD\";
    }
    pg_pin (vss) {
      direction : inout;
      pg_type : primary_ground;
      voltage_name : \"VSS\";
    }";
print LIB "
    pin(blprechn) {
      capacitance : $c_blprechn ;
      direction : input ;
      input_voltage : default ;
      related_ground_pin : vss ;
      related_power_pin : vdd ;
    }";

print LIB "
    pin(sae) {
      capacitance : $c_sae ;
      direction : input ;
      input_voltage : default ;
      related_ground_pin : vss ;
      related_power_pin : vdd ;
    }";

print LIB "
    pin(wrena) {
      capacitance : $c_wrena ;
      direction : input ;
      input_voltage : default ;
      related_ground_pin : vss ;
      related_power_pin : vdd ;
    }";

print LIB "
    pin(wrenan) {
      capacitance : $c_wrenan ;
      direction : input ;
      input_voltage : default ;
      related_ground_pin : vss ;
      related_power_pin : vdd ;
    }";

print LIB "
    bus(ysel) {
      bus_type :bus_3_0;
      direction : input;";

for (my $i=0;$i<4;$i++){
print LIB "
      pin(ysel[$i]) {
        capacitance : $c_ysel ;
        direction : input ;
        input_voltage : default ;
        related_ground_pin : vss;
        related_power_pin : vdd;
      }
";
}
print LIB "    }\n";
print LIB "
    bus(yseln) {
      bus_type :bus_3_0;
      direction : input;";

for (my $i=0;$i<4;$i++){
print LIB "
      pin(yseln[$i]) {
        capacitance : $c_yseln ;
        direction : input ;
        input_voltage : default ;
        related_ground_pin : vss;
        related_power_pin : vdd;
      }
";
}
print LIB "    }\n";

print LIB "
    bus(wl) {
      bus_type :bus_${nrow_1}_0;
      direction : input;";

for (my $i=0;$i<$nrow;$i++){
print LIB "
      pin(wl[$i]) {
        capacitance : $c_wl ;
        direction : input ;
        input_voltage : default ;
        related_ground_pin : vss;
        related_power_pin : vdd;
      }
";
}
print LIB "    }\n";

print LIB "
    bus(din) {
      bus_type :bus_${wordSize_1}_0;
      direction : input;";

for (my $i=0;$i<$wordSize;$i++){
print LIB "
      pin(din[$i]) {
        capacitance : $c_din ;
        direction : input ;
        input_voltage : default ;
        related_ground_pin : vss;
        related_power_pin : vdd;
      }
";
}
print LIB "    }\n";

print LIB "
    bus(dout) {
      bus_type :bus_${wordSize_1}_0;
      direction : output;";

for (my $i=0;$i<$wordSize;$i++){
print LIB "
      pin(dout[$i]) {
        direction : output ;
        output_voltage : default ;
        related_ground_pin : vss;
        related_power_pin : vdd;";

    if (defined $timing) {
        my $transition_ps = 20.0;
        $transition_ps = max($transition_ps, $timing->{tsa_ps} * 0.25) if defined $timing->{tsa_ps};

        if (defined $timing->{tsa_ps}) {
            print_timing_arc(\*LIB, "        ", "sae", $timing->{tsa_ps}, $transition_ps, "SAE-to-output delay from HSPICE tsa1 measurement");
        }

        if (defined $timing->{read_ps}) {
            for (my $j=0;$j<$nrow;$j++) {
                print_timing_arc(\*LIB, "        ", "wl[$j]", $timing->{read_ps}, $transition_ps, "WL/selected-cell-to-output delay from HSPICE tdiff+tsa");
            }
            for (my $j=0;$j<4;$j++) {
                print_timing_arc(\*LIB, "        ", "ysel[$j]", $timing->{read_ps}, $transition_ps, "Column-select-to-output delay conservatively using HSPICE tdiff+tsa");
            }
            for (my $j=0;$j<4;$j++) {
                print_timing_arc(\*LIB, "        ", "yseln[$j]", $timing->{read_ps}, $transition_ps, "Complement column-select-to-output delay conservatively using HSPICE tdiff+tsa");
            }
        }
    }

print LIB "
      }
";
}
print LIB "    }\n";
print LIB "  }\n";
print LIB "}\n";

close(LIB);
