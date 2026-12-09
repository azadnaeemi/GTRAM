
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
