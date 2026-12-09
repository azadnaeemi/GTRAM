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

.subckt col_grp_128x4
+ bl_l_1 bl_l_2 bl_l_3 bl_l_4 bl_r_1 bl_r_2 bl_r_3 bl_r_4
+ blb_l_1 blb_l_2 blb_l_3 blb_l_4 blb_r_1 blb_r_2 blb_r_3 blb_r_4
+ wl_0_t wl_1_t wl_2_t wl_3_t wl_4_t wl_5_t wl_6_t wl_7_t wl_8_t wl_9_t wl_10_t wl_11_t wl_12_t wl_13_t wl_14_t wl_15_t
+ wl_16_t wl_17_t wl_18_t wl_19_t wl_20_t wl_21_t wl_22_t wl_23_t wl_24_t wl_25_t wl_26_t wl_27_t wl_28_t wl_29_t wl_30_t wl_31_t
+ wl_32_t wl_33_t wl_34_t wl_35_t wl_36_t wl_37_t wl_38_t wl_39_t wl_40_t wl_41_t wl_42_t wl_43_t wl_44_t wl_45_t wl_46_t wl_47_t
+ wl_48_t wl_49_t wl_50_t wl_51_t wl_52_t wl_53_t wl_54_t wl_55_t wl_56_t wl_57_t wl_58_t wl_59_t wl_60_t wl_61_t wl_62_t wl_63_t
+ wl_64_t wl_65_t wl_66_t wl_67_t wl_68_t wl_69_t wl_70_t wl_71_t wl_72_t wl_73_t wl_74_t wl_75_t wl_76_t wl_77_t wl_78_t wl_79_t
+ wl_80_t wl_81_t wl_82_t wl_83_t wl_84_t wl_85_t wl_86_t wl_87_t wl_88_t wl_89_t wl_90_t wl_91_t wl_92_t wl_93_t wl_94_t wl_95_t
+ wl_96_t wl_97_t wl_98_t wl_99_t wl_100_t wl_101_t wl_102_t wl_103_t wl_104_t wl_105_t wl_106_t wl_107_t wl_108_t wl_109_t wl_110_t wl_111_t
+ wl_112_t wl_113_t wl_114_t wl_115_t wl_116_t wl_117_t wl_118_t wl_119_t wl_120_t wl_121_t wl_122_t wl_123_t wl_124_t wl_125_t wl_126_t wl_127_t
+ wl_0_b wl_1_b wl_2_b wl_3_b wl_4_b wl_5_b wl_6_b wl_7_b wl_8_b wl_9_b wl_10_b wl_11_b wl_12_b wl_13_b wl_14_b wl_15_b
+ wl_16_b wl_17_b wl_18_b wl_19_b wl_20_b wl_21_b wl_22_b wl_23_b wl_24_b wl_25_b wl_26_b wl_27_b wl_28_b wl_29_b wl_30_b wl_31_b
+ wl_32_b wl_33_b wl_34_b wl_35_b wl_36_b wl_37_b wl_38_b wl_39_b wl_40_b wl_41_b wl_42_b wl_43_b wl_44_b wl_45_b wl_46_b wl_47_b
+ wl_48_b wl_49_b wl_50_b wl_51_b wl_52_b wl_53_b wl_54_b wl_55_b wl_56_b wl_57_b wl_58_b wl_59_b wl_60_b wl_61_b wl_62_b wl_63_b
+ wl_64_b wl_65_b wl_66_b wl_67_b wl_68_b wl_69_b wl_70_b wl_71_b wl_72_b wl_73_b wl_74_b wl_75_b wl_76_b wl_77_b wl_78_b wl_79_b
+ wl_80_b wl_81_b wl_82_b wl_83_b wl_84_b wl_85_b wl_86_b wl_87_b wl_88_b wl_89_b wl_90_b wl_91_b wl_92_b wl_93_b wl_94_b wl_95_b
+ wl_96_b wl_97_b wl_98_b wl_99_b wl_100_b wl_101_b wl_102_b wl_103_b wl_104_b wl_105_b wl_106_b wl_107_b wl_108_b wl_109_b wl_110_b wl_111_b
+ wl_112_b wl_113_b wl_114_b wl_115_b wl_116_b wl_117_b wl_118_b wl_119_b wl_120_b wl_121_b wl_122_b wl_123_b wl_124_b wl_125_b wl_126_b wl_127_b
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
rwl_t_32 wl_32_t n_wl_1_32 'rwl/2'
rwl_t_33 wl_33_t n_wl_1_33 'rwl/2'
rwl_t_34 wl_34_t n_wl_1_34 'rwl/2'
rwl_t_35 wl_35_t n_wl_1_35 'rwl/2'
rwl_t_36 wl_36_t n_wl_1_36 'rwl/2'
rwl_t_37 wl_37_t n_wl_1_37 'rwl/2'
rwl_t_38 wl_38_t n_wl_1_38 'rwl/2'
rwl_t_39 wl_39_t n_wl_1_39 'rwl/2'
rwl_t_40 wl_40_t n_wl_1_40 'rwl/2'
rwl_t_41 wl_41_t n_wl_1_41 'rwl/2'
rwl_t_42 wl_42_t n_wl_1_42 'rwl/2'
rwl_t_43 wl_43_t n_wl_1_43 'rwl/2'
rwl_t_44 wl_44_t n_wl_1_44 'rwl/2'
rwl_t_45 wl_45_t n_wl_1_45 'rwl/2'
rwl_t_46 wl_46_t n_wl_1_46 'rwl/2'
rwl_t_47 wl_47_t n_wl_1_47 'rwl/2'
rwl_t_48 wl_48_t n_wl_1_48 'rwl/2'
rwl_t_49 wl_49_t n_wl_1_49 'rwl/2'
rwl_t_50 wl_50_t n_wl_1_50 'rwl/2'
rwl_t_51 wl_51_t n_wl_1_51 'rwl/2'
rwl_t_52 wl_52_t n_wl_1_52 'rwl/2'
rwl_t_53 wl_53_t n_wl_1_53 'rwl/2'
rwl_t_54 wl_54_t n_wl_1_54 'rwl/2'
rwl_t_55 wl_55_t n_wl_1_55 'rwl/2'
rwl_t_56 wl_56_t n_wl_1_56 'rwl/2'
rwl_t_57 wl_57_t n_wl_1_57 'rwl/2'
rwl_t_58 wl_58_t n_wl_1_58 'rwl/2'
rwl_t_59 wl_59_t n_wl_1_59 'rwl/2'
rwl_t_60 wl_60_t n_wl_1_60 'rwl/2'
rwl_t_61 wl_61_t n_wl_1_61 'rwl/2'
rwl_t_62 wl_62_t n_wl_1_62 'rwl/2'
rwl_t_63 wl_63_t n_wl_1_63 'rwl/2'
rwl_t_64 wl_64_t n_wl_1_64 'rwl/2'
rwl_t_65 wl_65_t n_wl_1_65 'rwl/2'
rwl_t_66 wl_66_t n_wl_1_66 'rwl/2'
rwl_t_67 wl_67_t n_wl_1_67 'rwl/2'
rwl_t_68 wl_68_t n_wl_1_68 'rwl/2'
rwl_t_69 wl_69_t n_wl_1_69 'rwl/2'
rwl_t_70 wl_70_t n_wl_1_70 'rwl/2'
rwl_t_71 wl_71_t n_wl_1_71 'rwl/2'
rwl_t_72 wl_72_t n_wl_1_72 'rwl/2'
rwl_t_73 wl_73_t n_wl_1_73 'rwl/2'
rwl_t_74 wl_74_t n_wl_1_74 'rwl/2'
rwl_t_75 wl_75_t n_wl_1_75 'rwl/2'
rwl_t_76 wl_76_t n_wl_1_76 'rwl/2'
rwl_t_77 wl_77_t n_wl_1_77 'rwl/2'
rwl_t_78 wl_78_t n_wl_1_78 'rwl/2'
rwl_t_79 wl_79_t n_wl_1_79 'rwl/2'
rwl_t_80 wl_80_t n_wl_1_80 'rwl/2'
rwl_t_81 wl_81_t n_wl_1_81 'rwl/2'
rwl_t_82 wl_82_t n_wl_1_82 'rwl/2'
rwl_t_83 wl_83_t n_wl_1_83 'rwl/2'
rwl_t_84 wl_84_t n_wl_1_84 'rwl/2'
rwl_t_85 wl_85_t n_wl_1_85 'rwl/2'
rwl_t_86 wl_86_t n_wl_1_86 'rwl/2'
rwl_t_87 wl_87_t n_wl_1_87 'rwl/2'
rwl_t_88 wl_88_t n_wl_1_88 'rwl/2'
rwl_t_89 wl_89_t n_wl_1_89 'rwl/2'
rwl_t_90 wl_90_t n_wl_1_90 'rwl/2'
rwl_t_91 wl_91_t n_wl_1_91 'rwl/2'
rwl_t_92 wl_92_t n_wl_1_92 'rwl/2'
rwl_t_93 wl_93_t n_wl_1_93 'rwl/2'
rwl_t_94 wl_94_t n_wl_1_94 'rwl/2'
rwl_t_95 wl_95_t n_wl_1_95 'rwl/2'
rwl_t_96 wl_96_t n_wl_1_96 'rwl/2'
rwl_t_97 wl_97_t n_wl_1_97 'rwl/2'
rwl_t_98 wl_98_t n_wl_1_98 'rwl/2'
rwl_t_99 wl_99_t n_wl_1_99 'rwl/2'
rwl_t_100 wl_100_t n_wl_1_100 'rwl/2'
rwl_t_101 wl_101_t n_wl_1_101 'rwl/2'
rwl_t_102 wl_102_t n_wl_1_102 'rwl/2'
rwl_t_103 wl_103_t n_wl_1_103 'rwl/2'
rwl_t_104 wl_104_t n_wl_1_104 'rwl/2'
rwl_t_105 wl_105_t n_wl_1_105 'rwl/2'
rwl_t_106 wl_106_t n_wl_1_106 'rwl/2'
rwl_t_107 wl_107_t n_wl_1_107 'rwl/2'
rwl_t_108 wl_108_t n_wl_1_108 'rwl/2'
rwl_t_109 wl_109_t n_wl_1_109 'rwl/2'
rwl_t_110 wl_110_t n_wl_1_110 'rwl/2'
rwl_t_111 wl_111_t n_wl_1_111 'rwl/2'
rwl_t_112 wl_112_t n_wl_1_112 'rwl/2'
rwl_t_113 wl_113_t n_wl_1_113 'rwl/2'
rwl_t_114 wl_114_t n_wl_1_114 'rwl/2'
rwl_t_115 wl_115_t n_wl_1_115 'rwl/2'
rwl_t_116 wl_116_t n_wl_1_116 'rwl/2'
rwl_t_117 wl_117_t n_wl_1_117 'rwl/2'
rwl_t_118 wl_118_t n_wl_1_118 'rwl/2'
rwl_t_119 wl_119_t n_wl_1_119 'rwl/2'
rwl_t_120 wl_120_t n_wl_1_120 'rwl/2'
rwl_t_121 wl_121_t n_wl_1_121 'rwl/2'
rwl_t_122 wl_122_t n_wl_1_122 'rwl/2'
rwl_t_123 wl_123_t n_wl_1_123 'rwl/2'
rwl_t_124 wl_124_t n_wl_1_124 'rwl/2'
rwl_t_125 wl_125_t n_wl_1_125 'rwl/2'
rwl_t_126 wl_126_t n_wl_1_126 'rwl/2'
rwl_t_127 wl_127_t n_wl_1_127 'rwl/2'




