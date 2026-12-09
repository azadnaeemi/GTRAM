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

.subckt col_full_64x1
+ bl_l bl_r blb_l blb_r
+ wl_0 wl_1 wl_2 wl_3 wl_4 wl_5 wl_6 wl_7 wl_8 wl_9 wl_10 wl_11 wl_12 wl_13 wl_14 wl_15
+ wl_16 wl_17 wl_18 wl_19 wl_20 wl_21 wl_22 wl_23 wl_24 wl_25 wl_26 wl_27 wl_28 wl_29 wl_30 wl_31
+ wl_32 wl_33 wl_34 wl_35 wl_36 wl_37 wl_38 wl_39 wl_40 wl_41 wl_42 wl_43 wl_44 wl_45 wl_46 wl_47
+ wl_48 wl_49 wl_50 wl_51 wl_52 wl_53 wl_54 wl_55 wl_56 wl_57 wl_58 wl_59 wl_60 wl_61 wl_62 wl_63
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
rbl_31_32  n_bl_31  n_bl_32  Rbl
rblb_31_32 n_blb_31 n_blb_32 Rbl

* row = 32
x_mem_cell_32 wl_32 n_blb_32 n_bl_32 vdd vss gt3_6t_sram122
rbl_32_33  n_bl_32  n_bl_33  Rbl
rblb_32_33 n_blb_32 n_blb_33 Rbl

* row = 33
x_mem_cell_33 wl_33 n_blb_33 n_bl_33 vdd vss gt3_6t_sram122
rbl_33_34  n_bl_33  n_bl_34  Rbl
rblb_33_34 n_blb_33 n_blb_34 Rbl

* row = 34
x_mem_cell_34 wl_34 n_blb_34 n_bl_34 vdd vss gt3_6t_sram122
rbl_34_35  n_bl_34  n_bl_35  Rbl
rblb_34_35 n_blb_34 n_blb_35 Rbl

* row = 35
x_mem_cell_35 wl_35 n_blb_35 n_bl_35 vdd vss gt3_6t_sram122
rbl_35_36  n_bl_35  n_bl_36  Rbl
rblb_35_36 n_blb_35 n_blb_36 Rbl

* row = 36
x_mem_cell_36 wl_36 n_blb_36 n_bl_36 vdd vss gt3_6t_sram122
rbl_36_37  n_bl_36  n_bl_37  Rbl
rblb_36_37 n_blb_36 n_blb_37 Rbl

* row = 37
x_mem_cell_37 wl_37 n_blb_37 n_bl_37 vdd vss gt3_6t_sram122
rbl_37_38  n_bl_37  n_bl_38  Rbl
rblb_37_38 n_blb_37 n_blb_38 Rbl

* row = 38
x_mem_cell_38 wl_38 n_blb_38 n_bl_38 vdd vss gt3_6t_sram122
rbl_38_39  n_bl_38  n_bl_39  Rbl
rblb_38_39 n_blb_38 n_blb_39 Rbl

* row = 39
x_mem_cell_39 wl_39 n_blb_39 n_bl_39 vdd vss gt3_6t_sram122
rbl_39_40  n_bl_39  n_bl_40  Rbl
rblb_39_40 n_blb_39 n_blb_40 Rbl

* row = 40
x_mem_cell_40 wl_40 n_blb_40 n_bl_40 vdd vss gt3_6t_sram122
rbl_40_41  n_bl_40  n_bl_41  Rbl
rblb_40_41 n_blb_40 n_blb_41 Rbl

* row = 41
x_mem_cell_41 wl_41 n_blb_41 n_bl_41 vdd vss gt3_6t_sram122
rbl_41_42  n_bl_41  n_bl_42  Rbl
rblb_41_42 n_blb_41 n_blb_42 Rbl

* row = 42
x_mem_cell_42 wl_42 n_blb_42 n_bl_42 vdd vss gt3_6t_sram122
rbl_42_43  n_bl_42  n_bl_43  Rbl
rblb_42_43 n_blb_42 n_blb_43 Rbl

* row = 43
x_mem_cell_43 wl_43 n_blb_43 n_bl_43 vdd vss gt3_6t_sram122
rbl_43_44  n_bl_43  n_bl_44  Rbl
rblb_43_44 n_blb_43 n_blb_44 Rbl

* row = 44
x_mem_cell_44 wl_44 n_blb_44 n_bl_44 vdd vss gt3_6t_sram122
rbl_44_45  n_bl_44  n_bl_45  Rbl
rblb_44_45 n_blb_44 n_blb_45 Rbl

* row = 45
x_mem_cell_45 wl_45 n_blb_45 n_bl_45 vdd vss gt3_6t_sram122
rbl_45_46  n_bl_45  n_bl_46  Rbl
rblb_45_46 n_blb_45 n_blb_46 Rbl

