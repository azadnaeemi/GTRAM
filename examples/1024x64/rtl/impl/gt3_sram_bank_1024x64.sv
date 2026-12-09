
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
// SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

module gt3_sram_bank_1024x64 (
	clk, reset, banksel, wr_en, rd_en, addr, din, dout
);

parameter	NWORDS = 1024;
parameter	ADDR_WIDTH = 10;
parameter	DATA_WIDTH = 64;

localparam	ADDR_WIDTH_COL = 2;
localparam	ADDR_WIDTH_ROW = ADDR_WIDTH - ADDR_WIDTH_COL;
localparam	NUM_COLS = DATA_WIDTH*4;
localparam	NUM_ROWS = NWORDS/4;
localparam	NUM_COL_MUX = 4;
localparam	MAX_WL_WIDTH = 2**ADDR_WIDTH_ROW;
input  logic	clk;
input  logic	reset;
input  logic	banksel;
input  logic	wr_en;
input  logic	rd_en;
input  logic	[ADDR_WIDTH-1:0]	addr;
input  logic	[DATA_WIDTH-1:0]	din;
output logic	[DATA_WIDTH-1:0]	dout;
logic banksel_mem;
logic [DATA_WIDTH-1:0] din_mem;
logic [DATA_WIDTH-1:0] dout_mem;
logic rd_en_mem;
logic wrena_mem;
logic wrenan_mem;
logic [ADDR_WIDTH-1:0] addr_mem;
logic [NUM_ROWS-1:0] wl_mem;
logic [3:0] ysel_mem;
logic [3:0] yseln_mem;
logic sae_mem;
logic blprechn_mem;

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
assign sae_mem = ~clk & rd_en_mem;
assign blprechn_mem = rd_en_mem | wrena_mem;

wl_decoder #(.ADDR_WIDTH(ADDR_WIDTH_ROW), .NUM_ROWS(MAX_WL_WIDTH)) u_wl_decoder (
    .addr(addr_mem[ADDR_WIDTH-1:ADDR_WIDTH-ADDR_WIDTH_ROW]),
    .wl(wl_mem),
    .row_en( banksel_mem )
);

col_mux_decoder #(.NUM_COL_MUX(NUM_COL_MUX), .ADDR_WIDTH_COL(ADDR_WIDTH_COL)) u_col_mux_decoder (
    .col_en( banksel_mem ),
    .col_mux_sel(addr_mem[1:0]),
    .col_sel(ysel_mem),
    .col_sel_n(yseln_mem)
);

gt3_sram_array_256x256 u_sram_array_256x256 (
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
endmodule