* Left column 1
x_col_l_1 bl_l_1 bl_mux_r_1 blb_l_1 blb_mux_r_1
+ n_wl_1_0 n_wl_1_1 n_wl_1_2 n_wl_1_3 n_wl_1_4 n_wl_1_5 n_wl_1_6 n_wl_1_7 n_wl_1_8 n_wl_1_9 n_wl_1_10 n_wl_1_11 n_wl_1_12 n_wl_1_13 n_wl_1_14 n_wl_1_15
+ n_wl_1_16 n_wl_1_17 n_wl_1_18 n_wl_1_19 n_wl_1_20 n_wl_1_21 n_wl_1_22 n_wl_1_23 n_wl_1_24 n_wl_1_25 n_wl_1_26 n_wl_1_27 n_wl_1_28 n_wl_1_29 n_wl_1_30 n_wl_1_31
+ n_wl_1_32 n_wl_1_33 n_wl_1_34 n_wl_1_35 n_wl_1_36 n_wl_1_37 n_wl_1_38 n_wl_1_39 n_wl_1_40 n_wl_1_41 n_wl_1_42 n_wl_1_43 n_wl_1_44 n_wl_1_45 n_wl_1_46 n_wl_1_47
+ n_wl_1_48 n_wl_1_49 n_wl_1_50 n_wl_1_51 n_wl_1_52 n_wl_1_53 n_wl_1_54 n_wl_1_55 n_wl_1_56 n_wl_1_57 n_wl_1_58 n_wl_1_59 n_wl_1_60 n_wl_1_61 n_wl_1_62 n_wl_1_63
+ vdd vss
+ col_full_64x1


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
rwl_1_32 n_wl_1_32 n_wl_2_32 rwl
rwl_1_33 n_wl_1_33 n_wl_2_33 rwl
rwl_1_34 n_wl_1_34 n_wl_2_34 rwl
rwl_1_35 n_wl_1_35 n_wl_2_35 rwl
rwl_1_36 n_wl_1_36 n_wl_2_36 rwl
rwl_1_37 n_wl_1_37 n_wl_2_37 rwl
rwl_1_38 n_wl_1_38 n_wl_2_38 rwl
rwl_1_39 n_wl_1_39 n_wl_2_39 rwl
rwl_1_40 n_wl_1_40 n_wl_2_40 rwl
rwl_1_41 n_wl_1_41 n_wl_2_41 rwl
rwl_1_42 n_wl_1_42 n_wl_2_42 rwl
rwl_1_43 n_wl_1_43 n_wl_2_43 rwl
rwl_1_44 n_wl_1_44 n_wl_2_44 rwl
rwl_1_45 n_wl_1_45 n_wl_2_45 rwl
rwl_1_46 n_wl_1_46 n_wl_2_46 rwl
rwl_1_47 n_wl_1_47 n_wl_2_47 rwl
rwl_1_48 n_wl_1_48 n_wl_2_48 rwl
rwl_1_49 n_wl_1_49 n_wl_2_49 rwl
rwl_1_50 n_wl_1_50 n_wl_2_50 rwl
rwl_1_51 n_wl_1_51 n_wl_2_51 rwl
rwl_1_52 n_wl_1_52 n_wl_2_52 rwl
rwl_1_53 n_wl_1_53 n_wl_2_53 rwl
rwl_1_54 n_wl_1_54 n_wl_2_54 rwl
rwl_1_55 n_wl_1_55 n_wl_2_55 rwl
rwl_1_56 n_wl_1_56 n_wl_2_56 rwl
rwl_1_57 n_wl_1_57 n_wl_2_57 rwl
rwl_1_58 n_wl_1_58 n_wl_2_58 rwl
rwl_1_59 n_wl_1_59 n_wl_2_59 rwl
rwl_1_60 n_wl_1_60 n_wl_2_60 rwl
rwl_1_61 n_wl_1_61 n_wl_2_61 rwl
rwl_1_62 n_wl_1_62 n_wl_2_62 rwl
rwl_1_63 n_wl_1_63 n_wl_2_63 rwl





