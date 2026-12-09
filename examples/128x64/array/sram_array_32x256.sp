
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
* GTRAM full-array characterization deck, 32 rows x 256 columns
* 32 rows x 256 columns = 128 words x 64 bits (4:1 column mux)
.OPTION POST=0 measform=3 ACCURATE=1
.OPTION NOMOD
.SAVE LEVEL=NONE

.INCLUDE "../models/gt3_rvt_gaafet.mod"
.INCLUDE "../models/gt3_lvt_gaafet.mod"
.INCLUDE "../models/gt3_hvt_gaafet.mod"

.INCLUDE "../subckt/gt3_6t_sram122.sp"
.INCLUDE "../subckt/sram_prech_ymux_v2.sp"
.INCLUDE "../subckt/sram_senseamp_v2.sp"
.INCLUDE "../subckt/sram_srlatch_v2.sp"
.INCLUDE "../subckt/sram_write_driver_v2.sp"
.INCLUDE "../subckt/sram_wl_driver_x4.sp"
.INCLUDE "col_full_16x1.sp"
.INCLUDE "col_grp_32x4.sp"


.param rwl='196*0.288'
.param rbl='296*0.084'
.param RM5=166
.param vdd=0.7
.param twl=0.0n tsw=0.8n tp=3.5n

x_wl_drv_0 wl_0 wl_0_con1 wl_0_con2 vdd vss sram_wl_driver_x4
x_wl_drv_1 wl_1 wl_1_con1 wl_1_con2 vdd vss sram_wl_driver_x4
x_wl_drv_2 wl_2 wl_2_con1 wl_2_con2 vdd vss sram_wl_driver_x4
x_wl_drv_3 wl_3 wl_3_con1 wl_3_con2 vdd vss sram_wl_driver_x4
x_wl_drv_4 wl_4 wl_4_con1 wl_4_con2 vdd vss sram_wl_driver_x4
x_wl_drv_5 wl_5 wl_5_con1 wl_5_con2 vdd vss sram_wl_driver_x4
x_wl_drv_6 wl_6 wl_6_con1 wl_6_con2 vdd vss sram_wl_driver_x4
x_wl_drv_7 wl_7 wl_7_con1 wl_7_con2 vdd vss sram_wl_driver_x4
x_wl_drv_8 wl_8 wl_8_con1 wl_8_con2 vdd vss sram_wl_driver_x4
x_wl_drv_9 wl_9 wl_9_con1 wl_9_con2 vdd vss sram_wl_driver_x4
x_wl_drv_10 wl_10 wl_10_con1 wl_10_con2 vdd vss sram_wl_driver_x4
x_wl_drv_11 wl_11 wl_11_con1 wl_11_con2 vdd vss sram_wl_driver_x4
x_wl_drv_12 wl_12 wl_12_con1 wl_12_con2 vdd vss sram_wl_driver_x4
x_wl_drv_13 wl_13 wl_13_con1 wl_13_con2 vdd vss sram_wl_driver_x4
x_wl_drv_14 wl_14 wl_14_con1 wl_14_con2 vdd vss sram_wl_driver_x4
x_wl_drv_15 wl_15 wl_15_con1 wl_15_con2 vdd vss sram_wl_driver_x4
x_wl_drv_16 wl_16 wl_16_con1 wl_16_con2 vdd vss sram_wl_driver_x4
x_wl_drv_17 wl_17 wl_17_con1 wl_17_con2 vdd vss sram_wl_driver_x4
x_wl_drv_18 wl_18 wl_18_con1 wl_18_con2 vdd vss sram_wl_driver_x4
x_wl_drv_19 wl_19 wl_19_con1 wl_19_con2 vdd vss sram_wl_driver_x4
x_wl_drv_20 wl_20 wl_20_con1 wl_20_con2 vdd vss sram_wl_driver_x4
x_wl_drv_21 wl_21 wl_21_con1 wl_21_con2 vdd vss sram_wl_driver_x4
x_wl_drv_22 wl_22 wl_22_con1 wl_22_con2 vdd vss sram_wl_driver_x4
x_wl_drv_23 wl_23 wl_23_con1 wl_23_con2 vdd vss sram_wl_driver_x4
x_wl_drv_24 wl_24 wl_24_con1 wl_24_con2 vdd vss sram_wl_driver_x4
x_wl_drv_25 wl_25 wl_25_con1 wl_25_con2 vdd vss sram_wl_driver_x4
x_wl_drv_26 wl_26 wl_26_con1 wl_26_con2 vdd vss sram_wl_driver_x4
x_wl_drv_27 wl_27 wl_27_con1 wl_27_con2 vdd vss sram_wl_driver_x4
x_wl_drv_28 wl_28 wl_28_con1 wl_28_con2 vdd vss sram_wl_driver_x4
x_wl_drv_29 wl_29 wl_29_con1 wl_29_con2 vdd vss sram_wl_driver_x4
x_wl_drv_30 wl_30 wl_30_con1 wl_30_con2 vdd vss sram_wl_driver_x4
x_wl_drv_31 wl_31 wl_31_con1 wl_31_con2 vdd vss sram_wl_driver_x4




x_col_grp_0
+ bl_l_0_1 bl_l_0_2 bl_l_0_3 bl_l_0_4
+ bl_r_0_1 bl_r_0_2 bl_r_0_3 bl_r_0_4
+ blb_l_0_1 blb_l_0_2 blb_l_0_3 blb_l_0_4
+ blb_r_0_1 blb_r_0_2 blb_r_0_3 blb_r_0_4
+ wl_0_t wl_1_t wl_2_t wl_3_t wl_4_t wl_5_t wl_6_t wl_7_t wl_8_t wl_9_t wl_10_t wl_11_t wl_12_t wl_13_t wl_14_t wl_15_t
+ wl_16_t wl_17_t wl_18_t wl_19_t wl_20_t wl_21_t wl_22_t wl_23_t wl_24_t wl_25_t wl_26_t wl_27_t wl_28_t wl_29_t wl_30_t wl_31_t
+ n_wl_0_1_t n_wl_1_1_t n_wl_2_1_t n_wl_3_1_t n_wl_4_1_t n_wl_5_1_t n_wl_6_1_t n_wl_7_1_t n_wl_8_1_t n_wl_9_1_t n_wl_10_1_t n_wl_11_1_t n_wl_12_1_t n_wl_13_1_t n_wl_14_1_t n_wl_15_1_t
+ n_wl_16_1_t n_wl_17_1_t n_wl_18_1_t n_wl_19_1_t n_wl_20_1_t n_wl_21_1_t n_wl_22_1_t n_wl_23_1_t n_wl_24_1_t n_wl_25_1_t n_wl_26_1_t n_wl_27_1_t n_wl_28_1_t n_wl_29_1_t n_wl_30_1_t n_wl_31_1_t
+ blprechn_0 wd_0 wrena_0 wrenan_0 sae_0 dout_0
+ yseln_1_0 yseln_2_0 yseln_3_0 yseln_4_0 ysel_1_0 ysel_2_0 ysel_3_0 ysel_4_0
+ vdd vss
+ col_grp_32x4

rwd_0 wd_0 wdata_0 500
rwrena_0 wrena wrena_0 '(0+1)*4*0.288*RM5+100'
rwrenan_0 wrenan wrenan_0 '(0+1)*4*0.288*RM5+100'
rsae_0 sae sae_0 '(0+0.5)*4*0.288*RM5+100'
rblprechn_0 blprechn blprechn_0 '(0+0.5)*4*0.288*RM5+100'
rysel_1_0 ysel_1 ysel_1_0 '(0+0.5)*4*0.288*RM5+100'
rysel_2_0 ysel_2 ysel_2_0 '(0+0.5)*4*0.288*RM5+100'
rysel_3_0 ysel_3 ysel_3_0 '(0+0.5)*4*0.288*RM5+100'
rysel_4_0 ysel_4 ysel_4_0 '(0+0.5)*4*0.288*RM5+100'
ryseln_1_0 yseln_1 yseln_1_0 '(0+0.5)*4*0.288*RM5+100'
ryseln_2_0 yseln_2 yseln_2_0 '(0+0.5)*4*0.288*RM5+100'
ryseln_3_0 yseln_3 yseln_3_0 '(0+0.5)*4*0.288*RM5+100'
ryseln_4_0 yseln_4 yseln_4_0 '(0+0.5)*4*0.288*RM5+100'
cdout_0 dout_0 0 '10f'


x_col_grp_1
+ bl_l_1_1 bl_l_1_2 bl_l_1_3 bl_l_1_4
+ bl_r_1_1 bl_r_1_2 bl_r_1_3 bl_r_1_4
+ blb_l_1_1 blb_l_1_2 blb_l_1_3 blb_l_1_4
+ blb_r_1_1 blb_r_1_2 blb_r_1_3 blb_r_1_4
+ n_wl_0_1_t n_wl_1_1_t n_wl_2_1_t n_wl_3_1_t n_wl_4_1_t n_wl_5_1_t n_wl_6_1_t n_wl_7_1_t n_wl_8_1_t n_wl_9_1_t n_wl_10_1_t n_wl_11_1_t n_wl_12_1_t n_wl_13_1_t n_wl_14_1_t n_wl_15_1_t
+ n_wl_16_1_t n_wl_17_1_t n_wl_18_1_t n_wl_19_1_t n_wl_20_1_t n_wl_21_1_t n_wl_22_1_t n_wl_23_1_t n_wl_24_1_t n_wl_25_1_t n_wl_26_1_t n_wl_27_1_t n_wl_28_1_t n_wl_29_1_t n_wl_30_1_t n_wl_31_1_t
+ n_wl_0_2_t n_wl_1_2_t n_wl_2_2_t n_wl_3_2_t n_wl_4_2_t n_wl_5_2_t n_wl_6_2_t n_wl_7_2_t n_wl_8_2_t n_wl_9_2_t n_wl_10_2_t n_wl_11_2_t n_wl_12_2_t n_wl_13_2_t n_wl_14_2_t n_wl_15_2_t
+ n_wl_16_2_t n_wl_17_2_t n_wl_18_2_t n_wl_19_2_t n_wl_20_2_t n_wl_21_2_t n_wl_22_2_t n_wl_23_2_t n_wl_24_2_t n_wl_25_2_t n_wl_26_2_t n_wl_27_2_t n_wl_28_2_t n_wl_29_2_t n_wl_30_2_t n_wl_31_2_t
+ blprechn_1 wd_1 wrena_1 wrenan_1 sae_1 dout_1
+ yseln_1_1 yseln_2_1 yseln_3_1 yseln_4_1 ysel_1_1 ysel_2_1 ysel_3_1 ysel_4_1
+ vdd vss
+ col_grp_32x4

rwd_1 wd_1 wdata_1 500
rwrena_1 wrena wrena_1 '(1+1)*4*0.288*RM5+100'
rwrenan_1 wrenan wrenan_1 '(1+1)*4*0.288*RM5+100'
rsae_1 sae sae_1 '(1+0.5)*4*0.288*RM5+100'
rblprechn_1 blprechn blprechn_1 '(1+0.5)*4*0.288*RM5+100'
rysel_1_1 ysel_1 ysel_1_1 '(1+0.5)*4*0.288*RM5+100'
rysel_2_1 ysel_2 ysel_2_1 '(1+0.5)*4*0.288*RM5+100'
rysel_3_1 ysel_3 ysel_3_1 '(1+0.5)*4*0.288*RM5+100'
rysel_4_1 ysel_4 ysel_4_1 '(1+0.5)*4*0.288*RM5+100'
ryseln_1_1 yseln_1 yseln_1_1 '(1+0.5)*4*0.288*RM5+100'
ryseln_2_1 yseln_2 yseln_2_1 '(1+0.5)*4*0.288*RM5+100'
ryseln_3_1 yseln_3 yseln_3_1 '(1+0.5)*4*0.288*RM5+100'
ryseln_4_1 yseln_4 yseln_4_1 '(1+0.5)*4*0.288*RM5+100'
cdout_1 dout_1 0 '10f'


x_col_grp_2
+ bl_l_2_1 bl_l_2_2 bl_l_2_3 bl_l_2_4
+ bl_r_2_1 bl_r_2_2 bl_r_2_3 bl_r_2_4
+ blb_l_2_1 blb_l_2_2 blb_l_2_3 blb_l_2_4
+ blb_r_2_1 blb_r_2_2 blb_r_2_3 blb_r_2_4
+ n_wl_0_2_t n_wl_1_2_t n_wl_2_2_t n_wl_3_2_t n_wl_4_2_t n_wl_5_2_t n_wl_6_2_t n_wl_7_2_t n_wl_8_2_t n_wl_9_2_t n_wl_10_2_t n_wl_11_2_t n_wl_12_2_t n_wl_13_2_t n_wl_14_2_t n_wl_15_2_t
+ n_wl_16_2_t n_wl_17_2_t n_wl_18_2_t n_wl_19_2_t n_wl_20_2_t n_wl_21_2_t n_wl_22_2_t n_wl_23_2_t n_wl_24_2_t n_wl_25_2_t n_wl_26_2_t n_wl_27_2_t n_wl_28_2_t n_wl_29_2_t n_wl_30_2_t n_wl_31_2_t
+ n_wl_0_3_t n_wl_1_3_t n_wl_2_3_t n_wl_3_3_t n_wl_4_3_t n_wl_5_3_t n_wl_6_3_t n_wl_7_3_t n_wl_8_3_t n_wl_9_3_t n_wl_10_3_t n_wl_11_3_t n_wl_12_3_t n_wl_13_3_t n_wl_14_3_t n_wl_15_3_t
+ n_wl_16_3_t n_wl_17_3_t n_wl_18_3_t n_wl_19_3_t n_wl_20_3_t n_wl_21_3_t n_wl_22_3_t n_wl_23_3_t n_wl_24_3_t n_wl_25_3_t n_wl_26_3_t n_wl_27_3_t n_wl_28_3_t n_wl_29_3_t n_wl_30_3_t n_wl_31_3_t
+ blprechn_2 wd_2 wrena_2 wrenan_2 sae_2 dout_2
+ yseln_1_2 yseln_2_2 yseln_3_2 yseln_4_2 ysel_1_2 ysel_2_2 ysel_3_2 ysel_4_2
+ vdd vss
+ col_grp_32x4

rwd_2 wd_2 wdata_2 500
rwrena_2 wrena wrena_2 '(2+1)*4*0.288*RM5+100'
rwrenan_2 wrenan wrenan_2 '(2+1)*4*0.288*RM5+100'
rsae_2 sae sae_2 '(2+0.5)*4*0.288*RM5+100'
rblprechn_2 blprechn blprechn_2 '(2+0.5)*4*0.288*RM5+100'
rysel_1_2 ysel_1 ysel_1_2 '(2+0.5)*4*0.288*RM5+100'
rysel_2_2 ysel_2 ysel_2_2 '(2+0.5)*4*0.288*RM5+100'
rysel_3_2 ysel_3 ysel_3_2 '(2+0.5)*4*0.288*RM5+100'
rysel_4_2 ysel_4 ysel_4_2 '(2+0.5)*4*0.288*RM5+100'
ryseln_1_2 yseln_1 yseln_1_2 '(2+0.5)*4*0.288*RM5+100'
ryseln_2_2 yseln_2 yseln_2_2 '(2+0.5)*4*0.288*RM5+100'
ryseln_3_2 yseln_3 yseln_3_2 '(2+0.5)*4*0.288*RM5+100'
ryseln_4_2 yseln_4 yseln_4_2 '(2+0.5)*4*0.288*RM5+100'
cdout_2 dout_2 0 '10f'


x_col_grp_3
+ bl_l_3_1 bl_l_3_2 bl_l_3_3 bl_l_3_4
+ bl_r_3_1 bl_r_3_2 bl_r_3_3 bl_r_3_4
+ blb_l_3_1 blb_l_3_2 blb_l_3_3 blb_l_3_4
+ blb_r_3_1 blb_r_3_2 blb_r_3_3 blb_r_3_4
+ n_wl_0_3_t n_wl_1_3_t n_wl_2_3_t n_wl_3_3_t n_wl_4_3_t n_wl_5_3_t n_wl_6_3_t n_wl_7_3_t n_wl_8_3_t n_wl_9_3_t n_wl_10_3_t n_wl_11_3_t n_wl_12_3_t n_wl_13_3_t n_wl_14_3_t n_wl_15_3_t
+ n_wl_16_3_t n_wl_17_3_t n_wl_18_3_t n_wl_19_3_t n_wl_20_3_t n_wl_21_3_t n_wl_22_3_t n_wl_23_3_t n_wl_24_3_t n_wl_25_3_t n_wl_26_3_t n_wl_27_3_t n_wl_28_3_t n_wl_29_3_t n_wl_30_3_t n_wl_31_3_t
+ n_wl_0_4_t n_wl_1_4_t n_wl_2_4_t n_wl_3_4_t n_wl_4_4_t n_wl_5_4_t n_wl_6_4_t n_wl_7_4_t n_wl_8_4_t n_wl_9_4_t n_wl_10_4_t n_wl_11_4_t n_wl_12_4_t n_wl_13_4_t n_wl_14_4_t n_wl_15_4_t
+ n_wl_16_4_t n_wl_17_4_t n_wl_18_4_t n_wl_19_4_t n_wl_20_4_t n_wl_21_4_t n_wl_22_4_t n_wl_23_4_t n_wl_24_4_t n_wl_25_4_t n_wl_26_4_t n_wl_27_4_t n_wl_28_4_t n_wl_29_4_t n_wl_30_4_t n_wl_31_4_t
+ blprechn_3 wd_3 wrena_3 wrenan_3 sae_3 dout_3
+ yseln_1_3 yseln_2_3 yseln_3_3 yseln_4_3 ysel_1_3 ysel_2_3 ysel_3_3 ysel_4_3
+ vdd vss
+ col_grp_32x4

rwd_3 wd_3 wdata_3 500
rwrena_3 wrena wrena_3 '(3+1)*4*0.288*RM5+100'
rwrenan_3 wrenan wrenan_3 '(3+1)*4*0.288*RM5+100'
rsae_3 sae sae_3 '(3+0.5)*4*0.288*RM5+100'
rblprechn_3 blprechn blprechn_3 '(3+0.5)*4*0.288*RM5+100'
rysel_1_3 ysel_1 ysel_1_3 '(3+0.5)*4*0.288*RM5+100'
rysel_2_3 ysel_2 ysel_2_3 '(3+0.5)*4*0.288*RM5+100'
rysel_3_3 ysel_3 ysel_3_3 '(3+0.5)*4*0.288*RM5+100'
rysel_4_3 ysel_4 ysel_4_3 '(3+0.5)*4*0.288*RM5+100'
ryseln_1_3 yseln_1 yseln_1_3 '(3+0.5)*4*0.288*RM5+100'
ryseln_2_3 yseln_2 yseln_2_3 '(3+0.5)*4*0.288*RM5+100'
ryseln_3_3 yseln_3 yseln_3_3 '(3+0.5)*4*0.288*RM5+100'
ryseln_4_3 yseln_4 yseln_4_3 '(3+0.5)*4*0.288*RM5+100'
cdout_3 dout_3 0 '10f'


x_col_grp_4
+ bl_l_4_1 bl_l_4_2 bl_l_4_3 bl_l_4_4
+ bl_r_4_1 bl_r_4_2 bl_r_4_3 bl_r_4_4
+ blb_l_4_1 blb_l_4_2 blb_l_4_3 blb_l_4_4
+ blb_r_4_1 blb_r_4_2 blb_r_4_3 blb_r_4_4
+ n_wl_0_4_t n_wl_1_4_t n_wl_2_4_t n_wl_3_4_t n_wl_4_4_t n_wl_5_4_t n_wl_6_4_t n_wl_7_4_t n_wl_8_4_t n_wl_9_4_t n_wl_10_4_t n_wl_11_4_t n_wl_12_4_t n_wl_13_4_t n_wl_14_4_t n_wl_15_4_t
+ n_wl_16_4_t n_wl_17_4_t n_wl_18_4_t n_wl_19_4_t n_wl_20_4_t n_wl_21_4_t n_wl_22_4_t n_wl_23_4_t n_wl_24_4_t n_wl_25_4_t n_wl_26_4_t n_wl_27_4_t n_wl_28_4_t n_wl_29_4_t n_wl_30_4_t n_wl_31_4_t
+ n_wl_0_5_t n_wl_1_5_t n_wl_2_5_t n_wl_3_5_t n_wl_4_5_t n_wl_5_5_t n_wl_6_5_t n_wl_7_5_t n_wl_8_5_t n_wl_9_5_t n_wl_10_5_t n_wl_11_5_t n_wl_12_5_t n_wl_13_5_t n_wl_14_5_t n_wl_15_5_t
+ n_wl_16_5_t n_wl_17_5_t n_wl_18_5_t n_wl_19_5_t n_wl_20_5_t n_wl_21_5_t n_wl_22_5_t n_wl_23_5_t n_wl_24_5_t n_wl_25_5_t n_wl_26_5_t n_wl_27_5_t n_wl_28_5_t n_wl_29_5_t n_wl_30_5_t n_wl_31_5_t
+ blprechn_4 wd_4 wrena_4 wrenan_4 sae_4 dout_4
+ yseln_1_4 yseln_2_4 yseln_3_4 yseln_4_4 ysel_1_4 ysel_2_4 ysel_3_4 ysel_4_4
+ vdd vss
+ col_grp_32x4

rwd_4 wd_4 wdata_4 500
rwrena_4 wrena wrena_4 '(4+1)*4*0.288*RM5+100'
rwrenan_4 wrenan wrenan_4 '(4+1)*4*0.288*RM5+100'
rsae_4 sae sae_4 '(4+0.5)*4*0.288*RM5+100'
rblprechn_4 blprechn blprechn_4 '(4+0.5)*4*0.288*RM5+100'
rysel_1_4 ysel_1 ysel_1_4 '(4+0.5)*4*0.288*RM5+100'
rysel_2_4 ysel_2 ysel_2_4 '(4+0.5)*4*0.288*RM5+100'
rysel_3_4 ysel_3 ysel_3_4 '(4+0.5)*4*0.288*RM5+100'
rysel_4_4 ysel_4 ysel_4_4 '(4+0.5)*4*0.288*RM5+100'
ryseln_1_4 yseln_1 yseln_1_4 '(4+0.5)*4*0.288*RM5+100'
ryseln_2_4 yseln_2 yseln_2_4 '(4+0.5)*4*0.288*RM5+100'
ryseln_3_4 yseln_3 yseln_3_4 '(4+0.5)*4*0.288*RM5+100'
ryseln_4_4 yseln_4 yseln_4_4 '(4+0.5)*4*0.288*RM5+100'
cdout_4 dout_4 0 '10f'


x_col_grp_5
+ bl_l_5_1 bl_l_5_2 bl_l_5_3 bl_l_5_4
+ bl_r_5_1 bl_r_5_2 bl_r_5_3 bl_r_5_4
+ blb_l_5_1 blb_l_5_2 blb_l_5_3 blb_l_5_4
+ blb_r_5_1 blb_r_5_2 blb_r_5_3 blb_r_5_4
+ n_wl_0_5_t n_wl_1_5_t n_wl_2_5_t n_wl_3_5_t n_wl_4_5_t n_wl_5_5_t n_wl_6_5_t n_wl_7_5_t n_wl_8_5_t n_wl_9_5_t n_wl_10_5_t n_wl_11_5_t n_wl_12_5_t n_wl_13_5_t n_wl_14_5_t n_wl_15_5_t
+ n_wl_16_5_t n_wl_17_5_t n_wl_18_5_t n_wl_19_5_t n_wl_20_5_t n_wl_21_5_t n_wl_22_5_t n_wl_23_5_t n_wl_24_5_t n_wl_25_5_t n_wl_26_5_t n_wl_27_5_t n_wl_28_5_t n_wl_29_5_t n_wl_30_5_t n_wl_31_5_t
+ n_wl_0_6_t n_wl_1_6_t n_wl_2_6_t n_wl_3_6_t n_wl_4_6_t n_wl_5_6_t n_wl_6_6_t n_wl_7_6_t n_wl_8_6_t n_wl_9_6_t n_wl_10_6_t n_wl_11_6_t n_wl_12_6_t n_wl_13_6_t n_wl_14_6_t n_wl_15_6_t
+ n_wl_16_6_t n_wl_17_6_t n_wl_18_6_t n_wl_19_6_t n_wl_20_6_t n_wl_21_6_t n_wl_22_6_t n_wl_23_6_t n_wl_24_6_t n_wl_25_6_t n_wl_26_6_t n_wl_27_6_t n_wl_28_6_t n_wl_29_6_t n_wl_30_6_t n_wl_31_6_t
+ blprechn_5 wd_5 wrena_5 wrenan_5 sae_5 dout_5
+ yseln_1_5 yseln_2_5 yseln_3_5 yseln_4_5 ysel_1_5 ysel_2_5 ysel_3_5 ysel_4_5
+ vdd vss
+ col_grp_32x4

rwd_5 wd_5 wdata_5 500
rwrena_5 wrena wrena_5 '(5+1)*4*0.288*RM5+100'
rwrenan_5 wrenan wrenan_5 '(5+1)*4*0.288*RM5+100'
rsae_5 sae sae_5 '(5+0.5)*4*0.288*RM5+100'
rblprechn_5 blprechn blprechn_5 '(5+0.5)*4*0.288*RM5+100'
rysel_1_5 ysel_1 ysel_1_5 '(5+0.5)*4*0.288*RM5+100'
rysel_2_5 ysel_2 ysel_2_5 '(5+0.5)*4*0.288*RM5+100'
rysel_3_5 ysel_3 ysel_3_5 '(5+0.5)*4*0.288*RM5+100'
rysel_4_5 ysel_4 ysel_4_5 '(5+0.5)*4*0.288*RM5+100'
ryseln_1_5 yseln_1 yseln_1_5 '(5+0.5)*4*0.288*RM5+100'
ryseln_2_5 yseln_2 yseln_2_5 '(5+0.5)*4*0.288*RM5+100'
ryseln_3_5 yseln_3 yseln_3_5 '(5+0.5)*4*0.288*RM5+100'
ryseln_4_5 yseln_4 yseln_4_5 '(5+0.5)*4*0.288*RM5+100'
cdout_5 dout_5 0 '10f'


x_col_grp_6
+ bl_l_6_1 bl_l_6_2 bl_l_6_3 bl_l_6_4
+ bl_r_6_1 bl_r_6_2 bl_r_6_3 bl_r_6_4
+ blb_l_6_1 blb_l_6_2 blb_l_6_3 blb_l_6_4
+ blb_r_6_1 blb_r_6_2 blb_r_6_3 blb_r_6_4
+ n_wl_0_6_t n_wl_1_6_t n_wl_2_6_t n_wl_3_6_t n_wl_4_6_t n_wl_5_6_t n_wl_6_6_t n_wl_7_6_t n_wl_8_6_t n_wl_9_6_t n_wl_10_6_t n_wl_11_6_t n_wl_12_6_t n_wl_13_6_t n_wl_14_6_t n_wl_15_6_t
+ n_wl_16_6_t n_wl_17_6_t n_wl_18_6_t n_wl_19_6_t n_wl_20_6_t n_wl_21_6_t n_wl_22_6_t n_wl_23_6_t n_wl_24_6_t n_wl_25_6_t n_wl_26_6_t n_wl_27_6_t n_wl_28_6_t n_wl_29_6_t n_wl_30_6_t n_wl_31_6_t
+ n_wl_0_7_t n_wl_1_7_t n_wl_2_7_t n_wl_3_7_t n_wl_4_7_t n_wl_5_7_t n_wl_6_7_t n_wl_7_7_t n_wl_8_7_t n_wl_9_7_t n_wl_10_7_t n_wl_11_7_t n_wl_12_7_t n_wl_13_7_t n_wl_14_7_t n_wl_15_7_t
+ n_wl_16_7_t n_wl_17_7_t n_wl_18_7_t n_wl_19_7_t n_wl_20_7_t n_wl_21_7_t n_wl_22_7_t n_wl_23_7_t n_wl_24_7_t n_wl_25_7_t n_wl_26_7_t n_wl_27_7_t n_wl_28_7_t n_wl_29_7_t n_wl_30_7_t n_wl_31_7_t
+ blprechn_6 wd_6 wrena_6 wrenan_6 sae_6 dout_6
+ yseln_1_6 yseln_2_6 yseln_3_6 yseln_4_6 ysel_1_6 ysel_2_6 ysel_3_6 ysel_4_6
+ vdd vss
+ col_grp_32x4

rwd_6 wd_6 wdata_6 500
rwrena_6 wrena wrena_6 '(6+1)*4*0.288*RM5+100'
rwrenan_6 wrenan wrenan_6 '(6+1)*4*0.288*RM5+100'
rsae_6 sae sae_6 '(6+0.5)*4*0.288*RM5+100'
rblprechn_6 blprechn blprechn_6 '(6+0.5)*4*0.288*RM5+100'
rysel_1_6 ysel_1 ysel_1_6 '(6+0.5)*4*0.288*RM5+100'
rysel_2_6 ysel_2 ysel_2_6 '(6+0.5)*4*0.288*RM5+100'
rysel_3_6 ysel_3 ysel_3_6 '(6+0.5)*4*0.288*RM5+100'
rysel_4_6 ysel_4 ysel_4_6 '(6+0.5)*4*0.288*RM5+100'
ryseln_1_6 yseln_1 yseln_1_6 '(6+0.5)*4*0.288*RM5+100'
ryseln_2_6 yseln_2 yseln_2_6 '(6+0.5)*4*0.288*RM5+100'
ryseln_3_6 yseln_3 yseln_3_6 '(6+0.5)*4*0.288*RM5+100'
ryseln_4_6 yseln_4 yseln_4_6 '(6+0.5)*4*0.288*RM5+100'
cdout_6 dout_6 0 '10f'


x_col_grp_7
+ bl_l_7_1 bl_l_7_2 bl_l_7_3 bl_l_7_4
+ bl_r_7_1 bl_r_7_2 bl_r_7_3 bl_r_7_4
+ blb_l_7_1 blb_l_7_2 blb_l_7_3 blb_l_7_4
+ blb_r_7_1 blb_r_7_2 blb_r_7_3 blb_r_7_4
+ n_wl_0_7_t n_wl_1_7_t n_wl_2_7_t n_wl_3_7_t n_wl_4_7_t n_wl_5_7_t n_wl_6_7_t n_wl_7_7_t n_wl_8_7_t n_wl_9_7_t n_wl_10_7_t n_wl_11_7_t n_wl_12_7_t n_wl_13_7_t n_wl_14_7_t n_wl_15_7_t
+ n_wl_16_7_t n_wl_17_7_t n_wl_18_7_t n_wl_19_7_t n_wl_20_7_t n_wl_21_7_t n_wl_22_7_t n_wl_23_7_t n_wl_24_7_t n_wl_25_7_t n_wl_26_7_t n_wl_27_7_t n_wl_28_7_t n_wl_29_7_t n_wl_30_7_t n_wl_31_7_t
+ n_wl_0_8_t n_wl_1_8_t n_wl_2_8_t n_wl_3_8_t n_wl_4_8_t n_wl_5_8_t n_wl_6_8_t n_wl_7_8_t n_wl_8_8_t n_wl_9_8_t n_wl_10_8_t n_wl_11_8_t n_wl_12_8_t n_wl_13_8_t n_wl_14_8_t n_wl_15_8_t
+ n_wl_16_8_t n_wl_17_8_t n_wl_18_8_t n_wl_19_8_t n_wl_20_8_t n_wl_21_8_t n_wl_22_8_t n_wl_23_8_t n_wl_24_8_t n_wl_25_8_t n_wl_26_8_t n_wl_27_8_t n_wl_28_8_t n_wl_29_8_t n_wl_30_8_t n_wl_31_8_t
+ blprechn_7 wd_7 wrena_7 wrenan_7 sae_7 dout_7
+ yseln_1_7 yseln_2_7 yseln_3_7 yseln_4_7 ysel_1_7 ysel_2_7 ysel_3_7 ysel_4_7
+ vdd vss
+ col_grp_32x4

