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
use File::Path qw(make_path remove_tree);

# Usage: perl gen_sram_rtl.pl <no. of words> <word size> [output directory]
# Writes <output directory>/<words>x<bits>/{impl,sim}/ (default output directory: .)

sub ceil_log2 {
    my ($x) = @_;
    my $n = 0;
    $n++ while ((1 << $n) < $x);
    return $n;
}

my $usage = "Usage: perl $0 <no. of words> <word size> [output directory]\n";
if (@ARGV < 2) {
    die "Error: Missing argument.\n$usage";
}

my $nword = $ARGV[0];
my $wordSize = $ARGV[1];
my $outdir = defined $ARGV[2] ? $ARGV[2] : ".";

if ($nword !~ /^\d+$/ or $wordSize !~ /^\d+$/) {
    die "Error: no. of words and word size must be positive integers (got '$nword', '$wordSize').\n$usage";
}
if ($nword < 16 or $nword > 1024 or $nword % 8 != 0) {
    die "Error: no. of words must be a multiple of 8 from 16 to 1024 (got $nword).\n";
}
if ($wordSize < 4 or $wordSize > 64 or $wordSize % 2 != 0) {
    die "Error: word size must be a multiple of 2 from 4 to 64 (got $wordSize).\n";
}

my $addrWidth = ceil_log2($nword);
my $nrow = $nword/4;
my $ncol = $wordSize*4;

my $bankdir = "${outdir}/${nword}x${wordSize}";
remove_tree($bankdir) if (-e $bankdir);
make_path("${bankdir}/sim", "${bankdir}/impl");


# behavioural RTL for simulations
open(SIM_RTL,">${bankdir}/sim/gt3_sram_bank_${nword}x${wordSize}.sv") or die "Couldn't open the file, $!";

print SIM_RTL "
// BSD 3-Clause License
//
// Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
//
// Redistribution and use in source and binary forms, with or without 
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, 
// this list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice, 
// this list of conditions and the following disclaimer in the documentation 
// and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its contributors 
// may be used to endorse or promote products derived from this software without 
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
// (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
// LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
// ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
// SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.\n
";


print SIM_RTL "`timescale 1ns/1ps\n";
print SIM_RTL "module gt3_sram_bank_${nword}x${wordSize} (\n";
print SIM_RTL "\tclk, reset, banksel, wr_en, rd_en, addr, din, dout\n";
print SIM_RTL ");\n\n";
print SIM_RTL "parameter\tNWORDS = $nword;\n";
print SIM_RTL "parameter\tADDR_WIDTH = $addrWidth;\n";
print SIM_RTL "parameter\tDATA_WIDTH = $wordSize;\n\n";

print SIM_RTL "input  logic\tclk;\n";
print SIM_RTL "input  logic\treset;\n";
print SIM_RTL "input  logic\tbanksel;\n";
print SIM_RTL "input  logic\twr_en;\n";
print SIM_RTL "input  logic\trd_en;\n";
print SIM_RTL "input  logic\t[ADDR_WIDTH-1:0]\taddr;\n";
print SIM_RTL "input  logic\t[DATA_WIDTH-1:0]\tdin;\n";
print SIM_RTL "output logic\t[DATA_WIDTH-1:0]\tdout;\n";
print SIM_RTL "logic [DATA_WIDTH-1:0] mem_array [NWORDS-1:0];\n";
print SIM_RTL "logic                  rd_q;\n";
print SIM_RTL "logic [DATA_WIDTH-1:0] rd_data;\n";
print SIM_RTL "
// Same latency as the implemented bank: a request is registered on a rising
// clock edge, the array is accessed in the following cycle, and the read data
// appear at dout after the next rising edge. dout holds the last read data.
always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
        dout <= '0;
        rd_q <= 1'b0;
        rd_data <= '0;
    end else begin
        rd_q <= rd_en && !wr_en && banksel;
        if (wr_en && !rd_en && banksel) begin
            mem_array[addr] <= din;
        end
        else if (rd_en && !wr_en && banksel) begin
            rd_data <= mem_array[addr];
        end
        if (rd_q) begin
            dout <= rd_data;
        end
    end

end
";