* Left column 2
x_col_l_2 bl_l_2 bl_mux_r_2 blb_l_2 blb_mux_r_2
+ n_wl_2_0 n_wl_2_1 n_wl_2_2 n_wl_2_3 n_wl_2_4 n_wl_2_5 n_wl_2_6 n_wl_2_7 n_wl_2_8 n_wl_2_9 n_wl_2_10 n_wl_2_11 n_wl_2_12 n_wl_2_13 n_wl_2_14 n_wl_2_15
+ n_wl_2_16 n_wl_2_17 n_wl_2_18 n_wl_2_19 n_wl_2_20 n_wl_2_21 n_wl_2_22 n_wl_2_23 n_wl_2_24 n_wl_2_25 n_wl_2_26 n_wl_2_27 n_wl_2_28 n_wl_2_29 n_wl_2_30 n_wl_2_31
+ n_wl_2_32 n_wl_2_33 n_wl_2_34 n_wl_2_35 n_wl_2_36 n_wl_2_37 n_wl_2_38 n_wl_2_39 n_wl_2_40 n_wl_2_41 n_wl_2_42 n_wl_2_43 n_wl_2_44 n_wl_2_45 n_wl_2_46 n_wl_2_47
+ n_wl_2_48 n_wl_2_49 n_wl_2_50 n_wl_2_51 n_wl_2_52 n_wl_2_53 n_wl_2_54 n_wl_2_55 n_wl_2_56 n_wl_2_57 n_wl_2_58 n_wl_2_59 n_wl_2_60 n_wl_2_61 n_wl_2_62 n_wl_2_63
+ vdd vss
+ col_full_64x1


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
rwl_2_32 n_wl_2_32 n_wl_3_32 rwl
rwl_2_33 n_wl_2_33 n_wl_3_33 rwl
rwl_2_34 n_wl_2_34 n_wl_3_34 rwl
rwl_2_35 n_wl_2_35 n_wl_3_35 rwl
rwl_2_36 n_wl_2_36 n_wl_3_36 rwl
rwl_2_37 n_wl_2_37 n_wl_3_37 rwl
rwl_2_38 n_wl_2_38 n_wl_3_38 rwl
rwl_2_39 n_wl_2_39 n_wl_3_39 rwl
rwl_2_40 n_wl_2_40 n_wl_3_40 rwl
rwl_2_41 n_wl_2_41 n_wl_3_41 rwl
rwl_2_42 n_wl_2_42 n_wl_3_42 rwl
rwl_2_43 n_wl_2_43 n_wl_3_43 rwl
rwl_2_44 n_wl_2_44 n_wl_3_44 rwl
rwl_2_45 n_wl_2_45 n_wl_3_45 rwl
rwl_2_46 n_wl_2_46 n_wl_3_46 rwl
rwl_2_47 n_wl_2_47 n_wl_3_47 rwl
rwl_2_48 n_wl_2_48 n_wl_3_48 rwl
rwl_2_49 n_wl_2_49 n_wl_3_49 rwl
rwl_2_50 n_wl_2_50 n_wl_3_50 rwl
rwl_2_51 n_wl_2_51 n_wl_3_51 rwl
rwl_2_52 n_wl_2_52 n_wl_3_52 rwl
rwl_2_53 n_wl_2_53 n_wl_3_53 rwl
rwl_2_54 n_wl_2_54 n_wl_3_54 rwl
rwl_2_55 n_wl_2_55 n_wl_3_55 rwl
rwl_2_56 n_wl_2_56 n_wl_3_56 rwl
rwl_2_57 n_wl_2_57 n_wl_3_57 rwl
rwl_2_58 n_wl_2_58 n_wl_3_58 rwl
rwl_2_59 n_wl_2_59 n_wl_3_59 rwl
rwl_2_60 n_wl_2_60 n_wl_3_60 rwl
rwl_2_61 n_wl_2_61 n_wl_3_61 rwl
rwl_2_62 n_wl_2_62 n_wl_3_62 rwl
rwl_2_63 n_wl_2_63 n_wl_3_63 rwl





