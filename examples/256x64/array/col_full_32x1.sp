* BSD 3-Clause License
*
* Copyright 2026 Piyush Kumar, Dongwon Jang, Azad Naeemi, or Georgia Institute of Technology
*
* Redistribution and use in source and binary forms, with or without 
* modification, are permitted provided that the following conditions are met:
*
* 1. Redistributions of source code must retain the above copyright notice, 
* this list of conditions and the following disclaimer.
*
* 2. Redistributions in binary form must reproduce the above copyright notice, 
* this list of conditions and the following disclaimer in the documentation 
* and/or other materials provided with the distribution.
*
* 3. Neither the name of the copyright holder nor the names of its contributors 
* may be used to endorse or promote products derived from this software without 
* specific prior written permission.
*
* THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
* AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
* THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
* ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
* FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
* (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
* LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
* ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
* (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
* SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.

.subckt col_full_32x1
+ bl_l bl_r blb_l blb_r
+ wl_0 wl_1 wl_2 wl_3 wl_4 wl_5 wl_6 wl_7 wl_8 wl_9 wl_10 wl_11 wl_12 wl_13 wl_14 wl_15
+ wl_16 wl_17 wl_18 wl_19 wl_20 wl_21 wl_22 wl_23 wl_24 wl_25 wl_26 wl_27 wl_28 wl_29 wl_30 wl_31
+ vdd vss


rbl_l_0  bl_l  n_bl_0  Rbl/2
rblb_l_0 blb_l n_blb_0 Rbl/2

* row = 0
x_mem_cell_0 wl_0 n_blb_0 n_bl_0 vdd vss gt3_6t_sram122
rbl_0_1  n_bl_0  n_bl_1  Rbl
rblb_0_1 n_blb_0 n_blb_1 Rbl

* row = 1
x_mem_cell_1 wl_1 n_blb_1 n_bl_1 vdd vss gt3_6t_sram122
rbl_1_2  n_bl_1  n_bl_2  Rbl
rblb_1_2 n_blb_1 n_blb_2 Rbl

* row = 2
x_mem_cell_2 wl_2 n_blb_2 n_bl_2 vdd vss gt3_6t_sram122
rbl_2_3  n_bl_2  n_bl_3  Rbl
rblb_2_3 n_blb_2 n_blb_3 Rbl

* row = 3
x_mem_cell_3 wl_3 n_blb_3 n_bl_3 vdd vss gt3_6t_sram122
rbl_3_4  n_bl_3  n_bl_4  Rbl
rblb_3_4 n_blb_3 n_blb_4 Rbl

* row = 4
x_mem_cell_4 wl_4 n_blb_4 n_bl_4 vdd vss gt3_6t_sram122
rbl_4_5  n_bl_4  n_bl_5  Rbl
rblb_4_5 n_blb_4 n_blb_5 Rbl

* row = 5
x_mem_cell_5 wl_5 n_blb_5 n_bl_5 vdd vss gt3_6t_sram122
rbl_5_6  n_bl_5  n_bl_6  Rbl
rblb_5_6 n_blb_5 n_blb_6 Rbl

* row = 6
x_mem_cell_6 wl_6 n_blb_6 n_bl_6 vdd vss gt3_6t_sram122
rbl_6_7  n_bl_6  n_bl_7  Rbl
rblb_6_7 n_blb_6 n_blb_7 Rbl

* row = 7
x_mem_cell_7 wl_7 n_blb_7 n_bl_7 vdd vss gt3_6t_sram122
rbl_7_8  n_bl_7  n_bl_8  Rbl
rblb_7_8 n_blb_7 n_blb_8 Rbl

* row = 8
x_mem_cell_8 wl_8 n_blb_8 n_bl_8 vdd vss gt3_6t_sram122
rbl_8_9  n_bl_8  n_bl_9  Rbl
rblb_8_9 n_blb_8 n_blb_9 Rbl

* row = 9
x_mem_cell_9 wl_9 n_blb_9 n_bl_9 vdd vss gt3_6t_sram122
rbl_9_10  n_bl_9  n_bl_10  Rbl
rblb_9_10 n_blb_9 n_blb_10 Rbl

* row = 10
x_mem_cell_10 wl_10 n_blb_10 n_bl_10 vdd vss gt3_6t_sram122
rbl_10_11  n_bl_10  n_bl_11  Rbl
rblb_10_11 n_blb_10 n_blb_11 Rbl

* row = 11
x_mem_cell_11 wl_11 n_blb_11 n_bl_11 vdd vss gt3_6t_sram122
rbl_11_12  n_bl_11  n_bl_12  Rbl
rblb_11_12 n_blb_11 n_blb_12 Rbl

* row = 12
x_mem_cell_12 wl_12 n_blb_12 n_bl_12 vdd vss gt3_6t_sram122
rbl_12_13  n_bl_12  n_bl_13  Rbl
rblb_12_13 n_blb_12 n_blb_13 Rbl

* row = 13
x_mem_cell_13 wl_13 n_blb_13 n_bl_13 vdd vss gt3_6t_sram122
rbl_13_14  n_bl_13  n_bl_14  Rbl
rblb_13_14 n_blb_13 n_blb_14 Rbl

* row = 14
x_mem_cell_14 wl_14 n_blb_14 n_bl_14 vdd vss gt3_6t_sram122
rbl_14_15  n_bl_14  n_bl_15  Rbl
rblb_14_15 n_blb_14 n_blb_15 Rbl

* row = 15
x_mem_cell_15 wl_15 n_blb_15 n_bl_15 vdd vss gt3_6t_sram122
rbl_15_16  n_bl_15  n_bl_16  Rbl
rblb_15_16 n_blb_15 n_blb_16 Rbl

* row = 16
x_mem_cell_16 wl_16 n_blb_16 n_bl_16 vdd vss gt3_6t_sram122
rbl_16_17  n_bl_16  n_bl_17  Rbl
rblb_16_17 n_blb_16 n_blb_17 Rbl

* row = 17
x_mem_cell_17 wl_17 n_blb_17 n_bl_17 vdd vss gt3_6t_sram122
rbl_17_18  n_bl_17  n_bl_18  Rbl
rblb_17_18 n_blb_17 n_blb_18 Rbl

* row = 18
x_mem_cell_18 wl_18 n_blb_18 n_bl_18 vdd vss gt3_6t_sram122
rbl_18_19  n_bl_18  n_bl_19  Rbl
rblb_18_19 n_blb_18 n_blb_19 Rbl

* row = 19
x_mem_cell_19 wl_19 n_blb_19 n_bl_19 vdd vss gt3_6t_sram122
rbl_19_20  n_bl_19  n_bl_20  Rbl
rblb_19_20 n_blb_19 n_blb_20 Rbl

* row = 20
x_mem_cell_20 wl_20 n_blb_20 n_bl_20 vdd vss gt3_6t_sram122
rbl_20_21  n_bl_20  n_bl_21  Rbl
rblb_20_21 n_blb_20 n_blb_21 Rbl

* row = 21
x_mem_cell_21 wl_21 n_blb_21 n_bl_21 vdd vss gt3_6t_sram122
rbl_21_22  n_bl_21  n_bl_22  Rbl
rblb_21_22 n_blb_21 n_blb_22 Rbl

* row = 22
x_mem_cell_22 wl_22 n_blb_22 n_bl_22 vdd vss gt3_6t_sram122
rbl_22_23  n_bl_22  n_bl_23  Rbl
rblb_22_23 n_blb_22 n_blb_23 Rbl

* row = 23
x_mem_cell_23 wl_23 n_blb_23 n_bl_23 vdd vss gt3_6t_sram122
rbl_23_24  n_bl_23  n_bl_24  Rbl
rblb_23_24 n_blb_23 n_blb_24 Rbl

* row = 24
x_mem_cell_24 wl_24 n_blb_24 n_bl_24 vdd vss gt3_6t_sram122
rbl_24_25  n_bl_24  n_bl_25  Rbl
rblb_24_25 n_blb_24 n_blb_25 Rbl

* row = 25
x_mem_cell_25 wl_25 n_blb_25 n_bl_25 vdd vss gt3_6t_sram122
rbl_25_26  n_bl_25  n_bl_26  Rbl
rblb_25_26 n_blb_25 n_blb_26 Rbl

* row = 26
x_mem_cell_26 wl_26 n_blb_26 n_bl_26 vdd vss gt3_6t_sram122
rbl_26_27  n_bl_26  n_bl_27  Rbl
rblb_26_27 n_blb_26 n_blb_27 Rbl

* row = 27
x_mem_cell_27 wl_27 n_blb_27 n_bl_27 vdd vss gt3_6t_sram122
rbl_27_28  n_bl_27  n_bl_28  Rbl
rblb_27_28 n_blb_27 n_blb_28 Rbl

* row = 28
x_mem_cell_28 wl_28 n_blb_28 n_bl_28 vdd vss gt3_6t_sram122
rbl_28_29  n_bl_28  n_bl_29  Rbl
rblb_28_29 n_blb_28 n_blb_29 Rbl

* row = 29
x_mem_cell_29 wl_29 n_blb_29 n_bl_29 vdd vss gt3_6t_sram122
rbl_29_30  n_bl_29  n_bl_30  Rbl
rblb_29_30 n_blb_29 n_blb_30 Rbl

* row = 30
x_mem_cell_30 wl_30 n_blb_30 n_bl_30 vdd vss gt3_6t_sram122
rbl_30_31  n_bl_30  n_bl_31  Rbl
rblb_30_31 n_blb_30 n_blb_31 Rbl

* row = 31
x_mem_cell_31 wl_31 n_blb_31 n_bl_31 vdd vss gt3_6t_sram122

rbl_31_r  bl_r  n_bl_31  Rbl/2
rblb_31_r blb_r n_blb_31 Rbl/2


.ends