rwd_7 wd_7 wdata_7 500
rwrena_7 wrena wrena_7 '(7+1)*4*0.288*RM5+100'
rwrenan_7 wrenan wrenan_7 '(7+1)*4*0.288*RM5+100'
rsae_7 sae sae_7 '(7+0.5)*4*0.288*RM5+100'
rblprechn_7 blprechn blprechn_7 '(7+0.5)*4*0.288*RM5+100'
rysel_1_7 ysel_1 ysel_1_7 '(7+0.5)*4*0.288*RM5+100'
rysel_2_7 ysel_2 ysel_2_7 '(7+0.5)*4*0.288*RM5+100'
rysel_3_7 ysel_3 ysel_3_7 '(7+0.5)*4*0.288*RM5+100'
rysel_4_7 ysel_4 ysel_4_7 '(7+0.5)*4*0.288*RM5+100'
ryseln_1_7 yseln_1 yseln_1_7 '(7+0.5)*4*0.288*RM5+100'
ryseln_2_7 yseln_2 yseln_2_7 '(7+0.5)*4*0.288*RM5+100'
ryseln_3_7 yseln_3 yseln_3_7 '(7+0.5)*4*0.288*RM5+100'
ryseln_4_7 yseln_4 yseln_4_7 '(7+0.5)*4*0.288*RM5+100'
cdout_7 dout_7 0 '10f'


x_col_grp_8
+ bl_l_8_1 bl_l_8_2 bl_l_8_3 bl_l_8_4
+ bl_r_8_1 bl_r_8_2 bl_r_8_3 bl_r_8_4
+ blb_l_8_1 blb_l_8_2 blb_l_8_3 blb_l_8_4
+ blb_r_8_1 blb_r_8_2 blb_r_8_3 blb_r_8_4
+ n_wl_0_8_t n_wl_1_8_t n_wl_2_8_t n_wl_3_8_t n_wl_4_8_t n_wl_5_8_t n_wl_6_8_t n_wl_7_8_t n_wl_8_8_t n_wl_9_8_t n_wl_10_8_t n_wl_11_8_t n_wl_12_8_t n_wl_13_8_t n_wl_14_8_t n_wl_15_8_t
+ n_wl_16_8_t n_wl_17_8_t n_wl_18_8_t n_wl_19_8_t n_wl_20_8_t n_wl_21_8_t n_wl_22_8_t n_wl_23_8_t n_wl_24_8_t n_wl_25_8_t n_wl_26_8_t n_wl_27_8_t n_wl_28_8_t n_wl_29_8_t n_wl_30_8_t n_wl_31_8_t
+ n_wl_0_9_t n_wl_1_9_t n_wl_2_9_t n_wl_3_9_t n_wl_4_9_t n_wl_5_9_t n_wl_6_9_t n_wl_7_9_t n_wl_8_9_t n_wl_9_9_t n_wl_10_9_t n_wl_11_9_t n_wl_12_9_t n_wl_13_9_t n_wl_14_9_t n_wl_15_9_t
+ n_wl_16_9_t n_wl_17_9_t n_wl_18_9_t n_wl_19_9_t n_wl_20_9_t n_wl_21_9_t n_wl_22_9_t n_wl_23_9_t n_wl_24_9_t n_wl_25_9_t n_wl_26_9_t n_wl_27_9_t n_wl_28_9_t n_wl_29_9_t n_wl_30_9_t n_wl_31_9_t
+ blprechn_8 wd_8 wrena_8 wrenan_8 sae_8 dout_8
+ yseln_1_8 yseln_2_8 yseln_3_8 yseln_4_8 ysel_1_8 ysel_2_8 ysel_3_8 ysel_4_8
+ vdd vss
+ col_grp_32x4

rwd_8 wd_8 wdata_8 500
rwrena_8 wrena wrena_8 '(8+1)*4*0.288*RM5+100'
rwrenan_8 wrenan wrenan_8 '(8+1)*4*0.288*RM5+100'
rsae_8 sae sae_8 '(8+0.5)*4*0.288*RM5+100'
rblprechn_8 blprechn blprechn_8 '(8+0.5)*4*0.288*RM5+100'
rysel_1_8 ysel_1 ysel_1_8 '(8+0.5)*4*0.288*RM5+100'
rysel_2_8 ysel_2 ysel_2_8 '(8+0.5)*4*0.288*RM5+100'
rysel_3_8 ysel_3 ysel_3_8 '(8+0.5)*4*0.288*RM5+100'
rysel_4_8 ysel_4 ysel_4_8 '(8+0.5)*4*0.288*RM5+100'
ryseln_1_8 yseln_1 yseln_1_8 '(8+0.5)*4*0.288*RM5+100'
ryseln_2_8 yseln_2 yseln_2_8 '(8+0.5)*4*0.288*RM5+100'
ryseln_3_8 yseln_3 yseln_3_8 '(8+0.5)*4*0.288*RM5+100'
ryseln_4_8 yseln_4 yseln_4_8 '(8+0.5)*4*0.288*RM5+100'
cdout_8 dout_8 0 '10f'


x_col_grp_9
+ bl_l_9_1 bl_l_9_2 bl_l_9_3 bl_l_9_4
+ bl_r_9_1 bl_r_9_2 bl_r_9_3 bl_r_9_4
+ blb_l_9_1 blb_l_9_2 blb_l_9_3 blb_l_9_4
+ blb_r_9_1 blb_r_9_2 blb_r_9_3 blb_r_9_4
+ n_wl_0_9_t n_wl_1_9_t n_wl_2_9_t n_wl_3_9_t n_wl_4_9_t n_wl_5_9_t n_wl_6_9_t n_wl_7_9_t n_wl_8_9_t n_wl_9_9_t n_wl_10_9_t n_wl_11_9_t n_wl_12_9_t n_wl_13_9_t n_wl_14_9_t n_wl_15_9_t
+ n_wl_16_9_t n_wl_17_9_t n_wl_18_9_t n_wl_19_9_t n_wl_20_9_t n_wl_21_9_t n_wl_22_9_t n_wl_23_9_t n_wl_24_9_t n_wl_25_9_t n_wl_26_9_t n_wl_27_9_t n_wl_28_9_t n_wl_29_9_t n_wl_30_9_t n_wl_31_9_t
+ n_wl_0_10_t n_wl_1_10_t n_wl_2_10_t n_wl_3_10_t n_wl_4_10_t n_wl_5_10_t n_wl_6_10_t n_wl_7_10_t n_wl_8_10_t n_wl_9_10_t n_wl_10_10_t n_wl_11_10_t n_wl_12_10_t n_wl_13_10_t n_wl_14_10_t n_wl_15_10_t
+ n_wl_16_10_t n_wl_17_10_t n_wl_18_10_t n_wl_19_10_t n_wl_20_10_t n_wl_21_10_t n_wl_22_10_t n_wl_23_10_t n_wl_24_10_t n_wl_25_10_t n_wl_26_10_t n_wl_27_10_t n_wl_28_10_t n_wl_29_10_t n_wl_30_10_t n_wl_31_10_t
+ blprechn_9 wd_9 wrena_9 wrenan_9 sae_9 dout_9
+ yseln_1_9 yseln_2_9 yseln_3_9 yseln_4_9 ysel_1_9 ysel_2_9 ysel_3_9 ysel_4_9
+ vdd vss
+ col_grp_32x4

rwd_9 wd_9 wdata_9 500
rwrena_9 wrena wrena_9 '(9+1)*4*0.288*RM5+100'
rwrenan_9 wrenan wrenan_9 '(9+1)*4*0.288*RM5+100'
rsae_9 sae sae_9 '(9+0.5)*4*0.288*RM5+100'
rblprechn_9 blprechn blprechn_9 '(9+0.5)*4*0.288*RM5+100'
rysel_1_9 ysel_1 ysel_1_9 '(9+0.5)*4*0.288*RM5+100'
rysel_2_9 ysel_2 ysel_2_9 '(9+0.5)*4*0.288*RM5+100'
rysel_3_9 ysel_3 ysel_3_9 '(9+0.5)*4*0.288*RM5+100'
rysel_4_9 ysel_4 ysel_4_9 '(9+0.5)*4*0.288*RM5+100'
ryseln_1_9 yseln_1 yseln_1_9 '(9+0.5)*4*0.288*RM5+100'
ryseln_2_9 yseln_2 yseln_2_9 '(9+0.5)*4*0.288*RM5+100'
ryseln_3_9 yseln_3 yseln_3_9 '(9+0.5)*4*0.288*RM5+100'
ryseln_4_9 yseln_4 yseln_4_9 '(9+0.5)*4*0.288*RM5+100'
cdout_9 dout_9 0 '10f'


x_col_grp_10
+ bl_l_10_1 bl_l_10_2 bl_l_10_3 bl_l_10_4
+ bl_r_10_1 bl_r_10_2 bl_r_10_3 bl_r_10_4
+ blb_l_10_1 blb_l_10_2 blb_l_10_3 blb_l_10_4
+ blb_r_10_1 blb_r_10_2 blb_r_10_3 blb_r_10_4
+ n_wl_0_10_t n_wl_1_10_t n_wl_2_10_t n_wl_3_10_t n_wl_4_10_t n_wl_5_10_t n_wl_6_10_t n_wl_7_10_t n_wl_8_10_t n_wl_9_10_t n_wl_10_10_t n_wl_11_10_t n_wl_12_10_t n_wl_13_10_t n_wl_14_10_t n_wl_15_10_t
+ n_wl_16_10_t n_wl_17_10_t n_wl_18_10_t n_wl_19_10_t n_wl_20_10_t n_wl_21_10_t n_wl_22_10_t n_wl_23_10_t n_wl_24_10_t n_wl_25_10_t n_wl_26_10_t n_wl_27_10_t n_wl_28_10_t n_wl_29_10_t n_wl_30_10_t n_wl_31_10_t
+ n_wl_0_11_t n_wl_1_11_t n_wl_2_11_t n_wl_3_11_t n_wl_4_11_t n_wl_5_11_t n_wl_6_11_t n_wl_7_11_t n_wl_8_11_t n_wl_9_11_t n_wl_10_11_t n_wl_11_11_t n_wl_12_11_t n_wl_13_11_t n_wl_14_11_t n_wl_15_11_t
+ n_wl_16_11_t n_wl_17_11_t n_wl_18_11_t n_wl_19_11_t n_wl_20_11_t n_wl_21_11_t n_wl_22_11_t n_wl_23_11_t n_wl_24_11_t n_wl_25_11_t n_wl_26_11_t n_wl_27_11_t n_wl_28_11_t n_wl_29_11_t n_wl_30_11_t n_wl_31_11_t
+ blprechn_10 wd_10 wrena_10 wrenan_10 sae_10 dout_10
+ yseln_1_10 yseln_2_10 yseln_3_10 yseln_4_10 ysel_1_10 ysel_2_10 ysel_3_10 ysel_4_10
+ vdd vss
+ col_grp_32x4

rwd_10 wd_10 wdata_10 500
rwrena_10 wrena wrena_10 '(10+1)*4*0.288*RM5+100'
rwrenan_10 wrenan wrenan_10 '(10+1)*4*0.288*RM5+100'
rsae_10 sae sae_10 '(10+0.5)*4*0.288*RM5+100'
rblprechn_10 blprechn blprechn_10 '(10+0.5)*4*0.288*RM5+100'
rysel_1_10 ysel_1 ysel_1_10 '(10+0.5)*4*0.288*RM5+100'
rysel_2_10 ysel_2 ysel_2_10 '(10+0.5)*4*0.288*RM5+100'
rysel_3_10 ysel_3 ysel_3_10 '(10+0.5)*4*0.288*RM5+100'
rysel_4_10 ysel_4 ysel_4_10 '(10+0.5)*4*0.288*RM5+100'
ryseln_1_10 yseln_1 yseln_1_10 '(10+0.5)*4*0.288*RM5+100'
ryseln_2_10 yseln_2 yseln_2_10 '(10+0.5)*4*0.288*RM5+100'
ryseln_3_10 yseln_3 yseln_3_10 '(10+0.5)*4*0.288*RM5+100'
ryseln_4_10 yseln_4 yseln_4_10 '(10+0.5)*4*0.288*RM5+100'
cdout_10 dout_10 0 '10f'


x_col_grp_11
+ bl_l_11_1 bl_l_11_2 bl_l_11_3 bl_l_11_4
+ bl_r_11_1 bl_r_11_2 bl_r_11_3 bl_r_11_4
+ blb_l_11_1 blb_l_11_2 blb_l_11_3 blb_l_11_4
+ blb_r_11_1 blb_r_11_2 blb_r_11_3 blb_r_11_4
+ n_wl_0_11_t n_wl_1_11_t n_wl_2_11_t n_wl_3_11_t n_wl_4_11_t n_wl_5_11_t n_wl_6_11_t n_wl_7_11_t n_wl_8_11_t n_wl_9_11_t n_wl_10_11_t n_wl_11_11_t n_wl_12_11_t n_wl_13_11_t n_wl_14_11_t n_wl_15_11_t
+ n_wl_16_11_t n_wl_17_11_t n_wl_18_11_t n_wl_19_11_t n_wl_20_11_t n_wl_21_11_t n_wl_22_11_t n_wl_23_11_t n_wl_24_11_t n_wl_25_11_t n_wl_26_11_t n_wl_27_11_t n_wl_28_11_t n_wl_29_11_t n_wl_30_11_t n_wl_31_11_t
+ n_wl_0_12_t n_wl_1_12_t n_wl_2_12_t n_wl_3_12_t n_wl_4_12_t n_wl_5_12_t n_wl_6_12_t n_wl_7_12_t n_wl_8_12_t n_wl_9_12_t n_wl_10_12_t n_wl_11_12_t n_wl_12_12_t n_wl_13_12_t n_wl_14_12_t n_wl_15_12_t
+ n_wl_16_12_t n_wl_17_12_t n_wl_18_12_t n_wl_19_12_t n_wl_20_12_t n_wl_21_12_t n_wl_22_12_t n_wl_23_12_t n_wl_24_12_t n_wl_25_12_t n_wl_26_12_t n_wl_27_12_t n_wl_28_12_t n_wl_29_12_t n_wl_30_12_t n_wl_31_12_t
+ blprechn_11 wd_11 wrena_11 wrenan_11 sae_11 dout_11
+ yseln_1_11 yseln_2_11 yseln_3_11 yseln_4_11 ysel_1_11 ysel_2_11 ysel_3_11 ysel_4_11
+ vdd vss
+ col_grp_32x4

rwd_11 wd_11 wdata_11 500
rwrena_11 wrena wrena_11 '(11+1)*4*0.288*RM5+100'
rwrenan_11 wrenan wrenan_11 '(11+1)*4*0.288*RM5+100'
rsae_11 sae sae_11 '(11+0.5)*4*0.288*RM5+100'
rblprechn_11 blprechn blprechn_11 '(11+0.5)*4*0.288*RM5+100'
rysel_1_11 ysel_1 ysel_1_11 '(11+0.5)*4*0.288*RM5+100'
rysel_2_11 ysel_2 ysel_2_11 '(11+0.5)*4*0.288*RM5+100'
rysel_3_11 ysel_3 ysel_3_11 '(11+0.5)*4*0.288*RM5+100'
rysel_4_11 ysel_4 ysel_4_11 '(11+0.5)*4*0.288*RM5+100'
ryseln_1_11 yseln_1 yseln_1_11 '(11+0.5)*4*0.288*RM5+100'
ryseln_2_11 yseln_2 yseln_2_11 '(11+0.5)*4*0.288*RM5+100'
ryseln_3_11 yseln_3 yseln_3_11 '(11+0.5)*4*0.288*RM5+100'
ryseln_4_11 yseln_4 yseln_4_11 '(11+0.5)*4*0.288*RM5+100'
cdout_11 dout_11 0 '10f'


x_col_grp_12
+ bl_l_12_1 bl_l_12_2 bl_l_12_3 bl_l_12_4
+ bl_r_12_1 bl_r_12_2 bl_r_12_3 bl_r_12_4
+ blb_l_12_1 blb_l_12_2 blb_l_12_3 blb_l_12_4
+ blb_r_12_1 blb_r_12_2 blb_r_12_3 blb_r_12_4
+ n_wl_0_12_t n_wl_1_12_t n_wl_2_12_t n_wl_3_12_t n_wl_4_12_t n_wl_5_12_t n_wl_6_12_t n_wl_7_12_t n_wl_8_12_t n_wl_9_12_t n_wl_10_12_t n_wl_11_12_t n_wl_12_12_t n_wl_13_12_t n_wl_14_12_t n_wl_15_12_t
+ n_wl_16_12_t n_wl_17_12_t n_wl_18_12_t n_wl_19_12_t n_wl_20_12_t n_wl_21_12_t n_wl_22_12_t n_wl_23_12_t n_wl_24_12_t n_wl_25_12_t n_wl_26_12_t n_wl_27_12_t n_wl_28_12_t n_wl_29_12_t n_wl_30_12_t n_wl_31_12_t
+ n_wl_0_13_t n_wl_1_13_t n_wl_2_13_t n_wl_3_13_t n_wl_4_13_t n_wl_5_13_t n_wl_6_13_t n_wl_7_13_t n_wl_8_13_t n_wl_9_13_t n_wl_10_13_t n_wl_11_13_t n_wl_12_13_t n_wl_13_13_t n_wl_14_13_t n_wl_15_13_t
+ n_wl_16_13_t n_wl_17_13_t n_wl_18_13_t n_wl_19_13_t n_wl_20_13_t n_wl_21_13_t n_wl_22_13_t n_wl_23_13_t n_wl_24_13_t n_wl_25_13_t n_wl_26_13_t n_wl_27_13_t n_wl_28_13_t n_wl_29_13_t n_wl_30_13_t n_wl_31_13_t
+ blprechn_12 wd_12 wrena_12 wrenan_12 sae_12 dout_12
+ yseln_1_12 yseln_2_12 yseln_3_12 yseln_4_12 ysel_1_12 ysel_2_12 ysel_3_12 ysel_4_12
+ vdd vss
+ col_grp_32x4

rwd_12 wd_12 wdata_12 500
rwrena_12 wrena wrena_12 '(12+1)*4*0.288*RM5+100'
rwrenan_12 wrenan wrenan_12 '(12+1)*4*0.288*RM5+100'
rsae_12 sae sae_12 '(12+0.5)*4*0.288*RM5+100'
rblprechn_12 blprechn blprechn_12 '(12+0.5)*4*0.288*RM5+100'
rysel_1_12 ysel_1 ysel_1_12 '(12+0.5)*4*0.288*RM5+100'
rysel_2_12 ysel_2 ysel_2_12 '(12+0.5)*4*0.288*RM5+100'
rysel_3_12 ysel_3 ysel_3_12 '(12+0.5)*4*0.288*RM5+100'
rysel_4_12 ysel_4 ysel_4_12 '(12+0.5)*4*0.288*RM5+100'
ryseln_1_12 yseln_1 yseln_1_12 '(12+0.5)*4*0.288*RM5+100'
ryseln_2_12 yseln_2 yseln_2_12 '(12+0.5)*4*0.288*RM5+100'
ryseln_3_12 yseln_3 yseln_3_12 '(12+0.5)*4*0.288*RM5+100'
ryseln_4_12 yseln_4 yseln_4_12 '(12+0.5)*4*0.288*RM5+100'
cdout_12 dout_12 0 '10f'


x_col_grp_13
+ bl_l_13_1 bl_l_13_2 bl_l_13_3 bl_l_13_4
+ bl_r_13_1 bl_r_13_2 bl_r_13_3 bl_r_13_4
+ blb_l_13_1 blb_l_13_2 blb_l_13_3 blb_l_13_4
+ blb_r_13_1 blb_r_13_2 blb_r_13_3 blb_r_13_4
+ n_wl_0_13_t n_wl_1_13_t n_wl_2_13_t n_wl_3_13_t n_wl_4_13_t n_wl_5_13_t n_wl_6_13_t n_wl_7_13_t n_wl_8_13_t n_wl_9_13_t n_wl_10_13_t n_wl_11_13_t n_wl_12_13_t n_wl_13_13_t n_wl_14_13_t n_wl_15_13_t
+ n_wl_16_13_t n_wl_17_13_t n_wl_18_13_t n_wl_19_13_t n_wl_20_13_t n_wl_21_13_t n_wl_22_13_t n_wl_23_13_t n_wl_24_13_t n_wl_25_13_t n_wl_26_13_t n_wl_27_13_t n_wl_28_13_t n_wl_29_13_t n_wl_30_13_t n_wl_31_13_t
+ n_wl_0_14_t n_wl_1_14_t n_wl_2_14_t n_wl_3_14_t n_wl_4_14_t n_wl_5_14_t n_wl_6_14_t n_wl_7_14_t n_wl_8_14_t n_wl_9_14_t n_wl_10_14_t n_wl_11_14_t n_wl_12_14_t n_wl_13_14_t n_wl_14_14_t n_wl_15_14_t
+ n_wl_16_14_t n_wl_17_14_t n_wl_18_14_t n_wl_19_14_t n_wl_20_14_t n_wl_21_14_t n_wl_22_14_t n_wl_23_14_t n_wl_24_14_t n_wl_25_14_t n_wl_26_14_t n_wl_27_14_t n_wl_28_14_t n_wl_29_14_t n_wl_30_14_t n_wl_31_14_t
+ blprechn_13 wd_13 wrena_13 wrenan_13 sae_13 dout_13
+ yseln_1_13 yseln_2_13 yseln_3_13 yseln_4_13 ysel_1_13 ysel_2_13 ysel_3_13 ysel_4_13
+ vdd vss
+ col_grp_32x4

rwd_13 wd_13 wdata_13 500
rwrena_13 wrena wrena_13 '(13+1)*4*0.288*RM5+100'
rwrenan_13 wrenan wrenan_13 '(13+1)*4*0.288*RM5+100'
rsae_13 sae sae_13 '(13+0.5)*4*0.288*RM5+100'
rblprechn_13 blprechn blprechn_13 '(13+0.5)*4*0.288*RM5+100'
rysel_1_13 ysel_1 ysel_1_13 '(13+0.5)*4*0.288*RM5+100'
rysel_2_13 ysel_2 ysel_2_13 '(13+0.5)*4*0.288*RM5+100'
rysel_3_13 ysel_3 ysel_3_13 '(13+0.5)*4*0.288*RM5+100'
rysel_4_13 ysel_4 ysel_4_13 '(13+0.5)*4*0.288*RM5+100'
ryseln_1_13 yseln_1 yseln_1_13 '(13+0.5)*4*0.288*RM5+100'
ryseln_2_13 yseln_2 yseln_2_13 '(13+0.5)*4*0.288*RM5+100'
ryseln_3_13 yseln_3 yseln_3_13 '(13+0.5)*4*0.288*RM5+100'
ryseln_4_13 yseln_4 yseln_4_13 '(13+0.5)*4*0.288*RM5+100'
cdout_13 dout_13 0 '10f'


x_col_grp_14
+ bl_l_14_1 bl_l_14_2 bl_l_14_3 bl_l_14_4
+ bl_r_14_1 bl_r_14_2 bl_r_14_3 bl_r_14_4
+ blb_l_14_1 blb_l_14_2 blb_l_14_3 blb_l_14_4
+ blb_r_14_1 blb_r_14_2 blb_r_14_3 blb_r_14_4
+ n_wl_0_14_t n_wl_1_14_t n_wl_2_14_t n_wl_3_14_t n_wl_4_14_t n_wl_5_14_t n_wl_6_14_t n_wl_7_14_t n_wl_8_14_t n_wl_9_14_t n_wl_10_14_t n_wl_11_14_t n_wl_12_14_t n_wl_13_14_t n_wl_14_14_t n_wl_15_14_t
+ n_wl_16_14_t n_wl_17_14_t n_wl_18_14_t n_wl_19_14_t n_wl_20_14_t n_wl_21_14_t n_wl_22_14_t n_wl_23_14_t n_wl_24_14_t n_wl_25_14_t n_wl_26_14_t n_wl_27_14_t n_wl_28_14_t n_wl_29_14_t n_wl_30_14_t n_wl_31_14_t
+ n_wl_0_15_t n_wl_1_15_t n_wl_2_15_t n_wl_3_15_t n_wl_4_15_t n_wl_5_15_t n_wl_6_15_t n_wl_7_15_t n_wl_8_15_t n_wl_9_15_t n_wl_10_15_t n_wl_11_15_t n_wl_12_15_t n_wl_13_15_t n_wl_14_15_t n_wl_15_15_t
+ n_wl_16_15_t n_wl_17_15_t n_wl_18_15_t n_wl_19_15_t n_wl_20_15_t n_wl_21_15_t n_wl_22_15_t n_wl_23_15_t n_wl_24_15_t n_wl_25_15_t n_wl_26_15_t n_wl_27_15_t n_wl_28_15_t n_wl_29_15_t n_wl_30_15_t n_wl_31_15_t
+ blprechn_14 wd_14 wrena_14 wrenan_14 sae_14 dout_14
+ yseln_1_14 yseln_2_14 yseln_3_14 yseln_4_14 ysel_1_14 ysel_2_14 ysel_3_14 ysel_4_14
+ vdd vss
+ col_grp_32x4

rwd_14 wd_14 wdata_14 500
rwrena_14 wrena wrena_14 '(14+1)*4*0.288*RM5+100'
rwrenan_14 wrenan wrenan_14 '(14+1)*4*0.288*RM5+100'
rsae_14 sae sae_14 '(14+0.5)*4*0.288*RM5+100'
rblprechn_14 blprechn blprechn_14 '(14+0.5)*4*0.288*RM5+100'
rysel_1_14 ysel_1 ysel_1_14 '(14+0.5)*4*0.288*RM5+100'
rysel_2_14 ysel_2 ysel_2_14 '(14+0.5)*4*0.288*RM5+100'
rysel_3_14 ysel_3 ysel_3_14 '(14+0.5)*4*0.288*RM5+100'
rysel_4_14 ysel_4 ysel_4_14 '(14+0.5)*4*0.288*RM5+100'
ryseln_1_14 yseln_1 yseln_1_14 '(14+0.5)*4*0.288*RM5+100'
ryseln_2_14 yseln_2 yseln_2_14 '(14+0.5)*4*0.288*RM5+100'
ryseln_3_14 yseln_3 yseln_3_14 '(14+0.5)*4*0.288*RM5+100'
ryseln_4_14 yseln_4 yseln_4_14 '(14+0.5)*4*0.288*RM5+100'
cdout_14 dout_14 0 '10f'


x_col_grp_15
+ bl_l_15_1 bl_l_15_2 bl_l_15_3 bl_l_15_4
+ bl_r_15_1 bl_r_15_2 bl_r_15_3 bl_r_15_4
+ blb_l_15_1 blb_l_15_2 blb_l_15_3 blb_l_15_4
+ blb_r_15_1 blb_r_15_2 blb_r_15_3 blb_r_15_4
+ n_wl_0_15_t n_wl_1_15_t n_wl_2_15_t n_wl_3_15_t n_wl_4_15_t n_wl_5_15_t n_wl_6_15_t n_wl_7_15_t n_wl_8_15_t n_wl_9_15_t n_wl_10_15_t n_wl_11_15_t n_wl_12_15_t n_wl_13_15_t n_wl_14_15_t n_wl_15_15_t
+ n_wl_16_15_t n_wl_17_15_t n_wl_18_15_t n_wl_19_15_t n_wl_20_15_t n_wl_21_15_t n_wl_22_15_t n_wl_23_15_t n_wl_24_15_t n_wl_25_15_t n_wl_26_15_t n_wl_27_15_t n_wl_28_15_t n_wl_29_15_t n_wl_30_15_t n_wl_31_15_t
+ n_wl_0_16_t n_wl_1_16_t n_wl_2_16_t n_wl_3_16_t n_wl_4_16_t n_wl_5_16_t n_wl_6_16_t n_wl_7_16_t n_wl_8_16_t n_wl_9_16_t n_wl_10_16_t n_wl_11_16_t n_wl_12_16_t n_wl_13_16_t n_wl_14_16_t n_wl_15_16_t
+ n_wl_16_16_t n_wl_17_16_t n_wl_18_16_t n_wl_19_16_t n_wl_20_16_t n_wl_21_16_t n_wl_22_16_t n_wl_23_16_t n_wl_24_16_t n_wl_25_16_t n_wl_26_16_t n_wl_27_16_t n_wl_28_16_t n_wl_29_16_t n_wl_30_16_t n_wl_31_16_t
+ blprechn_15 wd_15 wrena_15 wrenan_15 sae_15 dout_15
+ yseln_1_15 yseln_2_15 yseln_3_15 yseln_4_15 ysel_1_15 ysel_2_15 ysel_3_15 ysel_4_15
+ vdd vss
+ col_grp_32x4

rwd_15 wd_15 wdata_15 500
rwrena_15 wrena wrena_15 '(15+1)*4*0.288*RM5+100'
rwrenan_15 wrenan wrenan_15 '(15+1)*4*0.288*RM5+100'
rsae_15 sae sae_15 '(15+0.5)*4*0.288*RM5+100'
rblprechn_15 blprechn blprechn_15 '(15+0.5)*4*0.288*RM5+100'
rysel_1_15 ysel_1 ysel_1_15 '(15+0.5)*4*0.288*RM5+100'
rysel_2_15 ysel_2 ysel_2_15 '(15+0.5)*4*0.288*RM5+100'
rysel_3_15 ysel_3 ysel_3_15 '(15+0.5)*4*0.288*RM5+100'
rysel_4_15 ysel_4 ysel_4_15 '(15+0.5)*4*0.288*RM5+100'
ryseln_1_15 yseln_1 yseln_1_15 '(15+0.5)*4*0.288*RM5+100'
ryseln_2_15 yseln_2 yseln_2_15 '(15+0.5)*4*0.288*RM5+100'
ryseln_3_15 yseln_3 yseln_3_15 '(15+0.5)*4*0.288*RM5+100'
ryseln_4_15 yseln_4 yseln_4_15 '(15+0.5)*4*0.288*RM5+100'
cdout_15 dout_15 0 '10f'