* Left column 3
x_col_l_3 bl_l_3 bl_mux_r_3 blb_l_3 blb_mux_r_3
+ n_wl_3_0 n_wl_3_1 n_wl_3_2 n_wl_3_3 n_wl_3_4 n_wl_3_5 n_wl_3_6 n_wl_3_7 n_wl_3_8 n_wl_3_9 n_wl_3_10 n_wl_3_11 n_wl_3_12 n_wl_3_13 n_wl_3_14 n_wl_3_15
+ n_wl_3_16 n_wl_3_17 n_wl_3_18 n_wl_3_19 n_wl_3_20 n_wl_3_21 n_wl_3_22 n_wl_3_23 n_wl_3_24 n_wl_3_25 n_wl_3_26 n_wl_3_27 n_wl_3_28 n_wl_3_29 n_wl_3_30 n_wl_3_31
+ n_wl_3_32 n_wl_3_33 n_wl_3_34 n_wl_3_35 n_wl_3_36 n_wl_3_37 n_wl_3_38 n_wl_3_39 n_wl_3_40 n_wl_3_41 n_wl_3_42 n_wl_3_43 n_wl_3_44 n_wl_3_45 n_wl_3_46 n_wl_3_47
+ n_wl_3_48 n_wl_3_49 n_wl_3_50 n_wl_3_51 n_wl_3_52 n_wl_3_53 n_wl_3_54 n_wl_3_55 n_wl_3_56 n_wl_3_57 n_wl_3_58 n_wl_3_59 n_wl_3_60 n_wl_3_61 n_wl_3_62 n_wl_3_63
+ vdd vss
+ col_full_64x1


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
rwl_3_32 n_wl_3_32 n_wl_4_32 rwl
rwl_3_33 n_wl_3_33 n_wl_4_33 rwl
rwl_3_34 n_wl_3_34 n_wl_4_34 rwl
rwl_3_35 n_wl_3_35 n_wl_4_35 rwl
rwl_3_36 n_wl_3_36 n_wl_4_36 rwl
rwl_3_37 n_wl_3_37 n_wl_4_37 rwl
rwl_3_38 n_wl_3_38 n_wl_4_38 rwl
rwl_3_39 n_wl_3_39 n_wl_4_39 rwl
rwl_3_40 n_wl_3_40 n_wl_4_40 rwl
rwl_3_41 n_wl_3_41 n_wl_4_41 rwl
rwl_3_42 n_wl_3_42 n_wl_4_42 rwl
rwl_3_43 n_wl_3_43 n_wl_4_43 rwl
rwl_3_44 n_wl_3_44 n_wl_4_44 rwl
rwl_3_45 n_wl_3_45 n_wl_4_45 rwl
rwl_3_46 n_wl_3_46 n_wl_4_46 rwl
rwl_3_47 n_wl_3_47 n_wl_4_47 rwl
rwl_3_48 n_wl_3_48 n_wl_4_48 rwl
rwl_3_49 n_wl_3_49 n_wl_4_49 rwl
rwl_3_50 n_wl_3_50 n_wl_4_50 rwl
rwl_3_51 n_wl_3_51 n_wl_4_51 rwl
rwl_3_52 n_wl_3_52 n_wl_4_52 rwl
rwl_3_53 n_wl_3_53 n_wl_4_53 rwl
rwl_3_54 n_wl_3_54 n_wl_4_54 rwl
rwl_3_55 n_wl_3_55 n_wl_4_55 rwl
rwl_3_56 n_wl_3_56 n_wl_4_56 rwl
rwl_3_57 n_wl_3_57 n_wl_4_57 rwl
rwl_3_58 n_wl_3_58 n_wl_4_58 rwl
rwl_3_59 n_wl_3_59 n_wl_4_59 rwl
rwl_3_60 n_wl_3_60 n_wl_4_60 rwl
rwl_3_61 n_wl_3_61 n_wl_4_61 rwl
rwl_3_62 n_wl_3_62 n_wl_4_62 rwl
rwl_3_63 n_wl_3_63 n_wl_4_63 rwl





* Left column 4
x_col_l_4 bl_l_4 bl_mux_r_4 blb_l_4 blb_mux_r_4
+ n_wl_4_0 n_wl_4_1 n_wl_4_2 n_wl_4_3 n_wl_4_4 n_wl_4_5 n_wl_4_6 n_wl_4_7 n_wl_4_8 n_wl_4_9 n_wl_4_10 n_wl_4_11 n_wl_4_12 n_wl_4_13 n_wl_4_14 n_wl_4_15
+ n_wl_4_16 n_wl_4_17 n_wl_4_18 n_wl_4_19 n_wl_4_20 n_wl_4_21 n_wl_4_22 n_wl_4_23 n_wl_4_24 n_wl_4_25 n_wl_4_26 n_wl_4_27 n_wl_4_28 n_wl_4_29 n_wl_4_30 n_wl_4_31
+ n_wl_4_32 n_wl_4_33 n_wl_4_34 n_wl_4_35 n_wl_4_36 n_wl_4_37 n_wl_4_38 n_wl_4_39 n_wl_4_40 n_wl_4_41 n_wl_4_42 n_wl_4_43 n_wl_4_44 n_wl_4_45 n_wl_4_46 n_wl_4_47
+ n_wl_4_48 n_wl_4_49 n_wl_4_50 n_wl_4_51 n_wl_4_52 n_wl_4_53 n_wl_4_54 n_wl_4_55 n_wl_4_56 n_wl_4_57 n_wl_4_58 n_wl_4_59 n_wl_4_60 n_wl_4_61 n_wl_4_62 n_wl_4_63
+ vdd vss
+ col_full_64x1







* Right column 1
x_col_r_1 bl_mux_l_1 bl_r_1 blb_mux_l_1 blb_r_1
+ n_wl_1_64 n_wl_1_65 n_wl_1_66 n_wl_1_67 n_wl_1_68 n_wl_1_69 n_wl_1_70 n_wl_1_71 n_wl_1_72 n_wl_1_73 n_wl_1_74 n_wl_1_75 n_wl_1_76 n_wl_1_77 n_wl_1_78 n_wl_1_79
+ n_wl_1_80 n_wl_1_81 n_wl_1_82 n_wl_1_83 n_wl_1_84 n_wl_1_85 n_wl_1_86 n_wl_1_87 n_wl_1_88 n_wl_1_89 n_wl_1_90 n_wl_1_91 n_wl_1_92 n_wl_1_93 n_wl_1_94 n_wl_1_95
+ n_wl_1_96 n_wl_1_97 n_wl_1_98 n_wl_1_99 n_wl_1_100 n_wl_1_101 n_wl_1_102 n_wl_1_103 n_wl_1_104 n_wl_1_105 n_wl_1_106 n_wl_1_107 n_wl_1_108 n_wl_1_109 n_wl_1_110 n_wl_1_111
+ n_wl_1_112 n_wl_1_113 n_wl_1_114 n_wl_1_115 n_wl_1_116 n_wl_1_117 n_wl_1_118 n_wl_1_119 n_wl_1_120 n_wl_1_121 n_wl_1_122 n_wl_1_123 n_wl_1_124 n_wl_1_125 n_wl_1_126 n_wl_1_127
+ vdd vss
+ col_full_64x1


