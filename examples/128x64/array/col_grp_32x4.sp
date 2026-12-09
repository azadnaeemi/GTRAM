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

.subckt col_grp_32x4
+ bl_l_1 bl_l_2 bl_l_3 bl_l_4 bl_r_1 bl_r_2 bl_r_3 bl_r_4
+ blb_l_1 blb_l_2 blb_l_3 blb_l_4 blb_r_1 blb_r_2 blb_r_3 blb_r_4
+ wl_0_t wl_1_t wl_2_t wl_3_t wl_4_t wl_5_t wl_6_t wl_7_t wl_8_t wl_9_t wl_10_t wl_11_t wl_12_t wl_13_t wl_14_t wl_15_t
+ wl_16_t wl_17_t wl_18_t wl_19_t wl_20_t wl_21_t wl_22_t wl_23_t wl_24_t wl_25_t wl_26_t wl_27_t wl_28_t wl_29_t wl_30_t wl_31_t
+ wl_0_b wl_1_b wl_2_b wl_3_b wl_4_b wl_5_b wl_6_b wl_7_b wl_8_b wl_9_b wl_10_b wl_11_b wl_12_b wl_13_b wl_14_b wl_15_b
+ wl_16_b wl_17_b wl_18_b wl_19_b wl_20_b wl_21_b wl_22_b wl_23_b wl_24_b wl_25_b wl_26_b wl_27_b wl_28_b wl_29_b wl_30_b wl_31_b
+ blprechn wd wrena wrenan sae dout
+ yseln_1 yseln_2 yseln_3 yseln_4 ysel_1 ysel_2 ysel_3 ysel_4
+ vdd vss


x_prech_ymux_l_1 blb_mux_r_1 yseln_1 blprechn bl_mux_r_1 san sa ysel_1 vdd vss sram_prech_ymux_v2
x_prech_ymux_l_2 blb_mux_r_2 yseln_2 blprechn bl_mux_r_2 san sa ysel_2 vdd vss sram_prech_ymux_v2
x_prech_ymux_l_3 blb_mux_r_3 yseln_3 blprechn bl_mux_r_3 san sa ysel_3 vdd vss sram_prech_ymux_v2
x_prech_ymux_l_4 blb_mux_r_4 yseln_4 blprechn bl_mux_r_4 san sa ysel_4 vdd vss sram_prech_ymux_v2
x_prech_ymux_r_1 blb_mux_l_1 yseln_1 blprechn bl_mux_l_1 san sa ysel_1 vdd vss sram_prech_ymux_v2
x_prech_ymux_r_2 blb_mux_l_2 yseln_2 blprechn bl_mux_l_2 san sa ysel_2 vdd vss sram_prech_ymux_v2
x_prech_ymux_r_3 blb_mux_l_3 yseln_3 blprechn bl_mux_l_3 san sa ysel_3 vdd vss sram_prech_ymux_v2
x_prech_ymux_r_4 blb_mux_l_4 yseln_4 blprechn bl_mux_l_4 san sa ysel_4 vdd vss sram_prech_ymux_v2
x_senseamp san sa sae sae saon_1 sao_1 vss vdd sram_senseamp_v2
x_wr_drv wd wrena wrenan san sa vss vdd sram_write_driver_v2
x_read_latch sao_2 saon_2 dout vdd vss sram_srlatch_v2
rsao sao_1 sao_2 300
rsaon saon_1 saon_2 300


