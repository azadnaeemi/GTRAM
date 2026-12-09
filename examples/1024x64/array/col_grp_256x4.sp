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

.subckt col_grp_256x4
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
+ wl_128_t wl_129_t wl_130_t wl_131_t wl_132_t wl_133_t wl_134_t wl_135_t wl_136_t wl_137_t wl_138_t wl_139_t wl_140_t wl_141_t wl_142_t wl_143_t
+ wl_144_t wl_145_t wl_146_t wl_147_t wl_148_t wl_149_t wl_150_t wl_151_t wl_152_t wl_153_t wl_154_t wl_155_t wl_156_t wl_157_t wl_158_t wl_159_t
+ wl_160_t wl_161_t wl_162_t wl_163_t wl_164_t wl_165_t wl_166_t wl_167_t wl_168_t wl_169_t wl_170_t wl_171_t wl_172_t wl_173_t wl_174_t wl_175_t
+ wl_176_t wl_177_t wl_178_t wl_179_t wl_180_t wl_181_t wl_182_t wl_183_t wl_184_t wl_185_t wl_186_t wl_187_t wl_188_t wl_189_t wl_190_t wl_191_t
+ wl_192_t wl_193_t wl_194_t wl_195_t wl_196_t wl_197_t wl_198_t wl_199_t wl_200_t wl_201_t wl_202_t wl_203_t wl_204_t wl_205_t wl_206_t wl_207_t
+ wl_208_t wl_209_t wl_210_t wl_211_t wl_212_t wl_213_t wl_214_t wl_215_t wl_216_t wl_217_t wl_218_t wl_219_t wl_220_t wl_221_t wl_222_t wl_223_t
+ wl_224_t wl_225_t wl_226_t wl_227_t wl_228_t wl_229_t wl_230_t wl_231_t wl_232_t wl_233_t wl_234_t wl_235_t wl_236_t wl_237_t wl_238_t wl_239_t
+ wl_240_t wl_241_t wl_242_t wl_243_t wl_244_t wl_245_t wl_246_t wl_247_t wl_248_t wl_249_t wl_250_t wl_251_t wl_252_t wl_253_t wl_254_t wl_255_t
+ wl_0_b wl_1_b wl_2_b wl_3_b wl_4_b wl_5_b wl_6_b wl_7_b wl_8_b wl_9_b wl_10_b wl_11_b wl_12_b wl_13_b wl_14_b wl_15_b
+ wl_16_b wl_17_b wl_18_b wl_19_b wl_20_b wl_21_b wl_22_b wl_23_b wl_24_b wl_25_b wl_26_b wl_27_b wl_28_b wl_29_b wl_30_b wl_31_b
+ wl_32_b wl_33_b wl_34_b wl_35_b wl_36_b wl_37_b wl_38_b wl_39_b wl_40_b wl_41_b wl_42_b wl_43_b wl_44_b wl_45_b wl_46_b wl_47_b
+ wl_48_b wl_49_b wl_50_b wl_51_b wl_52_b wl_53_b wl_54_b wl_55_b wl_56_b wl_57_b wl_58_b wl_59_b wl_60_b wl_61_b wl_62_b wl_63_b
+ wl_64_b wl_65_b wl_66_b wl_67_b wl_68_b wl_69_b wl_70_b wl_71_b wl_72_b wl_73_b wl_74_b wl_75_b wl_76_b wl_77_b wl_78_b wl_79_b
+ wl_80_b wl_81_b wl_82_b wl_83_b wl_84_b wl_85_b wl_86_b wl_87_b wl_88_b wl_89_b wl_90_b wl_91_b wl_92_b wl_93_b wl_94_b wl_95_b
+ wl_96_b wl_97_b wl_98_b wl_99_b wl_100_b wl_101_b wl_102_b wl_103_b wl_104_b wl_105_b wl_106_b wl_107_b wl_108_b wl_109_b wl_110_b wl_111_b
+ wl_112_b wl_113_b wl_114_b wl_115_b wl_116_b wl_117_b wl_118_b wl_119_b wl_120_b wl_121_b wl_122_b wl_123_b wl_124_b wl_125_b wl_126_b wl_127_b
+ wl_128_b wl_129_b wl_130_b wl_131_b wl_132_b wl_133_b wl_134_b wl_135_b wl_136_b wl_137_b wl_138_b wl_139_b wl_140_b wl_141_b wl_142_b wl_143_b
+ wl_144_b wl_145_b wl_146_b wl_147_b wl_148_b wl_149_b wl_150_b wl_151_b wl_152_b wl_153_b wl_154_b wl_155_b wl_156_b wl_157_b wl_158_b wl_159_b
+ wl_160_b wl_161_b wl_162_b wl_163_b wl_164_b wl_165_b wl_166_b wl_167_b wl_168_b wl_169_b wl_170_b wl_171_b wl_172_b wl_173_b wl_174_b wl_175_b
+ wl_176_b wl_177_b wl_178_b wl_179_b wl_180_b wl_181_b wl_182_b wl_183_b wl_184_b wl_185_b wl_186_b wl_187_b wl_188_b wl_189_b wl_190_b wl_191_b
+ wl_192_b wl_193_b wl_194_b wl_195_b wl_196_b wl_197_b wl_198_b wl_199_b wl_200_b wl_201_b wl_202_b wl_203_b wl_204_b wl_205_b wl_206_b wl_207_b
+ wl_208_b wl_209_b wl_210_b wl_211_b wl_212_b wl_213_b wl_214_b wl_215_b wl_216_b wl_217_b wl_218_b wl_219_b wl_220_b wl_221_b wl_222_b wl_223_b
+ wl_224_b wl_225_b wl_226_b wl_227_b wl_228_b wl_229_b wl_230_b wl_231_b wl_232_b wl_233_b wl_234_b wl_235_b wl_236_b wl_237_b wl_238_b wl_239_b
+ wl_240_b wl_241_b wl_242_b wl_243_b wl_244_b wl_245_b wl_246_b wl_247_b wl_248_b wl_249_b wl_250_b wl_251_b wl_252_b wl_253_b wl_254_b wl_255_b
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
rwl_t_128 wl_128_t n_wl_1_128 'rwl/2'
rwl_t_129 wl_129_t n_wl_1_129 'rwl/2'
rwl_t_130 wl_130_t n_wl_1_130 'rwl/2'
rwl_t_131 wl_131_t n_wl_1_131 'rwl/2'
rwl_t_132 wl_132_t n_wl_1_132 'rwl/2'
rwl_t_133 wl_133_t n_wl_1_133 'rwl/2'
rwl_t_134 wl_134_t n_wl_1_134 'rwl/2'
rwl_t_135 wl_135_t n_wl_1_135 'rwl/2'
rwl_t_136 wl_136_t n_wl_1_136 'rwl/2'
rwl_t_137 wl_137_t n_wl_1_137 'rwl/2'
rwl_t_138 wl_138_t n_wl_1_138 'rwl/2'
rwl_t_139 wl_139_t n_wl_1_139 'rwl/2'
rwl_t_140 wl_140_t n_wl_1_140 'rwl/2'
rwl_t_141 wl_141_t n_wl_1_141 'rwl/2'
rwl_t_142 wl_142_t n_wl_1_142 'rwl/2'
rwl_t_143 wl_143_t n_wl_1_143 'rwl/2'
rwl_t_144 wl_144_t n_wl_1_144 'rwl/2'
rwl_t_145 wl_145_t n_wl_1_145 'rwl/2'
rwl_t_146 wl_146_t n_wl_1_146 'rwl/2'
rwl_t_147 wl_147_t n_wl_1_147 'rwl/2'
rwl_t_148 wl_148_t n_wl_1_148 'rwl/2'
rwl_t_149 wl_149_t n_wl_1_149 'rwl/2'
rwl_t_150 wl_150_t n_wl_1_150 'rwl/2'
rwl_t_151 wl_151_t n_wl_1_151 'rwl/2'
rwl_t_152 wl_152_t n_wl_1_152 'rwl/2'
rwl_t_153 wl_153_t n_wl_1_153 'rwl/2'
rwl_t_154 wl_154_t n_wl_1_154 'rwl/2'
rwl_t_155 wl_155_t n_wl_1_155 'rwl/2'
rwl_t_156 wl_156_t n_wl_1_156 'rwl/2'
rwl_t_157 wl_157_t n_wl_1_157 'rwl/2'
rwl_t_158 wl_158_t n_wl_1_158 'rwl/2'
rwl_t_159 wl_159_t n_wl_1_159 'rwl/2'
rwl_t_160 wl_160_t n_wl_1_160 'rwl/2'
rwl_t_161 wl_161_t n_wl_1_161 'rwl/2'
rwl_t_162 wl_162_t n_wl_1_162 'rwl/2'
rwl_t_163 wl_163_t n_wl_1_163 'rwl/2'
rwl_t_164 wl_164_t n_wl_1_164 'rwl/2'
rwl_t_165 wl_165_t n_wl_1_165 'rwl/2'
rwl_t_166 wl_166_t n_wl_1_166 'rwl/2'
rwl_t_167 wl_167_t n_wl_1_167 'rwl/2'
rwl_t_168 wl_168_t n_wl_1_168 'rwl/2'
rwl_t_169 wl_169_t n_wl_1_169 'rwl/2'
rwl_t_170 wl_170_t n_wl_1_170 'rwl/2'
rwl_t_171 wl_171_t n_wl_1_171 'rwl/2'
rwl_t_172 wl_172_t n_wl_1_172 'rwl/2'
rwl_t_173 wl_173_t n_wl_1_173 'rwl/2'
rwl_t_174 wl_174_t n_wl_1_174 'rwl/2'
rwl_t_175 wl_175_t n_wl_1_175 'rwl/2'
rwl_t_176 wl_176_t n_wl_1_176 'rwl/2'
rwl_t_177 wl_177_t n_wl_1_177 'rwl/2'
rwl_t_178 wl_178_t n_wl_1_178 'rwl/2'
rwl_t_179 wl_179_t n_wl_1_179 'rwl/2'
rwl_t_180 wl_180_t n_wl_1_180 'rwl/2'
rwl_t_181 wl_181_t n_wl_1_181 'rwl/2'
rwl_t_182 wl_182_t n_wl_1_182 'rwl/2'
rwl_t_183 wl_183_t n_wl_1_183 'rwl/2'
rwl_t_184 wl_184_t n_wl_1_184 'rwl/2'
rwl_t_185 wl_185_t n_wl_1_185 'rwl/2'
rwl_t_186 wl_186_t n_wl_1_186 'rwl/2'
rwl_t_187 wl_187_t n_wl_1_187 'rwl/2'
rwl_t_188 wl_188_t n_wl_1_188 'rwl/2'
rwl_t_189 wl_189_t n_wl_1_189 'rwl/2'
rwl_t_190 wl_190_t n_wl_1_190 'rwl/2'
rwl_t_191 wl_191_t n_wl_1_191 'rwl/2'
rwl_t_192 wl_192_t n_wl_1_192 'rwl/2'
rwl_t_193 wl_193_t n_wl_1_193 'rwl/2'
rwl_t_194 wl_194_t n_wl_1_194 'rwl/2'
rwl_t_195 wl_195_t n_wl_1_195 'rwl/2'
rwl_t_196 wl_196_t n_wl_1_196 'rwl/2'
rwl_t_197 wl_197_t n_wl_1_197 'rwl/2'
rwl_t_198 wl_198_t n_wl_1_198 'rwl/2'
rwl_t_199 wl_199_t n_wl_1_199 'rwl/2'
rwl_t_200 wl_200_t n_wl_1_200 'rwl/2'
rwl_t_201 wl_201_t n_wl_1_201 'rwl/2'
rwl_t_202 wl_202_t n_wl_1_202 'rwl/2'
rwl_t_203 wl_203_t n_wl_1_203 'rwl/2'
rwl_t_204 wl_204_t n_wl_1_204 'rwl/2'
rwl_t_205 wl_205_t n_wl_1_205 'rwl/2'
rwl_t_206 wl_206_t n_wl_1_206 'rwl/2'
rwl_t_207 wl_207_t n_wl_1_207 'rwl/2'
rwl_t_208 wl_208_t n_wl_1_208 'rwl/2'
rwl_t_209 wl_209_t n_wl_1_209 'rwl/2'
rwl_t_210 wl_210_t n_wl_1_210 'rwl/2'
rwl_t_211 wl_211_t n_wl_1_211 'rwl/2'
rwl_t_212 wl_212_t n_wl_1_212 'rwl/2'
rwl_t_213 wl_213_t n_wl_1_213 'rwl/2'
rwl_t_214 wl_214_t n_wl_1_214 'rwl/2'
rwl_t_215 wl_215_t n_wl_1_215 'rwl/2'
rwl_t_216 wl_216_t n_wl_1_216 'rwl/2'
rwl_t_217 wl_217_t n_wl_1_217 'rwl/2'
rwl_t_218 wl_218_t n_wl_1_218 'rwl/2'
rwl_t_219 wl_219_t n_wl_1_219 'rwl/2'
rwl_t_220 wl_220_t n_wl_1_220 'rwl/2'
rwl_t_221 wl_221_t n_wl_1_221 'rwl/2'
rwl_t_222 wl_222_t n_wl_1_222 'rwl/2'
rwl_t_223 wl_223_t n_wl_1_223 'rwl/2'
rwl_t_224 wl_224_t n_wl_1_224 'rwl/2'
rwl_t_225 wl_225_t n_wl_1_225 'rwl/2'
rwl_t_226 wl_226_t n_wl_1_226 'rwl/2'
rwl_t_227 wl_227_t n_wl_1_227 'rwl/2'
rwl_t_228 wl_228_t n_wl_1_228 'rwl/2'
rwl_t_229 wl_229_t n_wl_1_229 'rwl/2'
rwl_t_230 wl_230_t n_wl_1_230 'rwl/2'
rwl_t_231 wl_231_t n_wl_1_231 'rwl/2'
rwl_t_232 wl_232_t n_wl_1_232 'rwl/2'
rwl_t_233 wl_233_t n_wl_1_233 'rwl/2'
rwl_t_234 wl_234_t n_wl_1_234 'rwl/2'
rwl_t_235 wl_235_t n_wl_1_235 'rwl/2'
rwl_t_236 wl_236_t n_wl_1_236 'rwl/2'
rwl_t_237 wl_237_t n_wl_1_237 'rwl/2'
rwl_t_238 wl_238_t n_wl_1_238 'rwl/2'
rwl_t_239 wl_239_t n_wl_1_239 'rwl/2'
rwl_t_240 wl_240_t n_wl_1_240 'rwl/2'
rwl_t_241 wl_241_t n_wl_1_241 'rwl/2'
rwl_t_242 wl_242_t n_wl_1_242 'rwl/2'
rwl_t_243 wl_243_t n_wl_1_243 'rwl/2'
rwl_t_244 wl_244_t n_wl_1_244 'rwl/2'
rwl_t_245 wl_245_t n_wl_1_245 'rwl/2'
rwl_t_246 wl_246_t n_wl_1_246 'rwl/2'
rwl_t_247 wl_247_t n_wl_1_247 'rwl/2'
rwl_t_248 wl_248_t n_wl_1_248 'rwl/2'
rwl_t_249 wl_249_t n_wl_1_249 'rwl/2'
rwl_t_250 wl_250_t n_wl_1_250 'rwl/2'
rwl_t_251 wl_251_t n_wl_1_251 'rwl/2'
rwl_t_252 wl_252_t n_wl_1_252 'rwl/2'
rwl_t_253 wl_253_t n_wl_1_253 'rwl/2'
rwl_t_254 wl_254_t n_wl_1_254 'rwl/2'
rwl_t_255 wl_255_t n_wl_1_255 'rwl/2'