rwl_1_64 n_wl_1_64 n_wl_2_64 rwl
rwl_1_65 n_wl_1_65 n_wl_2_65 rwl
rwl_1_66 n_wl_1_66 n_wl_2_66 rwl
rwl_1_67 n_wl_1_67 n_wl_2_67 rwl
rwl_1_68 n_wl_1_68 n_wl_2_68 rwl
rwl_1_69 n_wl_1_69 n_wl_2_69 rwl
rwl_1_70 n_wl_1_70 n_wl_2_70 rwl
rwl_1_71 n_wl_1_71 n_wl_2_71 rwl
rwl_1_72 n_wl_1_72 n_wl_2_72 rwl
rwl_1_73 n_wl_1_73 n_wl_2_73 rwl
rwl_1_74 n_wl_1_74 n_wl_2_74 rwl
rwl_1_75 n_wl_1_75 n_wl_2_75 rwl
rwl_1_76 n_wl_1_76 n_wl_2_76 rwl
rwl_1_77 n_wl_1_77 n_wl_2_77 rwl
rwl_1_78 n_wl_1_78 n_wl_2_78 rwl
rwl_1_79 n_wl_1_79 n_wl_2_79 rwl
rwl_1_80 n_wl_1_80 n_wl_2_80 rwl
rwl_1_81 n_wl_1_81 n_wl_2_81 rwl
rwl_1_82 n_wl_1_82 n_wl_2_82 rwl
rwl_1_83 n_wl_1_83 n_wl_2_83 rwl
rwl_1_84 n_wl_1_84 n_wl_2_84 rwl
rwl_1_85 n_wl_1_85 n_wl_2_85 rwl
rwl_1_86 n_wl_1_86 n_wl_2_86 rwl
rwl_1_87 n_wl_1_87 n_wl_2_87 rwl
rwl_1_88 n_wl_1_88 n_wl_2_88 rwl
rwl_1_89 n_wl_1_89 n_wl_2_89 rwl
rwl_1_90 n_wl_1_90 n_wl_2_90 rwl
rwl_1_91 n_wl_1_91 n_wl_2_91 rwl
rwl_1_92 n_wl_1_92 n_wl_2_92 rwl
rwl_1_93 n_wl_1_93 n_wl_2_93 rwl
rwl_1_94 n_wl_1_94 n_wl_2_94 rwl
rwl_1_95 n_wl_1_95 n_wl_2_95 rwl
rwl_1_96 n_wl_1_96 n_wl_2_96 rwl
rwl_1_97 n_wl_1_97 n_wl_2_97 rwl
rwl_1_98 n_wl_1_98 n_wl_2_98 rwl
rwl_1_99 n_wl_1_99 n_wl_2_99 rwl
rwl_1_100 n_wl_1_100 n_wl_2_100 rwl
rwl_1_101 n_wl_1_101 n_wl_2_101 rwl
rwl_1_102 n_wl_1_102 n_wl_2_102 rwl
rwl_1_103 n_wl_1_103 n_wl_2_103 rwl
rwl_1_104 n_wl_1_104 n_wl_2_104 rwl
rwl_1_105 n_wl_1_105 n_wl_2_105 rwl
rwl_1_106 n_wl_1_106 n_wl_2_106 rwl
rwl_1_107 n_wl_1_107 n_wl_2_107 rwl
rwl_1_108 n_wl_1_108 n_wl_2_108 rwl
rwl_1_109 n_wl_1_109 n_wl_2_109 rwl
rwl_1_110 n_wl_1_110 n_wl_2_110 rwl
rwl_1_111 n_wl_1_111 n_wl_2_111 rwl
rwl_1_112 n_wl_1_112 n_wl_2_112 rwl
rwl_1_113 n_wl_1_113 n_wl_2_113 rwl
rwl_1_114 n_wl_1_114 n_wl_2_114 rwl
rwl_1_115 n_wl_1_115 n_wl_2_115 rwl
rwl_1_116 n_wl_1_116 n_wl_2_116 rwl
rwl_1_117 n_wl_1_117 n_wl_2_117 rwl
rwl_1_118 n_wl_1_118 n_wl_2_118 rwl
rwl_1_119 n_wl_1_119 n_wl_2_119 rwl
rwl_1_120 n_wl_1_120 n_wl_2_120 rwl
rwl_1_121 n_wl_1_121 n_wl_2_121 rwl
rwl_1_122 n_wl_1_122 n_wl_2_122 rwl
rwl_1_123 n_wl_1_123 n_wl_2_123 rwl
rwl_1_124 n_wl_1_124 n_wl_2_124 rwl
rwl_1_125 n_wl_1_125 n_wl_2_125 rwl
rwl_1_126 n_wl_1_126 n_wl_2_126 rwl
rwl_1_127 n_wl_1_127 n_wl_2_127 rwl





* Right column 2
x_col_r_2 bl_mux_l_2 bl_r_2 blb_mux_l_2 blb_r_2
+ n_wl_2_64 n_wl_2_65 n_wl_2_66 n_wl_2_67 n_wl_2_68 n_wl_2_69 n_wl_2_70 n_wl_2_71 n_wl_2_72 n_wl_2_73 n_wl_2_74 n_wl_2_75 n_wl_2_76 n_wl_2_77 n_wl_2_78 n_wl_2_79
+ n_wl_2_80 n_wl_2_81 n_wl_2_82 n_wl_2_83 n_wl_2_84 n_wl_2_85 n_wl_2_86 n_wl_2_87 n_wl_2_88 n_wl_2_89 n_wl_2_90 n_wl_2_91 n_wl_2_92 n_wl_2_93 n_wl_2_94 n_wl_2_95
+ n_wl_2_96 n_wl_2_97 n_wl_2_98 n_wl_2_99 n_wl_2_100 n_wl_2_101 n_wl_2_102 n_wl_2_103 n_wl_2_104 n_wl_2_105 n_wl_2_106 n_wl_2_107 n_wl_2_108 n_wl_2_109 n_wl_2_110 n_wl_2_111
+ n_wl_2_112 n_wl_2_113 n_wl_2_114 n_wl_2_115 n_wl_2_116 n_wl_2_117 n_wl_2_118 n_wl_2_119 n_wl_2_120 n_wl_2_121 n_wl_2_122 n_wl_2_123 n_wl_2_124 n_wl_2_125 n_wl_2_126 n_wl_2_127
+ vdd vss
+ col_full_64x1