x_col_grp_16
+ bl_l_16_1 bl_l_16_2 bl_l_16_3 bl_l_16_4
+ bl_r_16_1 bl_r_16_2 bl_r_16_3 bl_r_16_4
+ blb_l_16_1 blb_l_16_2 blb_l_16_3 blb_l_16_4
+ blb_r_16_1 blb_r_16_2 blb_r_16_3 blb_r_16_4
+ n_wl_0_16_t n_wl_1_16_t n_wl_2_16_t n_wl_3_16_t n_wl_4_16_t n_wl_5_16_t n_wl_6_16_t n_wl_7_16_t n_wl_8_16_t n_wl_9_16_t n_wl_10_16_t n_wl_11_16_t n_wl_12_16_t n_wl_13_16_t n_wl_14_16_t n_wl_15_16_t
+ n_wl_16_16_t n_wl_17_16_t n_wl_18_16_t n_wl_19_16_t n_wl_20_16_t n_wl_21_16_t n_wl_22_16_t n_wl_23_16_t n_wl_24_16_t n_wl_25_16_t n_wl_26_16_t n_wl_27_16_t n_wl_28_16_t n_wl_29_16_t n_wl_30_16_t n_wl_31_16_t
+ n_wl_0_17_t n_wl_1_17_t n_wl_2_17_t n_wl_3_17_t n_wl_4_17_t n_wl_5_17_t n_wl_6_17_t n_wl_7_17_t n_wl_8_17_t n_wl_9_17_t n_wl_10_17_t n_wl_11_17_t n_wl_12_17_t n_wl_13_17_t n_wl_14_17_t n_wl_15_17_t
+ n_wl_16_17_t n_wl_17_17_t n_wl_18_17_t n_wl_19_17_t n_wl_20_17_t n_wl_21_17_t n_wl_22_17_t n_wl_23_17_t n_wl_24_17_t n_wl_25_17_t n_wl_26_17_t n_wl_27_17_t n_wl_28_17_t n_wl_29_17_t n_wl_30_17_t n_wl_31_17_t
+ blprechn_16 wd_16 wrena_16 wrenan_16 sae_16 dout_16
+ yseln_1_16 yseln_2_16 yseln_3_16 yseln_4_16 ysel_1_16 ysel_2_16 ysel_3_16 ysel_4_16
+ vdd vss
+ col_grp_32x4

rwd_16 wd_16 wdata_16 500
rwrena_16 wrena wrena_16 '(16+1)*4*0.288*RM5+100'
rwrenan_16 wrenan wrenan_16 '(16+1)*4*0.288*RM5+100'
rsae_16 sae sae_16 '(16+0.5)*4*0.288*RM5+100'
rblprechn_16 blprechn blprechn_16 '(16+0.5)*4*0.288*RM5+100'
rysel_1_16 ysel_1 ysel_1_16 '(16+0.5)*4*0.288*RM5+100'
rysel_2_16 ysel_2 ysel_2_16 '(16+0.5)*4*0.288*RM5+100'
rysel_3_16 ysel_3 ysel_3_16 '(16+0.5)*4*0.288*RM5+100'
rysel_4_16 ysel_4 ysel_4_16 '(16+0.5)*4*0.288*RM5+100'
ryseln_1_16 yseln_1 yseln_1_16 '(16+0.5)*4*0.288*RM5+100'
ryseln_2_16 yseln_2 yseln_2_16 '(16+0.5)*4*0.288*RM5+100'
ryseln_3_16 yseln_3 yseln_3_16 '(16+0.5)*4*0.288*RM5+100'
ryseln_4_16 yseln_4 yseln_4_16 '(16+0.5)*4*0.288*RM5+100'
cdout_16 dout_16 0 '10f'


x_col_grp_17
+ bl_l_17_1 bl_l_17_2 bl_l_17_3 bl_l_17_4
+ bl_r_17_1 bl_r_17_2 bl_r_17_3 bl_r_17_4
+ blb_l_17_1 blb_l_17_2 blb_l_17_3 blb_l_17_4
+ blb_r_17_1 blb_r_17_2 blb_r_17_3 blb_r_17_4
+ n_wl_0_17_t n_wl_1_17_t n_wl_2_17_t n_wl_3_17_t n_wl_4_17_t n_wl_5_17_t n_wl_6_17_t n_wl_7_17_t n_wl_8_17_t n_wl_9_17_t n_wl_10_17_t n_wl_11_17_t n_wl_12_17_t n_wl_13_17_t n_wl_14_17_t n_wl_15_17_t
+ n_wl_16_17_t n_wl_17_17_t n_wl_18_17_t n_wl_19_17_t n_wl_20_17_t n_wl_21_17_t n_wl_22_17_t n_wl_23_17_t n_wl_24_17_t n_wl_25_17_t n_wl_26_17_t n_wl_27_17_t n_wl_28_17_t n_wl_29_17_t n_wl_30_17_t n_wl_31_17_t
+ n_wl_0_18_t n_wl_1_18_t n_wl_2_18_t n_wl_3_18_t n_wl_4_18_t n_wl_5_18_t n_wl_6_18_t n_wl_7_18_t n_wl_8_18_t n_wl_9_18_t n_wl_10_18_t n_wl_11_18_t n_wl_12_18_t n_wl_13_18_t n_wl_14_18_t n_wl_15_18_t
+ n_wl_16_18_t n_wl_17_18_t n_wl_18_18_t n_wl_19_18_t n_wl_20_18_t n_wl_21_18_t n_wl_22_18_t n_wl_23_18_t n_wl_24_18_t n_wl_25_18_t n_wl_26_18_t n_wl_27_18_t n_wl_28_18_t n_wl_29_18_t n_wl_30_18_t n_wl_31_18_t
+ blprechn_17 wd_17 wrena_17 wrenan_17 sae_17 dout_17
+ yseln_1_17 yseln_2_17 yseln_3_17 yseln_4_17 ysel_1_17 ysel_2_17 ysel_3_17 ysel_4_17
+ vdd vss
+ col_grp_32x4

rwd_17 wd_17 wdata_17 500
rwrena_17 wrena wrena_17 '(17+1)*4*0.288*RM5+100'
rwrenan_17 wrenan wrenan_17 '(17+1)*4*0.288*RM5+100'
rsae_17 sae sae_17 '(17+0.5)*4*0.288*RM5+100'
rblprechn_17 blprechn blprechn_17 '(17+0.5)*4*0.288*RM5+100'
rysel_1_17 ysel_1 ysel_1_17 '(17+0.5)*4*0.288*RM5+100'
rysel_2_17 ysel_2 ysel_2_17 '(17+0.5)*4*0.288*RM5+100'
rysel_3_17 ysel_3 ysel_3_17 '(17+0.5)*4*0.288*RM5+100'
rysel_4_17 ysel_4 ysel_4_17 '(17+0.5)*4*0.288*RM5+100'
ryseln_1_17 yseln_1 yseln_1_17 '(17+0.5)*4*0.288*RM5+100'
ryseln_2_17 yseln_2 yseln_2_17 '(17+0.5)*4*0.288*RM5+100'
ryseln_3_17 yseln_3 yseln_3_17 '(17+0.5)*4*0.288*RM5+100'
ryseln_4_17 yseln_4 yseln_4_17 '(17+0.5)*4*0.288*RM5+100'
cdout_17 dout_17 0 '10f'


x_col_grp_18
+ bl_l_18_1 bl_l_18_2 bl_l_18_3 bl_l_18_4
+ bl_r_18_1 bl_r_18_2 bl_r_18_3 bl_r_18_4
+ blb_l_18_1 blb_l_18_2 blb_l_18_3 blb_l_18_4
+ blb_r_18_1 blb_r_18_2 blb_r_18_3 blb_r_18_4
+ n_wl_0_18_t n_wl_1_18_t n_wl_2_18_t n_wl_3_18_t n_wl_4_18_t n_wl_5_18_t n_wl_6_18_t n_wl_7_18_t n_wl_8_18_t n_wl_9_18_t n_wl_10_18_t n_wl_11_18_t n_wl_12_18_t n_wl_13_18_t n_wl_14_18_t n_wl_15_18_t
+ n_wl_16_18_t n_wl_17_18_t n_wl_18_18_t n_wl_19_18_t n_wl_20_18_t n_wl_21_18_t n_wl_22_18_t n_wl_23_18_t n_wl_24_18_t n_wl_25_18_t n_wl_26_18_t n_wl_27_18_t n_wl_28_18_t n_wl_29_18_t n_wl_30_18_t n_wl_31_18_t
+ n_wl_0_19_t n_wl_1_19_t n_wl_2_19_t n_wl_3_19_t n_wl_4_19_t n_wl_5_19_t n_wl_6_19_t n_wl_7_19_t n_wl_8_19_t n_wl_9_19_t n_wl_10_19_t n_wl_11_19_t n_wl_12_19_t n_wl_13_19_t n_wl_14_19_t n_wl_15_19_t
+ n_wl_16_19_t n_wl_17_19_t n_wl_18_19_t n_wl_19_19_t n_wl_20_19_t n_wl_21_19_t n_wl_22_19_t n_wl_23_19_t n_wl_24_19_t n_wl_25_19_t n_wl_26_19_t n_wl_27_19_t n_wl_28_19_t n_wl_29_19_t n_wl_30_19_t n_wl_31_19_t
+ blprechn_18 wd_18 wrena_18 wrenan_18 sae_18 dout_18
+ yseln_1_18 yseln_2_18 yseln_3_18 yseln_4_18 ysel_1_18 ysel_2_18 ysel_3_18 ysel_4_18
+ vdd vss
+ col_grp_32x4

rwd_18 wd_18 wdata_18 500
rwrena_18 wrena wrena_18 '(18+1)*4*0.288*RM5+100'
rwrenan_18 wrenan wrenan_18 '(18+1)*4*0.288*RM5+100'
rsae_18 sae sae_18 '(18+0.5)*4*0.288*RM5+100'
rblprechn_18 blprechn blprechn_18 '(18+0.5)*4*0.288*RM5+100'
rysel_1_18 ysel_1 ysel_1_18 '(18+0.5)*4*0.288*RM5+100'
rysel_2_18 ysel_2 ysel_2_18 '(18+0.5)*4*0.288*RM5+100'
rysel_3_18 ysel_3 ysel_3_18 '(18+0.5)*4*0.288*RM5+100'
rysel_4_18 ysel_4 ysel_4_18 '(18+0.5)*4*0.288*RM5+100'
ryseln_1_18 yseln_1 yseln_1_18 '(18+0.5)*4*0.288*RM5+100'
ryseln_2_18 yseln_2 yseln_2_18 '(18+0.5)*4*0.288*RM5+100'
ryseln_3_18 yseln_3 yseln_3_18 '(18+0.5)*4*0.288*RM5+100'
ryseln_4_18 yseln_4 yseln_4_18 '(18+0.5)*4*0.288*RM5+100'
cdout_18 dout_18 0 '10f'


x_col_grp_19
+ bl_l_19_1 bl_l_19_2 bl_l_19_3 bl_l_19_4
+ bl_r_19_1 bl_r_19_2 bl_r_19_3 bl_r_19_4
+ blb_l_19_1 blb_l_19_2 blb_l_19_3 blb_l_19_4
+ blb_r_19_1 blb_r_19_2 blb_r_19_3 blb_r_19_4
+ n_wl_0_19_t n_wl_1_19_t n_wl_2_19_t n_wl_3_19_t n_wl_4_19_t n_wl_5_19_t n_wl_6_19_t n_wl_7_19_t n_wl_8_19_t n_wl_9_19_t n_wl_10_19_t n_wl_11_19_t n_wl_12_19_t n_wl_13_19_t n_wl_14_19_t n_wl_15_19_t
+ n_wl_16_19_t n_wl_17_19_t n_wl_18_19_t n_wl_19_19_t n_wl_20_19_t n_wl_21_19_t n_wl_22_19_t n_wl_23_19_t n_wl_24_19_t n_wl_25_19_t n_wl_26_19_t n_wl_27_19_t n_wl_28_19_t n_wl_29_19_t n_wl_30_19_t n_wl_31_19_t
+ n_wl_0_20_t n_wl_1_20_t n_wl_2_20_t n_wl_3_20_t n_wl_4_20_t n_wl_5_20_t n_wl_6_20_t n_wl_7_20_t n_wl_8_20_t n_wl_9_20_t n_wl_10_20_t n_wl_11_20_t n_wl_12_20_t n_wl_13_20_t n_wl_14_20_t n_wl_15_20_t
+ n_wl_16_20_t n_wl_17_20_t n_wl_18_20_t n_wl_19_20_t n_wl_20_20_t n_wl_21_20_t n_wl_22_20_t n_wl_23_20_t n_wl_24_20_t n_wl_25_20_t n_wl_26_20_t n_wl_27_20_t n_wl_28_20_t n_wl_29_20_t n_wl_30_20_t n_wl_31_20_t
+ blprechn_19 wd_19 wrena_19 wrenan_19 sae_19 dout_19
+ yseln_1_19 yseln_2_19 yseln_3_19 yseln_4_19 ysel_1_19 ysel_2_19 ysel_3_19 ysel_4_19
+ vdd vss
+ col_grp_32x4

rwd_19 wd_19 wdata_19 500
rwrena_19 wrena wrena_19 '(19+1)*4*0.288*RM5+100'
rwrenan_19 wrenan wrenan_19 '(19+1)*4*0.288*RM5+100'
rsae_19 sae sae_19 '(19+0.5)*4*0.288*RM5+100'
rblprechn_19 blprechn blprechn_19 '(19+0.5)*4*0.288*RM5+100'
rysel_1_19 ysel_1 ysel_1_19 '(19+0.5)*4*0.288*RM5+100'
rysel_2_19 ysel_2 ysel_2_19 '(19+0.5)*4*0.288*RM5+100'
rysel_3_19 ysel_3 ysel_3_19 '(19+0.5)*4*0.288*RM5+100'
rysel_4_19 ysel_4 ysel_4_19 '(19+0.5)*4*0.288*RM5+100'
ryseln_1_19 yseln_1 yseln_1_19 '(19+0.5)*4*0.288*RM5+100'
ryseln_2_19 yseln_2 yseln_2_19 '(19+0.5)*4*0.288*RM5+100'
ryseln_3_19 yseln_3 yseln_3_19 '(19+0.5)*4*0.288*RM5+100'
ryseln_4_19 yseln_4 yseln_4_19 '(19+0.5)*4*0.288*RM5+100'
cdout_19 dout_19 0 '10f'


x_col_grp_20
+ bl_l_20_1 bl_l_20_2 bl_l_20_3 bl_l_20_4
+ bl_r_20_1 bl_r_20_2 bl_r_20_3 bl_r_20_4
+ blb_l_20_1 blb_l_20_2 blb_l_20_3 blb_l_20_4
+ blb_r_20_1 blb_r_20_2 blb_r_20_3 blb_r_20_4
+ n_wl_0_20_t n_wl_1_20_t n_wl_2_20_t n_wl_3_20_t n_wl_4_20_t n_wl_5_20_t n_wl_6_20_t n_wl_7_20_t n_wl_8_20_t n_wl_9_20_t n_wl_10_20_t n_wl_11_20_t n_wl_12_20_t n_wl_13_20_t n_wl_14_20_t n_wl_15_20_t
+ n_wl_16_20_t n_wl_17_20_t n_wl_18_20_t n_wl_19_20_t n_wl_20_20_t n_wl_21_20_t n_wl_22_20_t n_wl_23_20_t n_wl_24_20_t n_wl_25_20_t n_wl_26_20_t n_wl_27_20_t n_wl_28_20_t n_wl_29_20_t n_wl_30_20_t n_wl_31_20_t
+ n_wl_0_21_t n_wl_1_21_t n_wl_2_21_t n_wl_3_21_t n_wl_4_21_t n_wl_5_21_t n_wl_6_21_t n_wl_7_21_t n_wl_8_21_t n_wl_9_21_t n_wl_10_21_t n_wl_11_21_t n_wl_12_21_t n_wl_13_21_t n_wl_14_21_t n_wl_15_21_t
+ n_wl_16_21_t n_wl_17_21_t n_wl_18_21_t n_wl_19_21_t n_wl_20_21_t n_wl_21_21_t n_wl_22_21_t n_wl_23_21_t n_wl_24_21_t n_wl_25_21_t n_wl_26_21_t n_wl_27_21_t n_wl_28_21_t n_wl_29_21_t n_wl_30_21_t n_wl_31_21_t
+ blprechn_20 wd_20 wrena_20 wrenan_20 sae_20 dout_20
+ yseln_1_20 yseln_2_20 yseln_3_20 yseln_4_20 ysel_1_20 ysel_2_20 ysel_3_20 ysel_4_20
+ vdd vss
+ col_grp_32x4

rwd_20 wd_20 wdata_20 500
rwrena_20 wrena wrena_20 '(20+1)*4*0.288*RM5+100'
rwrenan_20 wrenan wrenan_20 '(20+1)*4*0.288*RM5+100'
rsae_20 sae sae_20 '(20+0.5)*4*0.288*RM5+100'
rblprechn_20 blprechn blprechn_20 '(20+0.5)*4*0.288*RM5+100'
rysel_1_20 ysel_1 ysel_1_20 '(20+0.5)*4*0.288*RM5+100'
rysel_2_20 ysel_2 ysel_2_20 '(20+0.5)*4*0.288*RM5+100'
rysel_3_20 ysel_3 ysel_3_20 '(20+0.5)*4*0.288*RM5+100'
rysel_4_20 ysel_4 ysel_4_20 '(20+0.5)*4*0.288*RM5+100'
ryseln_1_20 yseln_1 yseln_1_20 '(20+0.5)*4*0.288*RM5+100'
ryseln_2_20 yseln_2 yseln_2_20 '(20+0.5)*4*0.288*RM5+100'
ryseln_3_20 yseln_3 yseln_3_20 '(20+0.5)*4*0.288*RM5+100'
ryseln_4_20 yseln_4 yseln_4_20 '(20+0.5)*4*0.288*RM5+100'
cdout_20 dout_20 0 '10f'


x_col_grp_21
+ bl_l_21_1 bl_l_21_2 bl_l_21_3 bl_l_21_4
+ bl_r_21_1 bl_r_21_2 bl_r_21_3 bl_r_21_4
+ blb_l_21_1 blb_l_21_2 blb_l_21_3 blb_l_21_4
+ blb_r_21_1 blb_r_21_2 blb_r_21_3 blb_r_21_4
+ n_wl_0_21_t n_wl_1_21_t n_wl_2_21_t n_wl_3_21_t n_wl_4_21_t n_wl_5_21_t n_wl_6_21_t n_wl_7_21_t n_wl_8_21_t n_wl_9_21_t n_wl_10_21_t n_wl_11_21_t n_wl_12_21_t n_wl_13_21_t n_wl_14_21_t n_wl_15_21_t
+ n_wl_16_21_t n_wl_17_21_t n_wl_18_21_t n_wl_19_21_t n_wl_20_21_t n_wl_21_21_t n_wl_22_21_t n_wl_23_21_t n_wl_24_21_t n_wl_25_21_t n_wl_26_21_t n_wl_27_21_t n_wl_28_21_t n_wl_29_21_t n_wl_30_21_t n_wl_31_21_t
+ n_wl_0_22_t n_wl_1_22_t n_wl_2_22_t n_wl_3_22_t n_wl_4_22_t n_wl_5_22_t n_wl_6_22_t n_wl_7_22_t n_wl_8_22_t n_wl_9_22_t n_wl_10_22_t n_wl_11_22_t n_wl_12_22_t n_wl_13_22_t n_wl_14_22_t n_wl_15_22_t
+ n_wl_16_22_t n_wl_17_22_t n_wl_18_22_t n_wl_19_22_t n_wl_20_22_t n_wl_21_22_t n_wl_22_22_t n_wl_23_22_t n_wl_24_22_t n_wl_25_22_t n_wl_26_22_t n_wl_27_22_t n_wl_28_22_t n_wl_29_22_t n_wl_30_22_t n_wl_31_22_t
+ blprechn_21 wd_21 wrena_21 wrenan_21 sae_21 dout_21
+ yseln_1_21 yseln_2_21 yseln_3_21 yseln_4_21 ysel_1_21 ysel_2_21 ysel_3_21 ysel_4_21
+ vdd vss
+ col_grp_32x4

rwd_21 wd_21 wdata_21 500
rwrena_21 wrena wrena_21 '(21+1)*4*0.288*RM5+100'
rwrenan_21 wrenan wrenan_21 '(21+1)*4*0.288*RM5+100'
rsae_21 sae sae_21 '(21+0.5)*4*0.288*RM5+100'
rblprechn_21 blprechn blprechn_21 '(21+0.5)*4*0.288*RM5+100'
rysel_1_21 ysel_1 ysel_1_21 '(21+0.5)*4*0.288*RM5+100'
rysel_2_21 ysel_2 ysel_2_21 '(21+0.5)*4*0.288*RM5+100'
rysel_3_21 ysel_3 ysel_3_21 '(21+0.5)*4*0.288*RM5+100'
rysel_4_21 ysel_4 ysel_4_21 '(21+0.5)*4*0.288*RM5+100'
ryseln_1_21 yseln_1 yseln_1_21 '(21+0.5)*4*0.288*RM5+100'
ryseln_2_21 yseln_2 yseln_2_21 '(21+0.5)*4*0.288*RM5+100'
ryseln_3_21 yseln_3 yseln_3_21 '(21+0.5)*4*0.288*RM5+100'
ryseln_4_21 yseln_4 yseln_4_21 '(21+0.5)*4*0.288*RM5+100'
cdout_21 dout_21 0 '10f'


x_col_grp_22
+ bl_l_22_1 bl_l_22_2 bl_l_22_3 bl_l_22_4
+ bl_r_22_1 bl_r_22_2 bl_r_22_3 bl_r_22_4
+ blb_l_22_1 blb_l_22_2 blb_l_22_3 blb_l_22_4
+ blb_r_22_1 blb_r_22_2 blb_r_22_3 blb_r_22_4
+ n_wl_0_22_t n_wl_1_22_t n_wl_2_22_t n_wl_3_22_t n_wl_4_22_t n_wl_5_22_t n_wl_6_22_t n_wl_7_22_t n_wl_8_22_t n_wl_9_22_t n_wl_10_22_t n_wl_11_22_t n_wl_12_22_t n_wl_13_22_t n_wl_14_22_t n_wl_15_22_t
+ n_wl_16_22_t n_wl_17_22_t n_wl_18_22_t n_wl_19_22_t n_wl_20_22_t n_wl_21_22_t n_wl_22_22_t n_wl_23_22_t n_wl_24_22_t n_wl_25_22_t n_wl_26_22_t n_wl_27_22_t n_wl_28_22_t n_wl_29_22_t n_wl_30_22_t n_wl_31_22_t
+ n_wl_0_23_t n_wl_1_23_t n_wl_2_23_t n_wl_3_23_t n_wl_4_23_t n_wl_5_23_t n_wl_6_23_t n_wl_7_23_t n_wl_8_23_t n_wl_9_23_t n_wl_10_23_t n_wl_11_23_t n_wl_12_23_t n_wl_13_23_t n_wl_14_23_t n_wl_15_23_t
+ n_wl_16_23_t n_wl_17_23_t n_wl_18_23_t n_wl_19_23_t n_wl_20_23_t n_wl_21_23_t n_wl_22_23_t n_wl_23_23_t n_wl_24_23_t n_wl_25_23_t n_wl_26_23_t n_wl_27_23_t n_wl_28_23_t n_wl_29_23_t n_wl_30_23_t n_wl_31_23_t
+ blprechn_22 wd_22 wrena_22 wrenan_22 sae_22 dout_22
+ yseln_1_22 yseln_2_22 yseln_3_22 yseln_4_22 ysel_1_22 ysel_2_22 ysel_3_22 ysel_4_22
+ vdd vss
+ col_grp_32x4

rwd_22 wd_22 wdata_22 500
rwrena_22 wrena wrena_22 '(22+1)*4*0.288*RM5+100'
rwrenan_22 wrenan wrenan_22 '(22+1)*4*0.288*RM5+100'
rsae_22 sae sae_22 '(22+0.5)*4*0.288*RM5+100'
rblprechn_22 blprechn blprechn_22 '(22+0.5)*4*0.288*RM5+100'
rysel_1_22 ysel_1 ysel_1_22 '(22+0.5)*4*0.288*RM5+100'
rysel_2_22 ysel_2 ysel_2_22 '(22+0.5)*4*0.288*RM5+100'
rysel_3_22 ysel_3 ysel_3_22 '(22+0.5)*4*0.288*RM5+100'
rysel_4_22 ysel_4 ysel_4_22 '(22+0.5)*4*0.288*RM5+100'
ryseln_1_22 yseln_1 yseln_1_22 '(22+0.5)*4*0.288*RM5+100'
ryseln_2_22 yseln_2 yseln_2_22 '(22+0.5)*4*0.288*RM5+100'
ryseln_3_22 yseln_3 yseln_3_22 '(22+0.5)*4*0.288*RM5+100'
ryseln_4_22 yseln_4 yseln_4_22 '(22+0.5)*4*0.288*RM5+100'
cdout_22 dout_22 0 '10f'


x_col_grp_23
+ bl_l_23_1 bl_l_23_2 bl_l_23_3 bl_l_23_4
+ bl_r_23_1 bl_r_23_2 bl_r_23_3 bl_r_23_4
+ blb_l_23_1 blb_l_23_2 blb_l_23_3 blb_l_23_4
+ blb_r_23_1 blb_r_23_2 blb_r_23_3 blb_r_23_4
+ n_wl_0_23_t n_wl_1_23_t n_wl_2_23_t n_wl_3_23_t n_wl_4_23_t n_wl_5_23_t n_wl_6_23_t n_wl_7_23_t n_wl_8_23_t n_wl_9_23_t n_wl_10_23_t n_wl_11_23_t n_wl_12_23_t n_wl_13_23_t n_wl_14_23_t n_wl_15_23_t
+ n_wl_16_23_t n_wl_17_23_t n_wl_18_23_t n_wl_19_23_t n_wl_20_23_t n_wl_21_23_t n_wl_22_23_t n_wl_23_23_t n_wl_24_23_t n_wl_25_23_t n_wl_26_23_t n_wl_27_23_t n_wl_28_23_t n_wl_29_23_t n_wl_30_23_t n_wl_31_23_t
+ n_wl_0_24_t n_wl_1_24_t n_wl_2_24_t n_wl_3_24_t n_wl_4_24_t n_wl_5_24_t n_wl_6_24_t n_wl_7_24_t n_wl_8_24_t n_wl_9_24_t n_wl_10_24_t n_wl_11_24_t n_wl_12_24_t n_wl_13_24_t n_wl_14_24_t n_wl_15_24_t
+ n_wl_16_24_t n_wl_17_24_t n_wl_18_24_t n_wl_19_24_t n_wl_20_24_t n_wl_21_24_t n_wl_22_24_t n_wl_23_24_t n_wl_24_24_t n_wl_25_24_t n_wl_26_24_t n_wl_27_24_t n_wl_28_24_t n_wl_29_24_t n_wl_30_24_t n_wl_31_24_t
+ blprechn_23 wd_23 wrena_23 wrenan_23 sae_23 dout_23
+ yseln_1_23 yseln_2_23 yseln_3_23 yseln_4_23 ysel_1_23 ysel_2_23 ysel_3_23 ysel_4_23
+ vdd vss
+ col_grp_32x4

rwd_23 wd_23 wdata_23 500
rwrena_23 wrena wrena_23 '(23+1)*4*0.288*RM5+100'
rwrenan_23 wrenan wrenan_23 '(23+1)*4*0.288*RM5+100'
rsae_23 sae sae_23 '(23+0.5)*4*0.288*RM5+100'
rblprechn_23 blprechn blprechn_23 '(23+0.5)*4*0.288*RM5+100'
rysel_1_23 ysel_1 ysel_1_23 '(23+0.5)*4*0.288*RM5+100'
rysel_2_23 ysel_2 ysel_2_23 '(23+0.5)*4*0.288*RM5+100'
rysel_3_23 ysel_3 ysel_3_23 '(23+0.5)*4*0.288*RM5+100'
rysel_4_23 ysel_4 ysel_4_23 '(23+0.5)*4*0.288*RM5+100'
ryseln_1_23 yseln_1 yseln_1_23 '(23+0.5)*4*0.288*RM5+100'
ryseln_2_23 yseln_2 yseln_2_23 '(23+0.5)*4*0.288*RM5+100'
ryseln_3_23 yseln_3 yseln_3_23 '(23+0.5)*4*0.288*RM5+100'
ryseln_4_23 yseln_4 yseln_4_23 '(23+0.5)*4*0.288*RM5+100'
cdout_23 dout_23 0 '10f'


x_col_grp_24
+ bl_l_24_1 bl_l_24_2 bl_l_24_3 bl_l_24_4
+ bl_r_24_1 bl_r_24_2 bl_r_24_3 bl_r_24_4
+ blb_l_24_1 blb_l_24_2 blb_l_24_3 blb_l_24_4
+ blb_r_24_1 blb_r_24_2 blb_r_24_3 blb_r_24_4
+ n_wl_0_24_t n_wl_1_24_t n_wl_2_24_t n_wl_3_24_t n_wl_4_24_t n_wl_5_24_t n_wl_6_24_t n_wl_7_24_t n_wl_8_24_t n_wl_9_24_t n_wl_10_24_t n_wl_11_24_t n_wl_12_24_t n_wl_13_24_t n_wl_14_24_t n_wl_15_24_t
+ n_wl_16_24_t n_wl_17_24_t n_wl_18_24_t n_wl_19_24_t n_wl_20_24_t n_wl_21_24_t n_wl_22_24_t n_wl_23_24_t n_wl_24_24_t n_wl_25_24_t n_wl_26_24_t n_wl_27_24_t n_wl_28_24_t n_wl_29_24_t n_wl_30_24_t n_wl_31_24_t
+ n_wl_0_25_t n_wl_1_25_t n_wl_2_25_t n_wl_3_25_t n_wl_4_25_t n_wl_5_25_t n_wl_6_25_t n_wl_7_25_t n_wl_8_25_t n_wl_9_25_t n_wl_10_25_t n_wl_11_25_t n_wl_12_25_t n_wl_13_25_t n_wl_14_25_t n_wl_15_25_t
+ n_wl_16_25_t n_wl_17_25_t n_wl_18_25_t n_wl_19_25_t n_wl_20_25_t n_wl_21_25_t n_wl_22_25_t n_wl_23_25_t n_wl_24_25_t n_wl_25_25_t n_wl_26_25_t n_wl_27_25_t n_wl_28_25_t n_wl_29_25_t n_wl_30_25_t n_wl_31_25_t
+ blprechn_24 wd_24 wrena_24 wrenan_24 sae_24 dout_24
+ yseln_1_24 yseln_2_24 yseln_3_24 yseln_4_24 ysel_1_24 ysel_2_24 ysel_3_24 ysel_4_24
+ vdd vss
+ col_grp_32x4

rwd_24 wd_24 wdata_24 500
rwrena_24 wrena wrena_24 '(24+1)*4*0.288*RM5+100'
rwrenan_24 wrenan wrenan_24 '(24+1)*4*0.288*RM5+100'
rsae_24 sae sae_24 '(24+0.5)*4*0.288*RM5+100'
rblprechn_24 blprechn blprechn_24 '(24+0.5)*4*0.288*RM5+100'
rysel_1_24 ysel_1 ysel_1_24 '(24+0.5)*4*0.288*RM5+100'
rysel_2_24 ysel_2 ysel_2_24 '(24+0.5)*4*0.288*RM5+100'
rysel_3_24 ysel_3 ysel_3_24 '(24+0.5)*4*0.288*RM5+100'
rysel_4_24 ysel_4 ysel_4_24 '(24+0.5)*4*0.288*RM5+100'
ryseln_1_24 yseln_1 yseln_1_24 '(24+0.5)*4*0.288*RM5+100'
ryseln_2_24 yseln_2 yseln_2_24 '(24+0.5)*4*0.288*RM5+100'
ryseln_3_24 yseln_3 yseln_3_24 '(24+0.5)*4*0.288*RM5+100'
ryseln_4_24 yseln_4 yseln_4_24 '(24+0.5)*4*0.288*RM5+100'
cdout_24 dout_24 0 '10f'