* Left column 1
x_col_l_1 bl_l_1 bl_mux_r_1 blb_l_1 blb_mux_r_1
+ n_wl_1_0 n_wl_1_1 n_wl_1_2 n_wl_1_3 n_wl_1_4 n_wl_1_5 n_wl_1_6 n_wl_1_7 n_wl_1_8 n_wl_1_9 n_wl_1_10 n_wl_1_11 n_wl_1_12 n_wl_1_13 n_wl_1_14 n_wl_1_15
+ n_wl_1_16 n_wl_1_17 n_wl_1_18 n_wl_1_19 n_wl_1_20 n_wl_1_21 n_wl_1_22 n_wl_1_23 n_wl_1_24 n_wl_1_25 n_wl_1_26 n_wl_1_27 n_wl_1_28 n_wl_1_29 n_wl_1_30 n_wl_1_31
+ n_wl_1_32 n_wl_1_33 n_wl_1_34 n_wl_1_35 n_wl_1_36 n_wl_1_37 n_wl_1_38 n_wl_1_39 n_wl_1_40 n_wl_1_41 n_wl_1_42 n_wl_1_43 n_wl_1_44 n_wl_1_45 n_wl_1_46 n_wl_1_47
+ n_wl_1_48 n_wl_1_49 n_wl_1_50 n_wl_1_51 n_wl_1_52 n_wl_1_53 n_wl_1_54 n_wl_1_55 n_wl_1_56 n_wl_1_57 n_wl_1_58 n_wl_1_59 n_wl_1_60 n_wl_1_61 n_wl_1_62 n_wl_1_63
+ n_wl_1_64 n_wl_1_65 n_wl_1_66 n_wl_1_67 n_wl_1_68 n_wl_1_69 n_wl_1_70 n_wl_1_71 n_wl_1_72 n_wl_1_73 n_wl_1_74 n_wl_1_75 n_wl_1_76 n_wl_1_77 n_wl_1_78 n_wl_1_79
+ n_wl_1_80 n_wl_1_81 n_wl_1_82 n_wl_1_83 n_wl_1_84 n_wl_1_85 n_wl_1_86 n_wl_1_87 n_wl_1_88 n_wl_1_89 n_wl_1_90 n_wl_1_91 n_wl_1_92 n_wl_1_93 n_wl_1_94 n_wl_1_95
+ n_wl_1_96 n_wl_1_97 n_wl_1_98 n_wl_1_99 n_wl_1_100 n_wl_1_101 n_wl_1_102 n_wl_1_103 n_wl_1_104 n_wl_1_105 n_wl_1_106 n_wl_1_107 n_wl_1_108 n_wl_1_109 n_wl_1_110 n_wl_1_111
+ n_wl_1_112 n_wl_1_113 n_wl_1_114 n_wl_1_115 n_wl_1_116 n_wl_1_117 n_wl_1_118 n_wl_1_119 n_wl_1_120 n_wl_1_121 n_wl_1_122 n_wl_1_123 n_wl_1_124 n_wl_1_125 n_wl_1_126 n_wl_1_127
+ vdd vss
+ col_full_128x1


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