rwl_t_0 wl_0_t n_wl_1_0 'rwl/2'
rwl_t_1 wl_1_t n_wl_1_1 'rwl/2'
rwl_t_2 wl_2_t n_wl_1_2 'rwl/2'
rwl_t_3 wl_3_t n_wl_1_3 'rwl/2'
rwl_t_4 wl_4_t n_wl_1_4 'rwl/2'
rwl_t_5 wl_5_t n_wl_1_5 'rwl/2'
rwl_t_6 wl_6_t n_wl_1_6 'rwl/2'
rwl_t_7 wl_7_t n_wl_1_7 'rwl/2'
rwl_t_8 wl_8_t n_wl_1_8 'rwl/2'
rwl_t_9 wl_9_t n_wl_1_9 'rwl/2'
rwl_t_10 wl_10_t n_wl_1_10 'rwl/2'
rwl_t_11 wl_11_t n_wl_1_11 'rwl/2'
rwl_t_12 wl_12_t n_wl_1_12 'rwl/2'
rwl_t_13 wl_13_t n_wl_1_13 'rwl/2'
rwl_t_14 wl_14_t n_wl_1_14 'rwl/2'
rwl_t_15 wl_15_t n_wl_1_15 'rwl/2'
rwl_t_16 wl_16_t n_wl_1_16 'rwl/2'
rwl_t_17 wl_17_t n_wl_1_17 'rwl/2'
rwl_t_18 wl_18_t n_wl_1_18 'rwl/2'
rwl_t_19 wl_19_t n_wl_1_19 'rwl/2'
rwl_t_20 wl_20_t n_wl_1_20 'rwl/2'
rwl_t_21 wl_21_t n_wl_1_21 'rwl/2'
rwl_t_22 wl_22_t n_wl_1_22 'rwl/2'
rwl_t_23 wl_23_t n_wl_1_23 'rwl/2'
rwl_t_24 wl_24_t n_wl_1_24 'rwl/2'
rwl_t_25 wl_25_t n_wl_1_25 'rwl/2'
rwl_t_26 wl_26_t n_wl_1_26 'rwl/2'
rwl_t_27 wl_27_t n_wl_1_27 'rwl/2'
rwl_t_28 wl_28_t n_wl_1_28 'rwl/2'
rwl_t_29 wl_29_t n_wl_1_29 'rwl/2'
rwl_t_30 wl_30_t n_wl_1_30 'rwl/2'
rwl_t_31 wl_31_t n_wl_1_31 'rwl/2'




* Left column 1
x_col_l_1 bl_l_1 bl_mux_r_1 blb_l_1 blb_mux_r_1
+ n_wl_1_0 n_wl_1_1 n_wl_1_2 n_wl_1_3 n_wl_1_4 n_wl_1_5 n_wl_1_6 n_wl_1_7 n_wl_1_8 n_wl_1_9 n_wl_1_10 n_wl_1_11 n_wl_1_12 n_wl_1_13 n_wl_1_14 n_wl_1_15
+ vdd vss
+ col_full_16x1


rwl_1_0 n_wl_1_0 n_wl_2_0 rwl
rwl_1_1 n_wl_1_1 n_wl_2_1 rwl
rwl_1_2 n_wl_1_2 n_wl_2_2 rwl
rwl_1_3 n_wl_1_3 n_wl_2_3 rwl
rwl_1_4 n_wl_1_4 n_wl_2_4 rwl
rwl_1_5 n_wl_1_5 n_wl_2_5 rwl
rwl_1_6 n_wl_1_6 n_wl_2_6 rwl
rwl_1_7 n_wl_1_7 n_wl_2_7 rwl
rwl_1_8 n_wl_1_8 n_wl_2_8 rwl
rwl_1_9 n_wl_1_9 n_wl_2_9 rwl
rwl_1_10 n_wl_1_10 n_wl_2_10 rwl
rwl_1_11 n_wl_1_11 n_wl_2_11 rwl
rwl_1_12 n_wl_1_12 n_wl_2_12 rwl
rwl_1_13 n_wl_1_13 n_wl_2_13 rwl
rwl_1_14 n_wl_1_14 n_wl_2_14 rwl
rwl_1_15 n_wl_1_15 n_wl_2_15 rwl





* Left column 2
x_col_l_2 bl_l_2 bl_mux_r_2 blb_l_2 blb_mux_r_2
+ n_wl_2_0 n_wl_2_1 n_wl_2_2 n_wl_2_3 n_wl_2_4 n_wl_2_5 n_wl_2_6 n_wl_2_7 n_wl_2_8 n_wl_2_9 n_wl_2_10 n_wl_2_11 n_wl_2_12 n_wl_2_13 n_wl_2_14 n_wl_2_15
+ vdd vss
+ col_full_16x1