* row = 46
x_mem_cell_46 wl_46 n_blb_46 n_bl_46 vdd vss gt3_6t_sram122
rbl_46_47  n_bl_46  n_bl_47  Rbl
rblb_46_47 n_blb_46 n_blb_47 Rbl

* row = 47
x_mem_cell_47 wl_47 n_blb_47 n_bl_47 vdd vss gt3_6t_sram122
rbl_47_48  n_bl_47  n_bl_48  Rbl
rblb_47_48 n_blb_47 n_blb_48 Rbl

* row = 48
x_mem_cell_48 wl_48 n_blb_48 n_bl_48 vdd vss gt3_6t_sram122
rbl_48_49  n_bl_48  n_bl_49  Rbl
rblb_48_49 n_blb_48 n_blb_49 Rbl

* row = 49
x_mem_cell_49 wl_49 n_blb_49 n_bl_49 vdd vss gt3_6t_sram122
rbl_49_50  n_bl_49  n_bl_50  Rbl
rblb_49_50 n_blb_49 n_blb_50 Rbl

* row = 50
x_mem_cell_50 wl_50 n_blb_50 n_bl_50 vdd vss gt3_6t_sram122
rbl_50_51  n_bl_50  n_bl_51  Rbl
rblb_50_51 n_blb_50 n_blb_51 Rbl

* row = 51
x_mem_cell_51 wl_51 n_blb_51 n_bl_51 vdd vss gt3_6t_sram122
rbl_51_52  n_bl_51  n_bl_52  Rbl
rblb_51_52 n_blb_51 n_blb_52 Rbl

* row = 52
x_mem_cell_52 wl_52 n_blb_52 n_bl_52 vdd vss gt3_6t_sram122
rbl_52_53  n_bl_52  n_bl_53  Rbl
rblb_52_53 n_blb_52 n_blb_53 Rbl

* row = 53
x_mem_cell_53 wl_53 n_blb_53 n_bl_53 vdd vss gt3_6t_sram122
rbl_53_54  n_bl_53  n_bl_54  Rbl
rblb_53_54 n_blb_53 n_blb_54 Rbl

* row = 54
x_mem_cell_54 wl_54 n_blb_54 n_bl_54 vdd vss gt3_6t_sram122
rbl_54_55  n_bl_54  n_bl_55  Rbl
rblb_54_55 n_blb_54 n_blb_55 Rbl

* row = 55
x_mem_cell_55 wl_55 n_blb_55 n_bl_55 vdd vss gt3_6t_sram122
rbl_55_56  n_bl_55  n_bl_56  Rbl
rblb_55_56 n_blb_55 n_blb_56 Rbl

* row = 56
x_mem_cell_56 wl_56 n_blb_56 n_bl_56 vdd vss gt3_6t_sram122
rbl_56_57  n_bl_56  n_bl_57  Rbl
rblb_56_57 n_blb_56 n_blb_57 Rbl

* row = 57
x_mem_cell_57 wl_57 n_blb_57 n_bl_57 vdd vss gt3_6t_sram122
rbl_57_58  n_bl_57  n_bl_58  Rbl
rblb_57_58 n_blb_57 n_blb_58 Rbl

* row = 58
x_mem_cell_58 wl_58 n_blb_58 n_bl_58 vdd vss gt3_6t_sram122
rbl_58_59  n_bl_58  n_bl_59  Rbl
rblb_58_59 n_blb_58 n_blb_59 Rbl

* row = 59
x_mem_cell_59 wl_59 n_blb_59 n_bl_59 vdd vss gt3_6t_sram122
rbl_59_60  n_bl_59  n_bl_60  Rbl
rblb_59_60 n_blb_59 n_blb_60 Rbl

* row = 60
x_mem_cell_60 wl_60 n_blb_60 n_bl_60 vdd vss gt3_6t_sram122
rbl_60_61  n_bl_60  n_bl_61  Rbl
rblb_60_61 n_blb_60 n_blb_61 Rbl

* row = 61
x_mem_cell_61 wl_61 n_blb_61 n_bl_61 vdd vss gt3_6t_sram122
rbl_61_62  n_bl_61  n_bl_62  Rbl
rblb_61_62 n_blb_61 n_blb_62 Rbl

* row = 62
x_mem_cell_62 wl_62 n_blb_62 n_bl_62 vdd vss gt3_6t_sram122
rbl_62_63  n_bl_62  n_bl_63  Rbl
rblb_62_63 n_blb_62 n_blb_63 Rbl

* row = 63
x_mem_cell_63 wl_63 n_blb_63 n_bl_63 vdd vss gt3_6t_sram122

rbl_63_r  bl_r  n_bl_63  Rbl/2
rblb_63_r blb_r n_blb_63 Rbl/2


.ends