* Left column 2
x_col_l_2 bl_l_2 bl_mux_r_2 blb_l_2 blb_mux_r_2
+ n_wl_2_0 n_wl_2_1 n_wl_2_2 n_wl_2_3 n_wl_2_4 n_wl_2_5 n_wl_2_6 n_wl_2_7 n_wl_2_8 n_wl_2_9 n_wl_2_10 n_wl_2_11 n_wl_2_12 n_wl_2_13 n_wl_2_14 n_wl_2_15
+ n_wl_2_16 n_wl_2_17 n_wl_2_18 n_wl_2_19 n_wl_2_20 n_wl_2_21 n_wl_2_22 n_wl_2_23 n_wl_2_24 n_wl_2_25 n_wl_2_26 n_wl_2_27 n_wl_2_28 n_wl_2_29 n_wl_2_30 n_wl_2_31
+ n_wl_2_32 n_wl_2_33 n_wl_2_34 n_wl_2_35 n_wl_2_36 n_wl_2_37 n_wl_2_38 n_wl_2_39 n_wl_2_40 n_wl_2_41 n_wl_2_42 n_wl_2_43 n_wl_2_44 n_wl_2_45 n_wl_2_46 n_wl_2_47
+ n_wl_2_48 n_wl_2_49 n_wl_2_50 n_wl_2_51 n_wl_2_52 n_wl_2_53 n_wl_2_54 n_wl_2_55 n_wl_2_56 n_wl_2_57 n_wl_2_58 n_wl_2_59 n_wl_2_60 n_wl_2_61 n_wl_2_62 n_wl_2_63
+ n_wl_2_64 n_wl_2_65 n_wl_2_66 n_wl_2_67 n_wl_2_68 n_wl_2_69 n_wl_2_70 n_wl_2_71 n_wl_2_72 n_wl_2_73 n_wl_2_74 n_wl_2_75 n_wl_2_76 n_wl_2_77 n_wl_2_78 n_wl_2_79
+ n_wl_2_80 n_wl_2_81 n_wl_2_82 n_wl_2_83 n_wl_2_84 n_wl_2_85 n_wl_2_86 n_wl_2_87 n_wl_2_88 n_wl_2_89 n_wl_2_90 n_wl_2_91 n_wl_2_92 n_wl_2_93 n_wl_2_94 n_wl_2_95
+ n_wl_2_96 n_wl_2_97 n_wl_2_98 n_wl_2_99 n_wl_2_100 n_wl_2_101 n_wl_2_102 n_wl_2_103 n_wl_2_104 n_wl_2_105 n_wl_2_106 n_wl_2_107 n_wl_2_108 n_wl_2_109 n_wl_2_110 n_wl_2_111
+ n_wl_2_112 n_wl_2_113 n_wl_2_114 n_wl_2_115 n_wl_2_116 n_wl_2_117 n_wl_2_118 n_wl_2_119 n_wl_2_120 n_wl_2_121 n_wl_2_122 n_wl_2_123 n_wl_2_124 n_wl_2_125 n_wl_2_126 n_wl_2_127
+ vdd vss
+ col_full_128x1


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





* Left column 3
x_col_l_3 bl_l_3 bl_mux_r_3 blb_l_3 blb_mux_r_3
+ n_wl_3_0 n_wl_3_1 n_wl_3_2 n_wl_3_3 n_wl_3_4 n_wl_3_5 n_wl_3_6 n_wl_3_7 n_wl_3_8 n_wl_3_9 n_wl_3_10 n_wl_3_11 n_wl_3_12 n_wl_3_13 n_wl_3_14 n_wl_3_15
+ n_wl_3_16 n_wl_3_17 n_wl_3_18 n_wl_3_19 n_wl_3_20 n_wl_3_21 n_wl_3_22 n_wl_3_23 n_wl_3_24 n_wl_3_25 n_wl_3_26 n_wl_3_27 n_wl_3_28 n_wl_3_29 n_wl_3_30 n_wl_3_31
+ n_wl_3_32 n_wl_3_33 n_wl_3_34 n_wl_3_35 n_wl_3_36 n_wl_3_37 n_wl_3_38 n_wl_3_39 n_wl_3_40 n_wl_3_41 n_wl_3_42 n_wl_3_43 n_wl_3_44 n_wl_3_45 n_wl_3_46 n_wl_3_47
+ n_wl_3_48 n_wl_3_49 n_wl_3_50 n_wl_3_51 n_wl_3_52 n_wl_3_53 n_wl_3_54 n_wl_3_55 n_wl_3_56 n_wl_3_57 n_wl_3_58 n_wl_3_59 n_wl_3_60 n_wl_3_61 n_wl_3_62 n_wl_3_63
+ n_wl_3_64 n_wl_3_65 n_wl_3_66 n_wl_3_67 n_wl_3_68 n_wl_3_69 n_wl_3_70 n_wl_3_71 n_wl_3_72 n_wl_3_73 n_wl_3_74 n_wl_3_75 n_wl_3_76 n_wl_3_77 n_wl_3_78 n_wl_3_79
+ n_wl_3_80 n_wl_3_81 n_wl_3_82 n_wl_3_83 n_wl_3_84 n_wl_3_85 n_wl_3_86 n_wl_3_87 n_wl_3_88 n_wl_3_89 n_wl_3_90 n_wl_3_91 n_wl_3_92 n_wl_3_93 n_wl_3_94 n_wl_3_95
+ n_wl_3_96 n_wl_3_97 n_wl_3_98 n_wl_3_99 n_wl_3_100 n_wl_3_101 n_wl_3_102 n_wl_3_103 n_wl_3_104 n_wl_3_105 n_wl_3_106 n_wl_3_107 n_wl_3_108 n_wl_3_109 n_wl_3_110 n_wl_3_111
+ n_wl_3_112 n_wl_3_113 n_wl_3_114 n_wl_3_115 n_wl_3_116 n_wl_3_117 n_wl_3_118 n_wl_3_119 n_wl_3_120 n_wl_3_121 n_wl_3_122 n_wl_3_123 n_wl_3_124 n_wl_3_125 n_wl_3_126 n_wl_3_127
+ vdd vss
+ col_full_128x1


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





* Left column 4
x_col_l_4 bl_l_4 bl_mux_r_4 blb_l_4 blb_mux_r_4
+ n_wl_4_0 n_wl_4_1 n_wl_4_2 n_wl_4_3 n_wl_4_4 n_wl_4_5 n_wl_4_6 n_wl_4_7 n_wl_4_8 n_wl_4_9 n_wl_4_10 n_wl_4_11 n_wl_4_12 n_wl_4_13 n_wl_4_14 n_wl_4_15
+ n_wl_4_16 n_wl_4_17 n_wl_4_18 n_wl_4_19 n_wl_4_20 n_wl_4_21 n_wl_4_22 n_wl_4_23 n_wl_4_24 n_wl_4_25 n_wl_4_26 n_wl_4_27 n_wl_4_28 n_wl_4_29 n_wl_4_30 n_wl_4_31
+ n_wl_4_32 n_wl_4_33 n_wl_4_34 n_wl_4_35 n_wl_4_36 n_wl_4_37 n_wl_4_38 n_wl_4_39 n_wl_4_40 n_wl_4_41 n_wl_4_42 n_wl_4_43 n_wl_4_44 n_wl_4_45 n_wl_4_46 n_wl_4_47
+ n_wl_4_48 n_wl_4_49 n_wl_4_50 n_wl_4_51 n_wl_4_52 n_wl_4_53 n_wl_4_54 n_wl_4_55 n_wl_4_56 n_wl_4_57 n_wl_4_58 n_wl_4_59 n_wl_4_60 n_wl_4_61 n_wl_4_62 n_wl_4_63
+ n_wl_4_64 n_wl_4_65 n_wl_4_66 n_wl_4_67 n_wl_4_68 n_wl_4_69 n_wl_4_70 n_wl_4_71 n_wl_4_72 n_wl_4_73 n_wl_4_74 n_wl_4_75 n_wl_4_76 n_wl_4_77 n_wl_4_78 n_wl_4_79
+ n_wl_4_80 n_wl_4_81 n_wl_4_82 n_wl_4_83 n_wl_4_84 n_wl_4_85 n_wl_4_86 n_wl_4_87 n_wl_4_88 n_wl_4_89 n_wl_4_90 n_wl_4_91 n_wl_4_92 n_wl_4_93 n_wl_4_94 n_wl_4_95
+ n_wl_4_96 n_wl_4_97 n_wl_4_98 n_wl_4_99 n_wl_4_100 n_wl_4_101 n_wl_4_102 n_wl_4_103 n_wl_4_104 n_wl_4_105 n_wl_4_106 n_wl_4_107 n_wl_4_108 n_wl_4_109 n_wl_4_110 n_wl_4_111
+ n_wl_4_112 n_wl_4_113 n_wl_4_114 n_wl_4_115 n_wl_4_116 n_wl_4_117 n_wl_4_118 n_wl_4_119 n_wl_4_120 n_wl_4_121 n_wl_4_122 n_wl_4_123 n_wl_4_124 n_wl_4_125 n_wl_4_126 n_wl_4_127
+ vdd vss
+ col_full_128x1