print SIM_RTL "\nendmodule";

close(SIM_RTL);

# RTL for implementing the bank, bank rtl with logic + row/col decoder


open(IMPL_RTL,">${bankdir}/impl/gt3_sram_bank_${nword}x${wordSize}.sv") or die "Couldn't open the file, $!";


print IMPL_RTL "
// BSD 3-Clause License
//
// Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
//
// Redistribution and use in source and binary forms, with or without 
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, 
// this list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice, 
// this list of conditions and the following disclaimer in the documentation 
// and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its contributors 
// may be used to endorse or promote products derived from this software without 
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
// (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
// LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
// ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
// SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.\n
";

print IMPL_RTL "module gt3_sram_bank_${nword}x${wordSize} (\n";
print IMPL_RTL "\tclk, reset, banksel, wr_en, rd_en, addr, din, dout\n";
print IMPL_RTL ");\n\n";

print IMPL_RTL "parameter\tNWORDS = $nword;\n";
print IMPL_RTL "parameter\tADDR_WIDTH = $addrWidth;\n";
print IMPL_RTL "parameter\tDATA_WIDTH = $wordSize;\n\n";
print IMPL_RTL "localparam\tADDR_WIDTH_COL = 2;\n";
print IMPL_RTL "localparam\tADDR_WIDTH_ROW = ADDR_WIDTH - ADDR_WIDTH_COL;\n";
print IMPL_RTL "localparam\tNUM_COLS = DATA_WIDTH*4;\n";
print IMPL_RTL "localparam\tNUM_ROWS = NWORDS/4;\n";
print IMPL_RTL "localparam\tNUM_COL_MUX = 4;\n";
print IMPL_RTL "localparam\tMAX_WL_WIDTH = 2**ADDR_WIDTH_ROW;\n";

print IMPL_RTL "input  logic\tclk;\n";
print IMPL_RTL "input  logic\treset;\n";
print IMPL_RTL "input  logic\tbanksel;\n";
print IMPL_RTL "input  logic\twr_en;\n";
print IMPL_RTL "input  logic\trd_en;\n";
print IMPL_RTL "input  logic\t[ADDR_WIDTH-1:0]\taddr;\n";
print IMPL_RTL "input  logic\t[DATA_WIDTH-1:0]\tdin;\n";
print IMPL_RTL "output logic\t[DATA_WIDTH-1:0]\tdout;\n";