x_col_grp_25
+ bl_l_25_1 bl_l_25_2 bl_l_25_3 bl_l_25_4
+ bl_r_25_1 bl_r_25_2 bl_r_25_3 bl_r_25_4
+ blb_l_25_1 blb_l_25_2 blb_l_25_3 blb_l_25_4
+ blb_r_25_1 blb_r_25_2 blb_r_25_3 blb_r_25_4
+ n_wl_0_25_t n_wl_1_25_t n_wl_2_25_t n_wl_3_25_t n_wl_4_25_t n_wl_5_25_t n_wl_6_25_t n_wl_7_25_t n_wl_8_25_t n_wl_9_25_t n_wl_10_25_t n_wl_11_25_t n_wl_12_25_t n_wl_13_25_t n_wl_14_25_t n_wl_15_25_t
+ n_wl_16_25_t n_wl_17_25_t n_wl_18_25_t n_wl_19_25_t n_wl_20_25_t n_wl_21_25_t n_wl_22_25_t n_wl_23_25_t n_wl_24_25_t n_wl_25_25_t n_wl_26_25_t n_wl_27_25_t n_wl_28_25_t n_wl_29_25_t n_wl_30_25_t n_wl_31_25_t
+ n_wl_0_26_t n_wl_1_26_t n_wl_2_26_t n_wl_3_26_t n_wl_4_26_t n_wl_5_26_t n_wl_6_26_t n_wl_7_26_t n_wl_8_26_t n_wl_9_26_t n_wl_10_26_t n_wl_11_26_t n_wl_12_26_t n_wl_13_26_t n_wl_14_26_t n_wl_15_26_t
+ n_wl_16_26_t n_wl_17_26_t n_wl_18_26_t n_wl_19_26_t n_wl_20_26_t n_wl_21_26_t n_wl_22_26_t n_wl_23_26_t n_wl_24_26_t n_wl_25_26_t n_wl_26_26_t n_wl_27_26_t n_wl_28_26_t n_wl_29_26_t n_wl_30_26_t n_wl_31_26_t
+ blprechn_25 wd_25 wrena_25 wrenan_25 sae_25 dout_25
+ yseln_1_25 yseln_2_25 yseln_3_25 yseln_4_25 ysel_1_25 ysel_2_25 ysel_3_25 ysel_4_25
+ vdd vss
+ col_grp_32x4

rwd_25 wd_25 wdata_25 500
rwrena_25 wrena wrena_25 '(25+1)*4*0.288*RM5+100'
rwrenan_25 wrenan wrenan_25 '(25+1)*4*0.288*RM5+100'
rsae_25 sae sae_25 '(25+0.5)*4*0.288*RM5+100'
rblprechn_25 blprechn blprechn_25 '(25+0.5)*4*0.288*RM5+100'
rysel_1_25 ysel_1 ysel_1_25 '(25+0.5)*4*0.288*RM5+100'
rysel_2_25 ysel_2 ysel_2_25 '(25+0.5)*4*0.288*RM5+100'
rysel_3_25 ysel_3 ysel_3_25 '(25+0.5)*4*0.288*RM5+100'
rysel_4_25 ysel_4 ysel_4_25 '(25+0.5)*4*0.288*RM5+100'
ryseln_1_25 yseln_1 yseln_1_25 '(25+0.5)*4*0.288*RM5+100'
ryseln_2_25 yseln_2 yseln_2_25 '(25+0.5)*4*0.288*RM5+100'
ryseln_3_25 yseln_3 yseln_3_25 '(25+0.5)*4*0.288*RM5+100'
ryseln_4_25 yseln_4 yseln_4_25 '(25+0.5)*4*0.288*RM5+100'
cdout_25 dout_25 0 '10f'


x_col_grp_26
+ bl_l_26_1 bl_l_26_2 bl_l_26_3 bl_l_26_4
+ bl_r_26_1 bl_r_26_2 bl_r_26_3 bl_r_26_4
+ blb_l_26_1 blb_l_26_2 blb_l_26_3 blb_l_26_4
+ blb_r_26_1 blb_r_26_2 blb_r_26_3 blb_r_26_4
+ n_wl_0_26_t n_wl_1_26_t n_wl_2_26_t n_wl_3_26_t n_wl_4_26_t n_wl_5_26_t n_wl_6_26_t n_wl_7_26_t n_wl_8_26_t n_wl_9_26_t n_wl_10_26_t n_wl_11_26_t n_wl_12_26_t n_wl_13_26_t n_wl_14_26_t n_wl_15_26_t
+ n_wl_16_26_t n_wl_17_26_t n_wl_18_26_t n_wl_19_26_t n_wl_20_26_t n_wl_21_26_t n_wl_22_26_t n_wl_23_26_t n_wl_24_26_t n_wl_25_26_t n_wl_26_26_t n_wl_27_26_t n_wl_28_26_t n_wl_29_26_t n_wl_30_26_t n_wl_31_26_t
+ n_wl_0_27_t n_wl_1_27_t n_wl_2_27_t n_wl_3_27_t n_wl_4_27_t n_wl_5_27_t n_wl_6_27_t n_wl_7_27_t n_wl_8_27_t n_wl_9_27_t n_wl_10_27_t n_wl_11_27_t n_wl_12_27_t n_wl_13_27_t n_wl_14_27_t n_wl_15_27_t
+ n_wl_16_27_t n_wl_17_27_t n_wl_18_27_t n_wl_19_27_t n_wl_20_27_t n_wl_21_27_t n_wl_22_27_t n_wl_23_27_t n_wl_24_27_t n_wl_25_27_t n_wl_26_27_t n_wl_27_27_t n_wl_28_27_t n_wl_29_27_t n_wl_30_27_t n_wl_31_27_t
+ blprechn_26 wd_26 wrena_26 wrenan_26 sae_26 dout_26
+ yseln_1_26 yseln_2_26 yseln_3_26 yseln_4_26 ysel_1_26 ysel_2_26 ysel_3_26 ysel_4_26
+ vdd vss
+ col_grp_32x4

rwd_26 wd_26 wdata_26 500
rwrena_26 wrena wrena_26 '(26+1)*4*0.288*RM5+100'
rwrenan_26 wrenan wrenan_26 '(26+1)*4*0.288*RM5+100'
rsae_26 sae sae_26 '(26+0.5)*4*0.288*RM5+100'
rblprechn_26 blprechn blprechn_26 '(26+0.5)*4*0.288*RM5+100'
rysel_1_26 ysel_1 ysel_1_26 '(26+0.5)*4*0.288*RM5+100'
rysel_2_26 ysel_2 ysel_2_26 '(26+0.5)*4*0.288*RM5+100'
rysel_3_26 ysel_3 ysel_3_26 '(26+0.5)*4*0.288*RM5+100'
rysel_4_26 ysel_4 ysel_4_26 '(26+0.5)*4*0.288*RM5+100'
ryseln_1_26 yseln_1 yseln_1_26 '(26+0.5)*4*0.288*RM5+100'
ryseln_2_26 yseln_2 yseln_2_26 '(26+0.5)*4*0.288*RM5+100'
ryseln_3_26 yseln_3 yseln_3_26 '(26+0.5)*4*0.288*RM5+100'
ryseln_4_26 yseln_4 yseln_4_26 '(26+0.5)*4*0.288*RM5+100'
cdout_26 dout_26 0 '10f'


x_col_grp_27
+ bl_l_27_1 bl_l_27_2 bl_l_27_3 bl_l_27_4
+ bl_r_27_1 bl_r_27_2 bl_r_27_3 bl_r_27_4
+ blb_l_27_1 blb_l_27_2 blb_l_27_3 blb_l_27_4
+ blb_r_27_1 blb_r_27_2 blb_r_27_3 blb_r_27_4
+ n_wl_0_27_t n_wl_1_27_t n_wl_2_27_t n_wl_3_27_t n_wl_4_27_t n_wl_5_27_t n_wl_6_27_t n_wl_7_27_t n_wl_8_27_t n_wl_9_27_t n_wl_10_27_t n_wl_11_27_t n_wl_12_27_t n_wl_13_27_t n_wl_14_27_t n_wl_15_27_t
+ n_wl_16_27_t n_wl_17_27_t n_wl_18_27_t n_wl_19_27_t n_wl_20_27_t n_wl_21_27_t n_wl_22_27_t n_wl_23_27_t n_wl_24_27_t n_wl_25_27_t n_wl_26_27_t n_wl_27_27_t n_wl_28_27_t n_wl_29_27_t n_wl_30_27_t n_wl_31_27_t
+ n_wl_0_28_t n_wl_1_28_t n_wl_2_28_t n_wl_3_28_t n_wl_4_28_t n_wl_5_28_t n_wl_6_28_t n_wl_7_28_t n_wl_8_28_t n_wl_9_28_t n_wl_10_28_t n_wl_11_28_t n_wl_12_28_t n_wl_13_28_t n_wl_14_28_t n_wl_15_28_t
+ n_wl_16_28_t n_wl_17_28_t n_wl_18_28_t n_wl_19_28_t n_wl_20_28_t n_wl_21_28_t n_wl_22_28_t n_wl_23_28_t n_wl_24_28_t n_wl_25_28_t n_wl_26_28_t n_wl_27_28_t n_wl_28_28_t n_wl_29_28_t n_wl_30_28_t n_wl_31_28_t
+ blprechn_27 wd_27 wrena_27 wrenan_27 sae_27 dout_27
+ yseln_1_27 yseln_2_27 yseln_3_27 yseln_4_27 ysel_1_27 ysel_2_27 ysel_3_27 ysel_4_27
+ vdd vss
+ col_grp_32x4

rwd_27 wd_27 wdata_27 500
rwrena_27 wrena wrena_27 '(27+1)*4*0.288*RM5+100'
rwrenan_27 wrenan wrenan_27 '(27+1)*4*0.288*RM5+100'
rsae_27 sae sae_27 '(27+0.5)*4*0.288*RM5+100'
rblprechn_27 blprechn blprechn_27 '(27+0.5)*4*0.288*RM5+100'
rysel_1_27 ysel_1 ysel_1_27 '(27+0.5)*4*0.288*RM5+100'
rysel_2_27 ysel_2 ysel_2_27 '(27+0.5)*4*0.288*RM5+100'
rysel_3_27 ysel_3 ysel_3_27 '(27+0.5)*4*0.288*RM5+100'
rysel_4_27 ysel_4 ysel_4_27 '(27+0.5)*4*0.288*RM5+100'
ryseln_1_27 yseln_1 yseln_1_27 '(27+0.5)*4*0.288*RM5+100'
ryseln_2_27 yseln_2 yseln_2_27 '(27+0.5)*4*0.288*RM5+100'
ryseln_3_27 yseln_3 yseln_3_27 '(27+0.5)*4*0.288*RM5+100'
ryseln_4_27 yseln_4 yseln_4_27 '(27+0.5)*4*0.288*RM5+100'
cdout_27 dout_27 0 '10f'


x_col_grp_28
+ bl_l_28_1 bl_l_28_2 bl_l_28_3 bl_l_28_4
+ bl_r_28_1 bl_r_28_2 bl_r_28_3 bl_r_28_4
+ blb_l_28_1 blb_l_28_2 blb_l_28_3 blb_l_28_4
+ blb_r_28_1 blb_r_28_2 blb_r_28_3 blb_r_28_4
+ n_wl_0_28_t n_wl_1_28_t n_wl_2_28_t n_wl_3_28_t n_wl_4_28_t n_wl_5_28_t n_wl_6_28_t n_wl_7_28_t n_wl_8_28_t n_wl_9_28_t n_wl_10_28_t n_wl_11_28_t n_wl_12_28_t n_wl_13_28_t n_wl_14_28_t n_wl_15_28_t
+ n_wl_16_28_t n_wl_17_28_t n_wl_18_28_t n_wl_19_28_t n_wl_20_28_t n_wl_21_28_t n_wl_22_28_t n_wl_23_28_t n_wl_24_28_t n_wl_25_28_t n_wl_26_28_t n_wl_27_28_t n_wl_28_28_t n_wl_29_28_t n_wl_30_28_t n_wl_31_28_t
+ n_wl_0_29_t n_wl_1_29_t n_wl_2_29_t n_wl_3_29_t n_wl_4_29_t n_wl_5_29_t n_wl_6_29_t n_wl_7_29_t n_wl_8_29_t n_wl_9_29_t n_wl_10_29_t n_wl_11_29_t n_wl_12_29_t n_wl_13_29_t n_wl_14_29_t n_wl_15_29_t
+ n_wl_16_29_t n_wl_17_29_t n_wl_18_29_t n_wl_19_29_t n_wl_20_29_t n_wl_21_29_t n_wl_22_29_t n_wl_23_29_t n_wl_24_29_t n_wl_25_29_t n_wl_26_29_t n_wl_27_29_t n_wl_28_29_t n_wl_29_29_t n_wl_30_29_t n_wl_31_29_t
+ blprechn_28 wd_28 wrena_28 wrenan_28 sae_28 dout_28
+ yseln_1_28 yseln_2_28 yseln_3_28 yseln_4_28 ysel_1_28 ysel_2_28 ysel_3_28 ysel_4_28
+ vdd vss
+ col_grp_32x4

rwd_28 wd_28 wdata_28 500
rwrena_28 wrena wrena_28 '(28+1)*4*0.288*RM5+100'
rwrenan_28 wrenan wrenan_28 '(28+1)*4*0.288*RM5+100'
rsae_28 sae sae_28 '(28+0.5)*4*0.288*RM5+100'
rblprechn_28 blprechn blprechn_28 '(28+0.5)*4*0.288*RM5+100'
rysel_1_28 ysel_1 ysel_1_28 '(28+0.5)*4*0.288*RM5+100'
rysel_2_28 ysel_2 ysel_2_28 '(28+0.5)*4*0.288*RM5+100'
rysel_3_28 ysel_3 ysel_3_28 '(28+0.5)*4*0.288*RM5+100'
rysel_4_28 ysel_4 ysel_4_28 '(28+0.5)*4*0.288*RM5+100'
ryseln_1_28 yseln_1 yseln_1_28 '(28+0.5)*4*0.288*RM5+100'
ryseln_2_28 yseln_2 yseln_2_28 '(28+0.5)*4*0.288*RM5+100'
ryseln_3_28 yseln_3 yseln_3_28 '(28+0.5)*4*0.288*RM5+100'
ryseln_4_28 yseln_4 yseln_4_28 '(28+0.5)*4*0.288*RM5+100'
cdout_28 dout_28 0 '10f'


x_col_grp_29
+ bl_l_29_1 bl_l_29_2 bl_l_29_3 bl_l_29_4
+ bl_r_29_1 bl_r_29_2 bl_r_29_3 bl_r_29_4
+ blb_l_29_1 blb_l_29_2 blb_l_29_3 blb_l_29_4
+ blb_r_29_1 blb_r_29_2 blb_r_29_3 blb_r_29_4
+ n_wl_0_29_t n_wl_1_29_t n_wl_2_29_t n_wl_3_29_t n_wl_4_29_t n_wl_5_29_t n_wl_6_29_t n_wl_7_29_t n_wl_8_29_t n_wl_9_29_t n_wl_10_29_t n_wl_11_29_t n_wl_12_29_t n_wl_13_29_t n_wl_14_29_t n_wl_15_29_t
+ n_wl_16_29_t n_wl_17_29_t n_wl_18_29_t n_wl_19_29_t n_wl_20_29_t n_wl_21_29_t n_wl_22_29_t n_wl_23_29_t n_wl_24_29_t n_wl_25_29_t n_wl_26_29_t n_wl_27_29_t n_wl_28_29_t n_wl_29_29_t n_wl_30_29_t n_wl_31_29_t
+ n_wl_0_30_t n_wl_1_30_t n_wl_2_30_t n_wl_3_30_t n_wl_4_30_t n_wl_5_30_t n_wl_6_30_t n_wl_7_30_t n_wl_8_30_t n_wl_9_30_t n_wl_10_30_t n_wl_11_30_t n_wl_12_30_t n_wl_13_30_t n_wl_14_30_t n_wl_15_30_t
+ n_wl_16_30_t n_wl_17_30_t n_wl_18_30_t n_wl_19_30_t n_wl_20_30_t n_wl_21_30_t n_wl_22_30_t n_wl_23_30_t n_wl_24_30_t n_wl_25_30_t n_wl_26_30_t n_wl_27_30_t n_wl_28_30_t n_wl_29_30_t n_wl_30_30_t n_wl_31_30_t
+ blprechn_29 wd_29 wrena_29 wrenan_29 sae_29 dout_29
+ yseln_1_29 yseln_2_29 yseln_3_29 yseln_4_29 ysel_1_29 ysel_2_29 ysel_3_29 ysel_4_29
+ vdd vss
+ col_grp_32x4

rwd_29 wd_29 wdata_29 500
rwrena_29 wrena wrena_29 '(29+1)*4*0.288*RM5+100'
rwrenan_29 wrenan wrenan_29 '(29+1)*4*0.288*RM5+100'
rsae_29 sae sae_29 '(29+0.5)*4*0.288*RM5+100'
rblprechn_29 blprechn blprechn_29 '(29+0.5)*4*0.288*RM5+100'
rysel_1_29 ysel_1 ysel_1_29 '(29+0.5)*4*0.288*RM5+100'
rysel_2_29 ysel_2 ysel_2_29 '(29+0.5)*4*0.288*RM5+100'
rysel_3_29 ysel_3 ysel_3_29 '(29+0.5)*4*0.288*RM5+100'
rysel_4_29 ysel_4 ysel_4_29 '(29+0.5)*4*0.288*RM5+100'
ryseln_1_29 yseln_1 yseln_1_29 '(29+0.5)*4*0.288*RM5+100'
ryseln_2_29 yseln_2 yseln_2_29 '(29+0.5)*4*0.288*RM5+100'
ryseln_3_29 yseln_3 yseln_3_29 '(29+0.5)*4*0.288*RM5+100'
ryseln_4_29 yseln_4 yseln_4_29 '(29+0.5)*4*0.288*RM5+100'
cdout_29 dout_29 0 '10f'


x_col_grp_30
+ bl_l_30_1 bl_l_30_2 bl_l_30_3 bl_l_30_4
+ bl_r_30_1 bl_r_30_2 bl_r_30_3 bl_r_30_4
+ blb_l_30_1 blb_l_30_2 blb_l_30_3 blb_l_30_4
+ blb_r_30_1 blb_r_30_2 blb_r_30_3 blb_r_30_4
+ n_wl_0_30_t n_wl_1_30_t n_wl_2_30_t n_wl_3_30_t n_wl_4_30_t n_wl_5_30_t n_wl_6_30_t n_wl_7_30_t n_wl_8_30_t n_wl_9_30_t n_wl_10_30_t n_wl_11_30_t n_wl_12_30_t n_wl_13_30_t n_wl_14_30_t n_wl_15_30_t
+ n_wl_16_30_t n_wl_17_30_t n_wl_18_30_t n_wl_19_30_t n_wl_20_30_t n_wl_21_30_t n_wl_22_30_t n_wl_23_30_t n_wl_24_30_t n_wl_25_30_t n_wl_26_30_t n_wl_27_30_t n_wl_28_30_t n_wl_29_30_t n_wl_30_30_t n_wl_31_30_t
+ n_wl_0_31_t n_wl_1_31_t n_wl_2_31_t n_wl_3_31_t n_wl_4_31_t n_wl_5_31_t n_wl_6_31_t n_wl_7_31_t n_wl_8_31_t n_wl_9_31_t n_wl_10_31_t n_wl_11_31_t n_wl_12_31_t n_wl_13_31_t n_wl_14_31_t n_wl_15_31_t
+ n_wl_16_31_t n_wl_17_31_t n_wl_18_31_t n_wl_19_31_t n_wl_20_31_t n_wl_21_31_t n_wl_22_31_t n_wl_23_31_t n_wl_24_31_t n_wl_25_31_t n_wl_26_31_t n_wl_27_31_t n_wl_28_31_t n_wl_29_31_t n_wl_30_31_t n_wl_31_31_t
+ blprechn_30 wd_30 wrena_30 wrenan_30 sae_30 dout_30
+ yseln_1_30 yseln_2_30 yseln_3_30 yseln_4_30 ysel_1_30 ysel_2_30 ysel_3_30 ysel_4_30
+ vdd vss
+ col_grp_32x4

rwd_30 wd_30 wdata_30 500
rwrena_30 wrena wrena_30 '(30+1)*4*0.288*RM5+100'
rwrenan_30 wrenan wrenan_30 '(30+1)*4*0.288*RM5+100'
rsae_30 sae sae_30 '(30+0.5)*4*0.288*RM5+100'
rblprechn_30 blprechn blprechn_30 '(30+0.5)*4*0.288*RM5+100'
rysel_1_30 ysel_1 ysel_1_30 '(30+0.5)*4*0.288*RM5+100'
rysel_2_30 ysel_2 ysel_2_30 '(30+0.5)*4*0.288*RM5+100'
rysel_3_30 ysel_3 ysel_3_30 '(30+0.5)*4*0.288*RM5+100'
rysel_4_30 ysel_4 ysel_4_30 '(30+0.5)*4*0.288*RM5+100'
ryseln_1_30 yseln_1 yseln_1_30 '(30+0.5)*4*0.288*RM5+100'
ryseln_2_30 yseln_2 yseln_2_30 '(30+0.5)*4*0.288*RM5+100'
ryseln_3_30 yseln_3 yseln_3_30 '(30+0.5)*4*0.288*RM5+100'
ryseln_4_30 yseln_4 yseln_4_30 '(30+0.5)*4*0.288*RM5+100'
cdout_30 dout_30 0 '10f'


x_col_grp_31
+ bl_l_31_1 bl_l_31_2 bl_l_31_3 bl_l_31_4
+ bl_r_31_1 bl_r_31_2 bl_r_31_3 bl_r_31_4
+ blb_l_31_1 blb_l_31_2 blb_l_31_3 blb_l_31_4
+ blb_r_31_1 blb_r_31_2 blb_r_31_3 blb_r_31_4
+ n_wl_0_31_t n_wl_1_31_t n_wl_2_31_t n_wl_3_31_t n_wl_4_31_t n_wl_5_31_t n_wl_6_31_t n_wl_7_31_t n_wl_8_31_t n_wl_9_31_t n_wl_10_31_t n_wl_11_31_t n_wl_12_31_t n_wl_13_31_t n_wl_14_31_t n_wl_15_31_t
+ n_wl_16_31_t n_wl_17_31_t n_wl_18_31_t n_wl_19_31_t n_wl_20_31_t n_wl_21_31_t n_wl_22_31_t n_wl_23_31_t n_wl_24_31_t n_wl_25_31_t n_wl_26_31_t n_wl_27_31_t n_wl_28_31_t n_wl_29_31_t n_wl_30_31_t n_wl_31_31_t
+ wl_0_con1 wl_1_con1 wl_2_con1 wl_3_con1 wl_4_con1 wl_5_con1 wl_6_con1 wl_7_con1 wl_8_con1 wl_9_con1 wl_10_con1 wl_11_con1 wl_12_con1 wl_13_con1 wl_14_con1 wl_15_con1
+ wl_16_con1 wl_17_con1 wl_18_con1 wl_19_con1 wl_20_con1 wl_21_con1 wl_22_con1 wl_23_con1 wl_24_con1 wl_25_con1 wl_26_con1 wl_27_con1 wl_28_con1 wl_29_con1 wl_30_con1 wl_31_con1
+ blprechn_31 wd_31 wrena_31 wrenan_31 sae_31 dout_31
+ yseln_1_31 yseln_2_31 yseln_3_31 yseln_4_31 ysel_1_31 ysel_2_31 ysel_3_31 ysel_4_31
+ vdd vss
+ col_grp_32x4

rwd_31 wd_31 wdata_31 500
rwrena_31 wrena wrena_31 '(31+1)*4*0.288*RM5+100'
rwrenan_31 wrenan wrenan_31 '(31+1)*4*0.288*RM5+100'
rsae_31 sae sae_31 '(31+0.5)*4*0.288*RM5+100'
rblprechn_31 blprechn blprechn_31 '(31+0.5)*4*0.288*RM5+100'
rysel_1_31 ysel_1 ysel_1_31 '(31+0.5)*4*0.288*RM5+100'
rysel_2_31 ysel_2 ysel_2_31 '(31+0.5)*4*0.288*RM5+100'
rysel_3_31 ysel_3 ysel_3_31 '(31+0.5)*4*0.288*RM5+100'
rysel_4_31 ysel_4 ysel_4_31 '(31+0.5)*4*0.288*RM5+100'
ryseln_1_31 yseln_1 yseln_1_31 '(31+0.5)*4*0.288*RM5+100'
ryseln_2_31 yseln_2 yseln_2_31 '(31+0.5)*4*0.288*RM5+100'
ryseln_3_31 yseln_3 yseln_3_31 '(31+0.5)*4*0.288*RM5+100'
ryseln_4_31 yseln_4 yseln_4_31 '(31+0.5)*4*0.288*RM5+100'
cdout_31 dout_31 0 '10f'




x_col_grp_32
+ bl_l_32_1 bl_l_32_2 bl_l_32_3 bl_l_32_4
+ bl_r_32_1 bl_r_32_2 bl_r_32_3 bl_r_32_4
+ blb_l_32_1 blb_l_32_2 blb_l_32_3 blb_l_32_4
+ blb_r_32_1 blb_r_32_2 blb_r_32_3 blb_r_32_4
+ wl_0_con2 wl_1_con2 wl_2_con2 wl_3_con2 wl_4_con2 wl_5_con2 wl_6_con2 wl_7_con2 wl_8_con2 wl_9_con2 wl_10_con2 wl_11_con2 wl_12_con2 wl_13_con2 wl_14_con2 wl_15_con2
+ wl_16_con2 wl_17_con2 wl_18_con2 wl_19_con2 wl_20_con2 wl_21_con2 wl_22_con2 wl_23_con2 wl_24_con2 wl_25_con2 wl_26_con2 wl_27_con2 wl_28_con2 wl_29_con2 wl_30_con2 wl_31_con2
+ n_wl_0_33_t n_wl_1_33_t n_wl_2_33_t n_wl_3_33_t n_wl_4_33_t n_wl_5_33_t n_wl_6_33_t n_wl_7_33_t n_wl_8_33_t n_wl_9_33_t n_wl_10_33_t n_wl_11_33_t n_wl_12_33_t n_wl_13_33_t n_wl_14_33_t n_wl_15_33_t
+ n_wl_16_33_t n_wl_17_33_t n_wl_18_33_t n_wl_19_33_t n_wl_20_33_t n_wl_21_33_t n_wl_22_33_t n_wl_23_33_t n_wl_24_33_t n_wl_25_33_t n_wl_26_33_t n_wl_27_33_t n_wl_28_33_t n_wl_29_33_t n_wl_30_33_t n_wl_31_33_t
+ blprechn_32 wd_32 wrena_32 wrenan_32 sae_32 dout_32
+ yseln_1_32 yseln_2_32 yseln_3_32 yseln_4_32 ysel_1_32 ysel_2_32 ysel_3_32 ysel_4_32
+ vdd vss
+ col_grp_32x4

rwd_32 wd_32 wdata_32 500
rwrena_32 wrena wrena_32 '(32+1)*4*0.288*RM5+100'
rwrenan_32 wrenan wrenan_32 '(32+1)*4*0.288*RM5+100'
rsae_32 sae sae_32 '(32+0.5)*4*0.288*RM5+100'
rblprechn_32 blprechn blprechn_32 '(32+0.5)*4*0.288*RM5+100'
rysel_1_32 ysel_1 ysel_1_32 '(32+0.5)*4*0.288*RM5+100'
rysel_2_32 ysel_2 ysel_2_32 '(32+0.5)*4*0.288*RM5+100'
rysel_3_32 ysel_3 ysel_3_32 '(32+0.5)*4*0.288*RM5+100'
rysel_4_32 ysel_4 ysel_4_32 '(32+0.5)*4*0.288*RM5+100'
ryseln_1_32 yseln_1 yseln_1_32 '(32+0.5)*4*0.288*RM5+100'
ryseln_2_32 yseln_2 yseln_2_32 '(32+0.5)*4*0.288*RM5+100'
ryseln_3_32 yseln_3 yseln_3_32 '(32+0.5)*4*0.288*RM5+100'
ryseln_4_32 yseln_4 yseln_4_32 '(32+0.5)*4*0.288*RM5+100'
cdout_32 dout_32 0 '10f'


x_col_grp_33
+ bl_l_33_1 bl_l_33_2 bl_l_33_3 bl_l_33_4
+ bl_r_33_1 bl_r_33_2 bl_r_33_3 bl_r_33_4
+ blb_l_33_1 blb_l_33_2 blb_l_33_3 blb_l_33_4
+ blb_r_33_1 blb_r_33_2 blb_r_33_3 blb_r_33_4
+ n_wl_0_33_t n_wl_1_33_t n_wl_2_33_t n_wl_3_33_t n_wl_4_33_t n_wl_5_33_t n_wl_6_33_t n_wl_7_33_t n_wl_8_33_t n_wl_9_33_t n_wl_10_33_t n_wl_11_33_t n_wl_12_33_t n_wl_13_33_t n_wl_14_33_t n_wl_15_33_t
+ n_wl_16_33_t n_wl_17_33_t n_wl_18_33_t n_wl_19_33_t n_wl_20_33_t n_wl_21_33_t n_wl_22_33_t n_wl_23_33_t n_wl_24_33_t n_wl_25_33_t n_wl_26_33_t n_wl_27_33_t n_wl_28_33_t n_wl_29_33_t n_wl_30_33_t n_wl_31_33_t
+ n_wl_0_34_t n_wl_1_34_t n_wl_2_34_t n_wl_3_34_t n_wl_4_34_t n_wl_5_34_t n_wl_6_34_t n_wl_7_34_t n_wl_8_34_t n_wl_9_34_t n_wl_10_34_t n_wl_11_34_t n_wl_12_34_t n_wl_13_34_t n_wl_14_34_t n_wl_15_34_t
+ n_wl_16_34_t n_wl_17_34_t n_wl_18_34_t n_wl_19_34_t n_wl_20_34_t n_wl_21_34_t n_wl_22_34_t n_wl_23_34_t n_wl_24_34_t n_wl_25_34_t n_wl_26_34_t n_wl_27_34_t n_wl_28_34_t n_wl_29_34_t n_wl_30_34_t n_wl_31_34_t
+ blprechn_33 wd_33 wrena_33 wrenan_33 sae_33 dout_33
+ yseln_1_33 yseln_2_33 yseln_3_33 yseln_4_33 ysel_1_33 ysel_2_33 ysel_3_33 ysel_4_33
+ vdd vss
+ col_grp_32x4

rwd_33 wd_33 wdata_33 500
rwrena_33 wrena wrena_33 '(33+1)*4*0.288*RM5+100'
rwrenan_33 wrenan wrenan_33 '(33+1)*4*0.288*RM5+100'
rsae_33 sae sae_33 '(33+0.5)*4*0.288*RM5+100'
rblprechn_33 blprechn blprechn_33 '(33+0.5)*4*0.288*RM5+100'
rysel_1_33 ysel_1 ysel_1_33 '(33+0.5)*4*0.288*RM5+100'
rysel_2_33 ysel_2 ysel_2_33 '(33+0.5)*4*0.288*RM5+100'
rysel_3_33 ysel_3 ysel_3_33 '(33+0.5)*4*0.288*RM5+100'
rysel_4_33 ysel_4 ysel_4_33 '(33+0.5)*4*0.288*RM5+100'
ryseln_1_33 yseln_1 yseln_1_33 '(33+0.5)*4*0.288*RM5+100'
ryseln_2_33 yseln_2 yseln_2_33 '(33+0.5)*4*0.288*RM5+100'
ryseln_3_33 yseln_3 yseln_3_33 '(33+0.5)*4*0.288*RM5+100'
ryseln_4_33 yseln_4 yseln_4_33 '(33+0.5)*4*0.288*RM5+100'
cdout_33 dout_33 0 '10f'