* Right column 1
x_col_r_1 bl_mux_l_1 bl_r_1 blb_mux_l_1 blb_r_1
+ n_wl_1_128 n_wl_1_129 n_wl_1_130 n_wl_1_131 n_wl_1_132 n_wl_1_133 n_wl_1_134 n_wl_1_135 n_wl_1_136 n_wl_1_137 n_wl_1_138 n_wl_1_139 n_wl_1_140 n_wl_1_141 n_wl_1_142 n_wl_1_143
+ n_wl_1_144 n_wl_1_145 n_wl_1_146 n_wl_1_147 n_wl_1_148 n_wl_1_149 n_wl_1_150 n_wl_1_151 n_wl_1_152 n_wl_1_153 n_wl_1_154 n_wl_1_155 n_wl_1_156 n_wl_1_157 n_wl_1_158 n_wl_1_159
+ n_wl_1_160 n_wl_1_161 n_wl_1_162 n_wl_1_163 n_wl_1_164 n_wl_1_165 n_wl_1_166 n_wl_1_167 n_wl_1_168 n_wl_1_169 n_wl_1_170 n_wl_1_171 n_wl_1_172 n_wl_1_173 n_wl_1_174 n_wl_1_175
+ n_wl_1_176 n_wl_1_177 n_wl_1_178 n_wl_1_179 n_wl_1_180 n_wl_1_181 n_wl_1_182 n_wl_1_183 n_wl_1_184 n_wl_1_185 n_wl_1_186 n_wl_1_187 n_wl_1_188 n_wl_1_189 n_wl_1_190 n_wl_1_191
+ n_wl_1_192 n_wl_1_193 n_wl_1_194 n_wl_1_195 n_wl_1_196 n_wl_1_197 n_wl_1_198 n_wl_1_199 n_wl_1_200 n_wl_1_201 n_wl_1_202 n_wl_1_203 n_wl_1_204 n_wl_1_205 n_wl_1_206 n_wl_1_207
+ n_wl_1_208 n_wl_1_209 n_wl_1_210 n_wl_1_211 n_wl_1_212 n_wl_1_213 n_wl_1_214 n_wl_1_215 n_wl_1_216 n_wl_1_217 n_wl_1_218 n_wl_1_219 n_wl_1_220 n_wl_1_221 n_wl_1_222 n_wl_1_223
+ n_wl_1_224 n_wl_1_225 n_wl_1_226 n_wl_1_227 n_wl_1_228 n_wl_1_229 n_wl_1_230 n_wl_1_231 n_wl_1_232 n_wl_1_233 n_wl_1_234 n_wl_1_235 n_wl_1_236 n_wl_1_237 n_wl_1_238 n_wl_1_239
+ n_wl_1_240 n_wl_1_241 n_wl_1_242 n_wl_1_243 n_wl_1_244 n_wl_1_245 n_wl_1_246 n_wl_1_247 n_wl_1_248 n_wl_1_249 n_wl_1_250 n_wl_1_251 n_wl_1_252 n_wl_1_253 n_wl_1_254 n_wl_1_255
+ vdd vss
+ col_full_128x1


rwl_1_128 n_wl_1_128 n_wl_2_128 rwl
rwl_1_129 n_wl_1_129 n_wl_2_129 rwl
rwl_1_130 n_wl_1_130 n_wl_2_130 rwl
rwl_1_131 n_wl_1_131 n_wl_2_131 rwl
rwl_1_132 n_wl_1_132 n_wl_2_132 rwl
rwl_1_133 n_wl_1_133 n_wl_2_133 rwl
rwl_1_134 n_wl_1_134 n_wl_2_134 rwl
rwl_1_135 n_wl_1_135 n_wl_2_135 rwl
rwl_1_136 n_wl_1_136 n_wl_2_136 rwl
rwl_1_137 n_wl_1_137 n_wl_2_137 rwl
rwl_1_138 n_wl_1_138 n_wl_2_138 rwl
rwl_1_139 n_wl_1_139 n_wl_2_139 rwl
rwl_1_140 n_wl_1_140 n_wl_2_140 rwl
rwl_1_141 n_wl_1_141 n_wl_2_141 rwl
rwl_1_142 n_wl_1_142 n_wl_2_142 rwl
rwl_1_143 n_wl_1_143 n_wl_2_143 rwl
rwl_1_144 n_wl_1_144 n_wl_2_144 rwl
rwl_1_145 n_wl_1_145 n_wl_2_145 rwl
rwl_1_146 n_wl_1_146 n_wl_2_146 rwl
rwl_1_147 n_wl_1_147 n_wl_2_147 rwl
rwl_1_148 n_wl_1_148 n_wl_2_148 rwl
rwl_1_149 n_wl_1_149 n_wl_2_149 rwl
rwl_1_150 n_wl_1_150 n_wl_2_150 rwl
rwl_1_151 n_wl_1_151 n_wl_2_151 rwl
rwl_1_152 n_wl_1_152 n_wl_2_152 rwl
rwl_1_153 n_wl_1_153 n_wl_2_153 rwl
rwl_1_154 n_wl_1_154 n_wl_2_154 rwl
rwl_1_155 n_wl_1_155 n_wl_2_155 rwl
rwl_1_156 n_wl_1_156 n_wl_2_156 rwl
rwl_1_157 n_wl_1_157 n_wl_2_157 rwl
rwl_1_158 n_wl_1_158 n_wl_2_158 rwl
rwl_1_159 n_wl_1_159 n_wl_2_159 rwl
rwl_1_160 n_wl_1_160 n_wl_2_160 rwl
rwl_1_161 n_wl_1_161 n_wl_2_161 rwl
rwl_1_162 n_wl_1_162 n_wl_2_162 rwl
rwl_1_163 n_wl_1_163 n_wl_2_163 rwl
rwl_1_164 n_wl_1_164 n_wl_2_164 rwl
rwl_1_165 n_wl_1_165 n_wl_2_165 rwl
rwl_1_166 n_wl_1_166 n_wl_2_166 rwl
rwl_1_167 n_wl_1_167 n_wl_2_167 rwl
rwl_1_168 n_wl_1_168 n_wl_2_168 rwl
rwl_1_169 n_wl_1_169 n_wl_2_169 rwl
rwl_1_170 n_wl_1_170 n_wl_2_170 rwl
rwl_1_171 n_wl_1_171 n_wl_2_171 rwl
rwl_1_172 n_wl_1_172 n_wl_2_172 rwl
rwl_1_173 n_wl_1_173 n_wl_2_173 rwl
rwl_1_174 n_wl_1_174 n_wl_2_174 rwl
rwl_1_175 n_wl_1_175 n_wl_2_175 rwl
rwl_1_176 n_wl_1_176 n_wl_2_176 rwl
rwl_1_177 n_wl_1_177 n_wl_2_177 rwl
rwl_1_178 n_wl_1_178 n_wl_2_178 rwl
rwl_1_179 n_wl_1_179 n_wl_2_179 rwl
rwl_1_180 n_wl_1_180 n_wl_2_180 rwl
rwl_1_181 n_wl_1_181 n_wl_2_181 rwl
rwl_1_182 n_wl_1_182 n_wl_2_182 rwl
rwl_1_183 n_wl_1_183 n_wl_2_183 rwl
rwl_1_184 n_wl_1_184 n_wl_2_184 rwl
rwl_1_185 n_wl_1_185 n_wl_2_185 rwl
rwl_1_186 n_wl_1_186 n_wl_2_186 rwl
rwl_1_187 n_wl_1_187 n_wl_2_187 rwl
rwl_1_188 n_wl_1_188 n_wl_2_188 rwl
rwl_1_189 n_wl_1_189 n_wl_2_189 rwl
rwl_1_190 n_wl_1_190 n_wl_2_190 rwl
rwl_1_191 n_wl_1_191 n_wl_2_191 rwl
rwl_1_192 n_wl_1_192 n_wl_2_192 rwl
rwl_1_193 n_wl_1_193 n_wl_2_193 rwl
rwl_1_194 n_wl_1_194 n_wl_2_194 rwl
rwl_1_195 n_wl_1_195 n_wl_2_195 rwl
rwl_1_196 n_wl_1_196 n_wl_2_196 rwl
rwl_1_197 n_wl_1_197 n_wl_2_197 rwl
rwl_1_198 n_wl_1_198 n_wl_2_198 rwl
rwl_1_199 n_wl_1_199 n_wl_2_199 rwl
rwl_1_200 n_wl_1_200 n_wl_2_200 rwl
rwl_1_201 n_wl_1_201 n_wl_2_201 rwl
rwl_1_202 n_wl_1_202 n_wl_2_202 rwl
rwl_1_203 n_wl_1_203 n_wl_2_203 rwl
rwl_1_204 n_wl_1_204 n_wl_2_204 rwl
rwl_1_205 n_wl_1_205 n_wl_2_205 rwl
rwl_1_206 n_wl_1_206 n_wl_2_206 rwl
rwl_1_207 n_wl_1_207 n_wl_2_207 rwl
rwl_1_208 n_wl_1_208 n_wl_2_208 rwl
rwl_1_209 n_wl_1_209 n_wl_2_209 rwl
rwl_1_210 n_wl_1_210 n_wl_2_210 rwl
rwl_1_211 n_wl_1_211 n_wl_2_211 rwl
rwl_1_212 n_wl_1_212 n_wl_2_212 rwl
rwl_1_213 n_wl_1_213 n_wl_2_213 rwl
rwl_1_214 n_wl_1_214 n_wl_2_214 rwl
rwl_1_215 n_wl_1_215 n_wl_2_215 rwl
rwl_1_216 n_wl_1_216 n_wl_2_216 rwl
rwl_1_217 n_wl_1_217 n_wl_2_217 rwl
rwl_1_218 n_wl_1_218 n_wl_2_218 rwl
rwl_1_219 n_wl_1_219 n_wl_2_219 rwl
rwl_1_220 n_wl_1_220 n_wl_2_220 rwl
rwl_1_221 n_wl_1_221 n_wl_2_221 rwl
rwl_1_222 n_wl_1_222 n_wl_2_222 rwl
rwl_1_223 n_wl_1_223 n_wl_2_223 rwl
rwl_1_224 n_wl_1_224 n_wl_2_224 rwl
rwl_1_225 n_wl_1_225 n_wl_2_225 rwl
rwl_1_226 n_wl_1_226 n_wl_2_226 rwl
rwl_1_227 n_wl_1_227 n_wl_2_227 rwl
rwl_1_228 n_wl_1_228 n_wl_2_228 rwl
rwl_1_229 n_wl_1_229 n_wl_2_229 rwl
rwl_1_230 n_wl_1_230 n_wl_2_230 rwl
rwl_1_231 n_wl_1_231 n_wl_2_231 rwl
rwl_1_232 n_wl_1_232 n_wl_2_232 rwl
rwl_1_233 n_wl_1_233 n_wl_2_233 rwl
rwl_1_234 n_wl_1_234 n_wl_2_234 rwl
rwl_1_235 n_wl_1_235 n_wl_2_235 rwl
rwl_1_236 n_wl_1_236 n_wl_2_236 rwl
rwl_1_237 n_wl_1_237 n_wl_2_237 rwl
rwl_1_238 n_wl_1_238 n_wl_2_238 rwl
rwl_1_239 n_wl_1_239 n_wl_2_239 rwl
rwl_1_240 n_wl_1_240 n_wl_2_240 rwl
rwl_1_241 n_wl_1_241 n_wl_2_241 rwl
rwl_1_242 n_wl_1_242 n_wl_2_242 rwl
rwl_1_243 n_wl_1_243 n_wl_2_243 rwl
rwl_1_244 n_wl_1_244 n_wl_2_244 rwl
rwl_1_245 n_wl_1_245 n_wl_2_245 rwl
rwl_1_246 n_wl_1_246 n_wl_2_246 rwl
rwl_1_247 n_wl_1_247 n_wl_2_247 rwl
rwl_1_248 n_wl_1_248 n_wl_2_248 rwl
rwl_1_249 n_wl_1_249 n_wl_2_249 rwl
rwl_1_250 n_wl_1_250 n_wl_2_250 rwl
rwl_1_251 n_wl_1_251 n_wl_2_251 rwl
rwl_1_252 n_wl_1_252 n_wl_2_252 rwl
rwl_1_253 n_wl_1_253 n_wl_2_253 rwl
rwl_1_254 n_wl_1_254 n_wl_2_254 rwl
rwl_1_255 n_wl_1_255 n_wl_2_255 rwl