rwl_2_64 n_wl_2_64 n_wl_3_64 rwl
rwl_2_65 n_wl_2_65 n_wl_3_65 rwl
rwl_2_66 n_wl_2_66 n_wl_3_66 rwl
rwl_2_67 n_wl_2_67 n_wl_3_67 rwl
rwl_2_68 n_wl_2_68 n_wl_3_68 rwl
rwl_2_69 n_wl_2_69 n_wl_3_69 rwl
rwl_2_70 n_wl_2_70 n_wl_3_70 rwl
rwl_2_71 n_wl_2_71 n_wl_3_71 rwl
rwl_2_72 n_wl_2_72 n_wl_3_72 rwl
rwl_2_73 n_wl_2_73 n_wl_3_73 rwl
rwl_2_74 n_wl_2_74 n_wl_3_74 rwl
rwl_2_75 n_wl_2_75 n_wl_3_75 rwl
rwl_2_76 n_wl_2_76 n_wl_3_76 rwl
rwl_2_77 n_wl_2_77 n_wl_3_77 rwl
rwl_2_78 n_wl_2_78 n_wl_3_78 rwl
rwl_2_79 n_wl_2_79 n_wl_3_79 rwl
rwl_2_80 n_wl_2_80 n_wl_3_80 rwl
rwl_2_81 n_wl_2_81 n_wl_3_81 rwl
rwl_2_82 n_wl_2_82 n_wl_3_82 rwl
rwl_2_83 n_wl_2_83 n_wl_3_83 rwl
rwl_2_84 n_wl_2_84 n_wl_3_84 rwl
rwl_2_85 n_wl_2_85 n_wl_3_85 rwl
rwl_2_86 n_wl_2_86 n_wl_3_86 rwl
rwl_2_87 n_wl_2_87 n_wl_3_87 rwl
rwl_2_88 n_wl_2_88 n_wl_3_88 rwl
rwl_2_89 n_wl_2_89 n_wl_3_89 rwl
rwl_2_90 n_wl_2_90 n_wl_3_90 rwl
rwl_2_91 n_wl_2_91 n_wl_3_91 rwl
rwl_2_92 n_wl_2_92 n_wl_3_92 rwl
rwl_2_93 n_wl_2_93 n_wl_3_93 rwl
rwl_2_94 n_wl_2_94 n_wl_3_94 rwl
rwl_2_95 n_wl_2_95 n_wl_3_95 rwl
rwl_2_96 n_wl_2_96 n_wl_3_96 rwl
rwl_2_97 n_wl_2_97 n_wl_3_97 rwl
rwl_2_98 n_wl_2_98 n_wl_3_98 rwl
rwl_2_99 n_wl_2_99 n_wl_3_99 rwl
rwl_2_100 n_wl_2_100 n_wl_3_100 rwl
rwl_2_101 n_wl_2_101 n_wl_3_101 rwl
rwl_2_102 n_wl_2_102 n_wl_3_102 rwl
rwl_2_103 n_wl_2_103 n_wl_3_103 rwl
rwl_2_104 n_wl_2_104 n_wl_3_104 rwl
rwl_2_105 n_wl_2_105 n_wl_3_105 rwl
rwl_2_106 n_wl_2_106 n_wl_3_106 rwl
rwl_2_107 n_wl_2_107 n_wl_3_107 rwl
rwl_2_108 n_wl_2_108 n_wl_3_108 rwl
rwl_2_109 n_wl_2_109 n_wl_3_109 rwl
rwl_2_110 n_wl_2_110 n_wl_3_110 rwl
rwl_2_111 n_wl_2_111 n_wl_3_111 rwl
rwl_2_112 n_wl_2_112 n_wl_3_112 rwl
rwl_2_113 n_wl_2_113 n_wl_3_113 rwl
rwl_2_114 n_wl_2_114 n_wl_3_114 rwl
rwl_2_115 n_wl_2_115 n_wl_3_115 rwl
rwl_2_116 n_wl_2_116 n_wl_3_116 rwl
rwl_2_117 n_wl_2_117 n_wl_3_117 rwl
rwl_2_118 n_wl_2_118 n_wl_3_118 rwl
rwl_2_119 n_wl_2_119 n_wl_3_119 rwl
rwl_2_120 n_wl_2_120 n_wl_3_120 rwl
rwl_2_121 n_wl_2_121 n_wl_3_121 rwl
rwl_2_122 n_wl_2_122 n_wl_3_122 rwl
rwl_2_123 n_wl_2_123 n_wl_3_123 rwl
rwl_2_124 n_wl_2_124 n_wl_3_124 rwl
rwl_2_125 n_wl_2_125 n_wl_3_125 rwl
rwl_2_126 n_wl_2_126 n_wl_3_126 rwl
rwl_2_127 n_wl_2_127 n_wl_3_127 rwl





* Right column 3
x_col_r_3 bl_mux_l_3 bl_r_3 blb_mux_l_3 blb_r_3
+ n_wl_3_64 n_wl_3_65 n_wl_3_66 n_wl_3_67 n_wl_3_68 n_wl_3_69 n_wl_3_70 n_wl_3_71 n_wl_3_72 n_wl_3_73 n_wl_3_74 n_wl_3_75 n_wl_3_76 n_wl_3_77 n_wl_3_78 n_wl_3_79
+ n_wl_3_80 n_wl_3_81 n_wl_3_82 n_wl_3_83 n_wl_3_84 n_wl_3_85 n_wl_3_86 n_wl_3_87 n_wl_3_88 n_wl_3_89 n_wl_3_90 n_wl_3_91 n_wl_3_92 n_wl_3_93 n_wl_3_94 n_wl_3_95
+ n_wl_3_96 n_wl_3_97 n_wl_3_98 n_wl_3_99 n_wl_3_100 n_wl_3_101 n_wl_3_102 n_wl_3_103 n_wl_3_104 n_wl_3_105 n_wl_3_106 n_wl_3_107 n_wl_3_108 n_wl_3_109 n_wl_3_110 n_wl_3_111
+ n_wl_3_112 n_wl_3_113 n_wl_3_114 n_wl_3_115 n_wl_3_116 n_wl_3_117 n_wl_3_118 n_wl_3_119 n_wl_3_120 n_wl_3_121 n_wl_3_122 n_wl_3_123 n_wl_3_124 n_wl_3_125 n_wl_3_126 n_wl_3_127
+ vdd vss
+ col_full_64x1