rwl_2_0 n_wl_2_0 n_wl_3_0 rwl
rwl_2_1 n_wl_2_1 n_wl_3_1 rwl
rwl_2_2 n_wl_2_2 n_wl_3_2 rwl
rwl_2_3 n_wl_2_3 n_wl_3_3 rwl
rwl_2_4 n_wl_2_4 n_wl_3_4 rwl
rwl_2_5 n_wl_2_5 n_wl_3_5 rwl
rwl_2_6 n_wl_2_6 n_wl_3_6 rwl
rwl_2_7 n_wl_2_7 n_wl_3_7 rwl
rwl_2_8 n_wl_2_8 n_wl_3_8 rwl
rwl_2_9 n_wl_2_9 n_wl_3_9 rwl
rwl_2_10 n_wl_2_10 n_wl_3_10 rwl
rwl_2_11 n_wl_2_11 n_wl_3_11 rwl
rwl_2_12 n_wl_2_12 n_wl_3_12 rwl
rwl_2_13 n_wl_2_13 n_wl_3_13 rwl
rwl_2_14 n_wl_2_14 n_wl_3_14 rwl
rwl_2_15 n_wl_2_15 n_wl_3_15 rwl





* Left column 3
x_col_l_3 bl_l_3 bl_mux_r_3 blb_l_3 blb_mux_r_3
+ n_wl_3_0 n_wl_3_1 n_wl_3_2 n_wl_3_3 n_wl_3_4 n_wl_3_5 n_wl_3_6 n_wl_3_7 n_wl_3_8 n_wl_3_9 n_wl_3_10 n_wl_3_11 n_wl_3_12 n_wl_3_13 n_wl_3_14 n_wl_3_15
+ vdd vss
+ col_full_16x1


rwl_3_0 n_wl_3_0 n_wl_4_0 rwl
rwl_3_1 n_wl_3_1 n_wl_4_1 rwl
rwl_3_2 n_wl_3_2 n_wl_4_2 rwl
rwl_3_3 n_wl_3_3 n_wl_4_3 rwl
rwl_3_4 n_wl_3_4 n_wl_4_4 rwl
rwl_3_5 n_wl_3_5 n_wl_4_5 rwl
rwl_3_6 n_wl_3_6 n_wl_4_6 rwl
rwl_3_7 n_wl_3_7 n_wl_4_7 rwl
rwl_3_8 n_wl_3_8 n_wl_4_8 rwl
rwl_3_9 n_wl_3_9 n_wl_4_9 rwl
rwl_3_10 n_wl_3_10 n_wl_4_10 rwl
rwl_3_11 n_wl_3_11 n_wl_4_11 rwl
rwl_3_12 n_wl_3_12 n_wl_4_12 rwl
rwl_3_13 n_wl_3_13 n_wl_4_13 rwl
rwl_3_14 n_wl_3_14 n_wl_4_14 rwl
rwl_3_15 n_wl_3_15 n_wl_4_15 rwl





* Left column 4
x_col_l_4 bl_l_4 bl_mux_r_4 blb_l_4 blb_mux_r_4
+ n_wl_4_0 n_wl_4_1 n_wl_4_2 n_wl_4_3 n_wl_4_4 n_wl_4_5 n_wl_4_6 n_wl_4_7 n_wl_4_8 n_wl_4_9 n_wl_4_10 n_wl_4_11 n_wl_4_12 n_wl_4_13 n_wl_4_14 n_wl_4_15
+ vdd vss
+ col_full_16x1







* Right column 1
x_col_r_1 bl_mux_l_1 bl_r_1 blb_mux_l_1 blb_r_1
+ n_wl_1_16 n_wl_1_17 n_wl_1_18 n_wl_1_19 n_wl_1_20 n_wl_1_21 n_wl_1_22 n_wl_1_23 n_wl_1_24 n_wl_1_25 n_wl_1_26 n_wl_1_27 n_wl_1_28 n_wl_1_29 n_wl_1_30 n_wl_1_31
+ vdd vss
+ col_full_16x1