* Right column 2
x_col_r_2 bl_mux_l_2 bl_r_2 blb_mux_l_2 blb_r_2
+ n_wl_2_128 n_wl_2_129 n_wl_2_130 n_wl_2_131 n_wl_2_132 n_wl_2_133 n_wl_2_134 n_wl_2_135 n_wl_2_136 n_wl_2_137 n_wl_2_138 n_wl_2_139 n_wl_2_140 n_wl_2_141 n_wl_2_142 n_wl_2_143
+ n_wl_2_144 n_wl_2_145 n_wl_2_146 n_wl_2_147 n_wl_2_148 n_wl_2_149 n_wl_2_150 n_wl_2_151 n_wl_2_152 n_wl_2_153 n_wl_2_154 n_wl_2_155 n_wl_2_156 n_wl_2_157 n_wl_2_158 n_wl_2_159
+ n_wl_2_160 n_wl_2_161 n_wl_2_162 n_wl_2_163 n_wl_2_164 n_wl_2_165 n_wl_2_166 n_wl_2_167 n_wl_2_168 n_wl_2_169 n_wl_2_170 n_wl_2_171 n_wl_2_172 n_wl_2_173 n_wl_2_174 n_wl_2_175
+ n_wl_2_176 n_wl_2_177 n_wl_2_178 n_wl_2_179 n_wl_2_180 n_wl_2_181 n_wl_2_182 n_wl_2_183 n_wl_2_184 n_wl_2_185 n_wl_2_186 n_wl_2_187 n_wl_2_188 n_wl_2_189 n_wl_2_190 n_wl_2_191
+ n_wl_2_192 n_wl_2_193 n_wl_2_194 n_wl_2_195 n_wl_2_196 n_wl_2_197 n_wl_2_198 n_wl_2_199 n_wl_2_200 n_wl_2_201 n_wl_2_202 n_wl_2_203 n_wl_2_204 n_wl_2_205 n_wl_2_206 n_wl_2_207
+ n_wl_2_208 n_wl_2_209 n_wl_2_210 n_wl_2_211 n_wl_2_212 n_wl_2_213 n_wl_2_214 n_wl_2_215 n_wl_2_216 n_wl_2_217 n_wl_2_218 n_wl_2_219 n_wl_2_220 n_wl_2_221 n_wl_2_222 n_wl_2_223
+ n_wl_2_224 n_wl_2_225 n_wl_2_226 n_wl_2_227 n_wl_2_228 n_wl_2_229 n_wl_2_230 n_wl_2_231 n_wl_2_232 n_wl_2_233 n_wl_2_234 n_wl_2_235 n_wl_2_236 n_wl_2_237 n_wl_2_238 n_wl_2_239
+ n_wl_2_240 n_wl_2_241 n_wl_2_242 n_wl_2_243 n_wl_2_244 n_wl_2_245 n_wl_2_246 n_wl_2_247 n_wl_2_248 n_wl_2_249 n_wl_2_250 n_wl_2_251 n_wl_2_252 n_wl_2_253 n_wl_2_254 n_wl_2_255
+ vdd vss
+ col_full_128x1


rwl_2_128 n_wl_2_128 n_wl_3_128 rwl
rwl_2_129 n_wl_2_129 n_wl_3_129 rwl
rwl_2_130 n_wl_2_130 n_wl_3_130 rwl
rwl_2_131 n_wl_2_131 n_wl_3_131 rwl
rwl_2_132 n_wl_2_132 n_wl_3_132 rwl
rwl_2_133 n_wl_2_133 n_wl_3_133 rwl
rwl_2_134 n_wl_2_134 n_wl_3_134 rwl
rwl_2_135 n_wl_2_135 n_wl_3_135 rwl
rwl_2_136 n_wl_2_136 n_wl_3_136 rwl
rwl_2_137 n_wl_2_137 n_wl_3_137 rwl
rwl_2_138 n_wl_2_138 n_wl_3_138 rwl
rwl_2_139 n_wl_2_139 n_wl_3_139 rwl
rwl_2_140 n_wl_2_140 n_wl_3_140 rwl
rwl_2_141 n_wl_2_141 n_wl_3_141 rwl
rwl_2_142 n_wl_2_142 n_wl_3_142 rwl
rwl_2_143 n_wl_2_143 n_wl_3_143 rwl
rwl_2_144 n_wl_2_144 n_wl_3_144 rwl
rwl_2_145 n_wl_2_145 n_wl_3_145 rwl
rwl_2_146 n_wl_2_146 n_wl_3_146 rwl
rwl_2_147 n_wl_2_147 n_wl_3_147 rwl
rwl_2_148 n_wl_2_148 n_wl_3_148 rwl
rwl_2_149 n_wl_2_149 n_wl_3_149 rwl
rwl_2_150 n_wl_2_150 n_wl_3_150 rwl
rwl_2_151 n_wl_2_151 n_wl_3_151 rwl
rwl_2_152 n_wl_2_152 n_wl_3_152 rwl
rwl_2_153 n_wl_2_153 n_wl_3_153 rwl
rwl_2_154 n_wl_2_154 n_wl_3_154 rwl
rwl_2_155 n_wl_2_155 n_wl_3_155 rwl
rwl_2_156 n_wl_2_156 n_wl_3_156 rwl
rwl_2_157 n_wl_2_157 n_wl_3_157 rwl
rwl_2_158 n_wl_2_158 n_wl_3_158 rwl
rwl_2_159 n_wl_2_159 n_wl_3_159 rwl
rwl_2_160 n_wl_2_160 n_wl_3_160 rwl
rwl_2_161 n_wl_2_161 n_wl_3_161 rwl
rwl_2_162 n_wl_2_162 n_wl_3_162 rwl
rwl_2_163 n_wl_2_163 n_wl_3_163 rwl
rwl_2_164 n_wl_2_164 n_wl_3_164 rwl
rwl_2_165 n_wl_2_165 n_wl_3_165 rwl
rwl_2_166 n_wl_2_166 n_wl_3_166 rwl
rwl_2_167 n_wl_2_167 n_wl_3_167 rwl
rwl_2_168 n_wl_2_168 n_wl_3_168 rwl
rwl_2_169 n_wl_2_169 n_wl_3_169 rwl
rwl_2_170 n_wl_2_170 n_wl_3_170 rwl
rwl_2_171 n_wl_2_171 n_wl_3_171 rwl
rwl_2_172 n_wl_2_172 n_wl_3_172 rwl
rwl_2_173 n_wl_2_173 n_wl_3_173 rwl
rwl_2_174 n_wl_2_174 n_wl_3_174 rwl
rwl_2_175 n_wl_2_175 n_wl_3_175 rwl
rwl_2_176 n_wl_2_176 n_wl_3_176 rwl
rwl_2_177 n_wl_2_177 n_wl_3_177 rwl
rwl_2_178 n_wl_2_178 n_wl_3_178 rwl
rwl_2_179 n_wl_2_179 n_wl_3_179 rwl
rwl_2_180 n_wl_2_180 n_wl_3_180 rwl
rwl_2_181 n_wl_2_181 n_wl_3_181 rwl
rwl_2_182 n_wl_2_182 n_wl_3_182 rwl
rwl_2_183 n_wl_2_183 n_wl_3_183 rwl
rwl_2_184 n_wl_2_184 n_wl_3_184 rwl
rwl_2_185 n_wl_2_185 n_wl_3_185 rwl
rwl_2_186 n_wl_2_186 n_wl_3_186 rwl
rwl_2_187 n_wl_2_187 n_wl_3_187 rwl
rwl_2_188 n_wl_2_188 n_wl_3_188 rwl
rwl_2_189 n_wl_2_189 n_wl_3_189 rwl
rwl_2_190 n_wl_2_190 n_wl_3_190 rwl
rwl_2_191 n_wl_2_191 n_wl_3_191 rwl
rwl_2_192 n_wl_2_192 n_wl_3_192 rwl
rwl_2_193 n_wl_2_193 n_wl_3_193 rwl
rwl_2_194 n_wl_2_194 n_wl_3_194 rwl
rwl_2_195 n_wl_2_195 n_wl_3_195 rwl
rwl_2_196 n_wl_2_196 n_wl_3_196 rwl
rwl_2_197 n_wl_2_197 n_wl_3_197 rwl
rwl_2_198 n_wl_2_198 n_wl_3_198 rwl
rwl_2_199 n_wl_2_199 n_wl_3_199 rwl
rwl_2_200 n_wl_2_200 n_wl_3_200 rwl
rwl_2_201 n_wl_2_201 n_wl_3_201 rwl
rwl_2_202 n_wl_2_202 n_wl_3_202 rwl
rwl_2_203 n_wl_2_203 n_wl_3_203 rwl
rwl_2_204 n_wl_2_204 n_wl_3_204 rwl
rwl_2_205 n_wl_2_205 n_wl_3_205 rwl
rwl_2_206 n_wl_2_206 n_wl_3_206 rwl
rwl_2_207 n_wl_2_207 n_wl_3_207 rwl
rwl_2_208 n_wl_2_208 n_wl_3_208 rwl
rwl_2_209 n_wl_2_209 n_wl_3_209 rwl
rwl_2_210 n_wl_2_210 n_wl_3_210 rwl
rwl_2_211 n_wl_2_211 n_wl_3_211 rwl
rwl_2_212 n_wl_2_212 n_wl_3_212 rwl
rwl_2_213 n_wl_2_213 n_wl_3_213 rwl
rwl_2_214 n_wl_2_214 n_wl_3_214 rwl
rwl_2_215 n_wl_2_215 n_wl_3_215 rwl
rwl_2_216 n_wl_2_216 n_wl_3_216 rwl
rwl_2_217 n_wl_2_217 n_wl_3_217 rwl
rwl_2_218 n_wl_2_218 n_wl_3_218 rwl
rwl_2_219 n_wl_2_219 n_wl_3_219 rwl
rwl_2_220 n_wl_2_220 n_wl_3_220 rwl
rwl_2_221 n_wl_2_221 n_wl_3_221 rwl
rwl_2_222 n_wl_2_222 n_wl_3_222 rwl
rwl_2_223 n_wl_2_223 n_wl_3_223 rwl
rwl_2_224 n_wl_2_224 n_wl_3_224 rwl
rwl_2_225 n_wl_2_225 n_wl_3_225 rwl
rwl_2_226 n_wl_2_226 n_wl_3_226 rwl
rwl_2_227 n_wl_2_227 n_wl_3_227 rwl
rwl_2_228 n_wl_2_228 n_wl_3_228 rwl
rwl_2_229 n_wl_2_229 n_wl_3_229 rwl
rwl_2_230 n_wl_2_230 n_wl_3_230 rwl
rwl_2_231 n_wl_2_231 n_wl_3_231 rwl
rwl_2_232 n_wl_2_232 n_wl_3_232 rwl
rwl_2_233 n_wl_2_233 n_wl_3_233 rwl
rwl_2_234 n_wl_2_234 n_wl_3_234 rwl
rwl_2_235 n_wl_2_235 n_wl_3_235 rwl
rwl_2_236 n_wl_2_236 n_wl_3_236 rwl
rwl_2_237 n_wl_2_237 n_wl_3_237 rwl
rwl_2_238 n_wl_2_238 n_wl_3_238 rwl
rwl_2_239 n_wl_2_239 n_wl_3_239 rwl
rwl_2_240 n_wl_2_240 n_wl_3_240 rwl
rwl_2_241 n_wl_2_241 n_wl_3_241 rwl
rwl_2_242 n_wl_2_242 n_wl_3_242 rwl
rwl_2_243 n_wl_2_243 n_wl_3_243 rwl
rwl_2_244 n_wl_2_244 n_wl_3_244 rwl
rwl_2_245 n_wl_2_245 n_wl_3_245 rwl
rwl_2_246 n_wl_2_246 n_wl_3_246 rwl
rwl_2_247 n_wl_2_247 n_wl_3_247 rwl
rwl_2_248 n_wl_2_248 n_wl_3_248 rwl
rwl_2_249 n_wl_2_249 n_wl_3_249 rwl
rwl_2_250 n_wl_2_250 n_wl_3_250 rwl
rwl_2_251 n_wl_2_251 n_wl_3_251 rwl
rwl_2_252 n_wl_2_252 n_wl_3_252 rwl
rwl_2_253 n_wl_2_253 n_wl_3_253 rwl
rwl_2_254 n_wl_2_254 n_wl_3_254 rwl
rwl_2_255 n_wl_2_255 n_wl_3_255 rwl