print IMPL_RTL "logic banksel_mem;\n";
print IMPL_RTL "logic [DATA_WIDTH-1:0] din_mem;\n";
print IMPL_RTL "logic [DATA_WIDTH-1:0] dout_mem;\n";
print IMPL_RTL "logic rd_en_mem;\n";
print IMPL_RTL "logic wrena_mem;\n";
print IMPL_RTL "logic wrenan_mem;\n";
print IMPL_RTL "logic [ADDR_WIDTH-1:0] addr_mem;\n";
print IMPL_RTL "logic [NUM_ROWS-1:0] wl_mem;\n";
print IMPL_RTL "logic [3:0] ysel_mem;\n";
print IMPL_RTL "logic [3:0] yseln_mem;\n";
print IMPL_RTL "logic sae_mem;\n";
print IMPL_RTL "logic blprechn_mem;\n";
print IMPL_RTL "
always_ff @(posedge clk or posedge reset) begin
    if (reset) begin
	banksel_mem <= 1'b0;
	din_mem <= {DATA_WIDTH{1'b0}};
	dout <= {DATA_WIDTH{1'b0}};
	rd_en_mem <= 1'b0;
	wrena_mem <= 1'b0;
	wrenan_mem <= 1'b1;
	addr_mem <= {ADDR_WIDTH{1'b0}};
    end
	
    else begin
	banksel_mem <= banksel & (rd_en | wr_en);
	din_mem <= din;
	dout <= dout_mem;
	rd_en_mem <= rd_en & (rd_en ^ wr_en);
	wrena_mem <= wr_en & (rd_en ^ wr_en);
	wrenan_mem <= ~(wr_en & (rd_en ^ wr_en));
	addr_mem <= addr;
    end
end
";

print IMPL_RTL "assign sae_mem = ~clk & rd_en_mem;\n";
print IMPL_RTL "assign blprechn_mem = rd_en_mem | wrena_mem;\n";

print IMPL_RTL "
wl_decoder #(.ADDR_WIDTH(ADDR_WIDTH_ROW), .NUM_ROWS(MAX_WL_WIDTH)) u_wl_decoder (
    .addr(addr_mem[ADDR_WIDTH-1:ADDR_WIDTH-ADDR_WIDTH_ROW]),
    .wl(wl_mem),
    .row_en( banksel_mem )
);
";

print IMPL_RTL "
col_mux_decoder #(.NUM_COL_MUX(NUM_COL_MUX), .ADDR_WIDTH_COL(ADDR_WIDTH_COL)) u_col_mux_decoder (
    .col_en( banksel_mem ),
    .col_mux_sel(addr_mem[1:0]),
    .col_sel(ysel_mem),
    .col_sel_n(yseln_mem)
);
";

print IMPL_RTL "
gt3_sram_array_${nrow}x${ncol} u_sram_array_${nrow}x${ncol} (
    .blprechn(blprechn_mem),
    .din(din_mem),
    .dout(dout_mem),
    .sae(sae_mem),
    .wl(wl_mem),
    .wrena(wrena_mem),
    .wrenan(wrenan_mem),
    .ysel(ysel_mem),
    .yseln(yseln_mem)
);
";

print IMPL_RTL "endmodule";

close(IMPL_RTL);


open(WL_DECODE,">${bankdir}/impl/wl_decoder.sv") or die "Couldn't open the file, $!";

print WL_DECODE "
// BSD 3-Clause License
//
// Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
//
// Redistribution and use in source and binary forms, with or without 
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, 
// this list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice, 
// this list of conditions and the following disclaimer in the documentation 
// and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its contributors 
// may be used to endorse or promote products derived from this software without 
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
// (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
// LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
// ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
// SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.\n
";


print WL_DECODE "
module wl_decoder (
    row_en, addr, wl
);

parameter   ADDR_WIDTH = 8;
parameter   NUM_ROWS = 256;

input   logic row_en;
input   logic [ADDR_WIDTH-1:0] addr;
output  logic [NUM_ROWS-1:0] wl;

// The array wl pins are active low (each drives an inverting wordline
// driver): all rows are high when idle and the selected row is driven low.
always_comb begin
    wl = '1;
    if (row_en) begin
        wl[addr] = 1'b0;
    end
end

endmodule
";


close(WL_DECODE);


open(COL_DECODE,">${bankdir}/impl/col_mux_decoder.sv") or die "Couldn't open the file, $!";

print COL_DECODE "
// BSD 3-Clause License
//
// Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
//
// Redistribution and use in source and binary forms, with or without 
// modification, are permitted provided that the following conditions are met:
//
// 1. Redistributions of source code must retain the above copyright notice, 
// this list of conditions and the following disclaimer.
//
// 2. Redistributions in binary form must reproduce the above copyright notice, 
// this list of conditions and the following disclaimer in the documentation 
// and/or other materials provided with the distribution.
//
// 3. Neither the name of the copyright holder nor the names of its contributors 
// may be used to endorse or promote products derived from this software without 
// specific prior written permission.
//
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
// ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
// FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
// (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
// LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
// ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
// (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
// SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.\n
";



print COL_DECODE "
module col_mux_decoder (
    col_en, col_mux_sel, col_sel, col_sel_n
);

parameter   NUM_COL_MUX = 4;
parameter   ADDR_WIDTH_COL= 2;

input   logic col_en;
input   logic [ADDR_WIDTH_COL-1:0] col_mux_sel;
output  logic [NUM_COL_MUX-1:0] col_sel;
output  logic [NUM_COL_MUX-1:0] col_sel_n;

always_comb begin
    col_sel = {NUM_COL_MUX{1'b0}};
    col_sel_n = {NUM_COL_MUX{1'b1}};
    if (col_en == 1'b1) begin
        col_sel[col_mux_sel] = 1'b1;
        col_sel_n[col_mux_sel] = 1'b0;
    end
end


endmodule
";

close(COL_DECODE)