rwl_1_16 n_wl_1_16 n_wl_2_16 rwl
rwl_1_17 n_wl_1_17 n_wl_2_17 rwl
rwl_1_18 n_wl_1_18 n_wl_2_18 rwl
rwl_1_19 n_wl_1_19 n_wl_2_19 rwl
rwl_1_20 n_wl_1_20 n_wl_2_20 rwl
rwl_1_21 n_wl_1_21 n_wl_2_21 rwl
rwl_1_22 n_wl_1_22 n_wl_2_22 rwl
rwl_1_23 n_wl_1_23 n_wl_2_23 rwl
rwl_1_24 n_wl_1_24 n_wl_2_24 rwl
rwl_1_25 n_wl_1_25 n_wl_2_25 rwl
rwl_1_26 n_wl_1_26 n_wl_2_26 rwl
rwl_1_27 n_wl_1_27 n_wl_2_27 rwl
rwl_1_28 n_wl_1_28 n_wl_2_28 rwl
rwl_1_29 n_wl_1_29 n_wl_2_29 rwl
rwl_1_30 n_wl_1_30 n_wl_2_30 rwl
rwl_1_31 n_wl_1_31 n_wl_2_31 rwl





* Right column 2
x_col_r_2 bl_mux_l_2 bl_r_2 blb_mux_l_2 blb_r_2
+ n_wl_2_16 n_wl_2_17 n_wl_2_18 n_wl_2_19 n_wl_2_20 n_wl_2_21 n_wl_2_22 n_wl_2_23 n_wl_2_24 n_wl_2_25 n_wl_2_26 n_wl_2_27 n_wl_2_28 n_wl_2_29 n_wl_2_30 n_wl_2_31
+ vdd vss
+ col_full_16x1


rwl_2_16 n_wl_2_16 n_wl_3_16 rwl
rwl_2_17 n_wl_2_17 n_wl_3_17 rwl
rwl_2_18 n_wl_2_18 n_wl_3_18 rwl
rwl_2_19 n_wl_2_19 n_wl_3_19 rwl
rwl_2_20 n_wl_2_20 n_wl_3_20 rwl
rwl_2_21 n_wl_2_21 n_wl_3_21 rwl
rwl_2_22 n_wl_2_22 n_wl_3_22 rwl
rwl_2_23 n_wl_2_23 n_wl_3_23 rwl
rwl_2_24 n_wl_2_24 n_wl_3_24 rwl
rwl_2_25 n_wl_2_25 n_wl_3_25 rwl
rwl_2_26 n_wl_2_26 n_wl_3_26 rwl
rwl_2_27 n_wl_2_27 n_wl_3_27 rwl
rwl_2_28 n_wl_2_28 n_wl_3_28 rwl
rwl_2_29 n_wl_2_29 n_wl_3_29 rwl
rwl_2_30 n_wl_2_30 n_wl_3_30 rwl
rwl_2_31 n_wl_2_31 n_wl_3_31 rwl





* Right column 3
x_col_r_3 bl_mux_l_3 bl_r_3 blb_mux_l_3 blb_r_3
+ n_wl_3_16 n_wl_3_17 n_wl_3_18 n_wl_3_19 n_wl_3_20 n_wl_3_21 n_wl_3_22 n_wl_3_23 n_wl_3_24 n_wl_3_25 n_wl_3_26 n_wl_3_27 n_wl_3_28 n_wl_3_29 n_wl_3_30 n_wl_3_31
+ vdd vss
+ col_full_16x1


