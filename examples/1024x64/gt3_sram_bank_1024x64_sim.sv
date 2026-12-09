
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

`timescale 1ns/1ps
module gt3_sram_bank_1024x64 (
	clk, reset, banksel, wr_en, rd_en, addr, din, dout
);

parameter	NWORDS = 1024;
parameter	ADDR_WIDTH = 10;
parameter	DATA_WIDTH = 64;

input  logic	clk;
input  logic	reset;
input  logic	banksel;
input  logic	wr_en;
input  logic	rd_en;
input  logic	[ADDR_WIDTH-1:0]	addr;
input  logic	[DATA_WIDTH-1:0]	din;
output logic	[DATA_WIDTH-1:0]	dout;
logic [DATA_WIDTH-1:0] mem_array [NWORDS-1:0];
logic                  rd_q;
logic [DATA_WIDTH-1:0] rd_data;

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

endmodule