* Right column 3
x_col_r_3 bl_mux_l_3 bl_r_3 blb_mux_l_3 blb_r_3
+ n_wl_3_128 n_wl_3_129 n_wl_3_130 n_wl_3_131 n_wl_3_132 n_wl_3_133 n_wl_3_134 n_wl_3_135 n_wl_3_136 n_wl_3_137 n_wl_3_138 n_wl_3_139 n_wl_3_140 n_wl_3_141 n_wl_3_142 n_wl_3_143
+ n_wl_3_144 n_wl_3_145 n_wl_3_146 n_wl_3_147 n_wl_3_148 n_wl_3_149 n_wl_3_150 n_wl_3_151 n_wl_3_152 n_wl_3_153 n_wl_3_154 n_wl_3_155 n_wl_3_156 n_wl_3_157 n_wl_3_158 n_wl_3_159
+ n_wl_3_160 n_wl_3_161 n_wl_3_162 n_wl_3_163 n_wl_3_164 n_wl_3_165 n_wl_3_166 n_wl_3_167 n_wl_3_168 n_wl_3_169 n_wl_3_170 n_wl_3_171 n_wl_3_172 n_wl_3_173 n_wl_3_174 n_wl_3_175
+ n_wl_3_176 n_wl_3_177 n_wl_3_178 n_wl_3_179 n_wl_3_180 n_wl_3_181 n_wl_3_182 n_wl_3_183 n_wl_3_184 n_wl_3_185 n_wl_3_186 n_wl_3_187 n_wl_3_188 n_wl_3_189 n_wl_3_190 n_wl_3_191
+ n_wl_3_192 n_wl_3_193 n_wl_3_194 n_wl_3_195 n_wl_3_196 n_wl_3_197 n_wl_3_198 n_wl_3_199 n_wl_3_200 n_wl_3_201 n_wl_3_202 n_wl_3_203 n_wl_3_204 n_wl_3_205 n_wl_3_206 n_wl_3_207
+ n_wl_3_208 n_wl_3_209 n_wl_3_210 n_wl_3_211 n_wl_3_212 n_wl_3_213 n_wl_3_214 n_wl_3_215 n_wl_3_216 n_wl_3_217 n_wl_3_218 n_wl_3_219 n_wl_3_220 n_wl_3_221 n_wl_3_222 n_wl_3_223
+ n_wl_3_224 n_wl_3_225 n_wl_3_226 n_wl_3_227 n_wl_3_228 n_wl_3_229 n_wl_3_230 n_wl_3_231 n_wl_3_232 n_wl_3_233 n_wl_3_234 n_wl_3_235 n_wl_3_236 n_wl_3_237 n_wl_3_238 n_wl_3_239
+ n_wl_3_240 n_wl_3_241 n_wl_3_242 n_wl_3_243 n_wl_3_244 n_wl_3_245 n_wl_3_246 n_wl_3_247 n_wl_3_248 n_wl_3_249 n_wl_3_250 n_wl_3_251 n_wl_3_252 n_wl_3_253 n_wl_3_254 n_wl_3_255
+ vdd vss
+ col_full_128x1