rwl_3_16 n_wl_3_16 n_wl_4_16 rwl
rwl_3_17 n_wl_3_17 n_wl_4_17 rwl
rwl_3_18 n_wl_3_18 n_wl_4_18 rwl
rwl_3_19 n_wl_3_19 n_wl_4_19 rwl
rwl_3_20 n_wl_3_20 n_wl_4_20 rwl
rwl_3_21 n_wl_3_21 n_wl_4_21 rwl
rwl_3_22 n_wl_3_22 n_wl_4_22 rwl
rwl_3_23 n_wl_3_23 n_wl_4_23 rwl
rwl_3_24 n_wl_3_24 n_wl_4_24 rwl
rwl_3_25 n_wl_3_25 n_wl_4_25 rwl
rwl_3_26 n_wl_3_26 n_wl_4_26 rwl
rwl_3_27 n_wl_3_27 n_wl_4_27 rwl
rwl_3_28 n_wl_3_28 n_wl_4_28 rwl
rwl_3_29 n_wl_3_29 n_wl_4_29 rwl
rwl_3_30 n_wl_3_30 n_wl_4_30 rwl
rwl_3_31 n_wl_3_31 n_wl_4_31 rwl





* Right column 4
x_col_r_4 bl_mux_l_4 bl_r_4 blb_mux_l_4 blb_r_4
+ n_wl_4_16 n_wl_4_17 n_wl_4_18 n_wl_4_19 n_wl_4_20 n_wl_4_21 n_wl_4_22 n_wl_4_23 n_wl_4_24 n_wl_4_25 n_wl_4_26 n_wl_4_27 n_wl_4_28 n_wl_4_29 n_wl_4_30 n_wl_4_31
+ vdd vss
+ col_full_16x1







rwl_b_0 wl_0_b n_wl_4_0 'rwl/2'
rwl_b_1 wl_1_b n_wl_4_1 'rwl/2'
rwl_b_2 wl_2_b n_wl_4_2 'rwl/2'
rwl_b_3 wl_3_b n_wl_4_3 'rwl/2'
rwl_b_4 wl_4_b n_wl_4_4 'rwl/2'
rwl_b_5 wl_5_b n_wl_4_5 'rwl/2'
rwl_b_6 wl_6_b n_wl_4_6 'rwl/2'
rwl_b_7 wl_7_b n_wl_4_7 'rwl/2'
rwl_b_8 wl_8_b n_wl_4_8 'rwl/2'
rwl_b_9 wl_9_b n_wl_4_9 'rwl/2'
rwl_b_10 wl_10_b n_wl_4_10 'rwl/2'
rwl_b_11 wl_11_b n_wl_4_11 'rwl/2'
rwl_b_12 wl_12_b n_wl_4_12 'rwl/2'
rwl_b_13 wl_13_b n_wl_4_13 'rwl/2'
rwl_b_14 wl_14_b n_wl_4_14 'rwl/2'
rwl_b_15 wl_15_b n_wl_4_15 'rwl/2'
rwl_b_16 wl_16_b n_wl_4_16 'rwl/2'
rwl_b_17 wl_17_b n_wl_4_17 'rwl/2'
rwl_b_18 wl_18_b n_wl_4_18 'rwl/2'
rwl_b_19 wl_19_b n_wl_4_19 'rwl/2'
rwl_b_20 wl_20_b n_wl_4_20 'rwl/2'
rwl_b_21 wl_21_b n_wl_4_21 'rwl/2'
rwl_b_22 wl_22_b n_wl_4_22 'rwl/2'
rwl_b_23 wl_23_b n_wl_4_23 'rwl/2'
rwl_b_24 wl_24_b n_wl_4_24 'rwl/2'
rwl_b_25 wl_25_b n_wl_4_25 'rwl/2'
rwl_b_26 wl_26_b n_wl_4_26 'rwl/2'
rwl_b_27 wl_27_b n_wl_4_27 'rwl/2'
rwl_b_28 wl_28_b n_wl_4_28 'rwl/2'
rwl_b_29 wl_29_b n_wl_4_29 'rwl/2'
rwl_b_30 wl_30_b n_wl_4_30 'rwl/2'
rwl_b_31 wl_31_b n_wl_4_31 'rwl/2'



.ends