x_col_grp_34
+ bl_l_34_1 bl_l_34_2 bl_l_34_3 bl_l_34_4
+ bl_r_34_1 bl_r_34_2 bl_r_34_3 bl_r_34_4
+ blb_l_34_1 blb_l_34_2 blb_l_34_3 blb_l_34_4
+ blb_r_34_1 blb_r_34_2 blb_r_34_3 blb_r_34_4
+ n_wl_0_34_t n_wl_1_34_t n_wl_2_34_t n_wl_3_34_t n_wl_4_34_t n_wl_5_34_t n_wl_6_34_t n_wl_7_34_t n_wl_8_34_t n_wl_9_34_t n_wl_10_34_t n_wl_11_34_t n_wl_12_34_t n_wl_13_34_t n_wl_14_34_t n_wl_15_34_t
+ n_wl_16_34_t n_wl_17_34_t n_wl_18_34_t n_wl_19_34_t n_wl_20_34_t n_wl_21_34_t n_wl_22_34_t n_wl_23_34_t n_wl_24_34_t n_wl_25_34_t n_wl_26_34_t n_wl_27_34_t n_wl_28_34_t n_wl_29_34_t n_wl_30_34_t n_wl_31_34_t
+ n_wl_0_35_t n_wl_1_35_t n_wl_2_35_t n_wl_3_35_t n_wl_4_35_t n_wl_5_35_t n_wl_6_35_t n_wl_7_35_t n_wl_8_35_t n_wl_9_35_t n_wl_10_35_t n_wl_11_35_t n_wl_12_35_t n_wl_13_35_t n_wl_14_35_t n_wl_15_35_t
+ n_wl_16_35_t n_wl_17_35_t n_wl_18_35_t n_wl_19_35_t n_wl_20_35_t n_wl_21_35_t n_wl_22_35_t n_wl_23_35_t n_wl_24_35_t n_wl_25_35_t n_wl_26_35_t n_wl_27_35_t n_wl_28_35_t n_wl_29_35_t n_wl_30_35_t n_wl_31_35_t
+ blprechn_34 wd_34 wrena_34 wrenan_34 sae_34 dout_34
+ yseln_1_34 yseln_2_34 yseln_3_34 yseln_4_34 ysel_1_34 ysel_2_34 ysel_3_34 ysel_4_34
+ vdd vss
+ col_grp_32x4

rwd_34 wd_34 wdata_34 500
rwrena_34 wrena wrena_34 '(34+1)*4*0.288*RM5+100'
rwrenan_34 wrenan wrenan_34 '(34+1)*4*0.288*RM5+100'
rsae_34 sae sae_34 '(34+0.5)*4*0.288*RM5+100'
rblprechn_34 blprechn blprechn_34 '(34+0.5)*4*0.288*RM5+100'
rysel_1_34 ysel_1 ysel_1_34 '(34+0.5)*4*0.288*RM5+100'
rysel_2_34 ysel_2 ysel_2_34 '(34+0.5)*4*0.288*RM5+100'
rysel_3_34 ysel_3 ysel_3_34 '(34+0.5)*4*0.288*RM5+100'
rysel_4_34 ysel_4 ysel_4_34 '(34+0.5)*4*0.288*RM5+100'
ryseln_1_34 yseln_1 yseln_1_34 '(34+0.5)*4*0.288*RM5+100'
ryseln_2_34 yseln_2 yseln_2_34 '(34+0.5)*4*0.288*RM5+100'
ryseln_3_34 yseln_3 yseln_3_34 '(34+0.5)*4*0.288*RM5+100'
ryseln_4_34 yseln_4 yseln_4_34 '(34+0.5)*4*0.288*RM5+100'
cdout_34 dout_34 0 '10f'


x_col_grp_35
+ bl_l_35_1 bl_l_35_2 bl_l_35_3 bl_l_35_4
+ bl_r_35_1 bl_r_35_2 bl_r_35_3 bl_r_35_4
+ blb_l_35_1 blb_l_35_2 blb_l_35_3 blb_l_35_4
+ blb_r_35_1 blb_r_35_2 blb_r_35_3 blb_r_35_4
+ n_wl_0_35_t n_wl_1_35_t n_wl_2_35_t n_wl_3_35_t n_wl_4_35_t n_wl_5_35_t n_wl_6_35_t n_wl_7_35_t n_wl_8_35_t n_wl_9_35_t n_wl_10_35_t n_wl_11_35_t n_wl_12_35_t n_wl_13_35_t n_wl_14_35_t n_wl_15_35_t
+ n_wl_16_35_t n_wl_17_35_t n_wl_18_35_t n_wl_19_35_t n_wl_20_35_t n_wl_21_35_t n_wl_22_35_t n_wl_23_35_t n_wl_24_35_t n_wl_25_35_t n_wl_26_35_t n_wl_27_35_t n_wl_28_35_t n_wl_29_35_t n_wl_30_35_t n_wl_31_35_t
+ n_wl_0_36_t n_wl_1_36_t n_wl_2_36_t n_wl_3_36_t n_wl_4_36_t n_wl_5_36_t n_wl_6_36_t n_wl_7_36_t n_wl_8_36_t n_wl_9_36_t n_wl_10_36_t n_wl_11_36_t n_wl_12_36_t n_wl_13_36_t n_wl_14_36_t n_wl_15_36_t
+ n_wl_16_36_t n_wl_17_36_t n_wl_18_36_t n_wl_19_36_t n_wl_20_36_t n_wl_21_36_t n_wl_22_36_t n_wl_23_36_t n_wl_24_36_t n_wl_25_36_t n_wl_26_36_t n_wl_27_36_t n_wl_28_36_t n_wl_29_36_t n_wl_30_36_t n_wl_31_36_t
+ blprechn_35 wd_35 wrena_35 wrenan_35 sae_35 dout_35
+ yseln_1_35 yseln_2_35 yseln_3_35 yseln_4_35 ysel_1_35 ysel_2_35 ysel_3_35 ysel_4_35
+ vdd vss
+ col_grp_32x4

rwd_35 wd_35 wdata_35 500
rwrena_35 wrena wrena_35 '(35+1)*4*0.288*RM5+100'
rwrenan_35 wrenan wrenan_35 '(35+1)*4*0.288*RM5+100'
rsae_35 sae sae_35 '(35+0.5)*4*0.288*RM5+100'
rblprechn_35 blprechn blprechn_35 '(35+0.5)*4*0.288*RM5+100'
rysel_1_35 ysel_1 ysel_1_35 '(35+0.5)*4*0.288*RM5+100'
rysel_2_35 ysel_2 ysel_2_35 '(35+0.5)*4*0.288*RM5+100'
rysel_3_35 ysel_3 ysel_3_35 '(35+0.5)*4*0.288*RM5+100'
rysel_4_35 ysel_4 ysel_4_35 '(35+0.5)*4*0.288*RM5+100'
ryseln_1_35 yseln_1 yseln_1_35 '(35+0.5)*4*0.288*RM5+100'
ryseln_2_35 yseln_2 yseln_2_35 '(35+0.5)*4*0.288*RM5+100'
ryseln_3_35 yseln_3 yseln_3_35 '(35+0.5)*4*0.288*RM5+100'
ryseln_4_35 yseln_4 yseln_4_35 '(35+0.5)*4*0.288*RM5+100'
cdout_35 dout_35 0 '10f'


x_col_grp_36
+ bl_l_36_1 bl_l_36_2 bl_l_36_3 bl_l_36_4
+ bl_r_36_1 bl_r_36_2 bl_r_36_3 bl_r_36_4
+ blb_l_36_1 blb_l_36_2 blb_l_36_3 blb_l_36_4
+ blb_r_36_1 blb_r_36_2 blb_r_36_3 blb_r_36_4
+ n_wl_0_36_t n_wl_1_36_t n_wl_2_36_t n_wl_3_36_t n_wl_4_36_t n_wl_5_36_t n_wl_6_36_t n_wl_7_36_t n_wl_8_36_t n_wl_9_36_t n_wl_10_36_t n_wl_11_36_t n_wl_12_36_t n_wl_13_36_t n_wl_14_36_t n_wl_15_36_t
+ n_wl_16_36_t n_wl_17_36_t n_wl_18_36_t n_wl_19_36_t n_wl_20_36_t n_wl_21_36_t n_wl_22_36_t n_wl_23_36_t n_wl_24_36_t n_wl_25_36_t n_wl_26_36_t n_wl_27_36_t n_wl_28_36_t n_wl_29_36_t n_wl_30_36_t n_wl_31_36_t
+ n_wl_0_37_t n_wl_1_37_t n_wl_2_37_t n_wl_3_37_t n_wl_4_37_t n_wl_5_37_t n_wl_6_37_t n_wl_7_37_t n_wl_8_37_t n_wl_9_37_t n_wl_10_37_t n_wl_11_37_t n_wl_12_37_t n_wl_13_37_t n_wl_14_37_t n_wl_15_37_t
+ n_wl_16_37_t n_wl_17_37_t n_wl_18_37_t n_wl_19_37_t n_wl_20_37_t n_wl_21_37_t n_wl_22_37_t n_wl_23_37_t n_wl_24_37_t n_wl_25_37_t n_wl_26_37_t n_wl_27_37_t n_wl_28_37_t n_wl_29_37_t n_wl_30_37_t n_wl_31_37_t
+ blprechn_36 wd_36 wrena_36 wrenan_36 sae_36 dout_36
+ yseln_1_36 yseln_2_36 yseln_3_36 yseln_4_36 ysel_1_36 ysel_2_36 ysel_3_36 ysel_4_36
+ vdd vss
+ col_grp_32x4

rwd_36 wd_36 wdata_36 500
rwrena_36 wrena wrena_36 '(36+1)*4*0.288*RM5+100'
rwrenan_36 wrenan wrenan_36 '(36+1)*4*0.288*RM5+100'
rsae_36 sae sae_36 '(36+0.5)*4*0.288*RM5+100'
rblprechn_36 blprechn blprechn_36 '(36+0.5)*4*0.288*RM5+100'
rysel_1_36 ysel_1 ysel_1_36 '(36+0.5)*4*0.288*RM5+100'
rysel_2_36 ysel_2 ysel_2_36 '(36+0.5)*4*0.288*RM5+100'
rysel_3_36 ysel_3 ysel_3_36 '(36+0.5)*4*0.288*RM5+100'
rysel_4_36 ysel_4 ysel_4_36 '(36+0.5)*4*0.288*RM5+100'
ryseln_1_36 yseln_1 yseln_1_36 '(36+0.5)*4*0.288*RM5+100'
ryseln_2_36 yseln_2 yseln_2_36 '(36+0.5)*4*0.288*RM5+100'
ryseln_3_36 yseln_3 yseln_3_36 '(36+0.5)*4*0.288*RM5+100'
ryseln_4_36 yseln_4 yseln_4_36 '(36+0.5)*4*0.288*RM5+100'
cdout_36 dout_36 0 '10f'


x_col_grp_37
+ bl_l_37_1 bl_l_37_2 bl_l_37_3 bl_l_37_4
+ bl_r_37_1 bl_r_37_2 bl_r_37_3 bl_r_37_4
+ blb_l_37_1 blb_l_37_2 blb_l_37_3 blb_l_37_4
+ blb_r_37_1 blb_r_37_2 blb_r_37_3 blb_r_37_4
+ n_wl_0_37_t n_wl_1_37_t n_wl_2_37_t n_wl_3_37_t n_wl_4_37_t n_wl_5_37_t n_wl_6_37_t n_wl_7_37_t n_wl_8_37_t n_wl_9_37_t n_wl_10_37_t n_wl_11_37_t n_wl_12_37_t n_wl_13_37_t n_wl_14_37_t n_wl_15_37_t
+ n_wl_16_37_t n_wl_17_37_t n_wl_18_37_t n_wl_19_37_t n_wl_20_37_t n_wl_21_37_t n_wl_22_37_t n_wl_23_37_t n_wl_24_37_t n_wl_25_37_t n_wl_26_37_t n_wl_27_37_t n_wl_28_37_t n_wl_29_37_t n_wl_30_37_t n_wl_31_37_t
+ n_wl_0_38_t n_wl_1_38_t n_wl_2_38_t n_wl_3_38_t n_wl_4_38_t n_wl_5_38_t n_wl_6_38_t n_wl_7_38_t n_wl_8_38_t n_wl_9_38_t n_wl_10_38_t n_wl_11_38_t n_wl_12_38_t n_wl_13_38_t n_wl_14_38_t n_wl_15_38_t
+ n_wl_16_38_t n_wl_17_38_t n_wl_18_38_t n_wl_19_38_t n_wl_20_38_t n_wl_21_38_t n_wl_22_38_t n_wl_23_38_t n_wl_24_38_t n_wl_25_38_t n_wl_26_38_t n_wl_27_38_t n_wl_28_38_t n_wl_29_38_t n_wl_30_38_t n_wl_31_38_t
+ blprechn_37 wd_37 wrena_37 wrenan_37 sae_37 dout_37
+ yseln_1_37 yseln_2_37 yseln_3_37 yseln_4_37 ysel_1_37 ysel_2_37 ysel_3_37 ysel_4_37
+ vdd vss
+ col_grp_32x4

rwd_37 wd_37 wdata_37 500
rwrena_37 wrena wrena_37 '(37+1)*4*0.288*RM5+100'
rwrenan_37 wrenan wrenan_37 '(37+1)*4*0.288*RM5+100'
rsae_37 sae sae_37 '(37+0.5)*4*0.288*RM5+100'
rblprechn_37 blprechn blprechn_37 '(37+0.5)*4*0.288*RM5+100'
rysel_1_37 ysel_1 ysel_1_37 '(37+0.5)*4*0.288*RM5+100'
rysel_2_37 ysel_2 ysel_2_37 '(37+0.5)*4*0.288*RM5+100'
rysel_3_37 ysel_3 ysel_3_37 '(37+0.5)*4*0.288*RM5+100'
rysel_4_37 ysel_4 ysel_4_37 '(37+0.5)*4*0.288*RM5+100'
ryseln_1_37 yseln_1 yseln_1_37 '(37+0.5)*4*0.288*RM5+100'
ryseln_2_37 yseln_2 yseln_2_37 '(37+0.5)*4*0.288*RM5+100'
ryseln_3_37 yseln_3 yseln_3_37 '(37+0.5)*4*0.288*RM5+100'
ryseln_4_37 yseln_4 yseln_4_37 '(37+0.5)*4*0.288*RM5+100'
cdout_37 dout_37 0 '10f'


x_col_grp_38
+ bl_l_38_1 bl_l_38_2 bl_l_38_3 bl_l_38_4
+ bl_r_38_1 bl_r_38_2 bl_r_38_3 bl_r_38_4
+ blb_l_38_1 blb_l_38_2 blb_l_38_3 blb_l_38_4
+ blb_r_38_1 blb_r_38_2 blb_r_38_3 blb_r_38_4
+ n_wl_0_38_t n_wl_1_38_t n_wl_2_38_t n_wl_3_38_t n_wl_4_38_t n_wl_5_38_t n_wl_6_38_t n_wl_7_38_t n_wl_8_38_t n_wl_9_38_t n_wl_10_38_t n_wl_11_38_t n_wl_12_38_t n_wl_13_38_t n_wl_14_38_t n_wl_15_38_t
+ n_wl_16_38_t n_wl_17_38_t n_wl_18_38_t n_wl_19_38_t n_wl_20_38_t n_wl_21_38_t n_wl_22_38_t n_wl_23_38_t n_wl_24_38_t n_wl_25_38_t n_wl_26_38_t n_wl_27_38_t n_wl_28_38_t n_wl_29_38_t n_wl_30_38_t n_wl_31_38_t
+ n_wl_0_39_t n_wl_1_39_t n_wl_2_39_t n_wl_3_39_t n_wl_4_39_t n_wl_5_39_t n_wl_6_39_t n_wl_7_39_t n_wl_8_39_t n_wl_9_39_t n_wl_10_39_t n_wl_11_39_t n_wl_12_39_t n_wl_13_39_t n_wl_14_39_t n_wl_15_39_t
+ n_wl_16_39_t n_wl_17_39_t n_wl_18_39_t n_wl_19_39_t n_wl_20_39_t n_wl_21_39_t n_wl_22_39_t n_wl_23_39_t n_wl_24_39_t n_wl_25_39_t n_wl_26_39_t n_wl_27_39_t n_wl_28_39_t n_wl_29_39_t n_wl_30_39_t n_wl_31_39_t
+ blprechn_38 wd_38 wrena_38 wrenan_38 sae_38 dout_38
+ yseln_1_38 yseln_2_38 yseln_3_38 yseln_4_38 ysel_1_38 ysel_2_38 ysel_3_38 ysel_4_38
+ vdd vss
+ col_grp_32x4

rwd_38 wd_38 wdata_38 500
rwrena_38 wrena wrena_38 '(38+1)*4*0.288*RM5+100'
rwrenan_38 wrenan wrenan_38 '(38+1)*4*0.288*RM5+100'
rsae_38 sae sae_38 '(38+0.5)*4*0.288*RM5+100'
rblprechn_38 blprechn blprechn_38 '(38+0.5)*4*0.288*RM5+100'
rysel_1_38 ysel_1 ysel_1_38 '(38+0.5)*4*0.288*RM5+100'
rysel_2_38 ysel_2 ysel_2_38 '(38+0.5)*4*0.288*RM5+100'
rysel_3_38 ysel_3 ysel_3_38 '(38+0.5)*4*0.288*RM5+100'
rysel_4_38 ysel_4 ysel_4_38 '(38+0.5)*4*0.288*RM5+100'
ryseln_1_38 yseln_1 yseln_1_38 '(38+0.5)*4*0.288*RM5+100'
ryseln_2_38 yseln_2 yseln_2_38 '(38+0.5)*4*0.288*RM5+100'
ryseln_3_38 yseln_3 yseln_3_38 '(38+0.5)*4*0.288*RM5+100'
ryseln_4_38 yseln_4 yseln_4_38 '(38+0.5)*4*0.288*RM5+100'
cdout_38 dout_38 0 '10f'


x_col_grp_39
+ bl_l_39_1 bl_l_39_2 bl_l_39_3 bl_l_39_4
+ bl_r_39_1 bl_r_39_2 bl_r_39_3 bl_r_39_4
+ blb_l_39_1 blb_l_39_2 blb_l_39_3 blb_l_39_4
+ blb_r_39_1 blb_r_39_2 blb_r_39_3 blb_r_39_4
+ n_wl_0_39_t n_wl_1_39_t n_wl_2_39_t n_wl_3_39_t n_wl_4_39_t n_wl_5_39_t n_wl_6_39_t n_wl_7_39_t n_wl_8_39_t n_wl_9_39_t n_wl_10_39_t n_wl_11_39_t n_wl_12_39_t n_wl_13_39_t n_wl_14_39_t n_wl_15_39_t
+ n_wl_16_39_t n_wl_17_39_t n_wl_18_39_t n_wl_19_39_t n_wl_20_39_t n_wl_21_39_t n_wl_22_39_t n_wl_23_39_t n_wl_24_39_t n_wl_25_39_t n_wl_26_39_t n_wl_27_39_t n_wl_28_39_t n_wl_29_39_t n_wl_30_39_t n_wl_31_39_t
+ n_wl_0_40_t n_wl_1_40_t n_wl_2_40_t n_wl_3_40_t n_wl_4_40_t n_wl_5_40_t n_wl_6_40_t n_wl_7_40_t n_wl_8_40_t n_wl_9_40_t n_wl_10_40_t n_wl_11_40_t n_wl_12_40_t n_wl_13_40_t n_wl_14_40_t n_wl_15_40_t
+ n_wl_16_40_t n_wl_17_40_t n_wl_18_40_t n_wl_19_40_t n_wl_20_40_t n_wl_21_40_t n_wl_22_40_t n_wl_23_40_t n_wl_24_40_t n_wl_25_40_t n_wl_26_40_t n_wl_27_40_t n_wl_28_40_t n_wl_29_40_t n_wl_30_40_t n_wl_31_40_t
+ blprechn_39 wd_39 wrena_39 wrenan_39 sae_39 dout_39
+ yseln_1_39 yseln_2_39 yseln_3_39 yseln_4_39 ysel_1_39 ysel_2_39 ysel_3_39 ysel_4_39
+ vdd vss
+ col_grp_32x4

rwd_39 wd_39 wdata_39 500
rwrena_39 wrena wrena_39 '(39+1)*4*0.288*RM5+100'
rwrenan_39 wrenan wrenan_39 '(39+1)*4*0.288*RM5+100'
rsae_39 sae sae_39 '(39+0.5)*4*0.288*RM5+100'
rblprechn_39 blprechn blprechn_39 '(39+0.5)*4*0.288*RM5+100'
rysel_1_39 ysel_1 ysel_1_39 '(39+0.5)*4*0.288*RM5+100'
rysel_2_39 ysel_2 ysel_2_39 '(39+0.5)*4*0.288*RM5+100'
rysel_3_39 ysel_3 ysel_3_39 '(39+0.5)*4*0.288*RM5+100'
rysel_4_39 ysel_4 ysel_4_39 '(39+0.5)*4*0.288*RM5+100'
ryseln_1_39 yseln_1 yseln_1_39 '(39+0.5)*4*0.288*RM5+100'
ryseln_2_39 yseln_2 yseln_2_39 '(39+0.5)*4*0.288*RM5+100'
ryseln_3_39 yseln_3 yseln_3_39 '(39+0.5)*4*0.288*RM5+100'
ryseln_4_39 yseln_4 yseln_4_39 '(39+0.5)*4*0.288*RM5+100'
cdout_39 dout_39 0 '10f'


x_col_grp_40
+ bl_l_40_1 bl_l_40_2 bl_l_40_3 bl_l_40_4
+ bl_r_40_1 bl_r_40_2 bl_r_40_3 bl_r_40_4
+ blb_l_40_1 blb_l_40_2 blb_l_40_3 blb_l_40_4
+ blb_r_40_1 blb_r_40_2 blb_r_40_3 blb_r_40_4
+ n_wl_0_40_t n_wl_1_40_t n_wl_2_40_t n_wl_3_40_t n_wl_4_40_t n_wl_5_40_t n_wl_6_40_t n_wl_7_40_t n_wl_8_40_t n_wl_9_40_t n_wl_10_40_t n_wl_11_40_t n_wl_12_40_t n_wl_13_40_t n_wl_14_40_t n_wl_15_40_t
+ n_wl_16_40_t n_wl_17_40_t n_wl_18_40_t n_wl_19_40_t n_wl_20_40_t n_wl_21_40_t n_wl_22_40_t n_wl_23_40_t n_wl_24_40_t n_wl_25_40_t n_wl_26_40_t n_wl_27_40_t n_wl_28_40_t n_wl_29_40_t n_wl_30_40_t n_wl_31_40_t
+ n_wl_0_41_t n_wl_1_41_t n_wl_2_41_t n_wl_3_41_t n_wl_4_41_t n_wl_5_41_t n_wl_6_41_t n_wl_7_41_t n_wl_8_41_t n_wl_9_41_t n_wl_10_41_t n_wl_11_41_t n_wl_12_41_t n_wl_13_41_t n_wl_14_41_t n_wl_15_41_t
+ n_wl_16_41_t n_wl_17_41_t n_wl_18_41_t n_wl_19_41_t n_wl_20_41_t n_wl_21_41_t n_wl_22_41_t n_wl_23_41_t n_wl_24_41_t n_wl_25_41_t n_wl_26_41_t n_wl_27_41_t n_wl_28_41_t n_wl_29_41_t n_wl_30_41_t n_wl_31_41_t
+ blprechn_40 wd_40 wrena_40 wrenan_40 sae_40 dout_40
+ yseln_1_40 yseln_2_40 yseln_3_40 yseln_4_40 ysel_1_40 ysel_2_40 ysel_3_40 ysel_4_40
+ vdd vss
+ col_grp_32x4

rwd_40 wd_40 wdata_40 500
rwrena_40 wrena wrena_40 '(40+1)*4*0.288*RM5+100'
rwrenan_40 wrenan wrenan_40 '(40+1)*4*0.288*RM5+100'
rsae_40 sae sae_40 '(40+0.5)*4*0.288*RM5+100'
rblprechn_40 blprechn blprechn_40 '(40+0.5)*4*0.288*RM5+100'
rysel_1_40 ysel_1 ysel_1_40 '(40+0.5)*4*0.288*RM5+100'
rysel_2_40 ysel_2 ysel_2_40 '(40+0.5)*4*0.288*RM5+100'
rysel_3_40 ysel_3 ysel_3_40 '(40+0.5)*4*0.288*RM5+100'
rysel_4_40 ysel_4 ysel_4_40 '(40+0.5)*4*0.288*RM5+100'
ryseln_1_40 yseln_1 yseln_1_40 '(40+0.5)*4*0.288*RM5+100'
ryseln_2_40 yseln_2 yseln_2_40 '(40+0.5)*4*0.288*RM5+100'
ryseln_3_40 yseln_3 yseln_3_40 '(40+0.5)*4*0.288*RM5+100'
ryseln_4_40 yseln_4 yseln_4_40 '(40+0.5)*4*0.288*RM5+100'
cdout_40 dout_40 0 '10f'


x_col_grp_41
+ bl_l_41_1 bl_l_41_2 bl_l_41_3 bl_l_41_4
+ bl_r_41_1 bl_r_41_2 bl_r_41_3 bl_r_41_4
+ blb_l_41_1 blb_l_41_2 blb_l_41_3 blb_l_41_4
+ blb_r_41_1 blb_r_41_2 blb_r_41_3 blb_r_41_4
+ n_wl_0_41_t n_wl_1_41_t n_wl_2_41_t n_wl_3_41_t n_wl_4_41_t n_wl_5_41_t n_wl_6_41_t n_wl_7_41_t n_wl_8_41_t n_wl_9_41_t n_wl_10_41_t n_wl_11_41_t n_wl_12_41_t n_wl_13_41_t n_wl_14_41_t n_wl_15_41_t
+ n_wl_16_41_t n_wl_17_41_t n_wl_18_41_t n_wl_19_41_t n_wl_20_41_t n_wl_21_41_t n_wl_22_41_t n_wl_23_41_t n_wl_24_41_t n_wl_25_41_t n_wl_26_41_t n_wl_27_41_t n_wl_28_41_t n_wl_29_41_t n_wl_30_41_t n_wl_31_41_t
+ n_wl_0_42_t n_wl_1_42_t n_wl_2_42_t n_wl_3_42_t n_wl_4_42_t n_wl_5_42_t n_wl_6_42_t n_wl_7_42_t n_wl_8_42_t n_wl_9_42_t n_wl_10_42_t n_wl_11_42_t n_wl_12_42_t n_wl_13_42_t n_wl_14_42_t n_wl_15_42_t
+ n_wl_16_42_t n_wl_17_42_t n_wl_18_42_t n_wl_19_42_t n_wl_20_42_t n_wl_21_42_t n_wl_22_42_t n_wl_23_42_t n_wl_24_42_t n_wl_25_42_t n_wl_26_42_t n_wl_27_42_t n_wl_28_42_t n_wl_29_42_t n_wl_30_42_t n_wl_31_42_t
+ blprechn_41 wd_41 wrena_41 wrenan_41 sae_41 dout_41
+ yseln_1_41 yseln_2_41 yseln_3_41 yseln_4_41 ysel_1_41 ysel_2_41 ysel_3_41 ysel_4_41
+ vdd vss
+ col_grp_32x4

rwd_41 wd_41 wdata_41 500
rwrena_41 wrena wrena_41 '(41+1)*4*0.288*RM5+100'
rwrenan_41 wrenan wrenan_41 '(41+1)*4*0.288*RM5+100'
rsae_41 sae sae_41 '(41+0.5)*4*0.288*RM5+100'
rblprechn_41 blprechn blprechn_41 '(41+0.5)*4*0.288*RM5+100'
rysel_1_41 ysel_1 ysel_1_41 '(41+0.5)*4*0.288*RM5+100'
rysel_2_41 ysel_2 ysel_2_41 '(41+0.5)*4*0.288*RM5+100'
rysel_3_41 ysel_3 ysel_3_41 '(41+0.5)*4*0.288*RM5+100'
rysel_4_41 ysel_4 ysel_4_41 '(41+0.5)*4*0.288*RM5+100'
ryseln_1_41 yseln_1 yseln_1_41 '(41+0.5)*4*0.288*RM5+100'
ryseln_2_41 yseln_2 yseln_2_41 '(41+0.5)*4*0.288*RM5+100'
ryseln_3_41 yseln_3 yseln_3_41 '(41+0.5)*4*0.288*RM5+100'
ryseln_4_41 yseln_4 yseln_4_41 '(41+0.5)*4*0.288*RM5+100'
cdout_41 dout_41 0 '10f'


x_col_grp_42
+ bl_l_42_1 bl_l_42_2 bl_l_42_3 bl_l_42_4
+ bl_r_42_1 bl_r_42_2 bl_r_42_3 bl_r_42_4
+ blb_l_42_1 blb_l_42_2 blb_l_42_3 blb_l_42_4
+ blb_r_42_1 blb_r_42_2 blb_r_42_3 blb_r_42_4
+ n_wl_0_42_t n_wl_1_42_t n_wl_2_42_t n_wl_3_42_t n_wl_4_42_t n_wl_5_42_t n_wl_6_42_t n_wl_7_42_t n_wl_8_42_t n_wl_9_42_t n_wl_10_42_t n_wl_11_42_t n_wl_12_42_t n_wl_13_42_t n_wl_14_42_t n_wl_15_42_t
+ n_wl_16_42_t n_wl_17_42_t n_wl_18_42_t n_wl_19_42_t n_wl_20_42_t n_wl_21_42_t n_wl_22_42_t n_wl_23_42_t n_wl_24_42_t n_wl_25_42_t n_wl_26_42_t n_wl_27_42_t n_wl_28_42_t n_wl_29_42_t n_wl_30_42_t n_wl_31_42_t
+ n_wl_0_43_t n_wl_1_43_t n_wl_2_43_t n_wl_3_43_t n_wl_4_43_t n_wl_5_43_t n_wl_6_43_t n_wl_7_43_t n_wl_8_43_t n_wl_9_43_t n_wl_10_43_t n_wl_11_43_t n_wl_12_43_t n_wl_13_43_t n_wl_14_43_t n_wl_15_43_t
+ n_wl_16_43_t n_wl_17_43_t n_wl_18_43_t n_wl_19_43_t n_wl_20_43_t n_wl_21_43_t n_wl_22_43_t n_wl_23_43_t n_wl_24_43_t n_wl_25_43_t n_wl_26_43_t n_wl_27_43_t n_wl_28_43_t n_wl_29_43_t n_wl_30_43_t n_wl_31_43_t
+ blprechn_42 wd_42 wrena_42 wrenan_42 sae_42 dout_42
+ yseln_1_42 yseln_2_42 yseln_3_42 yseln_4_42 ysel_1_42 ysel_2_42 ysel_3_42 ysel_4_42
+ vdd vss
+ col_grp_32x4