rwl_3_64 n_wl_3_64 n_wl_4_64 rwl
rwl_3_65 n_wl_3_65 n_wl_4_65 rwl
rwl_3_66 n_wl_3_66 n_wl_4_66 rwl
rwl_3_67 n_wl_3_67 n_wl_4_67 rwl
rwl_3_68 n_wl_3_68 n_wl_4_68 rwl
rwl_3_69 n_wl_3_69 n_wl_4_69 rwl
rwl_3_70 n_wl_3_70 n_wl_4_70 rwl
rwl_3_71 n_wl_3_71 n_wl_4_71 rwl
rwl_3_72 n_wl_3_72 n_wl_4_72 rwl
rwl_3_73 n_wl_3_73 n_wl_4_73 rwl
rwl_3_74 n_wl_3_74 n_wl_4_74 rwl
rwl_3_75 n_wl_3_75 n_wl_4_75 rwl
rwl_3_76 n_wl_3_76 n_wl_4_76 rwl
rwl_3_77 n_wl_3_77 n_wl_4_77 rwl
rwl_3_78 n_wl_3_78 n_wl_4_78 rwl
rwl_3_79 n_wl_3_79 n_wl_4_79 rwl
rwl_3_80 n_wl_3_80 n_wl_4_80 rwl
rwl_3_81 n_wl_3_81 n_wl_4_81 rwl
rwl_3_82 n_wl_3_82 n_wl_4_82 rwl
rwl_3_83 n_wl_3_83 n_wl_4_83 rwl
rwl_3_84 n_wl_3_84 n_wl_4_84 rwl
rwl_3_85 n_wl_3_85 n_wl_4_85 rwl
rwl_3_86 n_wl_3_86 n_wl_4_86 rwl
rwl_3_87 n_wl_3_87 n_wl_4_87 rwl
rwl_3_88 n_wl_3_88 n_wl_4_88 rwl
rwl_3_89 n_wl_3_89 n_wl_4_89 rwl
rwl_3_90 n_wl_3_90 n_wl_4_90 rwl
rwl_3_91 n_wl_3_91 n_wl_4_91 rwl
rwl_3_92 n_wl_3_92 n_wl_4_92 rwl
rwl_3_93 n_wl_3_93 n_wl_4_93 rwl
rwl_3_94 n_wl_3_94 n_wl_4_94 rwl
rwl_3_95 n_wl_3_95 n_wl_4_95 rwl
rwl_3_96 n_wl_3_96 n_wl_4_96 rwl
rwl_3_97 n_wl_3_97 n_wl_4_97 rwl
rwl_3_98 n_wl_3_98 n_wl_4_98 rwl
rwl_3_99 n_wl_3_99 n_wl_4_99 rwl
rwl_3_100 n_wl_3_100 n_wl_4_100 rwl
rwl_3_101 n_wl_3_101 n_wl_4_101 rwl
rwl_3_102 n_wl_3_102 n_wl_4_102 rwl
rwl_3_103 n_wl_3_103 n_wl_4_103 rwl
rwl_3_104 n_wl_3_104 n_wl_4_104 rwl
rwl_3_105 n_wl_3_105 n_wl_4_105 rwl
rwl_3_106 n_wl_3_106 n_wl_4_106 rwl
rwl_3_107 n_wl_3_107 n_wl_4_107 rwl
rwl_3_108 n_wl_3_108 n_wl_4_108 rwl
rwl_3_109 n_wl_3_109 n_wl_4_109 rwl
rwl_3_110 n_wl_3_110 n_wl_4_110 rwl
rwl_3_111 n_wl_3_111 n_wl_4_111 rwl
rwl_3_112 n_wl_3_112 n_wl_4_112 rwl
rwl_3_113 n_wl_3_113 n_wl_4_113 rwl
rwl_3_114 n_wl_3_114 n_wl_4_114 rwl
rwl_3_115 n_wl_3_115 n_wl_4_115 rwl
rwl_3_116 n_wl_3_116 n_wl_4_116 rwl
rwl_3_117 n_wl_3_117 n_wl_4_117 rwl
rwl_3_118 n_wl_3_118 n_wl_4_118 rwl
rwl_3_119 n_wl_3_119 n_wl_4_119 rwl
rwl_3_120 n_wl_3_120 n_wl_4_120 rwl
rwl_3_121 n_wl_3_121 n_wl_4_121 rwl
rwl_3_122 n_wl_3_122 n_wl_4_122 rwl
rwl_3_123 n_wl_3_123 n_wl_4_123 rwl
rwl_3_124 n_wl_3_124 n_wl_4_124 rwl
rwl_3_125 n_wl_3_125 n_wl_4_125 rwl
rwl_3_126 n_wl_3_126 n_wl_4_126 rwl
rwl_3_127 n_wl_3_127 n_wl_4_127 rwl