rwl_3_128 n_wl_3_128 n_wl_4_128 rwl
rwl_3_129 n_wl_3_129 n_wl_4_129 rwl
rwl_3_130 n_wl_3_130 n_wl_4_130 rwl
rwl_3_131 n_wl_3_131 n_wl_4_131 rwl
rwl_3_132 n_wl_3_132 n_wl_4_132 rwl
rwl_3_133 n_wl_3_133 n_wl_4_133 rwl
rwl_3_134 n_wl_3_134 n_wl_4_134 rwl
rwl_3_135 n_wl_3_135 n_wl_4_135 rwl
rwl_3_136 n_wl_3_136 n_wl_4_136 rwl
rwl_3_137 n_wl_3_137 n_wl_4_137 rwl
rwl_3_138 n_wl_3_138 n_wl_4_138 rwl
rwl_3_139 n_wl_3_139 n_wl_4_139 rwl
rwl_3_140 n_wl_3_140 n_wl_4_140 rwl
rwl_3_141 n_wl_3_141 n_wl_4_141 rwl
rwl_3_142 n_wl_3_142 n_wl_4_142 rwl
rwl_3_143 n_wl_3_143 n_wl_4_143 rwl
rwl_3_144 n_wl_3_144 n_wl_4_144 rwl
rwl_3_145 n_wl_3_145 n_wl_4_145 rwl
rwl_3_146 n_wl_3_146 n_wl_4_146 rwl
rwl_3_147 n_wl_3_147 n_wl_4_147 rwl
rwl_3_148 n_wl_3_148 n_wl_4_148 rwl
rwl_3_149 n_wl_3_149 n_wl_4_149 rwl
rwl_3_150 n_wl_3_150 n_wl_4_150 rwl
rwl_3_151 n_wl_3_151 n_wl_4_151 rwl
rwl_3_152 n_wl_3_152 n_wl_4_152 rwl
rwl_3_153 n_wl_3_153 n_wl_4_153 rwl
rwl_3_154 n_wl_3_154 n_wl_4_154 rwl
rwl_3_155 n_wl_3_155 n_wl_4_155 rwl
rwl_3_156 n_wl_3_156 n_wl_4_156 rwl
rwl_3_157 n_wl_3_157 n_wl_4_157 rwl
rwl_3_158 n_wl_3_158 n_wl_4_158 rwl
rwl_3_159 n_wl_3_159 n_wl_4_159 rwl
rwl_3_160 n_wl_3_160 n_wl_4_160 rwl
rwl_3_161 n_wl_3_161 n_wl_4_161 rwl
rwl_3_162 n_wl_3_162 n_wl_4_162 rwl
rwl_3_163 n_wl_3_163 n_wl_4_163 rwl
rwl_3_164 n_wl_3_164 n_wl_4_164 rwl
rwl_3_165 n_wl_3_165 n_wl_4_165 rwl
rwl_3_166 n_wl_3_166 n_wl_4_166 rwl
rwl_3_167 n_wl_3_167 n_wl_4_167 rwl
rwl_3_168 n_wl_3_168 n_wl_4_168 rwl
rwl_3_169 n_wl_3_169 n_wl_4_169 rwl
rwl_3_170 n_wl_3_170 n_wl_4_170 rwl
rwl_3_171 n_wl_3_171 n_wl_4_171 rwl
rwl_3_172 n_wl_3_172 n_wl_4_172 rwl
rwl_3_173 n_wl_3_173 n_wl_4_173 rwl
rwl_3_174 n_wl_3_174 n_wl_4_174 rwl
rwl_3_175 n_wl_3_175 n_wl_4_175 rwl
rwl_3_176 n_wl_3_176 n_wl_4_176 rwl
rwl_3_177 n_wl_3_177 n_wl_4_177 rwl
rwl_3_178 n_wl_3_178 n_wl_4_178 rwl
rwl_3_179 n_wl_3_179 n_wl_4_179 rwl
rwl_3_180 n_wl_3_180 n_wl_4_180 rwl
rwl_3_181 n_wl_3_181 n_wl_4_181 rwl
rwl_3_182 n_wl_3_182 n_wl_4_182 rwl
rwl_3_183 n_wl_3_183 n_wl_4_183 rwl
rwl_3_184 n_wl_3_184 n_wl_4_184 rwl
rwl_3_185 n_wl_3_185 n_wl_4_185 rwl
rwl_3_186 n_wl_3_186 n_wl_4_186 rwl
rwl_3_187 n_wl_3_187 n_wl_4_187 rwl
rwl_3_188 n_wl_3_188 n_wl_4_188 rwl
rwl_3_189 n_wl_3_189 n_wl_4_189 rwl
rwl_3_190 n_wl_3_190 n_wl_4_190 rwl
rwl_3_191 n_wl_3_191 n_wl_4_191 rwl
rwl_3_192 n_wl_3_192 n_wl_4_192 rwl
rwl_3_193 n_wl_3_193 n_wl_4_193 rwl
rwl_3_194 n_wl_3_194 n_wl_4_194 rwl
rwl_3_195 n_wl_3_195 n_wl_4_195 rwl
rwl_3_196 n_wl_3_196 n_wl_4_196 rwl
rwl_3_197 n_wl_3_197 n_wl_4_197 rwl
rwl_3_198 n_wl_3_198 n_wl_4_198 rwl
rwl_3_199 n_wl_3_199 n_wl_4_199 rwl
rwl_3_200 n_wl_3_200 n_wl_4_200 rwl
rwl_3_201 n_wl_3_201 n_wl_4_201 rwl
rwl_3_202 n_wl_3_202 n_wl_4_202 rwl
rwl_3_203 n_wl_3_203 n_wl_4_203 rwl
rwl_3_204 n_wl_3_204 n_wl_4_204 rwl
rwl_3_205 n_wl_3_205 n_wl_4_205 rwl
rwl_3_206 n_wl_3_206 n_wl_4_206 rwl
rwl_3_207 n_wl_3_207 n_wl_4_207 rwl
rwl_3_208 n_wl_3_208 n_wl_4_208 rwl
rwl_3_209 n_wl_3_209 n_wl_4_209 rwl
rwl_3_210 n_wl_3_210 n_wl_4_210 rwl
rwl_3_211 n_wl_3_211 n_wl_4_211 rwl
rwl_3_212 n_wl_3_212 n_wl_4_212 rwl
rwl_3_213 n_wl_3_213 n_wl_4_213 rwl
rwl_3_214 n_wl_3_214 n_wl_4_214 rwl
rwl_3_215 n_wl_3_215 n_wl_4_215 rwl
rwl_3_216 n_wl_3_216 n_wl_4_216 rwl
rwl_3_217 n_wl_3_217 n_wl_4_217 rwl
rwl_3_218 n_wl_3_218 n_wl_4_218 rwl
rwl_3_219 n_wl_3_219 n_wl_4_219 rwl
rwl_3_220 n_wl_3_220 n_wl_4_220 rwl
rwl_3_221 n_wl_3_221 n_wl_4_221 rwl
rwl_3_222 n_wl_3_222 n_wl_4_222 rwl
rwl_3_223 n_wl_3_223 n_wl_4_223 rwl
rwl_3_224 n_wl_3_224 n_wl_4_224 rwl
rwl_3_225 n_wl_3_225 n_wl_4_225 rwl
rwl_3_226 n_wl_3_226 n_wl_4_226 rwl
rwl_3_227 n_wl_3_227 n_wl_4_227 rwl
rwl_3_228 n_wl_3_228 n_wl_4_228 rwl
rwl_3_229 n_wl_3_229 n_wl_4_229 rwl
rwl_3_230 n_wl_3_230 n_wl_4_230 rwl
rwl_3_231 n_wl_3_231 n_wl_4_231 rwl
rwl_3_232 n_wl_3_232 n_wl_4_232 rwl
rwl_3_233 n_wl_3_233 n_wl_4_233 rwl
rwl_3_234 n_wl_3_234 n_wl_4_234 rwl
rwl_3_235 n_wl_3_235 n_wl_4_235 rwl
rwl_3_236 n_wl_3_236 n_wl_4_236 rwl
rwl_3_237 n_wl_3_237 n_wl_4_237 rwl
rwl_3_238 n_wl_3_238 n_wl_4_238 rwl
rwl_3_239 n_wl_3_239 n_wl_4_239 rwl
rwl_3_240 n_wl_3_240 n_wl_4_240 rwl
rwl_3_241 n_wl_3_241 n_wl_4_241 rwl
rwl_3_242 n_wl_3_242 n_wl_4_242 rwl
rwl_3_243 n_wl_3_243 n_wl_4_243 rwl
rwl_3_244 n_wl_3_244 n_wl_4_244 rwl
rwl_3_245 n_wl_3_245 n_wl_4_245 rwl
rwl_3_246 n_wl_3_246 n_wl_4_246 rwl
rwl_3_247 n_wl_3_247 n_wl_4_247 rwl
rwl_3_248 n_wl_3_248 n_wl_4_248 rwl
rwl_3_249 n_wl_3_249 n_wl_4_249 rwl
rwl_3_250 n_wl_3_250 n_wl_4_250 rwl
rwl_3_251 n_wl_3_251 n_wl_4_251 rwl
rwl_3_252 n_wl_3_252 n_wl_4_252 rwl
rwl_3_253 n_wl_3_253 n_wl_4_253 rwl
rwl_3_254 n_wl_3_254 n_wl_4_254 rwl
rwl_3_255 n_wl_3_255 n_wl_4_255 rwl