rwd_42 wd_42 wdata_42 500
rwrena_42 wrena wrena_42 '(42+1)*4*0.288*RM5+100'
rwrenan_42 wrenan wrenan_42 '(42+1)*4*0.288*RM5+100'
rsae_42 sae sae_42 '(42+0.5)*4*0.288*RM5+100'
rblprechn_42 blprechn blprechn_42 '(42+0.5)*4*0.288*RM5+100'
rysel_1_42 ysel_1 ysel_1_42 '(42+0.5)*4*0.288*RM5+100'
rysel_2_42 ysel_2 ysel_2_42 '(42+0.5)*4*0.288*RM5+100'
rysel_3_42 ysel_3 ysel_3_42 '(42+0.5)*4*0.288*RM5+100'
rysel_4_42 ysel_4 ysel_4_42 '(42+0.5)*4*0.288*RM5+100'
ryseln_1_42 yseln_1 yseln_1_42 '(42+0.5)*4*0.288*RM5+100'
ryseln_2_42 yseln_2 yseln_2_42 '(42+0.5)*4*0.288*RM5+100'
ryseln_3_42 yseln_3 yseln_3_42 '(42+0.5)*4*0.288*RM5+100'
ryseln_4_42 yseln_4 yseln_4_42 '(42+0.5)*4*0.288*RM5+100'
cdout_42 dout_42 0 '10f'


x_col_grp_43
+ bl_l_43_1 bl_l_43_2 bl_l_43_3 bl_l_43_4
+ bl_r_43_1 bl_r_43_2 bl_r_43_3 bl_r_43_4
+ blb_l_43_1 blb_l_43_2 blb_l_43_3 blb_l_43_4
+ blb_r_43_1 blb_r_43_2 blb_r_43_3 blb_r_43_4
+ n_wl_0_43_t n_wl_1_43_t n_wl_2_43_t n_wl_3_43_t n_wl_4_43_t n_wl_5_43_t n_wl_6_43_t n_wl_7_43_t n_wl_8_43_t n_wl_9_43_t n_wl_10_43_t n_wl_11_43_t n_wl_12_43_t n_wl_13_43_t n_wl_14_43_t n_wl_15_43_t
+ n_wl_16_43_t n_wl_17_43_t n_wl_18_43_t n_wl_19_43_t n_wl_20_43_t n_wl_21_43_t n_wl_22_43_t n_wl_23_43_t n_wl_24_43_t n_wl_25_43_t n_wl_26_43_t n_wl_27_43_t n_wl_28_43_t n_wl_29_43_t n_wl_30_43_t n_wl_31_43_t
+ n_wl_0_44_t n_wl_1_44_t n_wl_2_44_t n_wl_3_44_t n_wl_4_44_t n_wl_5_44_t n_wl_6_44_t n_wl_7_44_t n_wl_8_44_t n_wl_9_44_t n_wl_10_44_t n_wl_11_44_t n_wl_12_44_t n_wl_13_44_t n_wl_14_44_t n_wl_15_44_t
+ n_wl_16_44_t n_wl_17_44_t n_wl_18_44_t n_wl_19_44_t n_wl_20_44_t n_wl_21_44_t n_wl_22_44_t n_wl_23_44_t n_wl_24_44_t n_wl_25_44_t n_wl_26_44_t n_wl_27_44_t n_wl_28_44_t n_wl_29_44_t n_wl_30_44_t n_wl_31_44_t
+ blprechn_43 wd_43 wrena_43 wrenan_43 sae_43 dout_43
+ yseln_1_43 yseln_2_43 yseln_3_43 yseln_4_43 ysel_1_43 ysel_2_43 ysel_3_43 ysel_4_43
+ vdd vss
+ col_grp_32x4

rwd_43 wd_43 wdata_43 500
rwrena_43 wrena wrena_43 '(43+1)*4*0.288*RM5+100'
rwrenan_43 wrenan wrenan_43 '(43+1)*4*0.288*RM5+100'
rsae_43 sae sae_43 '(43+0.5)*4*0.288*RM5+100'
rblprechn_43 blprechn blprechn_43 '(43+0.5)*4*0.288*RM5+100'
rysel_1_43 ysel_1 ysel_1_43 '(43+0.5)*4*0.288*RM5+100'
rysel_2_43 ysel_2 ysel_2_43 '(43+0.5)*4*0.288*RM5+100'
rysel_3_43 ysel_3 ysel_3_43 '(43+0.5)*4*0.288*RM5+100'
rysel_4_43 ysel_4 ysel_4_43 '(43+0.5)*4*0.288*RM5+100'
ryseln_1_43 yseln_1 yseln_1_43 '(43+0.5)*4*0.288*RM5+100'
ryseln_2_43 yseln_2 yseln_2_43 '(43+0.5)*4*0.288*RM5+100'
ryseln_3_43 yseln_3 yseln_3_43 '(43+0.5)*4*0.288*RM5+100'
ryseln_4_43 yseln_4 yseln_4_43 '(43+0.5)*4*0.288*RM5+100'
cdout_43 dout_43 0 '10f'


x_col_grp_44
+ bl_l_44_1 bl_l_44_2 bl_l_44_3 bl_l_44_4
+ bl_r_44_1 bl_r_44_2 bl_r_44_3 bl_r_44_4
+ blb_l_44_1 blb_l_44_2 blb_l_44_3 blb_l_44_4
+ blb_r_44_1 blb_r_44_2 blb_r_44_3 blb_r_44_4
+ n_wl_0_44_t n_wl_1_44_t n_wl_2_44_t n_wl_3_44_t n_wl_4_44_t n_wl_5_44_t n_wl_6_44_t n_wl_7_44_t n_wl_8_44_t n_wl_9_44_t n_wl_10_44_t n_wl_11_44_t n_wl_12_44_t n_wl_13_44_t n_wl_14_44_t n_wl_15_44_t
+ n_wl_16_44_t n_wl_17_44_t n_wl_18_44_t n_wl_19_44_t n_wl_20_44_t n_wl_21_44_t n_wl_22_44_t n_wl_23_44_t n_wl_24_44_t n_wl_25_44_t n_wl_26_44_t n_wl_27_44_t n_wl_28_44_t n_wl_29_44_t n_wl_30_44_t n_wl_31_44_t
+ n_wl_0_45_t n_wl_1_45_t n_wl_2_45_t n_wl_3_45_t n_wl_4_45_t n_wl_5_45_t n_wl_6_45_t n_wl_7_45_t n_wl_8_45_t n_wl_9_45_t n_wl_10_45_t n_wl_11_45_t n_wl_12_45_t n_wl_13_45_t n_wl_14_45_t n_wl_15_45_t
+ n_wl_16_45_t n_wl_17_45_t n_wl_18_45_t n_wl_19_45_t n_wl_20_45_t n_wl_21_45_t n_wl_22_45_t n_wl_23_45_t n_wl_24_45_t n_wl_25_45_t n_wl_26_45_t n_wl_27_45_t n_wl_28_45_t n_wl_29_45_t n_wl_30_45_t n_wl_31_45_t
+ blprechn_44 wd_44 wrena_44 wrenan_44 sae_44 dout_44
+ yseln_1_44 yseln_2_44 yseln_3_44 yseln_4_44 ysel_1_44 ysel_2_44 ysel_3_44 ysel_4_44
+ vdd vss
+ col_grp_32x4

rwd_44 wd_44 wdata_44 500
rwrena_44 wrena wrena_44 '(44+1)*4*0.288*RM5+100'
rwrenan_44 wrenan wrenan_44 '(44+1)*4*0.288*RM5+100'
rsae_44 sae sae_44 '(44+0.5)*4*0.288*RM5+100'
rblprechn_44 blprechn blprechn_44 '(44+0.5)*4*0.288*RM5+100'
rysel_1_44 ysel_1 ysel_1_44 '(44+0.5)*4*0.288*RM5+100'
rysel_2_44 ysel_2 ysel_2_44 '(44+0.5)*4*0.288*RM5+100'
rysel_3_44 ysel_3 ysel_3_44 '(44+0.5)*4*0.288*RM5+100'
rysel_4_44 ysel_4 ysel_4_44 '(44+0.5)*4*0.288*RM5+100'
ryseln_1_44 yseln_1 yseln_1_44 '(44+0.5)*4*0.288*RM5+100'
ryseln_2_44 yseln_2 yseln_2_44 '(44+0.5)*4*0.288*RM5+100'
ryseln_3_44 yseln_3 yseln_3_44 '(44+0.5)*4*0.288*RM5+100'
ryseln_4_44 yseln_4 yseln_4_44 '(44+0.5)*4*0.288*RM5+100'
cdout_44 dout_44 0 '10f'


x_col_grp_45
+ bl_l_45_1 bl_l_45_2 bl_l_45_3 bl_l_45_4
+ bl_r_45_1 bl_r_45_2 bl_r_45_3 bl_r_45_4
+ blb_l_45_1 blb_l_45_2 blb_l_45_3 blb_l_45_4
+ blb_r_45_1 blb_r_45_2 blb_r_45_3 blb_r_45_4
+ n_wl_0_45_t n_wl_1_45_t n_wl_2_45_t n_wl_3_45_t n_wl_4_45_t n_wl_5_45_t n_wl_6_45_t n_wl_7_45_t n_wl_8_45_t n_wl_9_45_t n_wl_10_45_t n_wl_11_45_t n_wl_12_45_t n_wl_13_45_t n_wl_14_45_t n_wl_15_45_t
+ n_wl_16_45_t n_wl_17_45_t n_wl_18_45_t n_wl_19_45_t n_wl_20_45_t n_wl_21_45_t n_wl_22_45_t n_wl_23_45_t n_wl_24_45_t n_wl_25_45_t n_wl_26_45_t n_wl_27_45_t n_wl_28_45_t n_wl_29_45_t n_wl_30_45_t n_wl_31_45_t
+ n_wl_0_46_t n_wl_1_46_t n_wl_2_46_t n_wl_3_46_t n_wl_4_46_t n_wl_5_46_t n_wl_6_46_t n_wl_7_46_t n_wl_8_46_t n_wl_9_46_t n_wl_10_46_t n_wl_11_46_t n_wl_12_46_t n_wl_13_46_t n_wl_14_46_t n_wl_15_46_t
+ n_wl_16_46_t n_wl_17_46_t n_wl_18_46_t n_wl_19_46_t n_wl_20_46_t n_wl_21_46_t n_wl_22_46_t n_wl_23_46_t n_wl_24_46_t n_wl_25_46_t n_wl_26_46_t n_wl_27_46_t n_wl_28_46_t n_wl_29_46_t n_wl_30_46_t n_wl_31_46_t
+ blprechn_45 wd_45 wrena_45 wrenan_45 sae_45 dout_45
+ yseln_1_45 yseln_2_45 yseln_3_45 yseln_4_45 ysel_1_45 ysel_2_45 ysel_3_45 ysel_4_45
+ vdd vss
+ col_grp_32x4

rwd_45 wd_45 wdata_45 500
rwrena_45 wrena wrena_45 '(45+1)*4*0.288*RM5+100'
rwrenan_45 wrenan wrenan_45 '(45+1)*4*0.288*RM5+100'
rsae_45 sae sae_45 '(45+0.5)*4*0.288*RM5+100'
rblprechn_45 blprechn blprechn_45 '(45+0.5)*4*0.288*RM5+100'
rysel_1_45 ysel_1 ysel_1_45 '(45+0.5)*4*0.288*RM5+100'
rysel_2_45 ysel_2 ysel_2_45 '(45+0.5)*4*0.288*RM5+100'
rysel_3_45 ysel_3 ysel_3_45 '(45+0.5)*4*0.288*RM5+100'
rysel_4_45 ysel_4 ysel_4_45 '(45+0.5)*4*0.288*RM5+100'
ryseln_1_45 yseln_1 yseln_1_45 '(45+0.5)*4*0.288*RM5+100'
ryseln_2_45 yseln_2 yseln_2_45 '(45+0.5)*4*0.288*RM5+100'
ryseln_3_45 yseln_3 yseln_3_45 '(45+0.5)*4*0.288*RM5+100'
ryseln_4_45 yseln_4 yseln_4_45 '(45+0.5)*4*0.288*RM5+100'
cdout_45 dout_45 0 '10f'


x_col_grp_46
+ bl_l_46_1 bl_l_46_2 bl_l_46_3 bl_l_46_4
+ bl_r_46_1 bl_r_46_2 bl_r_46_3 bl_r_46_4
+ blb_l_46_1 blb_l_46_2 blb_l_46_3 blb_l_46_4
+ blb_r_46_1 blb_r_46_2 blb_r_46_3 blb_r_46_4
+ n_wl_0_46_t n_wl_1_46_t n_wl_2_46_t n_wl_3_46_t n_wl_4_46_t n_wl_5_46_t n_wl_6_46_t n_wl_7_46_t n_wl_8_46_t n_wl_9_46_t n_wl_10_46_t n_wl_11_46_t n_wl_12_46_t n_wl_13_46_t n_wl_14_46_t n_wl_15_46_t
+ n_wl_16_46_t n_wl_17_46_t n_wl_18_46_t n_wl_19_46_t n_wl_20_46_t n_wl_21_46_t n_wl_22_46_t n_wl_23_46_t n_wl_24_46_t n_wl_25_46_t n_wl_26_46_t n_wl_27_46_t n_wl_28_46_t n_wl_29_46_t n_wl_30_46_t n_wl_31_46_t
+ n_wl_0_47_t n_wl_1_47_t n_wl_2_47_t n_wl_3_47_t n_wl_4_47_t n_wl_5_47_t n_wl_6_47_t n_wl_7_47_t n_wl_8_47_t n_wl_9_47_t n_wl_10_47_t n_wl_11_47_t n_wl_12_47_t n_wl_13_47_t n_wl_14_47_t n_wl_15_47_t
+ n_wl_16_47_t n_wl_17_47_t n_wl_18_47_t n_wl_19_47_t n_wl_20_47_t n_wl_21_47_t n_wl_22_47_t n_wl_23_47_t n_wl_24_47_t n_wl_25_47_t n_wl_26_47_t n_wl_27_47_t n_wl_28_47_t n_wl_29_47_t n_wl_30_47_t n_wl_31_47_t
+ blprechn_46 wd_46 wrena_46 wrenan_46 sae_46 dout_46
+ yseln_1_46 yseln_2_46 yseln_3_46 yseln_4_46 ysel_1_46 ysel_2_46 ysel_3_46 ysel_4_46
+ vdd vss
+ col_grp_32x4

rwd_46 wd_46 wdata_46 500
rwrena_46 wrena wrena_46 '(46+1)*4*0.288*RM5+100'
rwrenan_46 wrenan wrenan_46 '(46+1)*4*0.288*RM5+100'
rsae_46 sae sae_46 '(46+0.5)*4*0.288*RM5+100'
rblprechn_46 blprechn blprechn_46 '(46+0.5)*4*0.288*RM5+100'
rysel_1_46 ysel_1 ysel_1_46 '(46+0.5)*4*0.288*RM5+100'
rysel_2_46 ysel_2 ysel_2_46 '(46+0.5)*4*0.288*RM5+100'
rysel_3_46 ysel_3 ysel_3_46 '(46+0.5)*4*0.288*RM5+100'
rysel_4_46 ysel_4 ysel_4_46 '(46+0.5)*4*0.288*RM5+100'
ryseln_1_46 yseln_1 yseln_1_46 '(46+0.5)*4*0.288*RM5+100'
ryseln_2_46 yseln_2 yseln_2_46 '(46+0.5)*4*0.288*RM5+100'
ryseln_3_46 yseln_3 yseln_3_46 '(46+0.5)*4*0.288*RM5+100'
ryseln_4_46 yseln_4 yseln_4_46 '(46+0.5)*4*0.288*RM5+100'
cdout_46 dout_46 0 '10f'


x_col_grp_47
+ bl_l_47_1 bl_l_47_2 bl_l_47_3 bl_l_47_4
+ bl_r_47_1 bl_r_47_2 bl_r_47_3 bl_r_47_4
+ blb_l_47_1 blb_l_47_2 blb_l_47_3 blb_l_47_4
+ blb_r_47_1 blb_r_47_2 blb_r_47_3 blb_r_47_4
+ n_wl_0_47_t n_wl_1_47_t n_wl_2_47_t n_wl_3_47_t n_wl_4_47_t n_wl_5_47_t n_wl_6_47_t n_wl_7_47_t n_wl_8_47_t n_wl_9_47_t n_wl_10_47_t n_wl_11_47_t n_wl_12_47_t n_wl_13_47_t n_wl_14_47_t n_wl_15_47_t
+ n_wl_16_47_t n_wl_17_47_t n_wl_18_47_t n_wl_19_47_t n_wl_20_47_t n_wl_21_47_t n_wl_22_47_t n_wl_23_47_t n_wl_24_47_t n_wl_25_47_t n_wl_26_47_t n_wl_27_47_t n_wl_28_47_t n_wl_29_47_t n_wl_30_47_t n_wl_31_47_t
+ n_wl_0_48_t n_wl_1_48_t n_wl_2_48_t n_wl_3_48_t n_wl_4_48_t n_wl_5_48_t n_wl_6_48_t n_wl_7_48_t n_wl_8_48_t n_wl_9_48_t n_wl_10_48_t n_wl_11_48_t n_wl_12_48_t n_wl_13_48_t n_wl_14_48_t n_wl_15_48_t
+ n_wl_16_48_t n_wl_17_48_t n_wl_18_48_t n_wl_19_48_t n_wl_20_48_t n_wl_21_48_t n_wl_22_48_t n_wl_23_48_t n_wl_24_48_t n_wl_25_48_t n_wl_26_48_t n_wl_27_48_t n_wl_28_48_t n_wl_29_48_t n_wl_30_48_t n_wl_31_48_t
+ blprechn_47 wd_47 wrena_47 wrenan_47 sae_47 dout_47
+ yseln_1_47 yseln_2_47 yseln_3_47 yseln_4_47 ysel_1_47 ysel_2_47 ysel_3_47 ysel_4_47
+ vdd vss
+ col_grp_32x4

rwd_47 wd_47 wdata_47 500
rwrena_47 wrena wrena_47 '(47+1)*4*0.288*RM5+100'
rwrenan_47 wrenan wrenan_47 '(47+1)*4*0.288*RM5+100'
rsae_47 sae sae_47 '(47+0.5)*4*0.288*RM5+100'
rblprechn_47 blprechn blprechn_47 '(47+0.5)*4*0.288*RM5+100'
rysel_1_47 ysel_1 ysel_1_47 '(47+0.5)*4*0.288*RM5+100'
rysel_2_47 ysel_2 ysel_2_47 '(47+0.5)*4*0.288*RM5+100'
rysel_3_47 ysel_3 ysel_3_47 '(47+0.5)*4*0.288*RM5+100'
rysel_4_47 ysel_4 ysel_4_47 '(47+0.5)*4*0.288*RM5+100'
ryseln_1_47 yseln_1 yseln_1_47 '(47+0.5)*4*0.288*RM5+100'
ryseln_2_47 yseln_2 yseln_2_47 '(47+0.5)*4*0.288*RM5+100'
ryseln_3_47 yseln_3 yseln_3_47 '(47+0.5)*4*0.288*RM5+100'
ryseln_4_47 yseln_4 yseln_4_47 '(47+0.5)*4*0.288*RM5+100'
cdout_47 dout_47 0 '10f'


x_col_grp_48
+ bl_l_48_1 bl_l_48_2 bl_l_48_3 bl_l_48_4
+ bl_r_48_1 bl_r_48_2 bl_r_48_3 bl_r_48_4
+ blb_l_48_1 blb_l_48_2 blb_l_48_3 blb_l_48_4
+ blb_r_48_1 blb_r_48_2 blb_r_48_3 blb_r_48_4
+ n_wl_0_48_t n_wl_1_48_t n_wl_2_48_t n_wl_3_48_t n_wl_4_48_t n_wl_5_48_t n_wl_6_48_t n_wl_7_48_t n_wl_8_48_t n_wl_9_48_t n_wl_10_48_t n_wl_11_48_t n_wl_12_48_t n_wl_13_48_t n_wl_14_48_t n_wl_15_48_t
+ n_wl_16_48_t n_wl_17_48_t n_wl_18_48_t n_wl_19_48_t n_wl_20_48_t n_wl_21_48_t n_wl_22_48_t n_wl_23_48_t n_wl_24_48_t n_wl_25_48_t n_wl_26_48_t n_wl_27_48_t n_wl_28_48_t n_wl_29_48_t n_wl_30_48_t n_wl_31_48_t
+ n_wl_0_49_t n_wl_1_49_t n_wl_2_49_t n_wl_3_49_t n_wl_4_49_t n_wl_5_49_t n_wl_6_49_t n_wl_7_49_t n_wl_8_49_t n_wl_9_49_t n_wl_10_49_t n_wl_11_49_t n_wl_12_49_t n_wl_13_49_t n_wl_14_49_t n_wl_15_49_t
+ n_wl_16_49_t n_wl_17_49_t n_wl_18_49_t n_wl_19_49_t n_wl_20_49_t n_wl_21_49_t n_wl_22_49_t n_wl_23_49_t n_wl_24_49_t n_wl_25_49_t n_wl_26_49_t n_wl_27_49_t n_wl_28_49_t n_wl_29_49_t n_wl_30_49_t n_wl_31_49_t
+ blprechn_48 wd_48 wrena_48 wrenan_48 sae_48 dout_48
+ yseln_1_48 yseln_2_48 yseln_3_48 yseln_4_48 ysel_1_48 ysel_2_48 ysel_3_48 ysel_4_48
+ vdd vss
+ col_grp_32x4

rwd_48 wd_48 wdata_48 500
rwrena_48 wrena wrena_48 '(48+1)*4*0.288*RM5+100'
rwrenan_48 wrenan wrenan_48 '(48+1)*4*0.288*RM5+100'
rsae_48 sae sae_48 '(48+0.5)*4*0.288*RM5+100'
rblprechn_48 blprechn blprechn_48 '(48+0.5)*4*0.288*RM5+100'
rysel_1_48 ysel_1 ysel_1_48 '(48+0.5)*4*0.288*RM5+100'
rysel_2_48 ysel_2 ysel_2_48 '(48+0.5)*4*0.288*RM5+100'
rysel_3_48 ysel_3 ysel_3_48 '(48+0.5)*4*0.288*RM5+100'
rysel_4_48 ysel_4 ysel_4_48 '(48+0.5)*4*0.288*RM5+100'
ryseln_1_48 yseln_1 yseln_1_48 '(48+0.5)*4*0.288*RM5+100'
ryseln_2_48 yseln_2 yseln_2_48 '(48+0.5)*4*0.288*RM5+100'
ryseln_3_48 yseln_3 yseln_3_48 '(48+0.5)*4*0.288*RM5+100'
ryseln_4_48 yseln_4 yseln_4_48 '(48+0.5)*4*0.288*RM5+100'
cdout_48 dout_48 0 '10f'


x_col_grp_49
+ bl_l_49_1 bl_l_49_2 bl_l_49_3 bl_l_49_4
+ bl_r_49_1 bl_r_49_2 bl_r_49_3 bl_r_49_4
+ blb_l_49_1 blb_l_49_2 blb_l_49_3 blb_l_49_4
+ blb_r_49_1 blb_r_49_2 blb_r_49_3 blb_r_49_4
+ n_wl_0_49_t n_wl_1_49_t n_wl_2_49_t n_wl_3_49_t n_wl_4_49_t n_wl_5_49_t n_wl_6_49_t n_wl_7_49_t n_wl_8_49_t n_wl_9_49_t n_wl_10_49_t n_wl_11_49_t n_wl_12_49_t n_wl_13_49_t n_wl_14_49_t n_wl_15_49_t
+ n_wl_16_49_t n_wl_17_49_t n_wl_18_49_t n_wl_19_49_t n_wl_20_49_t n_wl_21_49_t n_wl_22_49_t n_wl_23_49_t n_wl_24_49_t n_wl_25_49_t n_wl_26_49_t n_wl_27_49_t n_wl_28_49_t n_wl_29_49_t n_wl_30_49_t n_wl_31_49_t
+ n_wl_0_50_t n_wl_1_50_t n_wl_2_50_t n_wl_3_50_t n_wl_4_50_t n_wl_5_50_t n_wl_6_50_t n_wl_7_50_t n_wl_8_50_t n_wl_9_50_t n_wl_10_50_t n_wl_11_50_t n_wl_12_50_t n_wl_13_50_t n_wl_14_50_t n_wl_15_50_t
+ n_wl_16_50_t n_wl_17_50_t n_wl_18_50_t n_wl_19_50_t n_wl_20_50_t n_wl_21_50_t n_wl_22_50_t n_wl_23_50_t n_wl_24_50_t n_wl_25_50_t n_wl_26_50_t n_wl_27_50_t n_wl_28_50_t n_wl_29_50_t n_wl_30_50_t n_wl_31_50_t
+ blprechn_49 wd_49 wrena_49 wrenan_49 sae_49 dout_49
+ yseln_1_49 yseln_2_49 yseln_3_49 yseln_4_49 ysel_1_49 ysel_2_49 ysel_3_49 ysel_4_49
+ vdd vss
+ col_grp_32x4

rwd_49 wd_49 wdata_49 500
rwrena_49 wrena wrena_49 '(49+1)*4*0.288*RM5+100'
rwrenan_49 wrenan wrenan_49 '(49+1)*4*0.288*RM5+100'
rsae_49 sae sae_49 '(49+0.5)*4*0.288*RM5+100'
rblprechn_49 blprechn blprechn_49 '(49+0.5)*4*0.288*RM5+100'
rysel_1_49 ysel_1 ysel_1_49 '(49+0.5)*4*0.288*RM5+100'
rysel_2_49 ysel_2 ysel_2_49 '(49+0.5)*4*0.288*RM5+100'
rysel_3_49 ysel_3 ysel_3_49 '(49+0.5)*4*0.288*RM5+100'
rysel_4_49 ysel_4 ysel_4_49 '(49+0.5)*4*0.288*RM5+100'
ryseln_1_49 yseln_1 yseln_1_49 '(49+0.5)*4*0.288*RM5+100'
ryseln_2_49 yseln_2 yseln_2_49 '(49+0.5)*4*0.288*RM5+100'
ryseln_3_49 yseln_3 yseln_3_49 '(49+0.5)*4*0.288*RM5+100'
ryseln_4_49 yseln_4 yseln_4_49 '(49+0.5)*4*0.288*RM5+100'
cdout_49 dout_49 0 '10f'


x_col_grp_50
+ bl_l_50_1 bl_l_50_2 bl_l_50_3 bl_l_50_4
+ bl_r_50_1 bl_r_50_2 bl_r_50_3 bl_r_50_4
+ blb_l_50_1 blb_l_50_2 blb_l_50_3 blb_l_50_4
+ blb_r_50_1 blb_r_50_2 blb_r_50_3 blb_r_50_4
+ n_wl_0_50_t n_wl_1_50_t n_wl_2_50_t n_wl_3_50_t n_wl_4_50_t n_wl_5_50_t n_wl_6_50_t n_wl_7_50_t n_wl_8_50_t n_wl_9_50_t n_wl_10_50_t n_wl_11_50_t n_wl_12_50_t n_wl_13_50_t n_wl_14_50_t n_wl_15_50_t
+ n_wl_16_50_t n_wl_17_50_t n_wl_18_50_t n_wl_19_50_t n_wl_20_50_t n_wl_21_50_t n_wl_22_50_t n_wl_23_50_t n_wl_24_50_t n_wl_25_50_t n_wl_26_50_t n_wl_27_50_t n_wl_28_50_t n_wl_29_50_t n_wl_30_50_t n_wl_31_50_t
+ n_wl_0_51_t n_wl_1_51_t n_wl_2_51_t n_wl_3_51_t n_wl_4_51_t n_wl_5_51_t n_wl_6_51_t n_wl_7_51_t n_wl_8_51_t n_wl_9_51_t n_wl_10_51_t n_wl_11_51_t n_wl_12_51_t n_wl_13_51_t n_wl_14_51_t n_wl_15_51_t
+ n_wl_16_51_t n_wl_17_51_t n_wl_18_51_t n_wl_19_51_t n_wl_20_51_t n_wl_21_51_t n_wl_22_51_t n_wl_23_51_t n_wl_24_51_t n_wl_25_51_t n_wl_26_51_t n_wl_27_51_t n_wl_28_51_t n_wl_29_51_t n_wl_30_51_t n_wl_31_51_t
+ blprechn_50 wd_50 wrena_50 wrenan_50 sae_50 dout_50
+ yseln_1_50 yseln_2_50 yseln_3_50 yseln_4_50 ysel_1_50 ysel_2_50 ysel_3_50 ysel_4_50
+ vdd vss
+ col_grp_32x4

rwd_50 wd_50 wdata_50 500
rwrena_50 wrena wrena_50 '(50+1)*4*0.288*RM5+100'
rwrenan_50 wrenan wrenan_50 '(50+1)*4*0.288*RM5+100'
rsae_50 sae sae_50 '(50+0.5)*4*0.288*RM5+100'
rblprechn_50 blprechn blprechn_50 '(50+0.5)*4*0.288*RM5+100'
rysel_1_50 ysel_1 ysel_1_50 '(50+0.5)*4*0.288*RM5+100'
rysel_2_50 ysel_2 ysel_2_50 '(50+0.5)*4*0.288*RM5+100'
rysel_3_50 ysel_3 ysel_3_50 '(50+0.5)*4*0.288*RM5+100'
rysel_4_50 ysel_4 ysel_4_50 '(50+0.5)*4*0.288*RM5+100'
ryseln_1_50 yseln_1 yseln_1_50 '(50+0.5)*4*0.288*RM5+100'
ryseln_2_50 yseln_2 yseln_2_50 '(50+0.5)*4*0.288*RM5+100'
ryseln_3_50 yseln_3 yseln_3_50 '(50+0.5)*4*0.288*RM5+100'
ryseln_4_50 yseln_4 yseln_4_50 '(50+0.5)*4*0.288*RM5+100'
cdout_50 dout_50 0 '10f'


x_col_grp_51
+ bl_l_51_1 bl_l_51_2 bl_l_51_3 bl_l_51_4
+ bl_r_51_1 bl_r_51_2 bl_r_51_3 bl_r_51_4
+ blb_l_51_1 blb_l_51_2 blb_l_51_3 blb_l_51_4
+ blb_r_51_1 blb_r_51_2 blb_r_51_3 blb_r_51_4
+ n_wl_0_51_t n_wl_1_51_t n_wl_2_51_t n_wl_3_51_t n_wl_4_51_t n_wl_5_51_t n_wl_6_51_t n_wl_7_51_t n_wl_8_51_t n_wl_9_51_t n_wl_10_51_t n_wl_11_51_t n_wl_12_51_t n_wl_13_51_t n_wl_14_51_t n_wl_15_51_t
+ n_wl_16_51_t n_wl_17_51_t n_wl_18_51_t n_wl_19_51_t n_wl_20_51_t n_wl_21_51_t n_wl_22_51_t n_wl_23_51_t n_wl_24_51_t n_wl_25_51_t n_wl_26_51_t n_wl_27_51_t n_wl_28_51_t n_wl_29_51_t n_wl_30_51_t n_wl_31_51_t
+ n_wl_0_52_t n_wl_1_52_t n_wl_2_52_t n_wl_3_52_t n_wl_4_52_t n_wl_5_52_t n_wl_6_52_t n_wl_7_52_t n_wl_8_52_t n_wl_9_52_t n_wl_10_52_t n_wl_11_52_t n_wl_12_52_t n_wl_13_52_t n_wl_14_52_t n_wl_15_52_t
+ n_wl_16_52_t n_wl_17_52_t n_wl_18_52_t n_wl_19_52_t n_wl_20_52_t n_wl_21_52_t n_wl_22_52_t n_wl_23_52_t n_wl_24_52_t n_wl_25_52_t n_wl_26_52_t n_wl_27_52_t n_wl_28_52_t n_wl_29_52_t n_wl_30_52_t n_wl_31_52_t
+ blprechn_51 wd_51 wrena_51 wrenan_51 sae_51 dout_51
+ yseln_1_51 yseln_2_51 yseln_3_51 yseln_4_51 ysel_1_51 ysel_2_51 ysel_3_51 ysel_4_51
+ vdd vss
+ col_grp_32x4