* Right column 4
x_col_r_4 bl_mux_l_4 bl_r_4 blb_mux_l_4 blb_r_4
+ n_wl_4_64 n_wl_4_65 n_wl_4_66 n_wl_4_67 n_wl_4_68 n_wl_4_69 n_wl_4_70 n_wl_4_71 n_wl_4_72 n_wl_4_73 n_wl_4_74 n_wl_4_75 n_wl_4_76 n_wl_4_77 n_wl_4_78 n_wl_4_79
+ n_wl_4_80 n_wl_4_81 n_wl_4_82 n_wl_4_83 n_wl_4_84 n_wl_4_85 n_wl_4_86 n_wl_4_87 n_wl_4_88 n_wl_4_89 n_wl_4_90 n_wl_4_91 n_wl_4_92 n_wl_4_93 n_wl_4_94 n_wl_4_95
+ n_wl_4_96 n_wl_4_97 n_wl_4_98 n_wl_4_99 n_wl_4_100 n_wl_4_101 n_wl_4_102 n_wl_4_103 n_wl_4_104 n_wl_4_105 n_wl_4_106 n_wl_4_107 n_wl_4_108 n_wl_4_109 n_wl_4_110 n_wl_4_111
+ n_wl_4_112 n_wl_4_113 n_wl_4_114 n_wl_4_115 n_wl_4_116 n_wl_4_117 n_wl_4_118 n_wl_4_119 n_wl_4_120 n_wl_4_121 n_wl_4_122 n_wl_4_123 n_wl_4_124 n_wl_4_125 n_wl_4_126 n_wl_4_127
+ vdd vss
+ col_full_64x1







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
rwl_b_32 wl_32_b n_wl_4_32 'rwl/2'
rwl_b_33 wl_33_b n_wl_4_33 'rwl/2'
rwl_b_34 wl_34_b n_wl_4_34 'rwl/2'
rwl_b_35 wl_35_b n_wl_4_35 'rwl/2'
rwl_b_36 wl_36_b n_wl_4_36 'rwl/2'
rwl_b_37 wl_37_b n_wl_4_37 'rwl/2'
rwl_b_38 wl_38_b n_wl_4_38 'rwl/2'
rwl_b_39 wl_39_b n_wl_4_39 'rwl/2'
rwl_b_40 wl_40_b n_wl_4_40 'rwl/2'
rwl_b_41 wl_41_b n_wl_4_41 'rwl/2'
rwl_b_42 wl_42_b n_wl_4_42 'rwl/2'
rwl_b_43 wl_43_b n_wl_4_43 'rwl/2'
rwl_b_44 wl_44_b n_wl_4_44 'rwl/2'
rwl_b_45 wl_45_b n_wl_4_45 'rwl/2'
rwl_b_46 wl_46_b n_wl_4_46 'rwl/2'
rwl_b_47 wl_47_b n_wl_4_47 'rwl/2'
rwl_b_48 wl_48_b n_wl_4_48 'rwl/2'
rwl_b_49 wl_49_b n_wl_4_49 'rwl/2'
rwl_b_50 wl_50_b n_wl_4_50 'rwl/2'
rwl_b_51 wl_51_b n_wl_4_51 'rwl/2'
rwl_b_52 wl_52_b n_wl_4_52 'rwl/2'
rwl_b_53 wl_53_b n_wl_4_53 'rwl/2'
rwl_b_54 wl_54_b n_wl_4_54 'rwl/2'
rwl_b_55 wl_55_b n_wl_4_55 'rwl/2'
rwl_b_56 wl_56_b n_wl_4_56 'rwl/2'
rwl_b_57 wl_57_b n_wl_4_57 'rwl/2'
rwl_b_58 wl_58_b n_wl_4_58 'rwl/2'
rwl_b_59 wl_59_b n_wl_4_59 'rwl/2'
rwl_b_60 wl_60_b n_wl_4_60 'rwl/2'
rwl_b_61 wl_61_b n_wl_4_61 'rwl/2'
rwl_b_62 wl_62_b n_wl_4_62 'rwl/2'
rwl_b_63 wl_63_b n_wl_4_63 'rwl/2'
rwl_b_64 wl_64_b n_wl_4_64 'rwl/2'
rwl_b_65 wl_65_b n_wl_4_65 'rwl/2'
rwl_b_66 wl_66_b n_wl_4_66 'rwl/2'
rwl_b_67 wl_67_b n_wl_4_67 'rwl/2'
rwl_b_68 wl_68_b n_wl_4_68 'rwl/2'
rwl_b_69 wl_69_b n_wl_4_69 'rwl/2'
rwl_b_70 wl_70_b n_wl_4_70 'rwl/2'
rwl_b_71 wl_71_b n_wl_4_71 'rwl/2'
rwl_b_72 wl_72_b n_wl_4_72 'rwl/2'
rwl_b_73 wl_73_b n_wl_4_73 'rwl/2'
rwl_b_74 wl_74_b n_wl_4_74 'rwl/2'
rwl_b_75 wl_75_b n_wl_4_75 'rwl/2'
rwl_b_76 wl_76_b n_wl_4_76 'rwl/2'
rwl_b_77 wl_77_b n_wl_4_77 'rwl/2'
rwl_b_78 wl_78_b n_wl_4_78 'rwl/2'
rwl_b_79 wl_79_b n_wl_4_79 'rwl/2'
rwl_b_80 wl_80_b n_wl_4_80 'rwl/2'
rwl_b_81 wl_81_b n_wl_4_81 'rwl/2'
rwl_b_82 wl_82_b n_wl_4_82 'rwl/2'
rwl_b_83 wl_83_b n_wl_4_83 'rwl/2'
rwl_b_84 wl_84_b n_wl_4_84 'rwl/2'
rwl_b_85 wl_85_b n_wl_4_85 'rwl/2'
rwl_b_86 wl_86_b n_wl_4_86 'rwl/2'
rwl_b_87 wl_87_b n_wl_4_87 'rwl/2'
rwl_b_88 wl_88_b n_wl_4_88 'rwl/2'
rwl_b_89 wl_89_b n_wl_4_89 'rwl/2'
rwl_b_90 wl_90_b n_wl_4_90 'rwl/2'
rwl_b_91 wl_91_b n_wl_4_91 'rwl/2'
rwl_b_92 wl_92_b n_wl_4_92 'rwl/2'
rwl_b_93 wl_93_b n_wl_4_93 'rwl/2'
rwl_b_94 wl_94_b n_wl_4_94 'rwl/2'
rwl_b_95 wl_95_b n_wl_4_95 'rwl/2'
rwl_b_96 wl_96_b n_wl_4_96 'rwl/2'
rwl_b_97 wl_97_b n_wl_4_97 'rwl/2'
rwl_b_98 wl_98_b n_wl_4_98 'rwl/2'
rwl_b_99 wl_99_b n_wl_4_99 'rwl/2'
rwl_b_100 wl_100_b n_wl_4_100 'rwl/2'
rwl_b_101 wl_101_b n_wl_4_101 'rwl/2'
rwl_b_102 wl_102_b n_wl_4_102 'rwl/2'
rwl_b_103 wl_103_b n_wl_4_103 'rwl/2'
rwl_b_104 wl_104_b n_wl_4_104 'rwl/2'
rwl_b_105 wl_105_b n_wl_4_105 'rwl/2'
rwl_b_106 wl_106_b n_wl_4_106 'rwl/2'
rwl_b_107 wl_107_b n_wl_4_107 'rwl/2'
rwl_b_108 wl_108_b n_wl_4_108 'rwl/2'
rwl_b_109 wl_109_b n_wl_4_109 'rwl/2'
rwl_b_110 wl_110_b n_wl_4_110 'rwl/2'
rwl_b_111 wl_111_b n_wl_4_111 'rwl/2'
rwl_b_112 wl_112_b n_wl_4_112 'rwl/2'
rwl_b_113 wl_113_b n_wl_4_113 'rwl/2'
rwl_b_114 wl_114_b n_wl_4_114 'rwl/2'
rwl_b_115 wl_115_b n_wl_4_115 'rwl/2'
rwl_b_116 wl_116_b n_wl_4_116 'rwl/2'
rwl_b_117 wl_117_b n_wl_4_117 'rwl/2'
rwl_b_118 wl_118_b n_wl_4_118 'rwl/2'
rwl_b_119 wl_119_b n_wl_4_119 'rwl/2'
rwl_b_120 wl_120_b n_wl_4_120 'rwl/2'
rwl_b_121 wl_121_b n_wl_4_121 'rwl/2'
rwl_b_122 wl_122_b n_wl_4_122 'rwl/2'
rwl_b_123 wl_123_b n_wl_4_123 'rwl/2'
rwl_b_124 wl_124_b n_wl_4_124 'rwl/2'
rwl_b_125 wl_125_b n_wl_4_125 'rwl/2'
rwl_b_126 wl_126_b n_wl_4_126 'rwl/2'
rwl_b_127 wl_127_b n_wl_4_127 'rwl/2'



.ends