* Right column 4
x_col_r_4 bl_mux_l_4 bl_r_4 blb_mux_l_4 blb_r_4
+ n_wl_4_128 n_wl_4_129 n_wl_4_130 n_wl_4_131 n_wl_4_132 n_wl_4_133 n_wl_4_134 n_wl_4_135 n_wl_4_136 n_wl_4_137 n_wl_4_138 n_wl_4_139 n_wl_4_140 n_wl_4_141 n_wl_4_142 n_wl_4_143
+ n_wl_4_144 n_wl_4_145 n_wl_4_146 n_wl_4_147 n_wl_4_148 n_wl_4_149 n_wl_4_150 n_wl_4_151 n_wl_4_152 n_wl_4_153 n_wl_4_154 n_wl_4_155 n_wl_4_156 n_wl_4_157 n_wl_4_158 n_wl_4_159
+ n_wl_4_160 n_wl_4_161 n_wl_4_162 n_wl_4_163 n_wl_4_164 n_wl_4_165 n_wl_4_166 n_wl_4_167 n_wl_4_168 n_wl_4_169 n_wl_4_170 n_wl_4_171 n_wl_4_172 n_wl_4_173 n_wl_4_174 n_wl_4_175
+ n_wl_4_176 n_wl_4_177 n_wl_4_178 n_wl_4_179 n_wl_4_180 n_wl_4_181 n_wl_4_182 n_wl_4_183 n_wl_4_184 n_wl_4_185 n_wl_4_186 n_wl_4_187 n_wl_4_188 n_wl_4_189 n_wl_4_190 n_wl_4_191
+ n_wl_4_192 n_wl_4_193 n_wl_4_194 n_wl_4_195 n_wl_4_196 n_wl_4_197 n_wl_4_198 n_wl_4_199 n_wl_4_200 n_wl_4_201 n_wl_4_202 n_wl_4_203 n_wl_4_204 n_wl_4_205 n_wl_4_206 n_wl_4_207
+ n_wl_4_208 n_wl_4_209 n_wl_4_210 n_wl_4_211 n_wl_4_212 n_wl_4_213 n_wl_4_214 n_wl_4_215 n_wl_4_216 n_wl_4_217 n_wl_4_218 n_wl_4_219 n_wl_4_220 n_wl_4_221 n_wl_4_222 n_wl_4_223
+ n_wl_4_224 n_wl_4_225 n_wl_4_226 n_wl_4_227 n_wl_4_228 n_wl_4_229 n_wl_4_230 n_wl_4_231 n_wl_4_232 n_wl_4_233 n_wl_4_234 n_wl_4_235 n_wl_4_236 n_wl_4_237 n_wl_4_238 n_wl_4_239
+ n_wl_4_240 n_wl_4_241 n_wl_4_242 n_wl_4_243 n_wl_4_244 n_wl_4_245 n_wl_4_246 n_wl_4_247 n_wl_4_248 n_wl_4_249 n_wl_4_250 n_wl_4_251 n_wl_4_252 n_wl_4_253 n_wl_4_254 n_wl_4_255
+ vdd vss
+ col_full_128x1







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
rwl_b_128 wl_128_b n_wl_4_128 'rwl/2'
rwl_b_129 wl_129_b n_wl_4_129 'rwl/2'
rwl_b_130 wl_130_b n_wl_4_130 'rwl/2'
rwl_b_131 wl_131_b n_wl_4_131 'rwl/2'
rwl_b_132 wl_132_b n_wl_4_132 'rwl/2'
rwl_b_133 wl_133_b n_wl_4_133 'rwl/2'
rwl_b_134 wl_134_b n_wl_4_134 'rwl/2'
rwl_b_135 wl_135_b n_wl_4_135 'rwl/2'
rwl_b_136 wl_136_b n_wl_4_136 'rwl/2'
rwl_b_137 wl_137_b n_wl_4_137 'rwl/2'
rwl_b_138 wl_138_b n_wl_4_138 'rwl/2'
rwl_b_139 wl_139_b n_wl_4_139 'rwl/2'
rwl_b_140 wl_140_b n_wl_4_140 'rwl/2'
rwl_b_141 wl_141_b n_wl_4_141 'rwl/2'
rwl_b_142 wl_142_b n_wl_4_142 'rwl/2'
rwl_b_143 wl_143_b n_wl_4_143 'rwl/2'
rwl_b_144 wl_144_b n_wl_4_144 'rwl/2'
rwl_b_145 wl_145_b n_wl_4_145 'rwl/2'
rwl_b_146 wl_146_b n_wl_4_146 'rwl/2'
rwl_b_147 wl_147_b n_wl_4_147 'rwl/2'
rwl_b_148 wl_148_b n_wl_4_148 'rwl/2'
rwl_b_149 wl_149_b n_wl_4_149 'rwl/2'
rwl_b_150 wl_150_b n_wl_4_150 'rwl/2'
rwl_b_151 wl_151_b n_wl_4_151 'rwl/2'
rwl_b_152 wl_152_b n_wl_4_152 'rwl/2'
rwl_b_153 wl_153_b n_wl_4_153 'rwl/2'
rwl_b_154 wl_154_b n_wl_4_154 'rwl/2'
rwl_b_155 wl_155_b n_wl_4_155 'rwl/2'
rwl_b_156 wl_156_b n_wl_4_156 'rwl/2'
rwl_b_157 wl_157_b n_wl_4_157 'rwl/2'
rwl_b_158 wl_158_b n_wl_4_158 'rwl/2'
rwl_b_159 wl_159_b n_wl_4_159 'rwl/2'
rwl_b_160 wl_160_b n_wl_4_160 'rwl/2'
rwl_b_161 wl_161_b n_wl_4_161 'rwl/2'
rwl_b_162 wl_162_b n_wl_4_162 'rwl/2'
rwl_b_163 wl_163_b n_wl_4_163 'rwl/2'
rwl_b_164 wl_164_b n_wl_4_164 'rwl/2'
rwl_b_165 wl_165_b n_wl_4_165 'rwl/2'
rwl_b_166 wl_166_b n_wl_4_166 'rwl/2'
rwl_b_167 wl_167_b n_wl_4_167 'rwl/2'
rwl_b_168 wl_168_b n_wl_4_168 'rwl/2'
rwl_b_169 wl_169_b n_wl_4_169 'rwl/2'
rwl_b_170 wl_170_b n_wl_4_170 'rwl/2'
rwl_b_171 wl_171_b n_wl_4_171 'rwl/2'
rwl_b_172 wl_172_b n_wl_4_172 'rwl/2'
rwl_b_173 wl_173_b n_wl_4_173 'rwl/2'
rwl_b_174 wl_174_b n_wl_4_174 'rwl/2'
rwl_b_175 wl_175_b n_wl_4_175 'rwl/2'
rwl_b_176 wl_176_b n_wl_4_176 'rwl/2'
rwl_b_177 wl_177_b n_wl_4_177 'rwl/2'
rwl_b_178 wl_178_b n_wl_4_178 'rwl/2'
rwl_b_179 wl_179_b n_wl_4_179 'rwl/2'
rwl_b_180 wl_180_b n_wl_4_180 'rwl/2'
rwl_b_181 wl_181_b n_wl_4_181 'rwl/2'
rwl_b_182 wl_182_b n_wl_4_182 'rwl/2'
rwl_b_183 wl_183_b n_wl_4_183 'rwl/2'
rwl_b_184 wl_184_b n_wl_4_184 'rwl/2'
rwl_b_185 wl_185_b n_wl_4_185 'rwl/2'
rwl_b_186 wl_186_b n_wl_4_186 'rwl/2'
rwl_b_187 wl_187_b n_wl_4_187 'rwl/2'
rwl_b_188 wl_188_b n_wl_4_188 'rwl/2'
rwl_b_189 wl_189_b n_wl_4_189 'rwl/2'
rwl_b_190 wl_190_b n_wl_4_190 'rwl/2'
rwl_b_191 wl_191_b n_wl_4_191 'rwl/2'
rwl_b_192 wl_192_b n_wl_4_192 'rwl/2'
rwl_b_193 wl_193_b n_wl_4_193 'rwl/2'
rwl_b_194 wl_194_b n_wl_4_194 'rwl/2'
rwl_b_195 wl_195_b n_wl_4_195 'rwl/2'
rwl_b_196 wl_196_b n_wl_4_196 'rwl/2'
rwl_b_197 wl_197_b n_wl_4_197 'rwl/2'
rwl_b_198 wl_198_b n_wl_4_198 'rwl/2'
rwl_b_199 wl_199_b n_wl_4_199 'rwl/2'
rwl_b_200 wl_200_b n_wl_4_200 'rwl/2'
rwl_b_201 wl_201_b n_wl_4_201 'rwl/2'
rwl_b_202 wl_202_b n_wl_4_202 'rwl/2'
rwl_b_203 wl_203_b n_wl_4_203 'rwl/2'
rwl_b_204 wl_204_b n_wl_4_204 'rwl/2'
rwl_b_205 wl_205_b n_wl_4_205 'rwl/2'
rwl_b_206 wl_206_b n_wl_4_206 'rwl/2'
rwl_b_207 wl_207_b n_wl_4_207 'rwl/2'
rwl_b_208 wl_208_b n_wl_4_208 'rwl/2'
rwl_b_209 wl_209_b n_wl_4_209 'rwl/2'
rwl_b_210 wl_210_b n_wl_4_210 'rwl/2'
rwl_b_211 wl_211_b n_wl_4_211 'rwl/2'
rwl_b_212 wl_212_b n_wl_4_212 'rwl/2'
rwl_b_213 wl_213_b n_wl_4_213 'rwl/2'
rwl_b_214 wl_214_b n_wl_4_214 'rwl/2'
rwl_b_215 wl_215_b n_wl_4_215 'rwl/2'
rwl_b_216 wl_216_b n_wl_4_216 'rwl/2'
rwl_b_217 wl_217_b n_wl_4_217 'rwl/2'
rwl_b_218 wl_218_b n_wl_4_218 'rwl/2'
rwl_b_219 wl_219_b n_wl_4_219 'rwl/2'
rwl_b_220 wl_220_b n_wl_4_220 'rwl/2'
rwl_b_221 wl_221_b n_wl_4_221 'rwl/2'
rwl_b_222 wl_222_b n_wl_4_222 'rwl/2'
rwl_b_223 wl_223_b n_wl_4_223 'rwl/2'
rwl_b_224 wl_224_b n_wl_4_224 'rwl/2'
rwl_b_225 wl_225_b n_wl_4_225 'rwl/2'
rwl_b_226 wl_226_b n_wl_4_226 'rwl/2'
rwl_b_227 wl_227_b n_wl_4_227 'rwl/2'
rwl_b_228 wl_228_b n_wl_4_228 'rwl/2'
rwl_b_229 wl_229_b n_wl_4_229 'rwl/2'
rwl_b_230 wl_230_b n_wl_4_230 'rwl/2'
rwl_b_231 wl_231_b n_wl_4_231 'rwl/2'
rwl_b_232 wl_232_b n_wl_4_232 'rwl/2'
rwl_b_233 wl_233_b n_wl_4_233 'rwl/2'
rwl_b_234 wl_234_b n_wl_4_234 'rwl/2'
rwl_b_235 wl_235_b n_wl_4_235 'rwl/2'
rwl_b_236 wl_236_b n_wl_4_236 'rwl/2'
rwl_b_237 wl_237_b n_wl_4_237 'rwl/2'
rwl_b_238 wl_238_b n_wl_4_238 'rwl/2'
rwl_b_239 wl_239_b n_wl_4_239 'rwl/2'
rwl_b_240 wl_240_b n_wl_4_240 'rwl/2'
rwl_b_241 wl_241_b n_wl_4_241 'rwl/2'
rwl_b_242 wl_242_b n_wl_4_242 'rwl/2'
rwl_b_243 wl_243_b n_wl_4_243 'rwl/2'
rwl_b_244 wl_244_b n_wl_4_244 'rwl/2'
rwl_b_245 wl_245_b n_wl_4_245 'rwl/2'
rwl_b_246 wl_246_b n_wl_4_246 'rwl/2'
rwl_b_247 wl_247_b n_wl_4_247 'rwl/2'
rwl_b_248 wl_248_b n_wl_4_248 'rwl/2'
rwl_b_249 wl_249_b n_wl_4_249 'rwl/2'
rwl_b_250 wl_250_b n_wl_4_250 'rwl/2'
rwl_b_251 wl_251_b n_wl_4_251 'rwl/2'
rwl_b_252 wl_252_b n_wl_4_252 'rwl/2'
rwl_b_253 wl_253_b n_wl_4_253 'rwl/2'
rwl_b_254 wl_254_b n_wl_4_254 'rwl/2'
rwl_b_255 wl_255_b n_wl_4_255 'rwl/2'



.ends