rwd_51 wd_51 wdata_51 500
rwrena_51 wrena wrena_51 '(51+1)*4*0.288*RM5+100'
rwrenan_51 wrenan wrenan_51 '(51+1)*4*0.288*RM5+100'
rsae_51 sae sae_51 '(51+0.5)*4*0.288*RM5+100'
rblprechn_51 blprechn blprechn_51 '(51+0.5)*4*0.288*RM5+100'
rysel_1_51 ysel_1 ysel_1_51 '(51+0.5)*4*0.288*RM5+100'
rysel_2_51 ysel_2 ysel_2_51 '(51+0.5)*4*0.288*RM5+100'
rysel_3_51 ysel_3 ysel_3_51 '(51+0.5)*4*0.288*RM5+100'
rysel_4_51 ysel_4 ysel_4_51 '(51+0.5)*4*0.288*RM5+100'
ryseln_1_51 yseln_1 yseln_1_51 '(51+0.5)*4*0.288*RM5+100'
ryseln_2_51 yseln_2 yseln_2_51 '(51+0.5)*4*0.288*RM5+100'
ryseln_3_51 yseln_3 yseln_3_51 '(51+0.5)*4*0.288*RM5+100'
ryseln_4_51 yseln_4 yseln_4_51 '(51+0.5)*4*0.288*RM5+100'
cdout_51 dout_51 0 '10f'


x_col_grp_52
+ bl_l_52_1 bl_l_52_2 bl_l_52_3 bl_l_52_4
+ bl_r_52_1 bl_r_52_2 bl_r_52_3 bl_r_52_4
+ blb_l_52_1 blb_l_52_2 blb_l_52_3 blb_l_52_4
+ blb_r_52_1 blb_r_52_2 blb_r_52_3 blb_r_52_4
+ n_wl_0_52_t n_wl_1_52_t n_wl_2_52_t n_wl_3_52_t n_wl_4_52_t n_wl_5_52_t n_wl_6_52_t n_wl_7_52_t n_wl_8_52_t n_wl_9_52_t n_wl_10_52_t n_wl_11_52_t n_wl_12_52_t n_wl_13_52_t n_wl_14_52_t n_wl_15_52_t
+ n_wl_16_52_t n_wl_17_52_t n_wl_18_52_t n_wl_19_52_t n_wl_20_52_t n_wl_21_52_t n_wl_22_52_t n_wl_23_52_t n_wl_24_52_t n_wl_25_52_t n_wl_26_52_t n_wl_27_52_t n_wl_28_52_t n_wl_29_52_t n_wl_30_52_t n_wl_31_52_t
+ n_wl_0_53_t n_wl_1_53_t n_wl_2_53_t n_wl_3_53_t n_wl_4_53_t n_wl_5_53_t n_wl_6_53_t n_wl_7_53_t n_wl_8_53_t n_wl_9_53_t n_wl_10_53_t n_wl_11_53_t n_wl_12_53_t n_wl_13_53_t n_wl_14_53_t n_wl_15_53_t
+ n_wl_16_53_t n_wl_17_53_t n_wl_18_53_t n_wl_19_53_t n_wl_20_53_t n_wl_21_53_t n_wl_22_53_t n_wl_23_53_t n_wl_24_53_t n_wl_25_53_t n_wl_26_53_t n_wl_27_53_t n_wl_28_53_t n_wl_29_53_t n_wl_30_53_t n_wl_31_53_t
+ blprechn_52 wd_52 wrena_52 wrenan_52 sae_52 dout_52
+ yseln_1_52 yseln_2_52 yseln_3_52 yseln_4_52 ysel_1_52 ysel_2_52 ysel_3_52 ysel_4_52
+ vdd vss
+ col_grp_32x4

rwd_52 wd_52 wdata_52 500
rwrena_52 wrena wrena_52 '(52+1)*4*0.288*RM5+100'
rwrenan_52 wrenan wrenan_52 '(52+1)*4*0.288*RM5+100'
rsae_52 sae sae_52 '(52+0.5)*4*0.288*RM5+100'
rblprechn_52 blprechn blprechn_52 '(52+0.5)*4*0.288*RM5+100'
rysel_1_52 ysel_1 ysel_1_52 '(52+0.5)*4*0.288*RM5+100'
rysel_2_52 ysel_2 ysel_2_52 '(52+0.5)*4*0.288*RM5+100'
rysel_3_52 ysel_3 ysel_3_52 '(52+0.5)*4*0.288*RM5+100'
rysel_4_52 ysel_4 ysel_4_52 '(52+0.5)*4*0.288*RM5+100'
ryseln_1_52 yseln_1 yseln_1_52 '(52+0.5)*4*0.288*RM5+100'
ryseln_2_52 yseln_2 yseln_2_52 '(52+0.5)*4*0.288*RM5+100'
ryseln_3_52 yseln_3 yseln_3_52 '(52+0.5)*4*0.288*RM5+100'
ryseln_4_52 yseln_4 yseln_4_52 '(52+0.5)*4*0.288*RM5+100'
cdout_52 dout_52 0 '10f'


x_col_grp_53
+ bl_l_53_1 bl_l_53_2 bl_l_53_3 bl_l_53_4
+ bl_r_53_1 bl_r_53_2 bl_r_53_3 bl_r_53_4
+ blb_l_53_1 blb_l_53_2 blb_l_53_3 blb_l_53_4
+ blb_r_53_1 blb_r_53_2 blb_r_53_3 blb_r_53_4
+ n_wl_0_53_t n_wl_1_53_t n_wl_2_53_t n_wl_3_53_t n_wl_4_53_t n_wl_5_53_t n_wl_6_53_t n_wl_7_53_t n_wl_8_53_t n_wl_9_53_t n_wl_10_53_t n_wl_11_53_t n_wl_12_53_t n_wl_13_53_t n_wl_14_53_t n_wl_15_53_t
+ n_wl_16_53_t n_wl_17_53_t n_wl_18_53_t n_wl_19_53_t n_wl_20_53_t n_wl_21_53_t n_wl_22_53_t n_wl_23_53_t n_wl_24_53_t n_wl_25_53_t n_wl_26_53_t n_wl_27_53_t n_wl_28_53_t n_wl_29_53_t n_wl_30_53_t n_wl_31_53_t
+ n_wl_0_54_t n_wl_1_54_t n_wl_2_54_t n_wl_3_54_t n_wl_4_54_t n_wl_5_54_t n_wl_6_54_t n_wl_7_54_t n_wl_8_54_t n_wl_9_54_t n_wl_10_54_t n_wl_11_54_t n_wl_12_54_t n_wl_13_54_t n_wl_14_54_t n_wl_15_54_t
+ n_wl_16_54_t n_wl_17_54_t n_wl_18_54_t n_wl_19_54_t n_wl_20_54_t n_wl_21_54_t n_wl_22_54_t n_wl_23_54_t n_wl_24_54_t n_wl_25_54_t n_wl_26_54_t n_wl_27_54_t n_wl_28_54_t n_wl_29_54_t n_wl_30_54_t n_wl_31_54_t
+ blprechn_53 wd_53 wrena_53 wrenan_53 sae_53 dout_53
+ yseln_1_53 yseln_2_53 yseln_3_53 yseln_4_53 ysel_1_53 ysel_2_53 ysel_3_53 ysel_4_53
+ vdd vss
+ col_grp_32x4

rwd_53 wd_53 wdata_53 500
rwrena_53 wrena wrena_53 '(53+1)*4*0.288*RM5+100'
rwrenan_53 wrenan wrenan_53 '(53+1)*4*0.288*RM5+100'
rsae_53 sae sae_53 '(53+0.5)*4*0.288*RM5+100'
rblprechn_53 blprechn blprechn_53 '(53+0.5)*4*0.288*RM5+100'
rysel_1_53 ysel_1 ysel_1_53 '(53+0.5)*4*0.288*RM5+100'
rysel_2_53 ysel_2 ysel_2_53 '(53+0.5)*4*0.288*RM5+100'
rysel_3_53 ysel_3 ysel_3_53 '(53+0.5)*4*0.288*RM5+100'
rysel_4_53 ysel_4 ysel_4_53 '(53+0.5)*4*0.288*RM5+100'
ryseln_1_53 yseln_1 yseln_1_53 '(53+0.5)*4*0.288*RM5+100'
ryseln_2_53 yseln_2 yseln_2_53 '(53+0.5)*4*0.288*RM5+100'
ryseln_3_53 yseln_3 yseln_3_53 '(53+0.5)*4*0.288*RM5+100'
ryseln_4_53 yseln_4 yseln_4_53 '(53+0.5)*4*0.288*RM5+100'
cdout_53 dout_53 0 '10f'


x_col_grp_54
+ bl_l_54_1 bl_l_54_2 bl_l_54_3 bl_l_54_4
+ bl_r_54_1 bl_r_54_2 bl_r_54_3 bl_r_54_4
+ blb_l_54_1 blb_l_54_2 blb_l_54_3 blb_l_54_4
+ blb_r_54_1 blb_r_54_2 blb_r_54_3 blb_r_54_4
+ n_wl_0_54_t n_wl_1_54_t n_wl_2_54_t n_wl_3_54_t n_wl_4_54_t n_wl_5_54_t n_wl_6_54_t n_wl_7_54_t n_wl_8_54_t n_wl_9_54_t n_wl_10_54_t n_wl_11_54_t n_wl_12_54_t n_wl_13_54_t n_wl_14_54_t n_wl_15_54_t
+ n_wl_16_54_t n_wl_17_54_t n_wl_18_54_t n_wl_19_54_t n_wl_20_54_t n_wl_21_54_t n_wl_22_54_t n_wl_23_54_t n_wl_24_54_t n_wl_25_54_t n_wl_26_54_t n_wl_27_54_t n_wl_28_54_t n_wl_29_54_t n_wl_30_54_t n_wl_31_54_t
+ n_wl_0_55_t n_wl_1_55_t n_wl_2_55_t n_wl_3_55_t n_wl_4_55_t n_wl_5_55_t n_wl_6_55_t n_wl_7_55_t n_wl_8_55_t n_wl_9_55_t n_wl_10_55_t n_wl_11_55_t n_wl_12_55_t n_wl_13_55_t n_wl_14_55_t n_wl_15_55_t
+ n_wl_16_55_t n_wl_17_55_t n_wl_18_55_t n_wl_19_55_t n_wl_20_55_t n_wl_21_55_t n_wl_22_55_t n_wl_23_55_t n_wl_24_55_t n_wl_25_55_t n_wl_26_55_t n_wl_27_55_t n_wl_28_55_t n_wl_29_55_t n_wl_30_55_t n_wl_31_55_t
+ blprechn_54 wd_54 wrena_54 wrenan_54 sae_54 dout_54
+ yseln_1_54 yseln_2_54 yseln_3_54 yseln_4_54 ysel_1_54 ysel_2_54 ysel_3_54 ysel_4_54
+ vdd vss
+ col_grp_32x4

rwd_54 wd_54 wdata_54 500
rwrena_54 wrena wrena_54 '(54+1)*4*0.288*RM5+100'
rwrenan_54 wrenan wrenan_54 '(54+1)*4*0.288*RM5+100'
rsae_54 sae sae_54 '(54+0.5)*4*0.288*RM5+100'
rblprechn_54 blprechn blprechn_54 '(54+0.5)*4*0.288*RM5+100'
rysel_1_54 ysel_1 ysel_1_54 '(54+0.5)*4*0.288*RM5+100'
rysel_2_54 ysel_2 ysel_2_54 '(54+0.5)*4*0.288*RM5+100'
rysel_3_54 ysel_3 ysel_3_54 '(54+0.5)*4*0.288*RM5+100'
rysel_4_54 ysel_4 ysel_4_54 '(54+0.5)*4*0.288*RM5+100'
ryseln_1_54 yseln_1 yseln_1_54 '(54+0.5)*4*0.288*RM5+100'
ryseln_2_54 yseln_2 yseln_2_54 '(54+0.5)*4*0.288*RM5+100'
ryseln_3_54 yseln_3 yseln_3_54 '(54+0.5)*4*0.288*RM5+100'
ryseln_4_54 yseln_4 yseln_4_54 '(54+0.5)*4*0.288*RM5+100'
cdout_54 dout_54 0 '10f'


x_col_grp_55
+ bl_l_55_1 bl_l_55_2 bl_l_55_3 bl_l_55_4
+ bl_r_55_1 bl_r_55_2 bl_r_55_3 bl_r_55_4
+ blb_l_55_1 blb_l_55_2 blb_l_55_3 blb_l_55_4
+ blb_r_55_1 blb_r_55_2 blb_r_55_3 blb_r_55_4
+ n_wl_0_55_t n_wl_1_55_t n_wl_2_55_t n_wl_3_55_t n_wl_4_55_t n_wl_5_55_t n_wl_6_55_t n_wl_7_55_t n_wl_8_55_t n_wl_9_55_t n_wl_10_55_t n_wl_11_55_t n_wl_12_55_t n_wl_13_55_t n_wl_14_55_t n_wl_15_55_t
+ n_wl_16_55_t n_wl_17_55_t n_wl_18_55_t n_wl_19_55_t n_wl_20_55_t n_wl_21_55_t n_wl_22_55_t n_wl_23_55_t n_wl_24_55_t n_wl_25_55_t n_wl_26_55_t n_wl_27_55_t n_wl_28_55_t n_wl_29_55_t n_wl_30_55_t n_wl_31_55_t
+ n_wl_0_56_t n_wl_1_56_t n_wl_2_56_t n_wl_3_56_t n_wl_4_56_t n_wl_5_56_t n_wl_6_56_t n_wl_7_56_t n_wl_8_56_t n_wl_9_56_t n_wl_10_56_t n_wl_11_56_t n_wl_12_56_t n_wl_13_56_t n_wl_14_56_t n_wl_15_56_t
+ n_wl_16_56_t n_wl_17_56_t n_wl_18_56_t n_wl_19_56_t n_wl_20_56_t n_wl_21_56_t n_wl_22_56_t n_wl_23_56_t n_wl_24_56_t n_wl_25_56_t n_wl_26_56_t n_wl_27_56_t n_wl_28_56_t n_wl_29_56_t n_wl_30_56_t n_wl_31_56_t
+ blprechn_55 wd_55 wrena_55 wrenan_55 sae_55 dout_55
+ yseln_1_55 yseln_2_55 yseln_3_55 yseln_4_55 ysel_1_55 ysel_2_55 ysel_3_55 ysel_4_55
+ vdd vss
+ col_grp_32x4

rwd_55 wd_55 wdata_55 500
rwrena_55 wrena wrena_55 '(55+1)*4*0.288*RM5+100'
rwrenan_55 wrenan wrenan_55 '(55+1)*4*0.288*RM5+100'
rsae_55 sae sae_55 '(55+0.5)*4*0.288*RM5+100'
rblprechn_55 blprechn blprechn_55 '(55+0.5)*4*0.288*RM5+100'
rysel_1_55 ysel_1 ysel_1_55 '(55+0.5)*4*0.288*RM5+100'
rysel_2_55 ysel_2 ysel_2_55 '(55+0.5)*4*0.288*RM5+100'
rysel_3_55 ysel_3 ysel_3_55 '(55+0.5)*4*0.288*RM5+100'
rysel_4_55 ysel_4 ysel_4_55 '(55+0.5)*4*0.288*RM5+100'
ryseln_1_55 yseln_1 yseln_1_55 '(55+0.5)*4*0.288*RM5+100'
ryseln_2_55 yseln_2 yseln_2_55 '(55+0.5)*4*0.288*RM5+100'
ryseln_3_55 yseln_3 yseln_3_55 '(55+0.5)*4*0.288*RM5+100'
ryseln_4_55 yseln_4 yseln_4_55 '(55+0.5)*4*0.288*RM5+100'
cdout_55 dout_55 0 '10f'


x_col_grp_56
+ bl_l_56_1 bl_l_56_2 bl_l_56_3 bl_l_56_4
+ bl_r_56_1 bl_r_56_2 bl_r_56_3 bl_r_56_4
+ blb_l_56_1 blb_l_56_2 blb_l_56_3 blb_l_56_4
+ blb_r_56_1 blb_r_56_2 blb_r_56_3 blb_r_56_4
+ n_wl_0_56_t n_wl_1_56_t n_wl_2_56_t n_wl_3_56_t n_wl_4_56_t n_wl_5_56_t n_wl_6_56_t n_wl_7_56_t n_wl_8_56_t n_wl_9_56_t n_wl_10_56_t n_wl_11_56_t n_wl_12_56_t n_wl_13_56_t n_wl_14_56_t n_wl_15_56_t
+ n_wl_16_56_t n_wl_17_56_t n_wl_18_56_t n_wl_19_56_t n_wl_20_56_t n_wl_21_56_t n_wl_22_56_t n_wl_23_56_t n_wl_24_56_t n_wl_25_56_t n_wl_26_56_t n_wl_27_56_t n_wl_28_56_t n_wl_29_56_t n_wl_30_56_t n_wl_31_56_t
+ n_wl_0_57_t n_wl_1_57_t n_wl_2_57_t n_wl_3_57_t n_wl_4_57_t n_wl_5_57_t n_wl_6_57_t n_wl_7_57_t n_wl_8_57_t n_wl_9_57_t n_wl_10_57_t n_wl_11_57_t n_wl_12_57_t n_wl_13_57_t n_wl_14_57_t n_wl_15_57_t
+ n_wl_16_57_t n_wl_17_57_t n_wl_18_57_t n_wl_19_57_t n_wl_20_57_t n_wl_21_57_t n_wl_22_57_t n_wl_23_57_t n_wl_24_57_t n_wl_25_57_t n_wl_26_57_t n_wl_27_57_t n_wl_28_57_t n_wl_29_57_t n_wl_30_57_t n_wl_31_57_t
+ blprechn_56 wd_56 wrena_56 wrenan_56 sae_56 dout_56
+ yseln_1_56 yseln_2_56 yseln_3_56 yseln_4_56 ysel_1_56 ysel_2_56 ysel_3_56 ysel_4_56
+ vdd vss
+ col_grp_32x4

rwd_56 wd_56 wdata_56 500
rwrena_56 wrena wrena_56 '(56+1)*4*0.288*RM5+100'
rwrenan_56 wrenan wrenan_56 '(56+1)*4*0.288*RM5+100'
rsae_56 sae sae_56 '(56+0.5)*4*0.288*RM5+100'
rblprechn_56 blprechn blprechn_56 '(56+0.5)*4*0.288*RM5+100'
rysel_1_56 ysel_1 ysel_1_56 '(56+0.5)*4*0.288*RM5+100'
rysel_2_56 ysel_2 ysel_2_56 '(56+0.5)*4*0.288*RM5+100'
rysel_3_56 ysel_3 ysel_3_56 '(56+0.5)*4*0.288*RM5+100'
rysel_4_56 ysel_4 ysel_4_56 '(56+0.5)*4*0.288*RM5+100'
ryseln_1_56 yseln_1 yseln_1_56 '(56+0.5)*4*0.288*RM5+100'
ryseln_2_56 yseln_2 yseln_2_56 '(56+0.5)*4*0.288*RM5+100'
ryseln_3_56 yseln_3 yseln_3_56 '(56+0.5)*4*0.288*RM5+100'
ryseln_4_56 yseln_4 yseln_4_56 '(56+0.5)*4*0.288*RM5+100'
cdout_56 dout_56 0 '10f'


x_col_grp_57
+ bl_l_57_1 bl_l_57_2 bl_l_57_3 bl_l_57_4
+ bl_r_57_1 bl_r_57_2 bl_r_57_3 bl_r_57_4
+ blb_l_57_1 blb_l_57_2 blb_l_57_3 blb_l_57_4
+ blb_r_57_1 blb_r_57_2 blb_r_57_3 blb_r_57_4
+ n_wl_0_57_t n_wl_1_57_t n_wl_2_57_t n_wl_3_57_t n_wl_4_57_t n_wl_5_57_t n_wl_6_57_t n_wl_7_57_t n_wl_8_57_t n_wl_9_57_t n_wl_10_57_t n_wl_11_57_t n_wl_12_57_t n_wl_13_57_t n_wl_14_57_t n_wl_15_57_t
+ n_wl_16_57_t n_wl_17_57_t n_wl_18_57_t n_wl_19_57_t n_wl_20_57_t n_wl_21_57_t n_wl_22_57_t n_wl_23_57_t n_wl_24_57_t n_wl_25_57_t n_wl_26_57_t n_wl_27_57_t n_wl_28_57_t n_wl_29_57_t n_wl_30_57_t n_wl_31_57_t
+ n_wl_0_58_t n_wl_1_58_t n_wl_2_58_t n_wl_3_58_t n_wl_4_58_t n_wl_5_58_t n_wl_6_58_t n_wl_7_58_t n_wl_8_58_t n_wl_9_58_t n_wl_10_58_t n_wl_11_58_t n_wl_12_58_t n_wl_13_58_t n_wl_14_58_t n_wl_15_58_t
+ n_wl_16_58_t n_wl_17_58_t n_wl_18_58_t n_wl_19_58_t n_wl_20_58_t n_wl_21_58_t n_wl_22_58_t n_wl_23_58_t n_wl_24_58_t n_wl_25_58_t n_wl_26_58_t n_wl_27_58_t n_wl_28_58_t n_wl_29_58_t n_wl_30_58_t n_wl_31_58_t
+ blprechn_57 wd_57 wrena_57 wrenan_57 sae_57 dout_57
+ yseln_1_57 yseln_2_57 yseln_3_57 yseln_4_57 ysel_1_57 ysel_2_57 ysel_3_57 ysel_4_57
+ vdd vss
+ col_grp_32x4

rwd_57 wd_57 wdata_57 500
rwrena_57 wrena wrena_57 '(57+1)*4*0.288*RM5+100'
rwrenan_57 wrenan wrenan_57 '(57+1)*4*0.288*RM5+100'
rsae_57 sae sae_57 '(57+0.5)*4*0.288*RM5+100'
rblprechn_57 blprechn blprechn_57 '(57+0.5)*4*0.288*RM5+100'
rysel_1_57 ysel_1 ysel_1_57 '(57+0.5)*4*0.288*RM5+100'
rysel_2_57 ysel_2 ysel_2_57 '(57+0.5)*4*0.288*RM5+100'
rysel_3_57 ysel_3 ysel_3_57 '(57+0.5)*4*0.288*RM5+100'
rysel_4_57 ysel_4 ysel_4_57 '(57+0.5)*4*0.288*RM5+100'
ryseln_1_57 yseln_1 yseln_1_57 '(57+0.5)*4*0.288*RM5+100'
ryseln_2_57 yseln_2 yseln_2_57 '(57+0.5)*4*0.288*RM5+100'
ryseln_3_57 yseln_3 yseln_3_57 '(57+0.5)*4*0.288*RM5+100'
ryseln_4_57 yseln_4 yseln_4_57 '(57+0.5)*4*0.288*RM5+100'
cdout_57 dout_57 0 '10f'


x_col_grp_58
+ bl_l_58_1 bl_l_58_2 bl_l_58_3 bl_l_58_4
+ bl_r_58_1 bl_r_58_2 bl_r_58_3 bl_r_58_4
+ blb_l_58_1 blb_l_58_2 blb_l_58_3 blb_l_58_4
+ blb_r_58_1 blb_r_58_2 blb_r_58_3 blb_r_58_4
+ n_wl_0_58_t n_wl_1_58_t n_wl_2_58_t n_wl_3_58_t n_wl_4_58_t n_wl_5_58_t n_wl_6_58_t n_wl_7_58_t n_wl_8_58_t n_wl_9_58_t n_wl_10_58_t n_wl_11_58_t n_wl_12_58_t n_wl_13_58_t n_wl_14_58_t n_wl_15_58_t
+ n_wl_16_58_t n_wl_17_58_t n_wl_18_58_t n_wl_19_58_t n_wl_20_58_t n_wl_21_58_t n_wl_22_58_t n_wl_23_58_t n_wl_24_58_t n_wl_25_58_t n_wl_26_58_t n_wl_27_58_t n_wl_28_58_t n_wl_29_58_t n_wl_30_58_t n_wl_31_58_t
+ n_wl_0_59_t n_wl_1_59_t n_wl_2_59_t n_wl_3_59_t n_wl_4_59_t n_wl_5_59_t n_wl_6_59_t n_wl_7_59_t n_wl_8_59_t n_wl_9_59_t n_wl_10_59_t n_wl_11_59_t n_wl_12_59_t n_wl_13_59_t n_wl_14_59_t n_wl_15_59_t
+ n_wl_16_59_t n_wl_17_59_t n_wl_18_59_t n_wl_19_59_t n_wl_20_59_t n_wl_21_59_t n_wl_22_59_t n_wl_23_59_t n_wl_24_59_t n_wl_25_59_t n_wl_26_59_t n_wl_27_59_t n_wl_28_59_t n_wl_29_59_t n_wl_30_59_t n_wl_31_59_t
+ blprechn_58 wd_58 wrena_58 wrenan_58 sae_58 dout_58
+ yseln_1_58 yseln_2_58 yseln_3_58 yseln_4_58 ysel_1_58 ysel_2_58 ysel_3_58 ysel_4_58
+ vdd vss
+ col_grp_32x4

rwd_58 wd_58 wdata_58 500
rwrena_58 wrena wrena_58 '(58+1)*4*0.288*RM5+100'
rwrenan_58 wrenan wrenan_58 '(58+1)*4*0.288*RM5+100'
rsae_58 sae sae_58 '(58+0.5)*4*0.288*RM5+100'
rblprechn_58 blprechn blprechn_58 '(58+0.5)*4*0.288*RM5+100'
rysel_1_58 ysel_1 ysel_1_58 '(58+0.5)*4*0.288*RM5+100'
rysel_2_58 ysel_2 ysel_2_58 '(58+0.5)*4*0.288*RM5+100'
rysel_3_58 ysel_3 ysel_3_58 '(58+0.5)*4*0.288*RM5+100'
rysel_4_58 ysel_4 ysel_4_58 '(58+0.5)*4*0.288*RM5+100'
ryseln_1_58 yseln_1 yseln_1_58 '(58+0.5)*4*0.288*RM5+100'
ryseln_2_58 yseln_2 yseln_2_58 '(58+0.5)*4*0.288*RM5+100'
ryseln_3_58 yseln_3 yseln_3_58 '(58+0.5)*4*0.288*RM5+100'
ryseln_4_58 yseln_4 yseln_4_58 '(58+0.5)*4*0.288*RM5+100'
cdout_58 dout_58 0 '10f'


x_col_grp_59
+ bl_l_59_1 bl_l_59_2 bl_l_59_3 bl_l_59_4
+ bl_r_59_1 bl_r_59_2 bl_r_59_3 bl_r_59_4
+ blb_l_59_1 blb_l_59_2 blb_l_59_3 blb_l_59_4
+ blb_r_59_1 blb_r_59_2 blb_r_59_3 blb_r_59_4
+ n_wl_0_59_t n_wl_1_59_t n_wl_2_59_t n_wl_3_59_t n_wl_4_59_t n_wl_5_59_t n_wl_6_59_t n_wl_7_59_t n_wl_8_59_t n_wl_9_59_t n_wl_10_59_t n_wl_11_59_t n_wl_12_59_t n_wl_13_59_t n_wl_14_59_t n_wl_15_59_t
+ n_wl_16_59_t n_wl_17_59_t n_wl_18_59_t n_wl_19_59_t n_wl_20_59_t n_wl_21_59_t n_wl_22_59_t n_wl_23_59_t n_wl_24_59_t n_wl_25_59_t n_wl_26_59_t n_wl_27_59_t n_wl_28_59_t n_wl_29_59_t n_wl_30_59_t n_wl_31_59_t
+ n_wl_0_60_t n_wl_1_60_t n_wl_2_60_t n_wl_3_60_t n_wl_4_60_t n_wl_5_60_t n_wl_6_60_t n_wl_7_60_t n_wl_8_60_t n_wl_9_60_t n_wl_10_60_t n_wl_11_60_t n_wl_12_60_t n_wl_13_60_t n_wl_14_60_t n_wl_15_60_t
+ n_wl_16_60_t n_wl_17_60_t n_wl_18_60_t n_wl_19_60_t n_wl_20_60_t n_wl_21_60_t n_wl_22_60_t n_wl_23_60_t n_wl_24_60_t n_wl_25_60_t n_wl_26_60_t n_wl_27_60_t n_wl_28_60_t n_wl_29_60_t n_wl_30_60_t n_wl_31_60_t
+ blprechn_59 wd_59 wrena_59 wrenan_59 sae_59 dout_59
+ yseln_1_59 yseln_2_59 yseln_3_59 yseln_4_59 ysel_1_59 ysel_2_59 ysel_3_59 ysel_4_59
+ vdd vss
+ col_grp_32x4

rwd_59 wd_59 wdata_59 500
rwrena_59 wrena wrena_59 '(59+1)*4*0.288*RM5+100'
rwrenan_59 wrenan wrenan_59 '(59+1)*4*0.288*RM5+100'
rsae_59 sae sae_59 '(59+0.5)*4*0.288*RM5+100'
rblprechn_59 blprechn blprechn_59 '(59+0.5)*4*0.288*RM5+100'
rysel_1_59 ysel_1 ysel_1_59 '(59+0.5)*4*0.288*RM5+100'
rysel_2_59 ysel_2 ysel_2_59 '(59+0.5)*4*0.288*RM5+100'
rysel_3_59 ysel_3 ysel_3_59 '(59+0.5)*4*0.288*RM5+100'
rysel_4_59 ysel_4 ysel_4_59 '(59+0.5)*4*0.288*RM5+100'
ryseln_1_59 yseln_1 yseln_1_59 '(59+0.5)*4*0.288*RM5+100'
ryseln_2_59 yseln_2 yseln_2_59 '(59+0.5)*4*0.288*RM5+100'
ryseln_3_59 yseln_3 yseln_3_59 '(59+0.5)*4*0.288*RM5+100'
ryseln_4_59 yseln_4 yseln_4_59 '(59+0.5)*4*0.288*RM5+100'
cdout_59 dout_59 0 '10f'


x_col_grp_60
+ bl_l_60_1 bl_l_60_2 bl_l_60_3 bl_l_60_4
+ bl_r_60_1 bl_r_60_2 bl_r_60_3 bl_r_60_4
+ blb_l_60_1 blb_l_60_2 blb_l_60_3 blb_l_60_4
+ blb_r_60_1 blb_r_60_2 blb_r_60_3 blb_r_60_4
+ n_wl_0_60_t n_wl_1_60_t n_wl_2_60_t n_wl_3_60_t n_wl_4_60_t n_wl_5_60_t n_wl_6_60_t n_wl_7_60_t n_wl_8_60_t n_wl_9_60_t n_wl_10_60_t n_wl_11_60_t n_wl_12_60_t n_wl_13_60_t n_wl_14_60_t n_wl_15_60_t
+ n_wl_16_60_t n_wl_17_60_t n_wl_18_60_t n_wl_19_60_t n_wl_20_60_t n_wl_21_60_t n_wl_22_60_t n_wl_23_60_t n_wl_24_60_t n_wl_25_60_t n_wl_26_60_t n_wl_27_60_t n_wl_28_60_t n_wl_29_60_t n_wl_30_60_t n_wl_31_60_t
+ n_wl_0_61_t n_wl_1_61_t n_wl_2_61_t n_wl_3_61_t n_wl_4_61_t n_wl_5_61_t n_wl_6_61_t n_wl_7_61_t n_wl_8_61_t n_wl_9_61_t n_wl_10_61_t n_wl_11_61_t n_wl_12_61_t n_wl_13_61_t n_wl_14_61_t n_wl_15_61_t
+ n_wl_16_61_t n_wl_17_61_t n_wl_18_61_t n_wl_19_61_t n_wl_20_61_t n_wl_21_61_t n_wl_22_61_t n_wl_23_61_t n_wl_24_61_t n_wl_25_61_t n_wl_26_61_t n_wl_27_61_t n_wl_28_61_t n_wl_29_61_t n_wl_30_61_t n_wl_31_61_t
+ blprechn_60 wd_60 wrena_60 wrenan_60 sae_60 dout_60
+ yseln_1_60 yseln_2_60 yseln_3_60 yseln_4_60 ysel_1_60 ysel_2_60 ysel_3_60 ysel_4_60
+ vdd vss
+ col_grp_32x4

rwd_60 wd_60 wdata_60 500
rwrena_60 wrena wrena_60 '(60+1)*4*0.288*RM5+100'
rwrenan_60 wrenan wrenan_60 '(60+1)*4*0.288*RM5+100'
rsae_60 sae sae_60 '(60+0.5)*4*0.288*RM5+100'
rblprechn_60 blprechn blprechn_60 '(60+0.5)*4*0.288*RM5+100'
rysel_1_60 ysel_1 ysel_1_60 '(60+0.5)*4*0.288*RM5+100'
rysel_2_60 ysel_2 ysel_2_60 '(60+0.5)*4*0.288*RM5+100'
rysel_3_60 ysel_3 ysel_3_60 '(60+0.5)*4*0.288*RM5+100'
rysel_4_60 ysel_4 ysel_4_60 '(60+0.5)*4*0.288*RM5+100'
ryseln_1_60 yseln_1 yseln_1_60 '(60+0.5)*4*0.288*RM5+100'
ryseln_2_60 yseln_2 yseln_2_60 '(60+0.5)*4*0.288*RM5+100'
ryseln_3_60 yseln_3 yseln_3_60 '(60+0.5)*4*0.288*RM5+100'
ryseln_4_60 yseln_4 yseln_4_60 '(60+0.5)*4*0.288*RM5+100'
cdout_60 dout_60 0 '10f'


x_col_grp_61
+ bl_l_61_1 bl_l_61_2 bl_l_61_3 bl_l_61_4
+ bl_r_61_1 bl_r_61_2 bl_r_61_3 bl_r_61_4
+ blb_l_61_1 blb_l_61_2 blb_l_61_3 blb_l_61_4
+ blb_r_61_1 blb_r_61_2 blb_r_61_3 blb_r_61_4
+ n_wl_0_61_t n_wl_1_61_t n_wl_2_61_t n_wl_3_61_t n_wl_4_61_t n_wl_5_61_t n_wl_6_61_t n_wl_7_61_t n_wl_8_61_t n_wl_9_61_t n_wl_10_61_t n_wl_11_61_t n_wl_12_61_t n_wl_13_61_t n_wl_14_61_t n_wl_15_61_t
+ n_wl_16_61_t n_wl_17_61_t n_wl_18_61_t n_wl_19_61_t n_wl_20_61_t n_wl_21_61_t n_wl_22_61_t n_wl_23_61_t n_wl_24_61_t n_wl_25_61_t n_wl_26_61_t n_wl_27_61_t n_wl_28_61_t n_wl_29_61_t n_wl_30_61_t n_wl_31_61_t
+ n_wl_0_62_t n_wl_1_62_t n_wl_2_62_t n_wl_3_62_t n_wl_4_62_t n_wl_5_62_t n_wl_6_62_t n_wl_7_62_t n_wl_8_62_t n_wl_9_62_t n_wl_10_62_t n_wl_11_62_t n_wl_12_62_t n_wl_13_62_t n_wl_14_62_t n_wl_15_62_t
+ n_wl_16_62_t n_wl_17_62_t n_wl_18_62_t n_wl_19_62_t n_wl_20_62_t n_wl_21_62_t n_wl_22_62_t n_wl_23_62_t n_wl_24_62_t n_wl_25_62_t n_wl_26_62_t n_wl_27_62_t n_wl_28_62_t n_wl_29_62_t n_wl_30_62_t n_wl_31_62_t
+ blprechn_61 wd_61 wrena_61 wrenan_61 sae_61 dout_61
+ yseln_1_61 yseln_2_61 yseln_3_61 yseln_4_61 ysel_1_61 ysel_2_61 ysel_3_61 ysel_4_61
+ vdd vss
+ col_grp_32x4

rwd_61 wd_61 wdata_61 500
rwrena_61 wrena wrena_61 '(61+1)*4*0.288*RM5+100'
rwrenan_61 wrenan wrenan_61 '(61+1)*4*0.288*RM5+100'
rsae_61 sae sae_61 '(61+0.5)*4*0.288*RM5+100'
rblprechn_61 blprechn blprechn_61 '(61+0.5)*4*0.288*RM5+100'
rysel_1_61 ysel_1 ysel_1_61 '(61+0.5)*4*0.288*RM5+100'
rysel_2_61 ysel_2 ysel_2_61 '(61+0.5)*4*0.288*RM5+100'
rysel_3_61 ysel_3 ysel_3_61 '(61+0.5)*4*0.288*RM5+100'
rysel_4_61 ysel_4 ysel_4_61 '(61+0.5)*4*0.288*RM5+100'
ryseln_1_61 yseln_1 yseln_1_61 '(61+0.5)*4*0.288*RM5+100'
ryseln_2_61 yseln_2 yseln_2_61 '(61+0.5)*4*0.288*RM5+100'
ryseln_3_61 yseln_3 yseln_3_61 '(61+0.5)*4*0.288*RM5+100'
ryseln_4_61 yseln_4 yseln_4_61 '(61+0.5)*4*0.288*RM5+100'
cdout_61 dout_61 0 '10f'


x_col_grp_62
+ bl_l_62_1 bl_l_62_2 bl_l_62_3 bl_l_62_4
+ bl_r_62_1 bl_r_62_2 bl_r_62_3 bl_r_62_4
+ blb_l_62_1 blb_l_62_2 blb_l_62_3 blb_l_62_4
+ blb_r_62_1 blb_r_62_2 blb_r_62_3 blb_r_62_4
+ n_wl_0_62_t n_wl_1_62_t n_wl_2_62_t n_wl_3_62_t n_wl_4_62_t n_wl_5_62_t n_wl_6_62_t n_wl_7_62_t n_wl_8_62_t n_wl_9_62_t n_wl_10_62_t n_wl_11_62_t n_wl_12_62_t n_wl_13_62_t n_wl_14_62_t n_wl_15_62_t
+ n_wl_16_62_t n_wl_17_62_t n_wl_18_62_t n_wl_19_62_t n_wl_20_62_t n_wl_21_62_t n_wl_22_62_t n_wl_23_62_t n_wl_24_62_t n_wl_25_62_t n_wl_26_62_t n_wl_27_62_t n_wl_28_62_t n_wl_29_62_t n_wl_30_62_t n_wl_31_62_t
+ n_wl_0_63_t n_wl_1_63_t n_wl_2_63_t n_wl_3_63_t n_wl_4_63_t n_wl_5_63_t n_wl_6_63_t n_wl_7_63_t n_wl_8_63_t n_wl_9_63_t n_wl_10_63_t n_wl_11_63_t n_wl_12_63_t n_wl_13_63_t n_wl_14_63_t n_wl_15_63_t
+ n_wl_16_63_t n_wl_17_63_t n_wl_18_63_t n_wl_19_63_t n_wl_20_63_t n_wl_21_63_t n_wl_22_63_t n_wl_23_63_t n_wl_24_63_t n_wl_25_63_t n_wl_26_63_t n_wl_27_63_t n_wl_28_63_t n_wl_29_63_t n_wl_30_63_t n_wl_31_63_t
+ blprechn_62 wd_62 wrena_62 wrenan_62 sae_62 dout_62
+ yseln_1_62 yseln_2_62 yseln_3_62 yseln_4_62 ysel_1_62 ysel_2_62 ysel_3_62 ysel_4_62
+ vdd vss
+ col_grp_32x4

rwd_62 wd_62 wdata_62 500
rwrena_62 wrena wrena_62 '(62+1)*4*0.288*RM5+100'
rwrenan_62 wrenan wrenan_62 '(62+1)*4*0.288*RM5+100'
rsae_62 sae sae_62 '(62+0.5)*4*0.288*RM5+100'
rblprechn_62 blprechn blprechn_62 '(62+0.5)*4*0.288*RM5+100'
rysel_1_62 ysel_1 ysel_1_62 '(62+0.5)*4*0.288*RM5+100'
rysel_2_62 ysel_2 ysel_2_62 '(62+0.5)*4*0.288*RM5+100'
rysel_3_62 ysel_3 ysel_3_62 '(62+0.5)*4*0.288*RM5+100'
rysel_4_62 ysel_4 ysel_4_62 '(62+0.5)*4*0.288*RM5+100'
ryseln_1_62 yseln_1 yseln_1_62 '(62+0.5)*4*0.288*RM5+100'
ryseln_2_62 yseln_2 yseln_2_62 '(62+0.5)*4*0.288*RM5+100'
ryseln_3_62 yseln_3 yseln_3_62 '(62+0.5)*4*0.288*RM5+100'
ryseln_4_62 yseln_4 yseln_4_62 '(62+0.5)*4*0.288*RM5+100'
cdout_62 dout_62 0 '10f'


x_col_grp_63
+ bl_l_63_1 bl_l_63_2 bl_l_63_3 bl_l_63_4
+ bl_r_63_1 bl_r_63_2 bl_r_63_3 bl_r_63_4
+ blb_l_63_1 blb_l_63_2 blb_l_63_3 blb_l_63_4
+ blb_r_63_1 blb_r_63_2 blb_r_63_3 blb_r_63_4
+ n_wl_0_63_t n_wl_1_63_t n_wl_2_63_t n_wl_3_63_t n_wl_4_63_t n_wl_5_63_t n_wl_6_63_t n_wl_7_63_t n_wl_8_63_t n_wl_9_63_t n_wl_10_63_t n_wl_11_63_t n_wl_12_63_t n_wl_13_63_t n_wl_14_63_t n_wl_15_63_t
+ n_wl_16_63_t n_wl_17_63_t n_wl_18_63_t n_wl_19_63_t n_wl_20_63_t n_wl_21_63_t n_wl_22_63_t n_wl_23_63_t n_wl_24_63_t n_wl_25_63_t n_wl_26_63_t n_wl_27_63_t n_wl_28_63_t n_wl_29_63_t n_wl_30_63_t n_wl_31_63_t
+ wl_0_b wl_1_b wl_2_b wl_3_b wl_4_b wl_5_b wl_6_b wl_7_b wl_8_b wl_9_b wl_10_b wl_11_b wl_12_b wl_13_b wl_14_b wl_15_b
+ wl_16_b wl_17_b wl_18_b wl_19_b wl_20_b wl_21_b wl_22_b wl_23_b wl_24_b wl_25_b wl_26_b wl_27_b wl_28_b wl_29_b wl_30_b wl_31_b
+ blprechn_63 wd_63 wrena_63 wrenan_63 sae_63 dout_63
+ yseln_1_63 yseln_2_63 yseln_3_63 yseln_4_63 ysel_1_63 ysel_2_63 ysel_3_63 ysel_4_63
+ vdd vss
+ col_grp_32x4

rwd_63 wd_63 wdata_63 500
rwrena_63 wrena wrena_63 '(63+1)*4*0.288*RM5+100'
rwrenan_63 wrenan wrenan_63 '(63+1)*4*0.288*RM5+100'
rsae_63 sae sae_63 '(63+0.5)*4*0.288*RM5+100'
rblprechn_63 blprechn blprechn_63 '(63+0.5)*4*0.288*RM5+100'
rysel_1_63 ysel_1 ysel_1_63 '(63+0.5)*4*0.288*RM5+100'
rysel_2_63 ysel_2 ysel_2_63 '(63+0.5)*4*0.288*RM5+100'
rysel_3_63 ysel_3 ysel_3_63 '(63+0.5)*4*0.288*RM5+100'
rysel_4_63 ysel_4 ysel_4_63 '(63+0.5)*4*0.288*RM5+100'
ryseln_1_63 yseln_1 yseln_1_63 '(63+0.5)*4*0.288*RM5+100'
ryseln_2_63 yseln_2 yseln_2_63 '(63+0.5)*4*0.288*RM5+100'
ryseln_3_63 yseln_3 yseln_3_63 '(63+0.5)*4*0.288*RM5+100'
ryseln_4_63 yseln_4 yseln_4_63 '(63+0.5)*4*0.288*RM5+100'
cdout_63 dout_63 0 '10f'




* voltage signals
vvdd vdd 0 vdd
vvss vss 0 0

vwl_0 wl_0 0 PWL(0n vdd 4n vdd 4.02n 0 4.82n 0 4.84n vdd 7.5n vdd 7.52n 0 8.32n 0 8.34n vdd)
vwl_1 wl_1 0 vdd
vwl_2 wl_2 0 vdd
vwl_3 wl_3 0 vdd
vwl_4 wl_4 0 vdd
vwl_5 wl_5 0 vdd
vwl_6 wl_6 0 vdd
vwl_7 wl_7 0 vdd
vwl_8 wl_8 0 vdd
vwl_9 wl_9 0 vdd
vwl_10 wl_10 0 vdd
vwl_11 wl_11 0 vdd
vwl_12 wl_12 0 vdd
vwl_13 wl_13 0 vdd
vwl_14 wl_14 0 vdd
vwl_15 wl_15 0 vdd
vwl_16 wl_16 0 vdd
vwl_17 wl_17 0 vdd
vwl_18 wl_18 0 vdd
vwl_19 wl_19 0 vdd
vwl_20 wl_20 0 vdd
vwl_21 wl_21 0 vdd
vwl_22 wl_22 0 vdd
vwl_23 wl_23 0 vdd
vwl_24 wl_24 0 vdd
vwl_25 wl_25 0 vdd
vwl_26 wl_26 0 vdd
vwl_27 wl_27 0 vdd
vwl_28 wl_28 0 vdd
vwl_29 wl_29 0 vdd
vwl_30 wl_30 0 vdd
vwl_31 wl_31 0 PULSE vdd 0 14.5n 0.02n 0.02n 'twl+tsw' tp

vwdata_0 wdata_0 0 0
vwdata_1 wdata_1 0 0
vwdata_2 wdata_2 0 0
vwdata_3 wdata_3 0 PWL(0n vdd 3.2n vdd 3.22n 0 10n 0 10.02n vdd)
vwdata_4 wdata_4 0 0
vwdata_5 wdata_5 0 0
vwdata_6 wdata_6 0 0
vwdata_7 wdata_7 0 0
vwdata_8 wdata_8 0 PWL(0n vdd 3.2n vdd 3.22n 0 10n 0 10.02n vdd)
vwdata_9 wdata_9 0 0
vwdata_10 wdata_10 0 0
vwdata_11 wdata_11 0 PWL(0n vdd 3.2n vdd 3.22n 0 10n 0 10.02n vdd)
vwdata_12 wdata_12 0 0
vwdata_13 wdata_13 0 0
vwdata_14 wdata_14 0 0
vwdata_15 wdata_15 0 0
vwdata_16 wdata_16 0 0
vwdata_17 wdata_17 0 0
vwdata_18 wdata_18 0 0
vwdata_19 wdata_19 0 0
vwdata_20 wdata_20 0 0
vwdata_21 wdata_21 0 0
vwdata_22 wdata_22 0 0
vwdata_23 wdata_23 0 0
vwdata_24 wdata_24 0 0
vwdata_25 wdata_25 0 0
vwdata_26 wdata_26 0 0
vwdata_27 wdata_27 0 0
vwdata_28 wdata_28 0 0
vwdata_29 wdata_29 0 0
vwdata_30 wdata_30 0 0
vwdata_31 wdata_31 0 0
vwdata_32 wdata_32 0 0
vwdata_33 wdata_33 0 0
vwdata_34 wdata_34 0 0
vwdata_35 wdata_35 0 0
vwdata_36 wdata_36 0 0
vwdata_37 wdata_37 0 0
vwdata_38 wdata_38 0 0
vwdata_39 wdata_39 0 0
vwdata_40 wdata_40 0 0
vwdata_41 wdata_41 0 0
vwdata_42 wdata_42 0 0
vwdata_43 wdata_43 0 0
vwdata_44 wdata_44 0 0
vwdata_45 wdata_45 0 0
vwdata_46 wdata_46 0 0
vwdata_47 wdata_47 0 0
vwdata_48 wdata_48 0 0
vwdata_49 wdata_49 0 0
vwdata_50 wdata_50 0 0
vwdata_51 wdata_51 0 0
vwdata_52 wdata_52 0 0
vwdata_53 wdata_53 0 0
vwdata_54 wdata_54 0 0
vwdata_55 wdata_55 0 0
vwdata_56 wdata_56 0 0
vwdata_57 wdata_57 0 0
vwdata_58 wdata_58 0 0
vwdata_59 wdata_59 0 0
vwdata_60 wdata_60 0 0
vwdata_61 wdata_61 0 0
vwdata_62 wdata_62 0 0
vwdata_63 wdata_63 0 0
vwreana wrena 0 PWL(0n 0 4n 0 4.02n vdd 4.82n vdd 4.84n 0 14.5n 0 14.52n vdd 15.32n vdd 15.34n 0)
vwrenan wrenan 0 PWL(0n vdd 4n vdd 4.02n 0 4.82n 0 4.84n vdd 14.5n vdd 14.52n 0 15.32n 0 15.34n vdd)
vsae sae 0 PWL(0n 0 7.9n 0 7.92n vdd 8.32n vdd 8.34n 0 18.4n 0 18.42n vdd 18.82n vdd 18.84n 0)
vblprechn blprechn 0 PWL(0n 0 3.95n 0 3.97n vdd 4.87n vdd 4.89n 0 7.45n 0 7.47n vdd 8.37n vdd 8.39n 0 14.45n 0 14.47n vdd 15.37n vdd 15.39n 0 17.95n 0 17.97n vdd 18.87n vdd 18.89n 0)
vysel_1 ysel_1 0 0
vysel_2 ysel_2 0 PWL(0n 0 3.9n 0 3.92n vdd 4.82n vdd 4.84n 0 7.4n 0 7.42n vdd 8.32n vdd 8.34n 0 14.4n 0 14.42n vdd 15.32n vdd 15.34n 0 17.9n 0 17.92n vdd 18.82n vdd 18.84n 0)
vysel_3 ysel_3 0 0
vysel_4 ysel_4 0 0
vyseln_1 yseln_1 0 vdd
vyseln_2 yseln_2 0 PWL(0n vdd 3.9n vdd 3.92n 0 4.82n 0 4.84n vdd 7.4n vdd 7.42n 0 8.32n 0 8.34n vdd 14.4n vdd 14.42n 0 15.32n 0 15.34n vdd 17.9n vdd 17.92n 0 18.82n 0 18.84n vdd)
vyseln_3 yseln_3 0 vdd
vyseln_4 yseln_4 0 vdd

.ic v(dout_0)=0 v(x_col_grp_0.x_read_latch.net21:F57)=0 v(x_col_grp_0.x_read_latch.net23:F60)=0.7
.ic v(dout_1)=0 v(x_col_grp_1.x_read_latch.net21:F57)=0 v(x_col_grp_1.x_read_latch.net23:F60)=0.7
.ic v(dout_2)=0 v(x_col_grp_2.x_read_latch.net21:F57)=0 v(x_col_grp_2.x_read_latch.net23:F60)=0.7
.ic v(dout_3)=0 v(x_col_grp_3.x_read_latch.net21:F57)=0 v(x_col_grp_3.x_read_latch.net23:F60)=0.7
.ic v(dout_4)=0 v(x_col_grp_4.x_read_latch.net21:F57)=0 v(x_col_grp_4.x_read_latch.net23:F60)=0.7
.ic v(dout_5)=0 v(x_col_grp_5.x_read_latch.net21:F57)=0 v(x_col_grp_5.x_read_latch.net23:F60)=0.7
.ic v(dout_6)=0 v(x_col_grp_6.x_read_latch.net21:F57)=0 v(x_col_grp_6.x_read_latch.net23:F60)=0.7
.ic v(dout_7)=0 v(x_col_grp_7.x_read_latch.net21:F57)=0 v(x_col_grp_7.x_read_latch.net23:F60)=0.7
.ic v(dout_8)=0 v(x_col_grp_8.x_read_latch.net21:F57)=0 v(x_col_grp_8.x_read_latch.net23:F60)=0.7
.ic v(dout_9)=0 v(x_col_grp_9.x_read_latch.net21:F57)=0 v(x_col_grp_9.x_read_latch.net23:F60)=0.7
.ic v(dout_10)=0 v(x_col_grp_10.x_read_latch.net21:F57)=0 v(x_col_grp_10.x_read_latch.net23:F60)=0.7
.ic v(dout_11)=0 v(x_col_grp_11.x_read_latch.net21:F57)=0 v(x_col_grp_11.x_read_latch.net23:F60)=0.7
.ic v(dout_12)=0 v(x_col_grp_12.x_read_latch.net21:F57)=0 v(x_col_grp_12.x_read_latch.net23:F60)=0.7
.ic v(dout_13)=0 v(x_col_grp_13.x_read_latch.net21:F57)=0 v(x_col_grp_13.x_read_latch.net23:F60)=0.7
.ic v(dout_14)=0 v(x_col_grp_14.x_read_latch.net21:F57)=0 v(x_col_grp_14.x_read_latch.net23:F60)=0.7
.ic v(dout_15)=0 v(x_col_grp_15.x_read_latch.net21:F57)=0 v(x_col_grp_15.x_read_latch.net23:F60)=0.7
.ic v(dout_16)=0 v(x_col_grp_16.x_read_latch.net21:F57)=0 v(x_col_grp_16.x_read_latch.net23:F60)=0.7
.ic v(dout_17)=0 v(x_col_grp_17.x_read_latch.net21:F57)=0 v(x_col_grp_17.x_read_latch.net23:F60)=0.7
.ic v(dout_18)=0 v(x_col_grp_18.x_read_latch.net21:F57)=0 v(x_col_grp_18.x_read_latch.net23:F60)=0.7
.ic v(dout_19)=0 v(x_col_grp_19.x_read_latch.net21:F57)=0 v(x_col_grp_19.x_read_latch.net23:F60)=0.7
.ic v(dout_20)=0 v(x_col_grp_20.x_read_latch.net21:F57)=0 v(x_col_grp_20.x_read_latch.net23:F60)=0.7
.ic v(dout_21)=0 v(x_col_grp_21.x_read_latch.net21:F57)=0 v(x_col_grp_21.x_read_latch.net23:F60)=0.7
.ic v(dout_22)=0 v(x_col_grp_22.x_read_latch.net21:F57)=0 v(x_col_grp_22.x_read_latch.net23:F60)=0.7
.ic v(dout_23)=0 v(x_col_grp_23.x_read_latch.net21:F57)=0 v(x_col_grp_23.x_read_latch.net23:F60)=0.7
.ic v(dout_24)=0 v(x_col_grp_24.x_read_latch.net21:F57)=0 v(x_col_grp_24.x_read_latch.net23:F60)=0.7
.ic v(dout_25)=0 v(x_col_grp_25.x_read_latch.net21:F57)=0 v(x_col_grp_25.x_read_latch.net23:F60)=0.7
.ic v(dout_26)=0 v(x_col_grp_26.x_read_latch.net21:F57)=0 v(x_col_grp_26.x_read_latch.net23:F60)=0.7
.ic v(dout_27)=0 v(x_col_grp_27.x_read_latch.net21:F57)=0 v(x_col_grp_27.x_read_latch.net23:F60)=0.7
.ic v(dout_28)=0 v(x_col_grp_28.x_read_latch.net21:F57)=0 v(x_col_grp_28.x_read_latch.net23:F60)=0.7
.ic v(dout_29)=0 v(x_col_grp_29.x_read_latch.net21:F57)=0 v(x_col_grp_29.x_read_latch.net23:F60)=0.7
.ic v(dout_30)=0 v(x_col_grp_30.x_read_latch.net21:F57)=0 v(x_col_grp_30.x_read_latch.net23:F60)=0.7
.ic v(dout_31)=0 v(x_col_grp_31.x_read_latch.net21:F57)=0 v(x_col_grp_31.x_read_latch.net23:F60)=0.7
.ic v(dout_32)=0 v(x_col_grp_32.x_read_latch.net21:F57)=0 v(x_col_grp_32.x_read_latch.net23:F60)=0.7
.ic v(dout_33)=0 v(x_col_grp_33.x_read_latch.net21:F57)=0 v(x_col_grp_33.x_read_latch.net23:F60)=0.7
.ic v(dout_34)=0 v(x_col_grp_34.x_read_latch.net21:F57)=0 v(x_col_grp_34.x_read_latch.net23:F60)=0.7
.ic v(dout_35)=0 v(x_col_grp_35.x_read_latch.net21:F57)=0 v(x_col_grp_35.x_read_latch.net23:F60)=0.7
.ic v(dout_36)=0 v(x_col_grp_36.x_read_latch.net21:F57)=0 v(x_col_grp_36.x_read_latch.net23:F60)=0.7
.ic v(dout_37)=0 v(x_col_grp_37.x_read_latch.net21:F57)=0 v(x_col_grp_37.x_read_latch.net23:F60)=0.7
.ic v(dout_38)=0 v(x_col_grp_38.x_read_latch.net21:F57)=0 v(x_col_grp_38.x_read_latch.net23:F60)=0.7
.ic v(dout_39)=0 v(x_col_grp_39.x_read_latch.net21:F57)=0 v(x_col_grp_39.x_read_latch.net23:F60)=0.7
.ic v(dout_40)=0 v(x_col_grp_40.x_read_latch.net21:F57)=0 v(x_col_grp_40.x_read_latch.net23:F60)=0.7
.ic v(dout_41)=0 v(x_col_grp_41.x_read_latch.net21:F57)=0 v(x_col_grp_41.x_read_latch.net23:F60)=0.7
.ic v(dout_42)=0 v(x_col_grp_42.x_read_latch.net21:F57)=0 v(x_col_grp_42.x_read_latch.net23:F60)=0.7
.ic v(dout_43)=0 v(x_col_grp_43.x_read_latch.net21:F57)=0 v(x_col_grp_43.x_read_latch.net23:F60)=0.7
.ic v(dout_44)=0 v(x_col_grp_44.x_read_latch.net21:F57)=0 v(x_col_grp_44.x_read_latch.net23:F60)=0.7
.ic v(dout_45)=0 v(x_col_grp_45.x_read_latch.net21:F57)=0 v(x_col_grp_45.x_read_latch.net23:F60)=0.7
.ic v(dout_46)=0 v(x_col_grp_46.x_read_latch.net21:F57)=0 v(x_col_grp_46.x_read_latch.net23:F60)=0.7
.ic v(dout_47)=0 v(x_col_grp_47.x_read_latch.net21:F57)=0 v(x_col_grp_47.x_read_latch.net23:F60)=0.7
.ic v(dout_48)=0 v(x_col_grp_48.x_read_latch.net21:F57)=0 v(x_col_grp_48.x_read_latch.net23:F60)=0.7
.ic v(dout_49)=0 v(x_col_grp_49.x_read_latch.net21:F57)=0 v(x_col_grp_49.x_read_latch.net23:F60)=0.7
.ic v(dout_50)=0 v(x_col_grp_50.x_read_latch.net21:F57)=0 v(x_col_grp_50.x_read_latch.net23:F60)=0.7
.ic v(dout_51)=0 v(x_col_grp_51.x_read_latch.net21:F57)=0 v(x_col_grp_51.x_read_latch.net23:F60)=0.7
.ic v(dout_52)=0 v(x_col_grp_52.x_read_latch.net21:F57)=0 v(x_col_grp_52.x_read_latch.net23:F60)=0.7
.ic v(dout_53)=0 v(x_col_grp_53.x_read_latch.net21:F57)=0 v(x_col_grp_53.x_read_latch.net23:F60)=0.7
.ic v(dout_54)=0 v(x_col_grp_54.x_read_latch.net21:F57)=0 v(x_col_grp_54.x_read_latch.net23:F60)=0.7
.ic v(dout_55)=0 v(x_col_grp_55.x_read_latch.net21:F57)=0 v(x_col_grp_55.x_read_latch.net23:F60)=0.7
.ic v(dout_56)=0 v(x_col_grp_56.x_read_latch.net21:F57)=0 v(x_col_grp_56.x_read_latch.net23:F60)=0.7
.ic v(dout_57)=0 v(x_col_grp_57.x_read_latch.net21:F57)=0 v(x_col_grp_57.x_read_latch.net23:F60)=0.7
.ic v(dout_58)=0 v(x_col_grp_58.x_read_latch.net21:F57)=0 v(x_col_grp_58.x_read_latch.net23:F60)=0.7
.ic v(dout_59)=0 v(x_col_grp_59.x_read_latch.net21:F57)=0 v(x_col_grp_59.x_read_latch.net23:F60)=0.7
.ic v(dout_60)=0 v(x_col_grp_60.x_read_latch.net21:F57)=0 v(x_col_grp_60.x_read_latch.net23:F60)=0.7
.ic v(dout_61)=0 v(x_col_grp_61.x_read_latch.net21:F57)=0 v(x_col_grp_61.x_read_latch.net23:F60)=0.7
.ic v(dout_62)=0 v(x_col_grp_62.x_read_latch.net21:F57)=0 v(x_col_grp_62.x_read_latch.net23:F60)=0.7
.ic v(dout_63)=0 v(x_col_grp_63.x_read_latch.net21:F57)=0 v(x_col_grp_63.x_read_latch.net23:F60)=0.7

.option DELMAX=0.1n
.tran 0.25n 19n 0.01n

.measure tran pleak_dc avg 'abs(vdd*I(vvdd))' from=0.8n to=3.04n
.measure tran pleak_win avg 'abs(vdd*I(vvdd))' from=17n to=17.5n
.measure tran twrite1 trig V(wl_31) val='0.5*vdd' fall=1 targ V(x_col_grp_0.x_col_r_2.x_mem_cell_15.ln_5:13) val='0.9*vdd' td=14.55n rise=1
.measure tran twrite2 trig V(wl_31) val='0.5*vdd' fall=1 targ V(x_col_grp_0.x_col_r_2.x_mem_cell_15.ln_6:12) val='0.1*vdd' td=14.55n fall=1
.measure tran tdiff trig V(wl_31) val='0.5*vdd' fall=2 targ V(x_col_grp_0.san,x_col_grp_0.sa) val=0.2 val=0.2 td=18n rise=1
.measure tran tsa1 trig V(sae) val='0.5*vdd' rise=2 targ V(dout_3) val='0.9*vdd' td=18n rise=1
.measure tran chk_q find V(x_col_grp_0.x_col_r_2.x_mem_cell_15.ln_5:13) at=15.4n
.measure tran chk_qb find V(x_col_grp_0.x_col_r_2.x_mem_cell_15.ln_6:12) at=15.4n
.measure tran chk_dout3_pre find V(dout_3) at=18.39n
.measure tran chk_dout3_post find V(dout_3) at=18.95n
.measure tran chk_dout0_post find V(dout_0) at=18.95n

.end