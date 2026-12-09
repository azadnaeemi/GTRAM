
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
* GTRAM full-array characterization deck, 256 rows x 256 columns
* 256 rows x 256 columns = 1024 words x 64 bits (4:1 column mux)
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
.INCLUDE "col_full_128x1.sp"
.INCLUDE "col_grp_256x4.sp"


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
x_wl_drv_32 wl_32 wl_32_con1 wl_32_con2 vdd vss sram_wl_driver_x4
x_wl_drv_33 wl_33 wl_33_con1 wl_33_con2 vdd vss sram_wl_driver_x4
x_wl_drv_34 wl_34 wl_34_con1 wl_34_con2 vdd vss sram_wl_driver_x4
x_wl_drv_35 wl_35 wl_35_con1 wl_35_con2 vdd vss sram_wl_driver_x4
x_wl_drv_36 wl_36 wl_36_con1 wl_36_con2 vdd vss sram_wl_driver_x4
x_wl_drv_37 wl_37 wl_37_con1 wl_37_con2 vdd vss sram_wl_driver_x4
x_wl_drv_38 wl_38 wl_38_con1 wl_38_con2 vdd vss sram_wl_driver_x4
x_wl_drv_39 wl_39 wl_39_con1 wl_39_con2 vdd vss sram_wl_driver_x4
x_wl_drv_40 wl_40 wl_40_con1 wl_40_con2 vdd vss sram_wl_driver_x4
x_wl_drv_41 wl_41 wl_41_con1 wl_41_con2 vdd vss sram_wl_driver_x4
x_wl_drv_42 wl_42 wl_42_con1 wl_42_con2 vdd vss sram_wl_driver_x4
x_wl_drv_43 wl_43 wl_43_con1 wl_43_con2 vdd vss sram_wl_driver_x4
x_wl_drv_44 wl_44 wl_44_con1 wl_44_con2 vdd vss sram_wl_driver_x4
x_wl_drv_45 wl_45 wl_45_con1 wl_45_con2 vdd vss sram_wl_driver_x4
x_wl_drv_46 wl_46 wl_46_con1 wl_46_con2 vdd vss sram_wl_driver_x4
x_wl_drv_47 wl_47 wl_47_con1 wl_47_con2 vdd vss sram_wl_driver_x4
x_wl_drv_48 wl_48 wl_48_con1 wl_48_con2 vdd vss sram_wl_driver_x4
x_wl_drv_49 wl_49 wl_49_con1 wl_49_con2 vdd vss sram_wl_driver_x4
x_wl_drv_50 wl_50 wl_50_con1 wl_50_con2 vdd vss sram_wl_driver_x4
x_wl_drv_51 wl_51 wl_51_con1 wl_51_con2 vdd vss sram_wl_driver_x4
x_wl_drv_52 wl_52 wl_52_con1 wl_52_con2 vdd vss sram_wl_driver_x4
x_wl_drv_53 wl_53 wl_53_con1 wl_53_con2 vdd vss sram_wl_driver_x4
x_wl_drv_54 wl_54 wl_54_con1 wl_54_con2 vdd vss sram_wl_driver_x4
x_wl_drv_55 wl_55 wl_55_con1 wl_55_con2 vdd vss sram_wl_driver_x4
x_wl_drv_56 wl_56 wl_56_con1 wl_56_con2 vdd vss sram_wl_driver_x4
x_wl_drv_57 wl_57 wl_57_con1 wl_57_con2 vdd vss sram_wl_driver_x4
x_wl_drv_58 wl_58 wl_58_con1 wl_58_con2 vdd vss sram_wl_driver_x4
x_wl_drv_59 wl_59 wl_59_con1 wl_59_con2 vdd vss sram_wl_driver_x4
x_wl_drv_60 wl_60 wl_60_con1 wl_60_con2 vdd vss sram_wl_driver_x4
x_wl_drv_61 wl_61 wl_61_con1 wl_61_con2 vdd vss sram_wl_driver_x4
x_wl_drv_62 wl_62 wl_62_con1 wl_62_con2 vdd vss sram_wl_driver_x4
x_wl_drv_63 wl_63 wl_63_con1 wl_63_con2 vdd vss sram_wl_driver_x4
x_wl_drv_64 wl_64 wl_64_con1 wl_64_con2 vdd vss sram_wl_driver_x4
x_wl_drv_65 wl_65 wl_65_con1 wl_65_con2 vdd vss sram_wl_driver_x4
x_wl_drv_66 wl_66 wl_66_con1 wl_66_con2 vdd vss sram_wl_driver_x4
x_wl_drv_67 wl_67 wl_67_con1 wl_67_con2 vdd vss sram_wl_driver_x4
x_wl_drv_68 wl_68 wl_68_con1 wl_68_con2 vdd vss sram_wl_driver_x4
x_wl_drv_69 wl_69 wl_69_con1 wl_69_con2 vdd vss sram_wl_driver_x4
x_wl_drv_70 wl_70 wl_70_con1 wl_70_con2 vdd vss sram_wl_driver_x4
x_wl_drv_71 wl_71 wl_71_con1 wl_71_con2 vdd vss sram_wl_driver_x4
x_wl_drv_72 wl_72 wl_72_con1 wl_72_con2 vdd vss sram_wl_driver_x4
x_wl_drv_73 wl_73 wl_73_con1 wl_73_con2 vdd vss sram_wl_driver_x4
x_wl_drv_74 wl_74 wl_74_con1 wl_74_con2 vdd vss sram_wl_driver_x4
x_wl_drv_75 wl_75 wl_75_con1 wl_75_con2 vdd vss sram_wl_driver_x4
x_wl_drv_76 wl_76 wl_76_con1 wl_76_con2 vdd vss sram_wl_driver_x4
x_wl_drv_77 wl_77 wl_77_con1 wl_77_con2 vdd vss sram_wl_driver_x4
x_wl_drv_78 wl_78 wl_78_con1 wl_78_con2 vdd vss sram_wl_driver_x4
x_wl_drv_79 wl_79 wl_79_con1 wl_79_con2 vdd vss sram_wl_driver_x4
x_wl_drv_80 wl_80 wl_80_con1 wl_80_con2 vdd vss sram_wl_driver_x4
x_wl_drv_81 wl_81 wl_81_con1 wl_81_con2 vdd vss sram_wl_driver_x4
x_wl_drv_82 wl_82 wl_82_con1 wl_82_con2 vdd vss sram_wl_driver_x4
x_wl_drv_83 wl_83 wl_83_con1 wl_83_con2 vdd vss sram_wl_driver_x4
x_wl_drv_84 wl_84 wl_84_con1 wl_84_con2 vdd vss sram_wl_driver_x4
x_wl_drv_85 wl_85 wl_85_con1 wl_85_con2 vdd vss sram_wl_driver_x4
x_wl_drv_86 wl_86 wl_86_con1 wl_86_con2 vdd vss sram_wl_driver_x4
x_wl_drv_87 wl_87 wl_87_con1 wl_87_con2 vdd vss sram_wl_driver_x4
x_wl_drv_88 wl_88 wl_88_con1 wl_88_con2 vdd vss sram_wl_driver_x4
x_wl_drv_89 wl_89 wl_89_con1 wl_89_con2 vdd vss sram_wl_driver_x4
x_wl_drv_90 wl_90 wl_90_con1 wl_90_con2 vdd vss sram_wl_driver_x4
x_wl_drv_91 wl_91 wl_91_con1 wl_91_con2 vdd vss sram_wl_driver_x4
x_wl_drv_92 wl_92 wl_92_con1 wl_92_con2 vdd vss sram_wl_driver_x4
x_wl_drv_93 wl_93 wl_93_con1 wl_93_con2 vdd vss sram_wl_driver_x4
x_wl_drv_94 wl_94 wl_94_con1 wl_94_con2 vdd vss sram_wl_driver_x4
x_wl_drv_95 wl_95 wl_95_con1 wl_95_con2 vdd vss sram_wl_driver_x4
x_wl_drv_96 wl_96 wl_96_con1 wl_96_con2 vdd vss sram_wl_driver_x4
x_wl_drv_97 wl_97 wl_97_con1 wl_97_con2 vdd vss sram_wl_driver_x4
x_wl_drv_98 wl_98 wl_98_con1 wl_98_con2 vdd vss sram_wl_driver_x4
x_wl_drv_99 wl_99 wl_99_con1 wl_99_con2 vdd vss sram_wl_driver_x4
x_wl_drv_100 wl_100 wl_100_con1 wl_100_con2 vdd vss sram_wl_driver_x4
x_wl_drv_101 wl_101 wl_101_con1 wl_101_con2 vdd vss sram_wl_driver_x4
x_wl_drv_102 wl_102 wl_102_con1 wl_102_con2 vdd vss sram_wl_driver_x4
x_wl_drv_103 wl_103 wl_103_con1 wl_103_con2 vdd vss sram_wl_driver_x4
x_wl_drv_104 wl_104 wl_104_con1 wl_104_con2 vdd vss sram_wl_driver_x4
x_wl_drv_105 wl_105 wl_105_con1 wl_105_con2 vdd vss sram_wl_driver_x4
x_wl_drv_106 wl_106 wl_106_con1 wl_106_con2 vdd vss sram_wl_driver_x4
x_wl_drv_107 wl_107 wl_107_con1 wl_107_con2 vdd vss sram_wl_driver_x4
x_wl_drv_108 wl_108 wl_108_con1 wl_108_con2 vdd vss sram_wl_driver_x4
x_wl_drv_109 wl_109 wl_109_con1 wl_109_con2 vdd vss sram_wl_driver_x4
x_wl_drv_110 wl_110 wl_110_con1 wl_110_con2 vdd vss sram_wl_driver_x4
x_wl_drv_111 wl_111 wl_111_con1 wl_111_con2 vdd vss sram_wl_driver_x4
x_wl_drv_112 wl_112 wl_112_con1 wl_112_con2 vdd vss sram_wl_driver_x4
x_wl_drv_113 wl_113 wl_113_con1 wl_113_con2 vdd vss sram_wl_driver_x4
x_wl_drv_114 wl_114 wl_114_con1 wl_114_con2 vdd vss sram_wl_driver_x4
x_wl_drv_115 wl_115 wl_115_con1 wl_115_con2 vdd vss sram_wl_driver_x4
x_wl_drv_116 wl_116 wl_116_con1 wl_116_con2 vdd vss sram_wl_driver_x4
x_wl_drv_117 wl_117 wl_117_con1 wl_117_con2 vdd vss sram_wl_driver_x4
x_wl_drv_118 wl_118 wl_118_con1 wl_118_con2 vdd vss sram_wl_driver_x4
x_wl_drv_119 wl_119 wl_119_con1 wl_119_con2 vdd vss sram_wl_driver_x4
x_wl_drv_120 wl_120 wl_120_con1 wl_120_con2 vdd vss sram_wl_driver_x4
x_wl_drv_121 wl_121 wl_121_con1 wl_121_con2 vdd vss sram_wl_driver_x4
x_wl_drv_122 wl_122 wl_122_con1 wl_122_con2 vdd vss sram_wl_driver_x4
x_wl_drv_123 wl_123 wl_123_con1 wl_123_con2 vdd vss sram_wl_driver_x4
x_wl_drv_124 wl_124 wl_124_con1 wl_124_con2 vdd vss sram_wl_driver_x4
x_wl_drv_125 wl_125 wl_125_con1 wl_125_con2 vdd vss sram_wl_driver_x4
x_wl_drv_126 wl_126 wl_126_con1 wl_126_con2 vdd vss sram_wl_driver_x4
x_wl_drv_127 wl_127 wl_127_con1 wl_127_con2 vdd vss sram_wl_driver_x4
x_wl_drv_128 wl_128 wl_128_con1 wl_128_con2 vdd vss sram_wl_driver_x4
x_wl_drv_129 wl_129 wl_129_con1 wl_129_con2 vdd vss sram_wl_driver_x4
x_wl_drv_130 wl_130 wl_130_con1 wl_130_con2 vdd vss sram_wl_driver_x4
x_wl_drv_131 wl_131 wl_131_con1 wl_131_con2 vdd vss sram_wl_driver_x4
x_wl_drv_132 wl_132 wl_132_con1 wl_132_con2 vdd vss sram_wl_driver_x4
x_wl_drv_133 wl_133 wl_133_con1 wl_133_con2 vdd vss sram_wl_driver_x4
x_wl_drv_134 wl_134 wl_134_con1 wl_134_con2 vdd vss sram_wl_driver_x4
x_wl_drv_135 wl_135 wl_135_con1 wl_135_con2 vdd vss sram_wl_driver_x4
x_wl_drv_136 wl_136 wl_136_con1 wl_136_con2 vdd vss sram_wl_driver_x4
x_wl_drv_137 wl_137 wl_137_con1 wl_137_con2 vdd vss sram_wl_driver_x4
x_wl_drv_138 wl_138 wl_138_con1 wl_138_con2 vdd vss sram_wl_driver_x4
x_wl_drv_139 wl_139 wl_139_con1 wl_139_con2 vdd vss sram_wl_driver_x4
x_wl_drv_140 wl_140 wl_140_con1 wl_140_con2 vdd vss sram_wl_driver_x4
x_wl_drv_141 wl_141 wl_141_con1 wl_141_con2 vdd vss sram_wl_driver_x4
x_wl_drv_142 wl_142 wl_142_con1 wl_142_con2 vdd vss sram_wl_driver_x4
x_wl_drv_143 wl_143 wl_143_con1 wl_143_con2 vdd vss sram_wl_driver_x4
x_wl_drv_144 wl_144 wl_144_con1 wl_144_con2 vdd vss sram_wl_driver_x4
x_wl_drv_145 wl_145 wl_145_con1 wl_145_con2 vdd vss sram_wl_driver_x4
x_wl_drv_146 wl_146 wl_146_con1 wl_146_con2 vdd vss sram_wl_driver_x4
x_wl_drv_147 wl_147 wl_147_con1 wl_147_con2 vdd vss sram_wl_driver_x4
x_wl_drv_148 wl_148 wl_148_con1 wl_148_con2 vdd vss sram_wl_driver_x4
x_wl_drv_149 wl_149 wl_149_con1 wl_149_con2 vdd vss sram_wl_driver_x4
x_wl_drv_150 wl_150 wl_150_con1 wl_150_con2 vdd vss sram_wl_driver_x4
x_wl_drv_151 wl_151 wl_151_con1 wl_151_con2 vdd vss sram_wl_driver_x4
x_wl_drv_152 wl_152 wl_152_con1 wl_152_con2 vdd vss sram_wl_driver_x4
x_wl_drv_153 wl_153 wl_153_con1 wl_153_con2 vdd vss sram_wl_driver_x4
x_wl_drv_154 wl_154 wl_154_con1 wl_154_con2 vdd vss sram_wl_driver_x4
x_wl_drv_155 wl_155 wl_155_con1 wl_155_con2 vdd vss sram_wl_driver_x4
x_wl_drv_156 wl_156 wl_156_con1 wl_156_con2 vdd vss sram_wl_driver_x4
x_wl_drv_157 wl_157 wl_157_con1 wl_157_con2 vdd vss sram_wl_driver_x4
x_wl_drv_158 wl_158 wl_158_con1 wl_158_con2 vdd vss sram_wl_driver_x4
x_wl_drv_159 wl_159 wl_159_con1 wl_159_con2 vdd vss sram_wl_driver_x4
x_wl_drv_160 wl_160 wl_160_con1 wl_160_con2 vdd vss sram_wl_driver_x4
x_wl_drv_161 wl_161 wl_161_con1 wl_161_con2 vdd vss sram_wl_driver_x4
x_wl_drv_162 wl_162 wl_162_con1 wl_162_con2 vdd vss sram_wl_driver_x4
x_wl_drv_163 wl_163 wl_163_con1 wl_163_con2 vdd vss sram_wl_driver_x4
x_wl_drv_164 wl_164 wl_164_con1 wl_164_con2 vdd vss sram_wl_driver_x4
x_wl_drv_165 wl_165 wl_165_con1 wl_165_con2 vdd vss sram_wl_driver_x4
x_wl_drv_166 wl_166 wl_166_con1 wl_166_con2 vdd vss sram_wl_driver_x4
x_wl_drv_167 wl_167 wl_167_con1 wl_167_con2 vdd vss sram_wl_driver_x4
x_wl_drv_168 wl_168 wl_168_con1 wl_168_con2 vdd vss sram_wl_driver_x4
x_wl_drv_169 wl_169 wl_169_con1 wl_169_con2 vdd vss sram_wl_driver_x4
x_wl_drv_170 wl_170 wl_170_con1 wl_170_con2 vdd vss sram_wl_driver_x4
x_wl_drv_171 wl_171 wl_171_con1 wl_171_con2 vdd vss sram_wl_driver_x4
x_wl_drv_172 wl_172 wl_172_con1 wl_172_con2 vdd vss sram_wl_driver_x4
x_wl_drv_173 wl_173 wl_173_con1 wl_173_con2 vdd vss sram_wl_driver_x4
x_wl_drv_174 wl_174 wl_174_con1 wl_174_con2 vdd vss sram_wl_driver_x4
x_wl_drv_175 wl_175 wl_175_con1 wl_175_con2 vdd vss sram_wl_driver_x4
x_wl_drv_176 wl_176 wl_176_con1 wl_176_con2 vdd vss sram_wl_driver_x4
x_wl_drv_177 wl_177 wl_177_con1 wl_177_con2 vdd vss sram_wl_driver_x4
x_wl_drv_178 wl_178 wl_178_con1 wl_178_con2 vdd vss sram_wl_driver_x4
x_wl_drv_179 wl_179 wl_179_con1 wl_179_con2 vdd vss sram_wl_driver_x4
x_wl_drv_180 wl_180 wl_180_con1 wl_180_con2 vdd vss sram_wl_driver_x4
x_wl_drv_181 wl_181 wl_181_con1 wl_181_con2 vdd vss sram_wl_driver_x4
x_wl_drv_182 wl_182 wl_182_con1 wl_182_con2 vdd vss sram_wl_driver_x4
x_wl_drv_183 wl_183 wl_183_con1 wl_183_con2 vdd vss sram_wl_driver_x4
x_wl_drv_184 wl_184 wl_184_con1 wl_184_con2 vdd vss sram_wl_driver_x4
x_wl_drv_185 wl_185 wl_185_con1 wl_185_con2 vdd vss sram_wl_driver_x4
x_wl_drv_186 wl_186 wl_186_con1 wl_186_con2 vdd vss sram_wl_driver_x4
x_wl_drv_187 wl_187 wl_187_con1 wl_187_con2 vdd vss sram_wl_driver_x4
x_wl_drv_188 wl_188 wl_188_con1 wl_188_con2 vdd vss sram_wl_driver_x4
x_wl_drv_189 wl_189 wl_189_con1 wl_189_con2 vdd vss sram_wl_driver_x4
x_wl_drv_190 wl_190 wl_190_con1 wl_190_con2 vdd vss sram_wl_driver_x4
x_wl_drv_191 wl_191 wl_191_con1 wl_191_con2 vdd vss sram_wl_driver_x4
x_wl_drv_192 wl_192 wl_192_con1 wl_192_con2 vdd vss sram_wl_driver_x4
x_wl_drv_193 wl_193 wl_193_con1 wl_193_con2 vdd vss sram_wl_driver_x4
x_wl_drv_194 wl_194 wl_194_con1 wl_194_con2 vdd vss sram_wl_driver_x4
x_wl_drv_195 wl_195 wl_195_con1 wl_195_con2 vdd vss sram_wl_driver_x4
x_wl_drv_196 wl_196 wl_196_con1 wl_196_con2 vdd vss sram_wl_driver_x4
x_wl_drv_197 wl_197 wl_197_con1 wl_197_con2 vdd vss sram_wl_driver_x4
x_wl_drv_198 wl_198 wl_198_con1 wl_198_con2 vdd vss sram_wl_driver_x4
x_wl_drv_199 wl_199 wl_199_con1 wl_199_con2 vdd vss sram_wl_driver_x4
x_wl_drv_200 wl_200 wl_200_con1 wl_200_con2 vdd vss sram_wl_driver_x4
x_wl_drv_201 wl_201 wl_201_con1 wl_201_con2 vdd vss sram_wl_driver_x4
x_wl_drv_202 wl_202 wl_202_con1 wl_202_con2 vdd vss sram_wl_driver_x4
x_wl_drv_203 wl_203 wl_203_con1 wl_203_con2 vdd vss sram_wl_driver_x4
x_wl_drv_204 wl_204 wl_204_con1 wl_204_con2 vdd vss sram_wl_driver_x4
x_wl_drv_205 wl_205 wl_205_con1 wl_205_con2 vdd vss sram_wl_driver_x4
x_wl_drv_206 wl_206 wl_206_con1 wl_206_con2 vdd vss sram_wl_driver_x4
x_wl_drv_207 wl_207 wl_207_con1 wl_207_con2 vdd vss sram_wl_driver_x4
x_wl_drv_208 wl_208 wl_208_con1 wl_208_con2 vdd vss sram_wl_driver_x4
x_wl_drv_209 wl_209 wl_209_con1 wl_209_con2 vdd vss sram_wl_driver_x4
x_wl_drv_210 wl_210 wl_210_con1 wl_210_con2 vdd vss sram_wl_driver_x4
x_wl_drv_211 wl_211 wl_211_con1 wl_211_con2 vdd vss sram_wl_driver_x4
x_wl_drv_212 wl_212 wl_212_con1 wl_212_con2 vdd vss sram_wl_driver_x4
x_wl_drv_213 wl_213 wl_213_con1 wl_213_con2 vdd vss sram_wl_driver_x4
x_wl_drv_214 wl_214 wl_214_con1 wl_214_con2 vdd vss sram_wl_driver_x4
x_wl_drv_215 wl_215 wl_215_con1 wl_215_con2 vdd vss sram_wl_driver_x4
x_wl_drv_216 wl_216 wl_216_con1 wl_216_con2 vdd vss sram_wl_driver_x4
x_wl_drv_217 wl_217 wl_217_con1 wl_217_con2 vdd vss sram_wl_driver_x4
x_wl_drv_218 wl_218 wl_218_con1 wl_218_con2 vdd vss sram_wl_driver_x4
x_wl_drv_219 wl_219 wl_219_con1 wl_219_con2 vdd vss sram_wl_driver_x4
x_wl_drv_220 wl_220 wl_220_con1 wl_220_con2 vdd vss sram_wl_driver_x4
x_wl_drv_221 wl_221 wl_221_con1 wl_221_con2 vdd vss sram_wl_driver_x4
x_wl_drv_222 wl_222 wl_222_con1 wl_222_con2 vdd vss sram_wl_driver_x4
x_wl_drv_223 wl_223 wl_223_con1 wl_223_con2 vdd vss sram_wl_driver_x4
x_wl_drv_224 wl_224 wl_224_con1 wl_224_con2 vdd vss sram_wl_driver_x4
x_wl_drv_225 wl_225 wl_225_con1 wl_225_con2 vdd vss sram_wl_driver_x4
x_wl_drv_226 wl_226 wl_226_con1 wl_226_con2 vdd vss sram_wl_driver_x4
x_wl_drv_227 wl_227 wl_227_con1 wl_227_con2 vdd vss sram_wl_driver_x4
x_wl_drv_228 wl_228 wl_228_con1 wl_228_con2 vdd vss sram_wl_driver_x4
x_wl_drv_229 wl_229 wl_229_con1 wl_229_con2 vdd vss sram_wl_driver_x4
x_wl_drv_230 wl_230 wl_230_con1 wl_230_con2 vdd vss sram_wl_driver_x4
x_wl_drv_231 wl_231 wl_231_con1 wl_231_con2 vdd vss sram_wl_driver_x4
x_wl_drv_232 wl_232 wl_232_con1 wl_232_con2 vdd vss sram_wl_driver_x4
x_wl_drv_233 wl_233 wl_233_con1 wl_233_con2 vdd vss sram_wl_driver_x4
x_wl_drv_234 wl_234 wl_234_con1 wl_234_con2 vdd vss sram_wl_driver_x4
x_wl_drv_235 wl_235 wl_235_con1 wl_235_con2 vdd vss sram_wl_driver_x4
x_wl_drv_236 wl_236 wl_236_con1 wl_236_con2 vdd vss sram_wl_driver_x4
x_wl_drv_237 wl_237 wl_237_con1 wl_237_con2 vdd vss sram_wl_driver_x4
x_wl_drv_238 wl_238 wl_238_con1 wl_238_con2 vdd vss sram_wl_driver_x4
x_wl_drv_239 wl_239 wl_239_con1 wl_239_con2 vdd vss sram_wl_driver_x4
x_wl_drv_240 wl_240 wl_240_con1 wl_240_con2 vdd vss sram_wl_driver_x4
x_wl_drv_241 wl_241 wl_241_con1 wl_241_con2 vdd vss sram_wl_driver_x4
x_wl_drv_242 wl_242 wl_242_con1 wl_242_con2 vdd vss sram_wl_driver_x4
x_wl_drv_243 wl_243 wl_243_con1 wl_243_con2 vdd vss sram_wl_driver_x4
x_wl_drv_244 wl_244 wl_244_con1 wl_244_con2 vdd vss sram_wl_driver_x4
x_wl_drv_245 wl_245 wl_245_con1 wl_245_con2 vdd vss sram_wl_driver_x4
x_wl_drv_246 wl_246 wl_246_con1 wl_246_con2 vdd vss sram_wl_driver_x4
x_wl_drv_247 wl_247 wl_247_con1 wl_247_con2 vdd vss sram_wl_driver_x4
x_wl_drv_248 wl_248 wl_248_con1 wl_248_con2 vdd vss sram_wl_driver_x4
x_wl_drv_249 wl_249 wl_249_con1 wl_249_con2 vdd vss sram_wl_driver_x4
x_wl_drv_250 wl_250 wl_250_con1 wl_250_con2 vdd vss sram_wl_driver_x4
x_wl_drv_251 wl_251 wl_251_con1 wl_251_con2 vdd vss sram_wl_driver_x4
x_wl_drv_252 wl_252 wl_252_con1 wl_252_con2 vdd vss sram_wl_driver_x4
x_wl_drv_253 wl_253 wl_253_con1 wl_253_con2 vdd vss sram_wl_driver_x4
x_wl_drv_254 wl_254 wl_254_con1 wl_254_con2 vdd vss sram_wl_driver_x4
x_wl_drv_255 wl_255 wl_255_con1 wl_255_con2 vdd vss sram_wl_driver_x4




x_col_grp_0
+ bl_l_0_1 bl_l_0_2 bl_l_0_3 bl_l_0_4
+ bl_r_0_1 bl_r_0_2 bl_r_0_3 bl_r_0_4
+ blb_l_0_1 blb_l_0_2 blb_l_0_3 blb_l_0_4
+ blb_r_0_1 blb_r_0_2 blb_r_0_3 blb_r_0_4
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
+ n_wl_0_1_t n_wl_1_1_t n_wl_2_1_t n_wl_3_1_t n_wl_4_1_t n_wl_5_1_t n_wl_6_1_t n_wl_7_1_t n_wl_8_1_t n_wl_9_1_t n_wl_10_1_t n_wl_11_1_t n_wl_12_1_t n_wl_13_1_t n_wl_14_1_t n_wl_15_1_t
+ n_wl_16_1_t n_wl_17_1_t n_wl_18_1_t n_wl_19_1_t n_wl_20_1_t n_wl_21_1_t n_wl_22_1_t n_wl_23_1_t n_wl_24_1_t n_wl_25_1_t n_wl_26_1_t n_wl_27_1_t n_wl_28_1_t n_wl_29_1_t n_wl_30_1_t n_wl_31_1_t
+ n_wl_32_1_t n_wl_33_1_t n_wl_34_1_t n_wl_35_1_t n_wl_36_1_t n_wl_37_1_t n_wl_38_1_t n_wl_39_1_t n_wl_40_1_t n_wl_41_1_t n_wl_42_1_t n_wl_43_1_t n_wl_44_1_t n_wl_45_1_t n_wl_46_1_t n_wl_47_1_t
+ n_wl_48_1_t n_wl_49_1_t n_wl_50_1_t n_wl_51_1_t n_wl_52_1_t n_wl_53_1_t n_wl_54_1_t n_wl_55_1_t n_wl_56_1_t n_wl_57_1_t n_wl_58_1_t n_wl_59_1_t n_wl_60_1_t n_wl_61_1_t n_wl_62_1_t n_wl_63_1_t
+ n_wl_64_1_t n_wl_65_1_t n_wl_66_1_t n_wl_67_1_t n_wl_68_1_t n_wl_69_1_t n_wl_70_1_t n_wl_71_1_t n_wl_72_1_t n_wl_73_1_t n_wl_74_1_t n_wl_75_1_t n_wl_76_1_t n_wl_77_1_t n_wl_78_1_t n_wl_79_1_t
+ n_wl_80_1_t n_wl_81_1_t n_wl_82_1_t n_wl_83_1_t n_wl_84_1_t n_wl_85_1_t n_wl_86_1_t n_wl_87_1_t n_wl_88_1_t n_wl_89_1_t n_wl_90_1_t n_wl_91_1_t n_wl_92_1_t n_wl_93_1_t n_wl_94_1_t n_wl_95_1_t
+ n_wl_96_1_t n_wl_97_1_t n_wl_98_1_t n_wl_99_1_t n_wl_100_1_t n_wl_101_1_t n_wl_102_1_t n_wl_103_1_t n_wl_104_1_t n_wl_105_1_t n_wl_106_1_t n_wl_107_1_t n_wl_108_1_t n_wl_109_1_t n_wl_110_1_t n_wl_111_1_t
+ n_wl_112_1_t n_wl_113_1_t n_wl_114_1_t n_wl_115_1_t n_wl_116_1_t n_wl_117_1_t n_wl_118_1_t n_wl_119_1_t n_wl_120_1_t n_wl_121_1_t n_wl_122_1_t n_wl_123_1_t n_wl_124_1_t n_wl_125_1_t n_wl_126_1_t n_wl_127_1_t
+ n_wl_128_1_t n_wl_129_1_t n_wl_130_1_t n_wl_131_1_t n_wl_132_1_t n_wl_133_1_t n_wl_134_1_t n_wl_135_1_t n_wl_136_1_t n_wl_137_1_t n_wl_138_1_t n_wl_139_1_t n_wl_140_1_t n_wl_141_1_t n_wl_142_1_t n_wl_143_1_t
+ n_wl_144_1_t n_wl_145_1_t n_wl_146_1_t n_wl_147_1_t n_wl_148_1_t n_wl_149_1_t n_wl_150_1_t n_wl_151_1_t n_wl_152_1_t n_wl_153_1_t n_wl_154_1_t n_wl_155_1_t n_wl_156_1_t n_wl_157_1_t n_wl_158_1_t n_wl_159_1_t
+ n_wl_160_1_t n_wl_161_1_t n_wl_162_1_t n_wl_163_1_t n_wl_164_1_t n_wl_165_1_t n_wl_166_1_t n_wl_167_1_t n_wl_168_1_t n_wl_169_1_t n_wl_170_1_t n_wl_171_1_t n_wl_172_1_t n_wl_173_1_t n_wl_174_1_t n_wl_175_1_t
+ n_wl_176_1_t n_wl_177_1_t n_wl_178_1_t n_wl_179_1_t n_wl_180_1_t n_wl_181_1_t n_wl_182_1_t n_wl_183_1_t n_wl_184_1_t n_wl_185_1_t n_wl_186_1_t n_wl_187_1_t n_wl_188_1_t n_wl_189_1_t n_wl_190_1_t n_wl_191_1_t
+ n_wl_192_1_t n_wl_193_1_t n_wl_194_1_t n_wl_195_1_t n_wl_196_1_t n_wl_197_1_t n_wl_198_1_t n_wl_199_1_t n_wl_200_1_t n_wl_201_1_t n_wl_202_1_t n_wl_203_1_t n_wl_204_1_t n_wl_205_1_t n_wl_206_1_t n_wl_207_1_t
+ n_wl_208_1_t n_wl_209_1_t n_wl_210_1_t n_wl_211_1_t n_wl_212_1_t n_wl_213_1_t n_wl_214_1_t n_wl_215_1_t n_wl_216_1_t n_wl_217_1_t n_wl_218_1_t n_wl_219_1_t n_wl_220_1_t n_wl_221_1_t n_wl_222_1_t n_wl_223_1_t
+ n_wl_224_1_t n_wl_225_1_t n_wl_226_1_t n_wl_227_1_t n_wl_228_1_t n_wl_229_1_t n_wl_230_1_t n_wl_231_1_t n_wl_232_1_t n_wl_233_1_t n_wl_234_1_t n_wl_235_1_t n_wl_236_1_t n_wl_237_1_t n_wl_238_1_t n_wl_239_1_t
+ n_wl_240_1_t n_wl_241_1_t n_wl_242_1_t n_wl_243_1_t n_wl_244_1_t n_wl_245_1_t n_wl_246_1_t n_wl_247_1_t n_wl_248_1_t n_wl_249_1_t n_wl_250_1_t n_wl_251_1_t n_wl_252_1_t n_wl_253_1_t n_wl_254_1_t n_wl_255_1_t
+ blprechn_0 wd_0 wrena_0 wrenan_0 sae_0 dout_0
+ yseln_1_0 yseln_2_0 yseln_3_0 yseln_4_0 ysel_1_0 ysel_2_0 ysel_3_0 ysel_4_0
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_1_t n_wl_33_1_t n_wl_34_1_t n_wl_35_1_t n_wl_36_1_t n_wl_37_1_t n_wl_38_1_t n_wl_39_1_t n_wl_40_1_t n_wl_41_1_t n_wl_42_1_t n_wl_43_1_t n_wl_44_1_t n_wl_45_1_t n_wl_46_1_t n_wl_47_1_t
+ n_wl_48_1_t n_wl_49_1_t n_wl_50_1_t n_wl_51_1_t n_wl_52_1_t n_wl_53_1_t n_wl_54_1_t n_wl_55_1_t n_wl_56_1_t n_wl_57_1_t n_wl_58_1_t n_wl_59_1_t n_wl_60_1_t n_wl_61_1_t n_wl_62_1_t n_wl_63_1_t
+ n_wl_64_1_t n_wl_65_1_t n_wl_66_1_t n_wl_67_1_t n_wl_68_1_t n_wl_69_1_t n_wl_70_1_t n_wl_71_1_t n_wl_72_1_t n_wl_73_1_t n_wl_74_1_t n_wl_75_1_t n_wl_76_1_t n_wl_77_1_t n_wl_78_1_t n_wl_79_1_t
+ n_wl_80_1_t n_wl_81_1_t n_wl_82_1_t n_wl_83_1_t n_wl_84_1_t n_wl_85_1_t n_wl_86_1_t n_wl_87_1_t n_wl_88_1_t n_wl_89_1_t n_wl_90_1_t n_wl_91_1_t n_wl_92_1_t n_wl_93_1_t n_wl_94_1_t n_wl_95_1_t
+ n_wl_96_1_t n_wl_97_1_t n_wl_98_1_t n_wl_99_1_t n_wl_100_1_t n_wl_101_1_t n_wl_102_1_t n_wl_103_1_t n_wl_104_1_t n_wl_105_1_t n_wl_106_1_t n_wl_107_1_t n_wl_108_1_t n_wl_109_1_t n_wl_110_1_t n_wl_111_1_t
+ n_wl_112_1_t n_wl_113_1_t n_wl_114_1_t n_wl_115_1_t n_wl_116_1_t n_wl_117_1_t n_wl_118_1_t n_wl_119_1_t n_wl_120_1_t n_wl_121_1_t n_wl_122_1_t n_wl_123_1_t n_wl_124_1_t n_wl_125_1_t n_wl_126_1_t n_wl_127_1_t
+ n_wl_128_1_t n_wl_129_1_t n_wl_130_1_t n_wl_131_1_t n_wl_132_1_t n_wl_133_1_t n_wl_134_1_t n_wl_135_1_t n_wl_136_1_t n_wl_137_1_t n_wl_138_1_t n_wl_139_1_t n_wl_140_1_t n_wl_141_1_t n_wl_142_1_t n_wl_143_1_t
+ n_wl_144_1_t n_wl_145_1_t n_wl_146_1_t n_wl_147_1_t n_wl_148_1_t n_wl_149_1_t n_wl_150_1_t n_wl_151_1_t n_wl_152_1_t n_wl_153_1_t n_wl_154_1_t n_wl_155_1_t n_wl_156_1_t n_wl_157_1_t n_wl_158_1_t n_wl_159_1_t
+ n_wl_160_1_t n_wl_161_1_t n_wl_162_1_t n_wl_163_1_t n_wl_164_1_t n_wl_165_1_t n_wl_166_1_t n_wl_167_1_t n_wl_168_1_t n_wl_169_1_t n_wl_170_1_t n_wl_171_1_t n_wl_172_1_t n_wl_173_1_t n_wl_174_1_t n_wl_175_1_t
+ n_wl_176_1_t n_wl_177_1_t n_wl_178_1_t n_wl_179_1_t n_wl_180_1_t n_wl_181_1_t n_wl_182_1_t n_wl_183_1_t n_wl_184_1_t n_wl_185_1_t n_wl_186_1_t n_wl_187_1_t n_wl_188_1_t n_wl_189_1_t n_wl_190_1_t n_wl_191_1_t
+ n_wl_192_1_t n_wl_193_1_t n_wl_194_1_t n_wl_195_1_t n_wl_196_1_t n_wl_197_1_t n_wl_198_1_t n_wl_199_1_t n_wl_200_1_t n_wl_201_1_t n_wl_202_1_t n_wl_203_1_t n_wl_204_1_t n_wl_205_1_t n_wl_206_1_t n_wl_207_1_t
+ n_wl_208_1_t n_wl_209_1_t n_wl_210_1_t n_wl_211_1_t n_wl_212_1_t n_wl_213_1_t n_wl_214_1_t n_wl_215_1_t n_wl_216_1_t n_wl_217_1_t n_wl_218_1_t n_wl_219_1_t n_wl_220_1_t n_wl_221_1_t n_wl_222_1_t n_wl_223_1_t
+ n_wl_224_1_t n_wl_225_1_t n_wl_226_1_t n_wl_227_1_t n_wl_228_1_t n_wl_229_1_t n_wl_230_1_t n_wl_231_1_t n_wl_232_1_t n_wl_233_1_t n_wl_234_1_t n_wl_235_1_t n_wl_236_1_t n_wl_237_1_t n_wl_238_1_t n_wl_239_1_t
+ n_wl_240_1_t n_wl_241_1_t n_wl_242_1_t n_wl_243_1_t n_wl_244_1_t n_wl_245_1_t n_wl_246_1_t n_wl_247_1_t n_wl_248_1_t n_wl_249_1_t n_wl_250_1_t n_wl_251_1_t n_wl_252_1_t n_wl_253_1_t n_wl_254_1_t n_wl_255_1_t
+ n_wl_0_2_t n_wl_1_2_t n_wl_2_2_t n_wl_3_2_t n_wl_4_2_t n_wl_5_2_t n_wl_6_2_t n_wl_7_2_t n_wl_8_2_t n_wl_9_2_t n_wl_10_2_t n_wl_11_2_t n_wl_12_2_t n_wl_13_2_t n_wl_14_2_t n_wl_15_2_t
+ n_wl_16_2_t n_wl_17_2_t n_wl_18_2_t n_wl_19_2_t n_wl_20_2_t n_wl_21_2_t n_wl_22_2_t n_wl_23_2_t n_wl_24_2_t n_wl_25_2_t n_wl_26_2_t n_wl_27_2_t n_wl_28_2_t n_wl_29_2_t n_wl_30_2_t n_wl_31_2_t
+ n_wl_32_2_t n_wl_33_2_t n_wl_34_2_t n_wl_35_2_t n_wl_36_2_t n_wl_37_2_t n_wl_38_2_t n_wl_39_2_t n_wl_40_2_t n_wl_41_2_t n_wl_42_2_t n_wl_43_2_t n_wl_44_2_t n_wl_45_2_t n_wl_46_2_t n_wl_47_2_t
+ n_wl_48_2_t n_wl_49_2_t n_wl_50_2_t n_wl_51_2_t n_wl_52_2_t n_wl_53_2_t n_wl_54_2_t n_wl_55_2_t n_wl_56_2_t n_wl_57_2_t n_wl_58_2_t n_wl_59_2_t n_wl_60_2_t n_wl_61_2_t n_wl_62_2_t n_wl_63_2_t
+ n_wl_64_2_t n_wl_65_2_t n_wl_66_2_t n_wl_67_2_t n_wl_68_2_t n_wl_69_2_t n_wl_70_2_t n_wl_71_2_t n_wl_72_2_t n_wl_73_2_t n_wl_74_2_t n_wl_75_2_t n_wl_76_2_t n_wl_77_2_t n_wl_78_2_t n_wl_79_2_t
+ n_wl_80_2_t n_wl_81_2_t n_wl_82_2_t n_wl_83_2_t n_wl_84_2_t n_wl_85_2_t n_wl_86_2_t n_wl_87_2_t n_wl_88_2_t n_wl_89_2_t n_wl_90_2_t n_wl_91_2_t n_wl_92_2_t n_wl_93_2_t n_wl_94_2_t n_wl_95_2_t
+ n_wl_96_2_t n_wl_97_2_t n_wl_98_2_t n_wl_99_2_t n_wl_100_2_t n_wl_101_2_t n_wl_102_2_t n_wl_103_2_t n_wl_104_2_t n_wl_105_2_t n_wl_106_2_t n_wl_107_2_t n_wl_108_2_t n_wl_109_2_t n_wl_110_2_t n_wl_111_2_t
+ n_wl_112_2_t n_wl_113_2_t n_wl_114_2_t n_wl_115_2_t n_wl_116_2_t n_wl_117_2_t n_wl_118_2_t n_wl_119_2_t n_wl_120_2_t n_wl_121_2_t n_wl_122_2_t n_wl_123_2_t n_wl_124_2_t n_wl_125_2_t n_wl_126_2_t n_wl_127_2_t
+ n_wl_128_2_t n_wl_129_2_t n_wl_130_2_t n_wl_131_2_t n_wl_132_2_t n_wl_133_2_t n_wl_134_2_t n_wl_135_2_t n_wl_136_2_t n_wl_137_2_t n_wl_138_2_t n_wl_139_2_t n_wl_140_2_t n_wl_141_2_t n_wl_142_2_t n_wl_143_2_t
+ n_wl_144_2_t n_wl_145_2_t n_wl_146_2_t n_wl_147_2_t n_wl_148_2_t n_wl_149_2_t n_wl_150_2_t n_wl_151_2_t n_wl_152_2_t n_wl_153_2_t n_wl_154_2_t n_wl_155_2_t n_wl_156_2_t n_wl_157_2_t n_wl_158_2_t n_wl_159_2_t
+ n_wl_160_2_t n_wl_161_2_t n_wl_162_2_t n_wl_163_2_t n_wl_164_2_t n_wl_165_2_t n_wl_166_2_t n_wl_167_2_t n_wl_168_2_t n_wl_169_2_t n_wl_170_2_t n_wl_171_2_t n_wl_172_2_t n_wl_173_2_t n_wl_174_2_t n_wl_175_2_t
+ n_wl_176_2_t n_wl_177_2_t n_wl_178_2_t n_wl_179_2_t n_wl_180_2_t n_wl_181_2_t n_wl_182_2_t n_wl_183_2_t n_wl_184_2_t n_wl_185_2_t n_wl_186_2_t n_wl_187_2_t n_wl_188_2_t n_wl_189_2_t n_wl_190_2_t n_wl_191_2_t
+ n_wl_192_2_t n_wl_193_2_t n_wl_194_2_t n_wl_195_2_t n_wl_196_2_t n_wl_197_2_t n_wl_198_2_t n_wl_199_2_t n_wl_200_2_t n_wl_201_2_t n_wl_202_2_t n_wl_203_2_t n_wl_204_2_t n_wl_205_2_t n_wl_206_2_t n_wl_207_2_t
+ n_wl_208_2_t n_wl_209_2_t n_wl_210_2_t n_wl_211_2_t n_wl_212_2_t n_wl_213_2_t n_wl_214_2_t n_wl_215_2_t n_wl_216_2_t n_wl_217_2_t n_wl_218_2_t n_wl_219_2_t n_wl_220_2_t n_wl_221_2_t n_wl_222_2_t n_wl_223_2_t
+ n_wl_224_2_t n_wl_225_2_t n_wl_226_2_t n_wl_227_2_t n_wl_228_2_t n_wl_229_2_t n_wl_230_2_t n_wl_231_2_t n_wl_232_2_t n_wl_233_2_t n_wl_234_2_t n_wl_235_2_t n_wl_236_2_t n_wl_237_2_t n_wl_238_2_t n_wl_239_2_t
+ n_wl_240_2_t n_wl_241_2_t n_wl_242_2_t n_wl_243_2_t n_wl_244_2_t n_wl_245_2_t n_wl_246_2_t n_wl_247_2_t n_wl_248_2_t n_wl_249_2_t n_wl_250_2_t n_wl_251_2_t n_wl_252_2_t n_wl_253_2_t n_wl_254_2_t n_wl_255_2_t
+ blprechn_1 wd_1 wrena_1 wrenan_1 sae_1 dout_1
+ yseln_1_1 yseln_2_1 yseln_3_1 yseln_4_1 ysel_1_1 ysel_2_1 ysel_3_1 ysel_4_1
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_2_t n_wl_33_2_t n_wl_34_2_t n_wl_35_2_t n_wl_36_2_t n_wl_37_2_t n_wl_38_2_t n_wl_39_2_t n_wl_40_2_t n_wl_41_2_t n_wl_42_2_t n_wl_43_2_t n_wl_44_2_t n_wl_45_2_t n_wl_46_2_t n_wl_47_2_t
+ n_wl_48_2_t n_wl_49_2_t n_wl_50_2_t n_wl_51_2_t n_wl_52_2_t n_wl_53_2_t n_wl_54_2_t n_wl_55_2_t n_wl_56_2_t n_wl_57_2_t n_wl_58_2_t n_wl_59_2_t n_wl_60_2_t n_wl_61_2_t n_wl_62_2_t n_wl_63_2_t
+ n_wl_64_2_t n_wl_65_2_t n_wl_66_2_t n_wl_67_2_t n_wl_68_2_t n_wl_69_2_t n_wl_70_2_t n_wl_71_2_t n_wl_72_2_t n_wl_73_2_t n_wl_74_2_t n_wl_75_2_t n_wl_76_2_t n_wl_77_2_t n_wl_78_2_t n_wl_79_2_t
+ n_wl_80_2_t n_wl_81_2_t n_wl_82_2_t n_wl_83_2_t n_wl_84_2_t n_wl_85_2_t n_wl_86_2_t n_wl_87_2_t n_wl_88_2_t n_wl_89_2_t n_wl_90_2_t n_wl_91_2_t n_wl_92_2_t n_wl_93_2_t n_wl_94_2_t n_wl_95_2_t
+ n_wl_96_2_t n_wl_97_2_t n_wl_98_2_t n_wl_99_2_t n_wl_100_2_t n_wl_101_2_t n_wl_102_2_t n_wl_103_2_t n_wl_104_2_t n_wl_105_2_t n_wl_106_2_t n_wl_107_2_t n_wl_108_2_t n_wl_109_2_t n_wl_110_2_t n_wl_111_2_t
+ n_wl_112_2_t n_wl_113_2_t n_wl_114_2_t n_wl_115_2_t n_wl_116_2_t n_wl_117_2_t n_wl_118_2_t n_wl_119_2_t n_wl_120_2_t n_wl_121_2_t n_wl_122_2_t n_wl_123_2_t n_wl_124_2_t n_wl_125_2_t n_wl_126_2_t n_wl_127_2_t
+ n_wl_128_2_t n_wl_129_2_t n_wl_130_2_t n_wl_131_2_t n_wl_132_2_t n_wl_133_2_t n_wl_134_2_t n_wl_135_2_t n_wl_136_2_t n_wl_137_2_t n_wl_138_2_t n_wl_139_2_t n_wl_140_2_t n_wl_141_2_t n_wl_142_2_t n_wl_143_2_t
+ n_wl_144_2_t n_wl_145_2_t n_wl_146_2_t n_wl_147_2_t n_wl_148_2_t n_wl_149_2_t n_wl_150_2_t n_wl_151_2_t n_wl_152_2_t n_wl_153_2_t n_wl_154_2_t n_wl_155_2_t n_wl_156_2_t n_wl_157_2_t n_wl_158_2_t n_wl_159_2_t
+ n_wl_160_2_t n_wl_161_2_t n_wl_162_2_t n_wl_163_2_t n_wl_164_2_t n_wl_165_2_t n_wl_166_2_t n_wl_167_2_t n_wl_168_2_t n_wl_169_2_t n_wl_170_2_t n_wl_171_2_t n_wl_172_2_t n_wl_173_2_t n_wl_174_2_t n_wl_175_2_t
+ n_wl_176_2_t n_wl_177_2_t n_wl_178_2_t n_wl_179_2_t n_wl_180_2_t n_wl_181_2_t n_wl_182_2_t n_wl_183_2_t n_wl_184_2_t n_wl_185_2_t n_wl_186_2_t n_wl_187_2_t n_wl_188_2_t n_wl_189_2_t n_wl_190_2_t n_wl_191_2_t
+ n_wl_192_2_t n_wl_193_2_t n_wl_194_2_t n_wl_195_2_t n_wl_196_2_t n_wl_197_2_t n_wl_198_2_t n_wl_199_2_t n_wl_200_2_t n_wl_201_2_t n_wl_202_2_t n_wl_203_2_t n_wl_204_2_t n_wl_205_2_t n_wl_206_2_t n_wl_207_2_t
+ n_wl_208_2_t n_wl_209_2_t n_wl_210_2_t n_wl_211_2_t n_wl_212_2_t n_wl_213_2_t n_wl_214_2_t n_wl_215_2_t n_wl_216_2_t n_wl_217_2_t n_wl_218_2_t n_wl_219_2_t n_wl_220_2_t n_wl_221_2_t n_wl_222_2_t n_wl_223_2_t
+ n_wl_224_2_t n_wl_225_2_t n_wl_226_2_t n_wl_227_2_t n_wl_228_2_t n_wl_229_2_t n_wl_230_2_t n_wl_231_2_t n_wl_232_2_t n_wl_233_2_t n_wl_234_2_t n_wl_235_2_t n_wl_236_2_t n_wl_237_2_t n_wl_238_2_t n_wl_239_2_t
+ n_wl_240_2_t n_wl_241_2_t n_wl_242_2_t n_wl_243_2_t n_wl_244_2_t n_wl_245_2_t n_wl_246_2_t n_wl_247_2_t n_wl_248_2_t n_wl_249_2_t n_wl_250_2_t n_wl_251_2_t n_wl_252_2_t n_wl_253_2_t n_wl_254_2_t n_wl_255_2_t
+ n_wl_0_3_t n_wl_1_3_t n_wl_2_3_t n_wl_3_3_t n_wl_4_3_t n_wl_5_3_t n_wl_6_3_t n_wl_7_3_t n_wl_8_3_t n_wl_9_3_t n_wl_10_3_t n_wl_11_3_t n_wl_12_3_t n_wl_13_3_t n_wl_14_3_t n_wl_15_3_t
+ n_wl_16_3_t n_wl_17_3_t n_wl_18_3_t n_wl_19_3_t n_wl_20_3_t n_wl_21_3_t n_wl_22_3_t n_wl_23_3_t n_wl_24_3_t n_wl_25_3_t n_wl_26_3_t n_wl_27_3_t n_wl_28_3_t n_wl_29_3_t n_wl_30_3_t n_wl_31_3_t
+ n_wl_32_3_t n_wl_33_3_t n_wl_34_3_t n_wl_35_3_t n_wl_36_3_t n_wl_37_3_t n_wl_38_3_t n_wl_39_3_t n_wl_40_3_t n_wl_41_3_t n_wl_42_3_t n_wl_43_3_t n_wl_44_3_t n_wl_45_3_t n_wl_46_3_t n_wl_47_3_t
+ n_wl_48_3_t n_wl_49_3_t n_wl_50_3_t n_wl_51_3_t n_wl_52_3_t n_wl_53_3_t n_wl_54_3_t n_wl_55_3_t n_wl_56_3_t n_wl_57_3_t n_wl_58_3_t n_wl_59_3_t n_wl_60_3_t n_wl_61_3_t n_wl_62_3_t n_wl_63_3_t
+ n_wl_64_3_t n_wl_65_3_t n_wl_66_3_t n_wl_67_3_t n_wl_68_3_t n_wl_69_3_t n_wl_70_3_t n_wl_71_3_t n_wl_72_3_t n_wl_73_3_t n_wl_74_3_t n_wl_75_3_t n_wl_76_3_t n_wl_77_3_t n_wl_78_3_t n_wl_79_3_t
+ n_wl_80_3_t n_wl_81_3_t n_wl_82_3_t n_wl_83_3_t n_wl_84_3_t n_wl_85_3_t n_wl_86_3_t n_wl_87_3_t n_wl_88_3_t n_wl_89_3_t n_wl_90_3_t n_wl_91_3_t n_wl_92_3_t n_wl_93_3_t n_wl_94_3_t n_wl_95_3_t
+ n_wl_96_3_t n_wl_97_3_t n_wl_98_3_t n_wl_99_3_t n_wl_100_3_t n_wl_101_3_t n_wl_102_3_t n_wl_103_3_t n_wl_104_3_t n_wl_105_3_t n_wl_106_3_t n_wl_107_3_t n_wl_108_3_t n_wl_109_3_t n_wl_110_3_t n_wl_111_3_t
+ n_wl_112_3_t n_wl_113_3_t n_wl_114_3_t n_wl_115_3_t n_wl_116_3_t n_wl_117_3_t n_wl_118_3_t n_wl_119_3_t n_wl_120_3_t n_wl_121_3_t n_wl_122_3_t n_wl_123_3_t n_wl_124_3_t n_wl_125_3_t n_wl_126_3_t n_wl_127_3_t
+ n_wl_128_3_t n_wl_129_3_t n_wl_130_3_t n_wl_131_3_t n_wl_132_3_t n_wl_133_3_t n_wl_134_3_t n_wl_135_3_t n_wl_136_3_t n_wl_137_3_t n_wl_138_3_t n_wl_139_3_t n_wl_140_3_t n_wl_141_3_t n_wl_142_3_t n_wl_143_3_t
+ n_wl_144_3_t n_wl_145_3_t n_wl_146_3_t n_wl_147_3_t n_wl_148_3_t n_wl_149_3_t n_wl_150_3_t n_wl_151_3_t n_wl_152_3_t n_wl_153_3_t n_wl_154_3_t n_wl_155_3_t n_wl_156_3_t n_wl_157_3_t n_wl_158_3_t n_wl_159_3_t
+ n_wl_160_3_t n_wl_161_3_t n_wl_162_3_t n_wl_163_3_t n_wl_164_3_t n_wl_165_3_t n_wl_166_3_t n_wl_167_3_t n_wl_168_3_t n_wl_169_3_t n_wl_170_3_t n_wl_171_3_t n_wl_172_3_t n_wl_173_3_t n_wl_174_3_t n_wl_175_3_t
+ n_wl_176_3_t n_wl_177_3_t n_wl_178_3_t n_wl_179_3_t n_wl_180_3_t n_wl_181_3_t n_wl_182_3_t n_wl_183_3_t n_wl_184_3_t n_wl_185_3_t n_wl_186_3_t n_wl_187_3_t n_wl_188_3_t n_wl_189_3_t n_wl_190_3_t n_wl_191_3_t
+ n_wl_192_3_t n_wl_193_3_t n_wl_194_3_t n_wl_195_3_t n_wl_196_3_t n_wl_197_3_t n_wl_198_3_t n_wl_199_3_t n_wl_200_3_t n_wl_201_3_t n_wl_202_3_t n_wl_203_3_t n_wl_204_3_t n_wl_205_3_t n_wl_206_3_t n_wl_207_3_t
+ n_wl_208_3_t n_wl_209_3_t n_wl_210_3_t n_wl_211_3_t n_wl_212_3_t n_wl_213_3_t n_wl_214_3_t n_wl_215_3_t n_wl_216_3_t n_wl_217_3_t n_wl_218_3_t n_wl_219_3_t n_wl_220_3_t n_wl_221_3_t n_wl_222_3_t n_wl_223_3_t
+ n_wl_224_3_t n_wl_225_3_t n_wl_226_3_t n_wl_227_3_t n_wl_228_3_t n_wl_229_3_t n_wl_230_3_t n_wl_231_3_t n_wl_232_3_t n_wl_233_3_t n_wl_234_3_t n_wl_235_3_t n_wl_236_3_t n_wl_237_3_t n_wl_238_3_t n_wl_239_3_t
+ n_wl_240_3_t n_wl_241_3_t n_wl_242_3_t n_wl_243_3_t n_wl_244_3_t n_wl_245_3_t n_wl_246_3_t n_wl_247_3_t n_wl_248_3_t n_wl_249_3_t n_wl_250_3_t n_wl_251_3_t n_wl_252_3_t n_wl_253_3_t n_wl_254_3_t n_wl_255_3_t
+ blprechn_2 wd_2 wrena_2 wrenan_2 sae_2 dout_2
+ yseln_1_2 yseln_2_2 yseln_3_2 yseln_4_2 ysel_1_2 ysel_2_2 ysel_3_2 ysel_4_2
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_3_t n_wl_33_3_t n_wl_34_3_t n_wl_35_3_t n_wl_36_3_t n_wl_37_3_t n_wl_38_3_t n_wl_39_3_t n_wl_40_3_t n_wl_41_3_t n_wl_42_3_t n_wl_43_3_t n_wl_44_3_t n_wl_45_3_t n_wl_46_3_t n_wl_47_3_t
+ n_wl_48_3_t n_wl_49_3_t n_wl_50_3_t n_wl_51_3_t n_wl_52_3_t n_wl_53_3_t n_wl_54_3_t n_wl_55_3_t n_wl_56_3_t n_wl_57_3_t n_wl_58_3_t n_wl_59_3_t n_wl_60_3_t n_wl_61_3_t n_wl_62_3_t n_wl_63_3_t
+ n_wl_64_3_t n_wl_65_3_t n_wl_66_3_t n_wl_67_3_t n_wl_68_3_t n_wl_69_3_t n_wl_70_3_t n_wl_71_3_t n_wl_72_3_t n_wl_73_3_t n_wl_74_3_t n_wl_75_3_t n_wl_76_3_t n_wl_77_3_t n_wl_78_3_t n_wl_79_3_t
+ n_wl_80_3_t n_wl_81_3_t n_wl_82_3_t n_wl_83_3_t n_wl_84_3_t n_wl_85_3_t n_wl_86_3_t n_wl_87_3_t n_wl_88_3_t n_wl_89_3_t n_wl_90_3_t n_wl_91_3_t n_wl_92_3_t n_wl_93_3_t n_wl_94_3_t n_wl_95_3_t
+ n_wl_96_3_t n_wl_97_3_t n_wl_98_3_t n_wl_99_3_t n_wl_100_3_t n_wl_101_3_t n_wl_102_3_t n_wl_103_3_t n_wl_104_3_t n_wl_105_3_t n_wl_106_3_t n_wl_107_3_t n_wl_108_3_t n_wl_109_3_t n_wl_110_3_t n_wl_111_3_t
+ n_wl_112_3_t n_wl_113_3_t n_wl_114_3_t n_wl_115_3_t n_wl_116_3_t n_wl_117_3_t n_wl_118_3_t n_wl_119_3_t n_wl_120_3_t n_wl_121_3_t n_wl_122_3_t n_wl_123_3_t n_wl_124_3_t n_wl_125_3_t n_wl_126_3_t n_wl_127_3_t
+ n_wl_128_3_t n_wl_129_3_t n_wl_130_3_t n_wl_131_3_t n_wl_132_3_t n_wl_133_3_t n_wl_134_3_t n_wl_135_3_t n_wl_136_3_t n_wl_137_3_t n_wl_138_3_t n_wl_139_3_t n_wl_140_3_t n_wl_141_3_t n_wl_142_3_t n_wl_143_3_t
+ n_wl_144_3_t n_wl_145_3_t n_wl_146_3_t n_wl_147_3_t n_wl_148_3_t n_wl_149_3_t n_wl_150_3_t n_wl_151_3_t n_wl_152_3_t n_wl_153_3_t n_wl_154_3_t n_wl_155_3_t n_wl_156_3_t n_wl_157_3_t n_wl_158_3_t n_wl_159_3_t
+ n_wl_160_3_t n_wl_161_3_t n_wl_162_3_t n_wl_163_3_t n_wl_164_3_t n_wl_165_3_t n_wl_166_3_t n_wl_167_3_t n_wl_168_3_t n_wl_169_3_t n_wl_170_3_t n_wl_171_3_t n_wl_172_3_t n_wl_173_3_t n_wl_174_3_t n_wl_175_3_t
+ n_wl_176_3_t n_wl_177_3_t n_wl_178_3_t n_wl_179_3_t n_wl_180_3_t n_wl_181_3_t n_wl_182_3_t n_wl_183_3_t n_wl_184_3_t n_wl_185_3_t n_wl_186_3_t n_wl_187_3_t n_wl_188_3_t n_wl_189_3_t n_wl_190_3_t n_wl_191_3_t
+ n_wl_192_3_t n_wl_193_3_t n_wl_194_3_t n_wl_195_3_t n_wl_196_3_t n_wl_197_3_t n_wl_198_3_t n_wl_199_3_t n_wl_200_3_t n_wl_201_3_t n_wl_202_3_t n_wl_203_3_t n_wl_204_3_t n_wl_205_3_t n_wl_206_3_t n_wl_207_3_t
+ n_wl_208_3_t n_wl_209_3_t n_wl_210_3_t n_wl_211_3_t n_wl_212_3_t n_wl_213_3_t n_wl_214_3_t n_wl_215_3_t n_wl_216_3_t n_wl_217_3_t n_wl_218_3_t n_wl_219_3_t n_wl_220_3_t n_wl_221_3_t n_wl_222_3_t n_wl_223_3_t
+ n_wl_224_3_t n_wl_225_3_t n_wl_226_3_t n_wl_227_3_t n_wl_228_3_t n_wl_229_3_t n_wl_230_3_t n_wl_231_3_t n_wl_232_3_t n_wl_233_3_t n_wl_234_3_t n_wl_235_3_t n_wl_236_3_t n_wl_237_3_t n_wl_238_3_t n_wl_239_3_t
+ n_wl_240_3_t n_wl_241_3_t n_wl_242_3_t n_wl_243_3_t n_wl_244_3_t n_wl_245_3_t n_wl_246_3_t n_wl_247_3_t n_wl_248_3_t n_wl_249_3_t n_wl_250_3_t n_wl_251_3_t n_wl_252_3_t n_wl_253_3_t n_wl_254_3_t n_wl_255_3_t
+ n_wl_0_4_t n_wl_1_4_t n_wl_2_4_t n_wl_3_4_t n_wl_4_4_t n_wl_5_4_t n_wl_6_4_t n_wl_7_4_t n_wl_8_4_t n_wl_9_4_t n_wl_10_4_t n_wl_11_4_t n_wl_12_4_t n_wl_13_4_t n_wl_14_4_t n_wl_15_4_t
+ n_wl_16_4_t n_wl_17_4_t n_wl_18_4_t n_wl_19_4_t n_wl_20_4_t n_wl_21_4_t n_wl_22_4_t n_wl_23_4_t n_wl_24_4_t n_wl_25_4_t n_wl_26_4_t n_wl_27_4_t n_wl_28_4_t n_wl_29_4_t n_wl_30_4_t n_wl_31_4_t
+ n_wl_32_4_t n_wl_33_4_t n_wl_34_4_t n_wl_35_4_t n_wl_36_4_t n_wl_37_4_t n_wl_38_4_t n_wl_39_4_t n_wl_40_4_t n_wl_41_4_t n_wl_42_4_t n_wl_43_4_t n_wl_44_4_t n_wl_45_4_t n_wl_46_4_t n_wl_47_4_t
+ n_wl_48_4_t n_wl_49_4_t n_wl_50_4_t n_wl_51_4_t n_wl_52_4_t n_wl_53_4_t n_wl_54_4_t n_wl_55_4_t n_wl_56_4_t n_wl_57_4_t n_wl_58_4_t n_wl_59_4_t n_wl_60_4_t n_wl_61_4_t n_wl_62_4_t n_wl_63_4_t
+ n_wl_64_4_t n_wl_65_4_t n_wl_66_4_t n_wl_67_4_t n_wl_68_4_t n_wl_69_4_t n_wl_70_4_t n_wl_71_4_t n_wl_72_4_t n_wl_73_4_t n_wl_74_4_t n_wl_75_4_t n_wl_76_4_t n_wl_77_4_t n_wl_78_4_t n_wl_79_4_t
+ n_wl_80_4_t n_wl_81_4_t n_wl_82_4_t n_wl_83_4_t n_wl_84_4_t n_wl_85_4_t n_wl_86_4_t n_wl_87_4_t n_wl_88_4_t n_wl_89_4_t n_wl_90_4_t n_wl_91_4_t n_wl_92_4_t n_wl_93_4_t n_wl_94_4_t n_wl_95_4_t
+ n_wl_96_4_t n_wl_97_4_t n_wl_98_4_t n_wl_99_4_t n_wl_100_4_t n_wl_101_4_t n_wl_102_4_t n_wl_103_4_t n_wl_104_4_t n_wl_105_4_t n_wl_106_4_t n_wl_107_4_t n_wl_108_4_t n_wl_109_4_t n_wl_110_4_t n_wl_111_4_t
+ n_wl_112_4_t n_wl_113_4_t n_wl_114_4_t n_wl_115_4_t n_wl_116_4_t n_wl_117_4_t n_wl_118_4_t n_wl_119_4_t n_wl_120_4_t n_wl_121_4_t n_wl_122_4_t n_wl_123_4_t n_wl_124_4_t n_wl_125_4_t n_wl_126_4_t n_wl_127_4_t
+ n_wl_128_4_t n_wl_129_4_t n_wl_130_4_t n_wl_131_4_t n_wl_132_4_t n_wl_133_4_t n_wl_134_4_t n_wl_135_4_t n_wl_136_4_t n_wl_137_4_t n_wl_138_4_t n_wl_139_4_t n_wl_140_4_t n_wl_141_4_t n_wl_142_4_t n_wl_143_4_t
+ n_wl_144_4_t n_wl_145_4_t n_wl_146_4_t n_wl_147_4_t n_wl_148_4_t n_wl_149_4_t n_wl_150_4_t n_wl_151_4_t n_wl_152_4_t n_wl_153_4_t n_wl_154_4_t n_wl_155_4_t n_wl_156_4_t n_wl_157_4_t n_wl_158_4_t n_wl_159_4_t
+ n_wl_160_4_t n_wl_161_4_t n_wl_162_4_t n_wl_163_4_t n_wl_164_4_t n_wl_165_4_t n_wl_166_4_t n_wl_167_4_t n_wl_168_4_t n_wl_169_4_t n_wl_170_4_t n_wl_171_4_t n_wl_172_4_t n_wl_173_4_t n_wl_174_4_t n_wl_175_4_t
+ n_wl_176_4_t n_wl_177_4_t n_wl_178_4_t n_wl_179_4_t n_wl_180_4_t n_wl_181_4_t n_wl_182_4_t n_wl_183_4_t n_wl_184_4_t n_wl_185_4_t n_wl_186_4_t n_wl_187_4_t n_wl_188_4_t n_wl_189_4_t n_wl_190_4_t n_wl_191_4_t
+ n_wl_192_4_t n_wl_193_4_t n_wl_194_4_t n_wl_195_4_t n_wl_196_4_t n_wl_197_4_t n_wl_198_4_t n_wl_199_4_t n_wl_200_4_t n_wl_201_4_t n_wl_202_4_t n_wl_203_4_t n_wl_204_4_t n_wl_205_4_t n_wl_206_4_t n_wl_207_4_t
+ n_wl_208_4_t n_wl_209_4_t n_wl_210_4_t n_wl_211_4_t n_wl_212_4_t n_wl_213_4_t n_wl_214_4_t n_wl_215_4_t n_wl_216_4_t n_wl_217_4_t n_wl_218_4_t n_wl_219_4_t n_wl_220_4_t n_wl_221_4_t n_wl_222_4_t n_wl_223_4_t
+ n_wl_224_4_t n_wl_225_4_t n_wl_226_4_t n_wl_227_4_t n_wl_228_4_t n_wl_229_4_t n_wl_230_4_t n_wl_231_4_t n_wl_232_4_t n_wl_233_4_t n_wl_234_4_t n_wl_235_4_t n_wl_236_4_t n_wl_237_4_t n_wl_238_4_t n_wl_239_4_t
+ n_wl_240_4_t n_wl_241_4_t n_wl_242_4_t n_wl_243_4_t n_wl_244_4_t n_wl_245_4_t n_wl_246_4_t n_wl_247_4_t n_wl_248_4_t n_wl_249_4_t n_wl_250_4_t n_wl_251_4_t n_wl_252_4_t n_wl_253_4_t n_wl_254_4_t n_wl_255_4_t
+ blprechn_3 wd_3 wrena_3 wrenan_3 sae_3 dout_3
+ yseln_1_3 yseln_2_3 yseln_3_3 yseln_4_3 ysel_1_3 ysel_2_3 ysel_3_3 ysel_4_3
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_4_t n_wl_33_4_t n_wl_34_4_t n_wl_35_4_t n_wl_36_4_t n_wl_37_4_t n_wl_38_4_t n_wl_39_4_t n_wl_40_4_t n_wl_41_4_t n_wl_42_4_t n_wl_43_4_t n_wl_44_4_t n_wl_45_4_t n_wl_46_4_t n_wl_47_4_t
+ n_wl_48_4_t n_wl_49_4_t n_wl_50_4_t n_wl_51_4_t n_wl_52_4_t n_wl_53_4_t n_wl_54_4_t n_wl_55_4_t n_wl_56_4_t n_wl_57_4_t n_wl_58_4_t n_wl_59_4_t n_wl_60_4_t n_wl_61_4_t n_wl_62_4_t n_wl_63_4_t
+ n_wl_64_4_t n_wl_65_4_t n_wl_66_4_t n_wl_67_4_t n_wl_68_4_t n_wl_69_4_t n_wl_70_4_t n_wl_71_4_t n_wl_72_4_t n_wl_73_4_t n_wl_74_4_t n_wl_75_4_t n_wl_76_4_t n_wl_77_4_t n_wl_78_4_t n_wl_79_4_t
+ n_wl_80_4_t n_wl_81_4_t n_wl_82_4_t n_wl_83_4_t n_wl_84_4_t n_wl_85_4_t n_wl_86_4_t n_wl_87_4_t n_wl_88_4_t n_wl_89_4_t n_wl_90_4_t n_wl_91_4_t n_wl_92_4_t n_wl_93_4_t n_wl_94_4_t n_wl_95_4_t
+ n_wl_96_4_t n_wl_97_4_t n_wl_98_4_t n_wl_99_4_t n_wl_100_4_t n_wl_101_4_t n_wl_102_4_t n_wl_103_4_t n_wl_104_4_t n_wl_105_4_t n_wl_106_4_t n_wl_107_4_t n_wl_108_4_t n_wl_109_4_t n_wl_110_4_t n_wl_111_4_t
+ n_wl_112_4_t n_wl_113_4_t n_wl_114_4_t n_wl_115_4_t n_wl_116_4_t n_wl_117_4_t n_wl_118_4_t n_wl_119_4_t n_wl_120_4_t n_wl_121_4_t n_wl_122_4_t n_wl_123_4_t n_wl_124_4_t n_wl_125_4_t n_wl_126_4_t n_wl_127_4_t
+ n_wl_128_4_t n_wl_129_4_t n_wl_130_4_t n_wl_131_4_t n_wl_132_4_t n_wl_133_4_t n_wl_134_4_t n_wl_135_4_t n_wl_136_4_t n_wl_137_4_t n_wl_138_4_t n_wl_139_4_t n_wl_140_4_t n_wl_141_4_t n_wl_142_4_t n_wl_143_4_t
+ n_wl_144_4_t n_wl_145_4_t n_wl_146_4_t n_wl_147_4_t n_wl_148_4_t n_wl_149_4_t n_wl_150_4_t n_wl_151_4_t n_wl_152_4_t n_wl_153_4_t n_wl_154_4_t n_wl_155_4_t n_wl_156_4_t n_wl_157_4_t n_wl_158_4_t n_wl_159_4_t
+ n_wl_160_4_t n_wl_161_4_t n_wl_162_4_t n_wl_163_4_t n_wl_164_4_t n_wl_165_4_t n_wl_166_4_t n_wl_167_4_t n_wl_168_4_t n_wl_169_4_t n_wl_170_4_t n_wl_171_4_t n_wl_172_4_t n_wl_173_4_t n_wl_174_4_t n_wl_175_4_t
+ n_wl_176_4_t n_wl_177_4_t n_wl_178_4_t n_wl_179_4_t n_wl_180_4_t n_wl_181_4_t n_wl_182_4_t n_wl_183_4_t n_wl_184_4_t n_wl_185_4_t n_wl_186_4_t n_wl_187_4_t n_wl_188_4_t n_wl_189_4_t n_wl_190_4_t n_wl_191_4_t
+ n_wl_192_4_t n_wl_193_4_t n_wl_194_4_t n_wl_195_4_t n_wl_196_4_t n_wl_197_4_t n_wl_198_4_t n_wl_199_4_t n_wl_200_4_t n_wl_201_4_t n_wl_202_4_t n_wl_203_4_t n_wl_204_4_t n_wl_205_4_t n_wl_206_4_t n_wl_207_4_t
+ n_wl_208_4_t n_wl_209_4_t n_wl_210_4_t n_wl_211_4_t n_wl_212_4_t n_wl_213_4_t n_wl_214_4_t n_wl_215_4_t n_wl_216_4_t n_wl_217_4_t n_wl_218_4_t n_wl_219_4_t n_wl_220_4_t n_wl_221_4_t n_wl_222_4_t n_wl_223_4_t
+ n_wl_224_4_t n_wl_225_4_t n_wl_226_4_t n_wl_227_4_t n_wl_228_4_t n_wl_229_4_t n_wl_230_4_t n_wl_231_4_t n_wl_232_4_t n_wl_233_4_t n_wl_234_4_t n_wl_235_4_t n_wl_236_4_t n_wl_237_4_t n_wl_238_4_t n_wl_239_4_t
+ n_wl_240_4_t n_wl_241_4_t n_wl_242_4_t n_wl_243_4_t n_wl_244_4_t n_wl_245_4_t n_wl_246_4_t n_wl_247_4_t n_wl_248_4_t n_wl_249_4_t n_wl_250_4_t n_wl_251_4_t n_wl_252_4_t n_wl_253_4_t n_wl_254_4_t n_wl_255_4_t
+ n_wl_0_5_t n_wl_1_5_t n_wl_2_5_t n_wl_3_5_t n_wl_4_5_t n_wl_5_5_t n_wl_6_5_t n_wl_7_5_t n_wl_8_5_t n_wl_9_5_t n_wl_10_5_t n_wl_11_5_t n_wl_12_5_t n_wl_13_5_t n_wl_14_5_t n_wl_15_5_t
+ n_wl_16_5_t n_wl_17_5_t n_wl_18_5_t n_wl_19_5_t n_wl_20_5_t n_wl_21_5_t n_wl_22_5_t n_wl_23_5_t n_wl_24_5_t n_wl_25_5_t n_wl_26_5_t n_wl_27_5_t n_wl_28_5_t n_wl_29_5_t n_wl_30_5_t n_wl_31_5_t
+ n_wl_32_5_t n_wl_33_5_t n_wl_34_5_t n_wl_35_5_t n_wl_36_5_t n_wl_37_5_t n_wl_38_5_t n_wl_39_5_t n_wl_40_5_t n_wl_41_5_t n_wl_42_5_t n_wl_43_5_t n_wl_44_5_t n_wl_45_5_t n_wl_46_5_t n_wl_47_5_t
+ n_wl_48_5_t n_wl_49_5_t n_wl_50_5_t n_wl_51_5_t n_wl_52_5_t n_wl_53_5_t n_wl_54_5_t n_wl_55_5_t n_wl_56_5_t n_wl_57_5_t n_wl_58_5_t n_wl_59_5_t n_wl_60_5_t n_wl_61_5_t n_wl_62_5_t n_wl_63_5_t
+ n_wl_64_5_t n_wl_65_5_t n_wl_66_5_t n_wl_67_5_t n_wl_68_5_t n_wl_69_5_t n_wl_70_5_t n_wl_71_5_t n_wl_72_5_t n_wl_73_5_t n_wl_74_5_t n_wl_75_5_t n_wl_76_5_t n_wl_77_5_t n_wl_78_5_t n_wl_79_5_t
+ n_wl_80_5_t n_wl_81_5_t n_wl_82_5_t n_wl_83_5_t n_wl_84_5_t n_wl_85_5_t n_wl_86_5_t n_wl_87_5_t n_wl_88_5_t n_wl_89_5_t n_wl_90_5_t n_wl_91_5_t n_wl_92_5_t n_wl_93_5_t n_wl_94_5_t n_wl_95_5_t
+ n_wl_96_5_t n_wl_97_5_t n_wl_98_5_t n_wl_99_5_t n_wl_100_5_t n_wl_101_5_t n_wl_102_5_t n_wl_103_5_t n_wl_104_5_t n_wl_105_5_t n_wl_106_5_t n_wl_107_5_t n_wl_108_5_t n_wl_109_5_t n_wl_110_5_t n_wl_111_5_t
+ n_wl_112_5_t n_wl_113_5_t n_wl_114_5_t n_wl_115_5_t n_wl_116_5_t n_wl_117_5_t n_wl_118_5_t n_wl_119_5_t n_wl_120_5_t n_wl_121_5_t n_wl_122_5_t n_wl_123_5_t n_wl_124_5_t n_wl_125_5_t n_wl_126_5_t n_wl_127_5_t
+ n_wl_128_5_t n_wl_129_5_t n_wl_130_5_t n_wl_131_5_t n_wl_132_5_t n_wl_133_5_t n_wl_134_5_t n_wl_135_5_t n_wl_136_5_t n_wl_137_5_t n_wl_138_5_t n_wl_139_5_t n_wl_140_5_t n_wl_141_5_t n_wl_142_5_t n_wl_143_5_t
+ n_wl_144_5_t n_wl_145_5_t n_wl_146_5_t n_wl_147_5_t n_wl_148_5_t n_wl_149_5_t n_wl_150_5_t n_wl_151_5_t n_wl_152_5_t n_wl_153_5_t n_wl_154_5_t n_wl_155_5_t n_wl_156_5_t n_wl_157_5_t n_wl_158_5_t n_wl_159_5_t
+ n_wl_160_5_t n_wl_161_5_t n_wl_162_5_t n_wl_163_5_t n_wl_164_5_t n_wl_165_5_t n_wl_166_5_t n_wl_167_5_t n_wl_168_5_t n_wl_169_5_t n_wl_170_5_t n_wl_171_5_t n_wl_172_5_t n_wl_173_5_t n_wl_174_5_t n_wl_175_5_t
+ n_wl_176_5_t n_wl_177_5_t n_wl_178_5_t n_wl_179_5_t n_wl_180_5_t n_wl_181_5_t n_wl_182_5_t n_wl_183_5_t n_wl_184_5_t n_wl_185_5_t n_wl_186_5_t n_wl_187_5_t n_wl_188_5_t n_wl_189_5_t n_wl_190_5_t n_wl_191_5_t
+ n_wl_192_5_t n_wl_193_5_t n_wl_194_5_t n_wl_195_5_t n_wl_196_5_t n_wl_197_5_t n_wl_198_5_t n_wl_199_5_t n_wl_200_5_t n_wl_201_5_t n_wl_202_5_t n_wl_203_5_t n_wl_204_5_t n_wl_205_5_t n_wl_206_5_t n_wl_207_5_t
+ n_wl_208_5_t n_wl_209_5_t n_wl_210_5_t n_wl_211_5_t n_wl_212_5_t n_wl_213_5_t n_wl_214_5_t n_wl_215_5_t n_wl_216_5_t n_wl_217_5_t n_wl_218_5_t n_wl_219_5_t n_wl_220_5_t n_wl_221_5_t n_wl_222_5_t n_wl_223_5_t
+ n_wl_224_5_t n_wl_225_5_t n_wl_226_5_t n_wl_227_5_t n_wl_228_5_t n_wl_229_5_t n_wl_230_5_t n_wl_231_5_t n_wl_232_5_t n_wl_233_5_t n_wl_234_5_t n_wl_235_5_t n_wl_236_5_t n_wl_237_5_t n_wl_238_5_t n_wl_239_5_t
+ n_wl_240_5_t n_wl_241_5_t n_wl_242_5_t n_wl_243_5_t n_wl_244_5_t n_wl_245_5_t n_wl_246_5_t n_wl_247_5_t n_wl_248_5_t n_wl_249_5_t n_wl_250_5_t n_wl_251_5_t n_wl_252_5_t n_wl_253_5_t n_wl_254_5_t n_wl_255_5_t
+ blprechn_4 wd_4 wrena_4 wrenan_4 sae_4 dout_4
+ yseln_1_4 yseln_2_4 yseln_3_4 yseln_4_4 ysel_1_4 ysel_2_4 ysel_3_4 ysel_4_4
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_5_t n_wl_33_5_t n_wl_34_5_t n_wl_35_5_t n_wl_36_5_t n_wl_37_5_t n_wl_38_5_t n_wl_39_5_t n_wl_40_5_t n_wl_41_5_t n_wl_42_5_t n_wl_43_5_t n_wl_44_5_t n_wl_45_5_t n_wl_46_5_t n_wl_47_5_t
+ n_wl_48_5_t n_wl_49_5_t n_wl_50_5_t n_wl_51_5_t n_wl_52_5_t n_wl_53_5_t n_wl_54_5_t n_wl_55_5_t n_wl_56_5_t n_wl_57_5_t n_wl_58_5_t n_wl_59_5_t n_wl_60_5_t n_wl_61_5_t n_wl_62_5_t n_wl_63_5_t
+ n_wl_64_5_t n_wl_65_5_t n_wl_66_5_t n_wl_67_5_t n_wl_68_5_t n_wl_69_5_t n_wl_70_5_t n_wl_71_5_t n_wl_72_5_t n_wl_73_5_t n_wl_74_5_t n_wl_75_5_t n_wl_76_5_t n_wl_77_5_t n_wl_78_5_t n_wl_79_5_t
+ n_wl_80_5_t n_wl_81_5_t n_wl_82_5_t n_wl_83_5_t n_wl_84_5_t n_wl_85_5_t n_wl_86_5_t n_wl_87_5_t n_wl_88_5_t n_wl_89_5_t n_wl_90_5_t n_wl_91_5_t n_wl_92_5_t n_wl_93_5_t n_wl_94_5_t n_wl_95_5_t
+ n_wl_96_5_t n_wl_97_5_t n_wl_98_5_t n_wl_99_5_t n_wl_100_5_t n_wl_101_5_t n_wl_102_5_t n_wl_103_5_t n_wl_104_5_t n_wl_105_5_t n_wl_106_5_t n_wl_107_5_t n_wl_108_5_t n_wl_109_5_t n_wl_110_5_t n_wl_111_5_t
+ n_wl_112_5_t n_wl_113_5_t n_wl_114_5_t n_wl_115_5_t n_wl_116_5_t n_wl_117_5_t n_wl_118_5_t n_wl_119_5_t n_wl_120_5_t n_wl_121_5_t n_wl_122_5_t n_wl_123_5_t n_wl_124_5_t n_wl_125_5_t n_wl_126_5_t n_wl_127_5_t
+ n_wl_128_5_t n_wl_129_5_t n_wl_130_5_t n_wl_131_5_t n_wl_132_5_t n_wl_133_5_t n_wl_134_5_t n_wl_135_5_t n_wl_136_5_t n_wl_137_5_t n_wl_138_5_t n_wl_139_5_t n_wl_140_5_t n_wl_141_5_t n_wl_142_5_t n_wl_143_5_t
+ n_wl_144_5_t n_wl_145_5_t n_wl_146_5_t n_wl_147_5_t n_wl_148_5_t n_wl_149_5_t n_wl_150_5_t n_wl_151_5_t n_wl_152_5_t n_wl_153_5_t n_wl_154_5_t n_wl_155_5_t n_wl_156_5_t n_wl_157_5_t n_wl_158_5_t n_wl_159_5_t
+ n_wl_160_5_t n_wl_161_5_t n_wl_162_5_t n_wl_163_5_t n_wl_164_5_t n_wl_165_5_t n_wl_166_5_t n_wl_167_5_t n_wl_168_5_t n_wl_169_5_t n_wl_170_5_t n_wl_171_5_t n_wl_172_5_t n_wl_173_5_t n_wl_174_5_t n_wl_175_5_t
+ n_wl_176_5_t n_wl_177_5_t n_wl_178_5_t n_wl_179_5_t n_wl_180_5_t n_wl_181_5_t n_wl_182_5_t n_wl_183_5_t n_wl_184_5_t n_wl_185_5_t n_wl_186_5_t n_wl_187_5_t n_wl_188_5_t n_wl_189_5_t n_wl_190_5_t n_wl_191_5_t
+ n_wl_192_5_t n_wl_193_5_t n_wl_194_5_t n_wl_195_5_t n_wl_196_5_t n_wl_197_5_t n_wl_198_5_t n_wl_199_5_t n_wl_200_5_t n_wl_201_5_t n_wl_202_5_t n_wl_203_5_t n_wl_204_5_t n_wl_205_5_t n_wl_206_5_t n_wl_207_5_t
+ n_wl_208_5_t n_wl_209_5_t n_wl_210_5_t n_wl_211_5_t n_wl_212_5_t n_wl_213_5_t n_wl_214_5_t n_wl_215_5_t n_wl_216_5_t n_wl_217_5_t n_wl_218_5_t n_wl_219_5_t n_wl_220_5_t n_wl_221_5_t n_wl_222_5_t n_wl_223_5_t
+ n_wl_224_5_t n_wl_225_5_t n_wl_226_5_t n_wl_227_5_t n_wl_228_5_t n_wl_229_5_t n_wl_230_5_t n_wl_231_5_t n_wl_232_5_t n_wl_233_5_t n_wl_234_5_t n_wl_235_5_t n_wl_236_5_t n_wl_237_5_t n_wl_238_5_t n_wl_239_5_t
+ n_wl_240_5_t n_wl_241_5_t n_wl_242_5_t n_wl_243_5_t n_wl_244_5_t n_wl_245_5_t n_wl_246_5_t n_wl_247_5_t n_wl_248_5_t n_wl_249_5_t n_wl_250_5_t n_wl_251_5_t n_wl_252_5_t n_wl_253_5_t n_wl_254_5_t n_wl_255_5_t
+ n_wl_0_6_t n_wl_1_6_t n_wl_2_6_t n_wl_3_6_t n_wl_4_6_t n_wl_5_6_t n_wl_6_6_t n_wl_7_6_t n_wl_8_6_t n_wl_9_6_t n_wl_10_6_t n_wl_11_6_t n_wl_12_6_t n_wl_13_6_t n_wl_14_6_t n_wl_15_6_t
+ n_wl_16_6_t n_wl_17_6_t n_wl_18_6_t n_wl_19_6_t n_wl_20_6_t n_wl_21_6_t n_wl_22_6_t n_wl_23_6_t n_wl_24_6_t n_wl_25_6_t n_wl_26_6_t n_wl_27_6_t n_wl_28_6_t n_wl_29_6_t n_wl_30_6_t n_wl_31_6_t
+ n_wl_32_6_t n_wl_33_6_t n_wl_34_6_t n_wl_35_6_t n_wl_36_6_t n_wl_37_6_t n_wl_38_6_t n_wl_39_6_t n_wl_40_6_t n_wl_41_6_t n_wl_42_6_t n_wl_43_6_t n_wl_44_6_t n_wl_45_6_t n_wl_46_6_t n_wl_47_6_t
+ n_wl_48_6_t n_wl_49_6_t n_wl_50_6_t n_wl_51_6_t n_wl_52_6_t n_wl_53_6_t n_wl_54_6_t n_wl_55_6_t n_wl_56_6_t n_wl_57_6_t n_wl_58_6_t n_wl_59_6_t n_wl_60_6_t n_wl_61_6_t n_wl_62_6_t n_wl_63_6_t
+ n_wl_64_6_t n_wl_65_6_t n_wl_66_6_t n_wl_67_6_t n_wl_68_6_t n_wl_69_6_t n_wl_70_6_t n_wl_71_6_t n_wl_72_6_t n_wl_73_6_t n_wl_74_6_t n_wl_75_6_t n_wl_76_6_t n_wl_77_6_t n_wl_78_6_t n_wl_79_6_t
+ n_wl_80_6_t n_wl_81_6_t n_wl_82_6_t n_wl_83_6_t n_wl_84_6_t n_wl_85_6_t n_wl_86_6_t n_wl_87_6_t n_wl_88_6_t n_wl_89_6_t n_wl_90_6_t n_wl_91_6_t n_wl_92_6_t n_wl_93_6_t n_wl_94_6_t n_wl_95_6_t
+ n_wl_96_6_t n_wl_97_6_t n_wl_98_6_t n_wl_99_6_t n_wl_100_6_t n_wl_101_6_t n_wl_102_6_t n_wl_103_6_t n_wl_104_6_t n_wl_105_6_t n_wl_106_6_t n_wl_107_6_t n_wl_108_6_t n_wl_109_6_t n_wl_110_6_t n_wl_111_6_t
+ n_wl_112_6_t n_wl_113_6_t n_wl_114_6_t n_wl_115_6_t n_wl_116_6_t n_wl_117_6_t n_wl_118_6_t n_wl_119_6_t n_wl_120_6_t n_wl_121_6_t n_wl_122_6_t n_wl_123_6_t n_wl_124_6_t n_wl_125_6_t n_wl_126_6_t n_wl_127_6_t
+ n_wl_128_6_t n_wl_129_6_t n_wl_130_6_t n_wl_131_6_t n_wl_132_6_t n_wl_133_6_t n_wl_134_6_t n_wl_135_6_t n_wl_136_6_t n_wl_137_6_t n_wl_138_6_t n_wl_139_6_t n_wl_140_6_t n_wl_141_6_t n_wl_142_6_t n_wl_143_6_t
+ n_wl_144_6_t n_wl_145_6_t n_wl_146_6_t n_wl_147_6_t n_wl_148_6_t n_wl_149_6_t n_wl_150_6_t n_wl_151_6_t n_wl_152_6_t n_wl_153_6_t n_wl_154_6_t n_wl_155_6_t n_wl_156_6_t n_wl_157_6_t n_wl_158_6_t n_wl_159_6_t
+ n_wl_160_6_t n_wl_161_6_t n_wl_162_6_t n_wl_163_6_t n_wl_164_6_t n_wl_165_6_t n_wl_166_6_t n_wl_167_6_t n_wl_168_6_t n_wl_169_6_t n_wl_170_6_t n_wl_171_6_t n_wl_172_6_t n_wl_173_6_t n_wl_174_6_t n_wl_175_6_t
+ n_wl_176_6_t n_wl_177_6_t n_wl_178_6_t n_wl_179_6_t n_wl_180_6_t n_wl_181_6_t n_wl_182_6_t n_wl_183_6_t n_wl_184_6_t n_wl_185_6_t n_wl_186_6_t n_wl_187_6_t n_wl_188_6_t n_wl_189_6_t n_wl_190_6_t n_wl_191_6_t
+ n_wl_192_6_t n_wl_193_6_t n_wl_194_6_t n_wl_195_6_t n_wl_196_6_t n_wl_197_6_t n_wl_198_6_t n_wl_199_6_t n_wl_200_6_t n_wl_201_6_t n_wl_202_6_t n_wl_203_6_t n_wl_204_6_t n_wl_205_6_t n_wl_206_6_t n_wl_207_6_t
+ n_wl_208_6_t n_wl_209_6_t n_wl_210_6_t n_wl_211_6_t n_wl_212_6_t n_wl_213_6_t n_wl_214_6_t n_wl_215_6_t n_wl_216_6_t n_wl_217_6_t n_wl_218_6_t n_wl_219_6_t n_wl_220_6_t n_wl_221_6_t n_wl_222_6_t n_wl_223_6_t
+ n_wl_224_6_t n_wl_225_6_t n_wl_226_6_t n_wl_227_6_t n_wl_228_6_t n_wl_229_6_t n_wl_230_6_t n_wl_231_6_t n_wl_232_6_t n_wl_233_6_t n_wl_234_6_t n_wl_235_6_t n_wl_236_6_t n_wl_237_6_t n_wl_238_6_t n_wl_239_6_t
+ n_wl_240_6_t n_wl_241_6_t n_wl_242_6_t n_wl_243_6_t n_wl_244_6_t n_wl_245_6_t n_wl_246_6_t n_wl_247_6_t n_wl_248_6_t n_wl_249_6_t n_wl_250_6_t n_wl_251_6_t n_wl_252_6_t n_wl_253_6_t n_wl_254_6_t n_wl_255_6_t
+ blprechn_5 wd_5 wrena_5 wrenan_5 sae_5 dout_5
+ yseln_1_5 yseln_2_5 yseln_3_5 yseln_4_5 ysel_1_5 ysel_2_5 ysel_3_5 ysel_4_5
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_6_t n_wl_33_6_t n_wl_34_6_t n_wl_35_6_t n_wl_36_6_t n_wl_37_6_t n_wl_38_6_t n_wl_39_6_t n_wl_40_6_t n_wl_41_6_t n_wl_42_6_t n_wl_43_6_t n_wl_44_6_t n_wl_45_6_t n_wl_46_6_t n_wl_47_6_t
+ n_wl_48_6_t n_wl_49_6_t n_wl_50_6_t n_wl_51_6_t n_wl_52_6_t n_wl_53_6_t n_wl_54_6_t n_wl_55_6_t n_wl_56_6_t n_wl_57_6_t n_wl_58_6_t n_wl_59_6_t n_wl_60_6_t n_wl_61_6_t n_wl_62_6_t n_wl_63_6_t
+ n_wl_64_6_t n_wl_65_6_t n_wl_66_6_t n_wl_67_6_t n_wl_68_6_t n_wl_69_6_t n_wl_70_6_t n_wl_71_6_t n_wl_72_6_t n_wl_73_6_t n_wl_74_6_t n_wl_75_6_t n_wl_76_6_t n_wl_77_6_t n_wl_78_6_t n_wl_79_6_t
+ n_wl_80_6_t n_wl_81_6_t n_wl_82_6_t n_wl_83_6_t n_wl_84_6_t n_wl_85_6_t n_wl_86_6_t n_wl_87_6_t n_wl_88_6_t n_wl_89_6_t n_wl_90_6_t n_wl_91_6_t n_wl_92_6_t n_wl_93_6_t n_wl_94_6_t n_wl_95_6_t
+ n_wl_96_6_t n_wl_97_6_t n_wl_98_6_t n_wl_99_6_t n_wl_100_6_t n_wl_101_6_t n_wl_102_6_t n_wl_103_6_t n_wl_104_6_t n_wl_105_6_t n_wl_106_6_t n_wl_107_6_t n_wl_108_6_t n_wl_109_6_t n_wl_110_6_t n_wl_111_6_t
+ n_wl_112_6_t n_wl_113_6_t n_wl_114_6_t n_wl_115_6_t n_wl_116_6_t n_wl_117_6_t n_wl_118_6_t n_wl_119_6_t n_wl_120_6_t n_wl_121_6_t n_wl_122_6_t n_wl_123_6_t n_wl_124_6_t n_wl_125_6_t n_wl_126_6_t n_wl_127_6_t
+ n_wl_128_6_t n_wl_129_6_t n_wl_130_6_t n_wl_131_6_t n_wl_132_6_t n_wl_133_6_t n_wl_134_6_t n_wl_135_6_t n_wl_136_6_t n_wl_137_6_t n_wl_138_6_t n_wl_139_6_t n_wl_140_6_t n_wl_141_6_t n_wl_142_6_t n_wl_143_6_t
+ n_wl_144_6_t n_wl_145_6_t n_wl_146_6_t n_wl_147_6_t n_wl_148_6_t n_wl_149_6_t n_wl_150_6_t n_wl_151_6_t n_wl_152_6_t n_wl_153_6_t n_wl_154_6_t n_wl_155_6_t n_wl_156_6_t n_wl_157_6_t n_wl_158_6_t n_wl_159_6_t
+ n_wl_160_6_t n_wl_161_6_t n_wl_162_6_t n_wl_163_6_t n_wl_164_6_t n_wl_165_6_t n_wl_166_6_t n_wl_167_6_t n_wl_168_6_t n_wl_169_6_t n_wl_170_6_t n_wl_171_6_t n_wl_172_6_t n_wl_173_6_t n_wl_174_6_t n_wl_175_6_t
+ n_wl_176_6_t n_wl_177_6_t n_wl_178_6_t n_wl_179_6_t n_wl_180_6_t n_wl_181_6_t n_wl_182_6_t n_wl_183_6_t n_wl_184_6_t n_wl_185_6_t n_wl_186_6_t n_wl_187_6_t n_wl_188_6_t n_wl_189_6_t n_wl_190_6_t n_wl_191_6_t
+ n_wl_192_6_t n_wl_193_6_t n_wl_194_6_t n_wl_195_6_t n_wl_196_6_t n_wl_197_6_t n_wl_198_6_t n_wl_199_6_t n_wl_200_6_t n_wl_201_6_t n_wl_202_6_t n_wl_203_6_t n_wl_204_6_t n_wl_205_6_t n_wl_206_6_t n_wl_207_6_t
+ n_wl_208_6_t n_wl_209_6_t n_wl_210_6_t n_wl_211_6_t n_wl_212_6_t n_wl_213_6_t n_wl_214_6_t n_wl_215_6_t n_wl_216_6_t n_wl_217_6_t n_wl_218_6_t n_wl_219_6_t n_wl_220_6_t n_wl_221_6_t n_wl_222_6_t n_wl_223_6_t
+ n_wl_224_6_t n_wl_225_6_t n_wl_226_6_t n_wl_227_6_t n_wl_228_6_t n_wl_229_6_t n_wl_230_6_t n_wl_231_6_t n_wl_232_6_t n_wl_233_6_t n_wl_234_6_t n_wl_235_6_t n_wl_236_6_t n_wl_237_6_t n_wl_238_6_t n_wl_239_6_t
+ n_wl_240_6_t n_wl_241_6_t n_wl_242_6_t n_wl_243_6_t n_wl_244_6_t n_wl_245_6_t n_wl_246_6_t n_wl_247_6_t n_wl_248_6_t n_wl_249_6_t n_wl_250_6_t n_wl_251_6_t n_wl_252_6_t n_wl_253_6_t n_wl_254_6_t n_wl_255_6_t
+ n_wl_0_7_t n_wl_1_7_t n_wl_2_7_t n_wl_3_7_t n_wl_4_7_t n_wl_5_7_t n_wl_6_7_t n_wl_7_7_t n_wl_8_7_t n_wl_9_7_t n_wl_10_7_t n_wl_11_7_t n_wl_12_7_t n_wl_13_7_t n_wl_14_7_t n_wl_15_7_t
+ n_wl_16_7_t n_wl_17_7_t n_wl_18_7_t n_wl_19_7_t n_wl_20_7_t n_wl_21_7_t n_wl_22_7_t n_wl_23_7_t n_wl_24_7_t n_wl_25_7_t n_wl_26_7_t n_wl_27_7_t n_wl_28_7_t n_wl_29_7_t n_wl_30_7_t n_wl_31_7_t
+ n_wl_32_7_t n_wl_33_7_t n_wl_34_7_t n_wl_35_7_t n_wl_36_7_t n_wl_37_7_t n_wl_38_7_t n_wl_39_7_t n_wl_40_7_t n_wl_41_7_t n_wl_42_7_t n_wl_43_7_t n_wl_44_7_t n_wl_45_7_t n_wl_46_7_t n_wl_47_7_t
+ n_wl_48_7_t n_wl_49_7_t n_wl_50_7_t n_wl_51_7_t n_wl_52_7_t n_wl_53_7_t n_wl_54_7_t n_wl_55_7_t n_wl_56_7_t n_wl_57_7_t n_wl_58_7_t n_wl_59_7_t n_wl_60_7_t n_wl_61_7_t n_wl_62_7_t n_wl_63_7_t
+ n_wl_64_7_t n_wl_65_7_t n_wl_66_7_t n_wl_67_7_t n_wl_68_7_t n_wl_69_7_t n_wl_70_7_t n_wl_71_7_t n_wl_72_7_t n_wl_73_7_t n_wl_74_7_t n_wl_75_7_t n_wl_76_7_t n_wl_77_7_t n_wl_78_7_t n_wl_79_7_t
+ n_wl_80_7_t n_wl_81_7_t n_wl_82_7_t n_wl_83_7_t n_wl_84_7_t n_wl_85_7_t n_wl_86_7_t n_wl_87_7_t n_wl_88_7_t n_wl_89_7_t n_wl_90_7_t n_wl_91_7_t n_wl_92_7_t n_wl_93_7_t n_wl_94_7_t n_wl_95_7_t
+ n_wl_96_7_t n_wl_97_7_t n_wl_98_7_t n_wl_99_7_t n_wl_100_7_t n_wl_101_7_t n_wl_102_7_t n_wl_103_7_t n_wl_104_7_t n_wl_105_7_t n_wl_106_7_t n_wl_107_7_t n_wl_108_7_t n_wl_109_7_t n_wl_110_7_t n_wl_111_7_t
+ n_wl_112_7_t n_wl_113_7_t n_wl_114_7_t n_wl_115_7_t n_wl_116_7_t n_wl_117_7_t n_wl_118_7_t n_wl_119_7_t n_wl_120_7_t n_wl_121_7_t n_wl_122_7_t n_wl_123_7_t n_wl_124_7_t n_wl_125_7_t n_wl_126_7_t n_wl_127_7_t
+ n_wl_128_7_t n_wl_129_7_t n_wl_130_7_t n_wl_131_7_t n_wl_132_7_t n_wl_133_7_t n_wl_134_7_t n_wl_135_7_t n_wl_136_7_t n_wl_137_7_t n_wl_138_7_t n_wl_139_7_t n_wl_140_7_t n_wl_141_7_t n_wl_142_7_t n_wl_143_7_t
+ n_wl_144_7_t n_wl_145_7_t n_wl_146_7_t n_wl_147_7_t n_wl_148_7_t n_wl_149_7_t n_wl_150_7_t n_wl_151_7_t n_wl_152_7_t n_wl_153_7_t n_wl_154_7_t n_wl_155_7_t n_wl_156_7_t n_wl_157_7_t n_wl_158_7_t n_wl_159_7_t
+ n_wl_160_7_t n_wl_161_7_t n_wl_162_7_t n_wl_163_7_t n_wl_164_7_t n_wl_165_7_t n_wl_166_7_t n_wl_167_7_t n_wl_168_7_t n_wl_169_7_t n_wl_170_7_t n_wl_171_7_t n_wl_172_7_t n_wl_173_7_t n_wl_174_7_t n_wl_175_7_t
+ n_wl_176_7_t n_wl_177_7_t n_wl_178_7_t n_wl_179_7_t n_wl_180_7_t n_wl_181_7_t n_wl_182_7_t n_wl_183_7_t n_wl_184_7_t n_wl_185_7_t n_wl_186_7_t n_wl_187_7_t n_wl_188_7_t n_wl_189_7_t n_wl_190_7_t n_wl_191_7_t
+ n_wl_192_7_t n_wl_193_7_t n_wl_194_7_t n_wl_195_7_t n_wl_196_7_t n_wl_197_7_t n_wl_198_7_t n_wl_199_7_t n_wl_200_7_t n_wl_201_7_t n_wl_202_7_t n_wl_203_7_t n_wl_204_7_t n_wl_205_7_t n_wl_206_7_t n_wl_207_7_t
+ n_wl_208_7_t n_wl_209_7_t n_wl_210_7_t n_wl_211_7_t n_wl_212_7_t n_wl_213_7_t n_wl_214_7_t n_wl_215_7_t n_wl_216_7_t n_wl_217_7_t n_wl_218_7_t n_wl_219_7_t n_wl_220_7_t n_wl_221_7_t n_wl_222_7_t n_wl_223_7_t
+ n_wl_224_7_t n_wl_225_7_t n_wl_226_7_t n_wl_227_7_t n_wl_228_7_t n_wl_229_7_t n_wl_230_7_t n_wl_231_7_t n_wl_232_7_t n_wl_233_7_t n_wl_234_7_t n_wl_235_7_t n_wl_236_7_t n_wl_237_7_t n_wl_238_7_t n_wl_239_7_t
+ n_wl_240_7_t n_wl_241_7_t n_wl_242_7_t n_wl_243_7_t n_wl_244_7_t n_wl_245_7_t n_wl_246_7_t n_wl_247_7_t n_wl_248_7_t n_wl_249_7_t n_wl_250_7_t n_wl_251_7_t n_wl_252_7_t n_wl_253_7_t n_wl_254_7_t n_wl_255_7_t
+ blprechn_6 wd_6 wrena_6 wrenan_6 sae_6 dout_6
+ yseln_1_6 yseln_2_6 yseln_3_6 yseln_4_6 ysel_1_6 ysel_2_6 ysel_3_6 ysel_4_6
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_7_t n_wl_33_7_t n_wl_34_7_t n_wl_35_7_t n_wl_36_7_t n_wl_37_7_t n_wl_38_7_t n_wl_39_7_t n_wl_40_7_t n_wl_41_7_t n_wl_42_7_t n_wl_43_7_t n_wl_44_7_t n_wl_45_7_t n_wl_46_7_t n_wl_47_7_t
+ n_wl_48_7_t n_wl_49_7_t n_wl_50_7_t n_wl_51_7_t n_wl_52_7_t n_wl_53_7_t n_wl_54_7_t n_wl_55_7_t n_wl_56_7_t n_wl_57_7_t n_wl_58_7_t n_wl_59_7_t n_wl_60_7_t n_wl_61_7_t n_wl_62_7_t n_wl_63_7_t
+ n_wl_64_7_t n_wl_65_7_t n_wl_66_7_t n_wl_67_7_t n_wl_68_7_t n_wl_69_7_t n_wl_70_7_t n_wl_71_7_t n_wl_72_7_t n_wl_73_7_t n_wl_74_7_t n_wl_75_7_t n_wl_76_7_t n_wl_77_7_t n_wl_78_7_t n_wl_79_7_t
+ n_wl_80_7_t n_wl_81_7_t n_wl_82_7_t n_wl_83_7_t n_wl_84_7_t n_wl_85_7_t n_wl_86_7_t n_wl_87_7_t n_wl_88_7_t n_wl_89_7_t n_wl_90_7_t n_wl_91_7_t n_wl_92_7_t n_wl_93_7_t n_wl_94_7_t n_wl_95_7_t
+ n_wl_96_7_t n_wl_97_7_t n_wl_98_7_t n_wl_99_7_t n_wl_100_7_t n_wl_101_7_t n_wl_102_7_t n_wl_103_7_t n_wl_104_7_t n_wl_105_7_t n_wl_106_7_t n_wl_107_7_t n_wl_108_7_t n_wl_109_7_t n_wl_110_7_t n_wl_111_7_t
+ n_wl_112_7_t n_wl_113_7_t n_wl_114_7_t n_wl_115_7_t n_wl_116_7_t n_wl_117_7_t n_wl_118_7_t n_wl_119_7_t n_wl_120_7_t n_wl_121_7_t n_wl_122_7_t n_wl_123_7_t n_wl_124_7_t n_wl_125_7_t n_wl_126_7_t n_wl_127_7_t
+ n_wl_128_7_t n_wl_129_7_t n_wl_130_7_t n_wl_131_7_t n_wl_132_7_t n_wl_133_7_t n_wl_134_7_t n_wl_135_7_t n_wl_136_7_t n_wl_137_7_t n_wl_138_7_t n_wl_139_7_t n_wl_140_7_t n_wl_141_7_t n_wl_142_7_t n_wl_143_7_t
+ n_wl_144_7_t n_wl_145_7_t n_wl_146_7_t n_wl_147_7_t n_wl_148_7_t n_wl_149_7_t n_wl_150_7_t n_wl_151_7_t n_wl_152_7_t n_wl_153_7_t n_wl_154_7_t n_wl_155_7_t n_wl_156_7_t n_wl_157_7_t n_wl_158_7_t n_wl_159_7_t
+ n_wl_160_7_t n_wl_161_7_t n_wl_162_7_t n_wl_163_7_t n_wl_164_7_t n_wl_165_7_t n_wl_166_7_t n_wl_167_7_t n_wl_168_7_t n_wl_169_7_t n_wl_170_7_t n_wl_171_7_t n_wl_172_7_t n_wl_173_7_t n_wl_174_7_t n_wl_175_7_t
+ n_wl_176_7_t n_wl_177_7_t n_wl_178_7_t n_wl_179_7_t n_wl_180_7_t n_wl_181_7_t n_wl_182_7_t n_wl_183_7_t n_wl_184_7_t n_wl_185_7_t n_wl_186_7_t n_wl_187_7_t n_wl_188_7_t n_wl_189_7_t n_wl_190_7_t n_wl_191_7_t
+ n_wl_192_7_t n_wl_193_7_t n_wl_194_7_t n_wl_195_7_t n_wl_196_7_t n_wl_197_7_t n_wl_198_7_t n_wl_199_7_t n_wl_200_7_t n_wl_201_7_t n_wl_202_7_t n_wl_203_7_t n_wl_204_7_t n_wl_205_7_t n_wl_206_7_t n_wl_207_7_t
+ n_wl_208_7_t n_wl_209_7_t n_wl_210_7_t n_wl_211_7_t n_wl_212_7_t n_wl_213_7_t n_wl_214_7_t n_wl_215_7_t n_wl_216_7_t n_wl_217_7_t n_wl_218_7_t n_wl_219_7_t n_wl_220_7_t n_wl_221_7_t n_wl_222_7_t n_wl_223_7_t
+ n_wl_224_7_t n_wl_225_7_t n_wl_226_7_t n_wl_227_7_t n_wl_228_7_t n_wl_229_7_t n_wl_230_7_t n_wl_231_7_t n_wl_232_7_t n_wl_233_7_t n_wl_234_7_t n_wl_235_7_t n_wl_236_7_t n_wl_237_7_t n_wl_238_7_t n_wl_239_7_t
+ n_wl_240_7_t n_wl_241_7_t n_wl_242_7_t n_wl_243_7_t n_wl_244_7_t n_wl_245_7_t n_wl_246_7_t n_wl_247_7_t n_wl_248_7_t n_wl_249_7_t n_wl_250_7_t n_wl_251_7_t n_wl_252_7_t n_wl_253_7_t n_wl_254_7_t n_wl_255_7_t
+ n_wl_0_8_t n_wl_1_8_t n_wl_2_8_t n_wl_3_8_t n_wl_4_8_t n_wl_5_8_t n_wl_6_8_t n_wl_7_8_t n_wl_8_8_t n_wl_9_8_t n_wl_10_8_t n_wl_11_8_t n_wl_12_8_t n_wl_13_8_t n_wl_14_8_t n_wl_15_8_t
+ n_wl_16_8_t n_wl_17_8_t n_wl_18_8_t n_wl_19_8_t n_wl_20_8_t n_wl_21_8_t n_wl_22_8_t n_wl_23_8_t n_wl_24_8_t n_wl_25_8_t n_wl_26_8_t n_wl_27_8_t n_wl_28_8_t n_wl_29_8_t n_wl_30_8_t n_wl_31_8_t
+ n_wl_32_8_t n_wl_33_8_t n_wl_34_8_t n_wl_35_8_t n_wl_36_8_t n_wl_37_8_t n_wl_38_8_t n_wl_39_8_t n_wl_40_8_t n_wl_41_8_t n_wl_42_8_t n_wl_43_8_t n_wl_44_8_t n_wl_45_8_t n_wl_46_8_t n_wl_47_8_t
+ n_wl_48_8_t n_wl_49_8_t n_wl_50_8_t n_wl_51_8_t n_wl_52_8_t n_wl_53_8_t n_wl_54_8_t n_wl_55_8_t n_wl_56_8_t n_wl_57_8_t n_wl_58_8_t n_wl_59_8_t n_wl_60_8_t n_wl_61_8_t n_wl_62_8_t n_wl_63_8_t
+ n_wl_64_8_t n_wl_65_8_t n_wl_66_8_t n_wl_67_8_t n_wl_68_8_t n_wl_69_8_t n_wl_70_8_t n_wl_71_8_t n_wl_72_8_t n_wl_73_8_t n_wl_74_8_t n_wl_75_8_t n_wl_76_8_t n_wl_77_8_t n_wl_78_8_t n_wl_79_8_t
+ n_wl_80_8_t n_wl_81_8_t n_wl_82_8_t n_wl_83_8_t n_wl_84_8_t n_wl_85_8_t n_wl_86_8_t n_wl_87_8_t n_wl_88_8_t n_wl_89_8_t n_wl_90_8_t n_wl_91_8_t n_wl_92_8_t n_wl_93_8_t n_wl_94_8_t n_wl_95_8_t
+ n_wl_96_8_t n_wl_97_8_t n_wl_98_8_t n_wl_99_8_t n_wl_100_8_t n_wl_101_8_t n_wl_102_8_t n_wl_103_8_t n_wl_104_8_t n_wl_105_8_t n_wl_106_8_t n_wl_107_8_t n_wl_108_8_t n_wl_109_8_t n_wl_110_8_t n_wl_111_8_t
+ n_wl_112_8_t n_wl_113_8_t n_wl_114_8_t n_wl_115_8_t n_wl_116_8_t n_wl_117_8_t n_wl_118_8_t n_wl_119_8_t n_wl_120_8_t n_wl_121_8_t n_wl_122_8_t n_wl_123_8_t n_wl_124_8_t n_wl_125_8_t n_wl_126_8_t n_wl_127_8_t
+ n_wl_128_8_t n_wl_129_8_t n_wl_130_8_t n_wl_131_8_t n_wl_132_8_t n_wl_133_8_t n_wl_134_8_t n_wl_135_8_t n_wl_136_8_t n_wl_137_8_t n_wl_138_8_t n_wl_139_8_t n_wl_140_8_t n_wl_141_8_t n_wl_142_8_t n_wl_143_8_t
+ n_wl_144_8_t n_wl_145_8_t n_wl_146_8_t n_wl_147_8_t n_wl_148_8_t n_wl_149_8_t n_wl_150_8_t n_wl_151_8_t n_wl_152_8_t n_wl_153_8_t n_wl_154_8_t n_wl_155_8_t n_wl_156_8_t n_wl_157_8_t n_wl_158_8_t n_wl_159_8_t
+ n_wl_160_8_t n_wl_161_8_t n_wl_162_8_t n_wl_163_8_t n_wl_164_8_t n_wl_165_8_t n_wl_166_8_t n_wl_167_8_t n_wl_168_8_t n_wl_169_8_t n_wl_170_8_t n_wl_171_8_t n_wl_172_8_t n_wl_173_8_t n_wl_174_8_t n_wl_175_8_t
+ n_wl_176_8_t n_wl_177_8_t n_wl_178_8_t n_wl_179_8_t n_wl_180_8_t n_wl_181_8_t n_wl_182_8_t n_wl_183_8_t n_wl_184_8_t n_wl_185_8_t n_wl_186_8_t n_wl_187_8_t n_wl_188_8_t n_wl_189_8_t n_wl_190_8_t n_wl_191_8_t
+ n_wl_192_8_t n_wl_193_8_t n_wl_194_8_t n_wl_195_8_t n_wl_196_8_t n_wl_197_8_t n_wl_198_8_t n_wl_199_8_t n_wl_200_8_t n_wl_201_8_t n_wl_202_8_t n_wl_203_8_t n_wl_204_8_t n_wl_205_8_t n_wl_206_8_t n_wl_207_8_t
+ n_wl_208_8_t n_wl_209_8_t n_wl_210_8_t n_wl_211_8_t n_wl_212_8_t n_wl_213_8_t n_wl_214_8_t n_wl_215_8_t n_wl_216_8_t n_wl_217_8_t n_wl_218_8_t n_wl_219_8_t n_wl_220_8_t n_wl_221_8_t n_wl_222_8_t n_wl_223_8_t
+ n_wl_224_8_t n_wl_225_8_t n_wl_226_8_t n_wl_227_8_t n_wl_228_8_t n_wl_229_8_t n_wl_230_8_t n_wl_231_8_t n_wl_232_8_t n_wl_233_8_t n_wl_234_8_t n_wl_235_8_t n_wl_236_8_t n_wl_237_8_t n_wl_238_8_t n_wl_239_8_t
+ n_wl_240_8_t n_wl_241_8_t n_wl_242_8_t n_wl_243_8_t n_wl_244_8_t n_wl_245_8_t n_wl_246_8_t n_wl_247_8_t n_wl_248_8_t n_wl_249_8_t n_wl_250_8_t n_wl_251_8_t n_wl_252_8_t n_wl_253_8_t n_wl_254_8_t n_wl_255_8_t
+ blprechn_7 wd_7 wrena_7 wrenan_7 sae_7 dout_7
+ yseln_1_7 yseln_2_7 yseln_3_7 yseln_4_7 ysel_1_7 ysel_2_7 ysel_3_7 ysel_4_7
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_8_t n_wl_33_8_t n_wl_34_8_t n_wl_35_8_t n_wl_36_8_t n_wl_37_8_t n_wl_38_8_t n_wl_39_8_t n_wl_40_8_t n_wl_41_8_t n_wl_42_8_t n_wl_43_8_t n_wl_44_8_t n_wl_45_8_t n_wl_46_8_t n_wl_47_8_t
+ n_wl_48_8_t n_wl_49_8_t n_wl_50_8_t n_wl_51_8_t n_wl_52_8_t n_wl_53_8_t n_wl_54_8_t n_wl_55_8_t n_wl_56_8_t n_wl_57_8_t n_wl_58_8_t n_wl_59_8_t n_wl_60_8_t n_wl_61_8_t n_wl_62_8_t n_wl_63_8_t
+ n_wl_64_8_t n_wl_65_8_t n_wl_66_8_t n_wl_67_8_t n_wl_68_8_t n_wl_69_8_t n_wl_70_8_t n_wl_71_8_t n_wl_72_8_t n_wl_73_8_t n_wl_74_8_t n_wl_75_8_t n_wl_76_8_t n_wl_77_8_t n_wl_78_8_t n_wl_79_8_t
+ n_wl_80_8_t n_wl_81_8_t n_wl_82_8_t n_wl_83_8_t n_wl_84_8_t n_wl_85_8_t n_wl_86_8_t n_wl_87_8_t n_wl_88_8_t n_wl_89_8_t n_wl_90_8_t n_wl_91_8_t n_wl_92_8_t n_wl_93_8_t n_wl_94_8_t n_wl_95_8_t
+ n_wl_96_8_t n_wl_97_8_t n_wl_98_8_t n_wl_99_8_t n_wl_100_8_t n_wl_101_8_t n_wl_102_8_t n_wl_103_8_t n_wl_104_8_t n_wl_105_8_t n_wl_106_8_t n_wl_107_8_t n_wl_108_8_t n_wl_109_8_t n_wl_110_8_t n_wl_111_8_t
+ n_wl_112_8_t n_wl_113_8_t n_wl_114_8_t n_wl_115_8_t n_wl_116_8_t n_wl_117_8_t n_wl_118_8_t n_wl_119_8_t n_wl_120_8_t n_wl_121_8_t n_wl_122_8_t n_wl_123_8_t n_wl_124_8_t n_wl_125_8_t n_wl_126_8_t n_wl_127_8_t
+ n_wl_128_8_t n_wl_129_8_t n_wl_130_8_t n_wl_131_8_t n_wl_132_8_t n_wl_133_8_t n_wl_134_8_t n_wl_135_8_t n_wl_136_8_t n_wl_137_8_t n_wl_138_8_t n_wl_139_8_t n_wl_140_8_t n_wl_141_8_t n_wl_142_8_t n_wl_143_8_t
+ n_wl_144_8_t n_wl_145_8_t n_wl_146_8_t n_wl_147_8_t n_wl_148_8_t n_wl_149_8_t n_wl_150_8_t n_wl_151_8_t n_wl_152_8_t n_wl_153_8_t n_wl_154_8_t n_wl_155_8_t n_wl_156_8_t n_wl_157_8_t n_wl_158_8_t n_wl_159_8_t
+ n_wl_160_8_t n_wl_161_8_t n_wl_162_8_t n_wl_163_8_t n_wl_164_8_t n_wl_165_8_t n_wl_166_8_t n_wl_167_8_t n_wl_168_8_t n_wl_169_8_t n_wl_170_8_t n_wl_171_8_t n_wl_172_8_t n_wl_173_8_t n_wl_174_8_t n_wl_175_8_t
+ n_wl_176_8_t n_wl_177_8_t n_wl_178_8_t n_wl_179_8_t n_wl_180_8_t n_wl_181_8_t n_wl_182_8_t n_wl_183_8_t n_wl_184_8_t n_wl_185_8_t n_wl_186_8_t n_wl_187_8_t n_wl_188_8_t n_wl_189_8_t n_wl_190_8_t n_wl_191_8_t
+ n_wl_192_8_t n_wl_193_8_t n_wl_194_8_t n_wl_195_8_t n_wl_196_8_t n_wl_197_8_t n_wl_198_8_t n_wl_199_8_t n_wl_200_8_t n_wl_201_8_t n_wl_202_8_t n_wl_203_8_t n_wl_204_8_t n_wl_205_8_t n_wl_206_8_t n_wl_207_8_t
+ n_wl_208_8_t n_wl_209_8_t n_wl_210_8_t n_wl_211_8_t n_wl_212_8_t n_wl_213_8_t n_wl_214_8_t n_wl_215_8_t n_wl_216_8_t n_wl_217_8_t n_wl_218_8_t n_wl_219_8_t n_wl_220_8_t n_wl_221_8_t n_wl_222_8_t n_wl_223_8_t
+ n_wl_224_8_t n_wl_225_8_t n_wl_226_8_t n_wl_227_8_t n_wl_228_8_t n_wl_229_8_t n_wl_230_8_t n_wl_231_8_t n_wl_232_8_t n_wl_233_8_t n_wl_234_8_t n_wl_235_8_t n_wl_236_8_t n_wl_237_8_t n_wl_238_8_t n_wl_239_8_t
+ n_wl_240_8_t n_wl_241_8_t n_wl_242_8_t n_wl_243_8_t n_wl_244_8_t n_wl_245_8_t n_wl_246_8_t n_wl_247_8_t n_wl_248_8_t n_wl_249_8_t n_wl_250_8_t n_wl_251_8_t n_wl_252_8_t n_wl_253_8_t n_wl_254_8_t n_wl_255_8_t
+ n_wl_0_9_t n_wl_1_9_t n_wl_2_9_t n_wl_3_9_t n_wl_4_9_t n_wl_5_9_t n_wl_6_9_t n_wl_7_9_t n_wl_8_9_t n_wl_9_9_t n_wl_10_9_t n_wl_11_9_t n_wl_12_9_t n_wl_13_9_t n_wl_14_9_t n_wl_15_9_t
+ n_wl_16_9_t n_wl_17_9_t n_wl_18_9_t n_wl_19_9_t n_wl_20_9_t n_wl_21_9_t n_wl_22_9_t n_wl_23_9_t n_wl_24_9_t n_wl_25_9_t n_wl_26_9_t n_wl_27_9_t n_wl_28_9_t n_wl_29_9_t n_wl_30_9_t n_wl_31_9_t
+ n_wl_32_9_t n_wl_33_9_t n_wl_34_9_t n_wl_35_9_t n_wl_36_9_t n_wl_37_9_t n_wl_38_9_t n_wl_39_9_t n_wl_40_9_t n_wl_41_9_t n_wl_42_9_t n_wl_43_9_t n_wl_44_9_t n_wl_45_9_t n_wl_46_9_t n_wl_47_9_t
+ n_wl_48_9_t n_wl_49_9_t n_wl_50_9_t n_wl_51_9_t n_wl_52_9_t n_wl_53_9_t n_wl_54_9_t n_wl_55_9_t n_wl_56_9_t n_wl_57_9_t n_wl_58_9_t n_wl_59_9_t n_wl_60_9_t n_wl_61_9_t n_wl_62_9_t n_wl_63_9_t
+ n_wl_64_9_t n_wl_65_9_t n_wl_66_9_t n_wl_67_9_t n_wl_68_9_t n_wl_69_9_t n_wl_70_9_t n_wl_71_9_t n_wl_72_9_t n_wl_73_9_t n_wl_74_9_t n_wl_75_9_t n_wl_76_9_t n_wl_77_9_t n_wl_78_9_t n_wl_79_9_t
+ n_wl_80_9_t n_wl_81_9_t n_wl_82_9_t n_wl_83_9_t n_wl_84_9_t n_wl_85_9_t n_wl_86_9_t n_wl_87_9_t n_wl_88_9_t n_wl_89_9_t n_wl_90_9_t n_wl_91_9_t n_wl_92_9_t n_wl_93_9_t n_wl_94_9_t n_wl_95_9_t
+ n_wl_96_9_t n_wl_97_9_t n_wl_98_9_t n_wl_99_9_t n_wl_100_9_t n_wl_101_9_t n_wl_102_9_t n_wl_103_9_t n_wl_104_9_t n_wl_105_9_t n_wl_106_9_t n_wl_107_9_t n_wl_108_9_t n_wl_109_9_t n_wl_110_9_t n_wl_111_9_t
+ n_wl_112_9_t n_wl_113_9_t n_wl_114_9_t n_wl_115_9_t n_wl_116_9_t n_wl_117_9_t n_wl_118_9_t n_wl_119_9_t n_wl_120_9_t n_wl_121_9_t n_wl_122_9_t n_wl_123_9_t n_wl_124_9_t n_wl_125_9_t n_wl_126_9_t n_wl_127_9_t
+ n_wl_128_9_t n_wl_129_9_t n_wl_130_9_t n_wl_131_9_t n_wl_132_9_t n_wl_133_9_t n_wl_134_9_t n_wl_135_9_t n_wl_136_9_t n_wl_137_9_t n_wl_138_9_t n_wl_139_9_t n_wl_140_9_t n_wl_141_9_t n_wl_142_9_t n_wl_143_9_t
+ n_wl_144_9_t n_wl_145_9_t n_wl_146_9_t n_wl_147_9_t n_wl_148_9_t n_wl_149_9_t n_wl_150_9_t n_wl_151_9_t n_wl_152_9_t n_wl_153_9_t n_wl_154_9_t n_wl_155_9_t n_wl_156_9_t n_wl_157_9_t n_wl_158_9_t n_wl_159_9_t
+ n_wl_160_9_t n_wl_161_9_t n_wl_162_9_t n_wl_163_9_t n_wl_164_9_t n_wl_165_9_t n_wl_166_9_t n_wl_167_9_t n_wl_168_9_t n_wl_169_9_t n_wl_170_9_t n_wl_171_9_t n_wl_172_9_t n_wl_173_9_t n_wl_174_9_t n_wl_175_9_t
+ n_wl_176_9_t n_wl_177_9_t n_wl_178_9_t n_wl_179_9_t n_wl_180_9_t n_wl_181_9_t n_wl_182_9_t n_wl_183_9_t n_wl_184_9_t n_wl_185_9_t n_wl_186_9_t n_wl_187_9_t n_wl_188_9_t n_wl_189_9_t n_wl_190_9_t n_wl_191_9_t
+ n_wl_192_9_t n_wl_193_9_t n_wl_194_9_t n_wl_195_9_t n_wl_196_9_t n_wl_197_9_t n_wl_198_9_t n_wl_199_9_t n_wl_200_9_t n_wl_201_9_t n_wl_202_9_t n_wl_203_9_t n_wl_204_9_t n_wl_205_9_t n_wl_206_9_t n_wl_207_9_t
+ n_wl_208_9_t n_wl_209_9_t n_wl_210_9_t n_wl_211_9_t n_wl_212_9_t n_wl_213_9_t n_wl_214_9_t n_wl_215_9_t n_wl_216_9_t n_wl_217_9_t n_wl_218_9_t n_wl_219_9_t n_wl_220_9_t n_wl_221_9_t n_wl_222_9_t n_wl_223_9_t
+ n_wl_224_9_t n_wl_225_9_t n_wl_226_9_t n_wl_227_9_t n_wl_228_9_t n_wl_229_9_t n_wl_230_9_t n_wl_231_9_t n_wl_232_9_t n_wl_233_9_t n_wl_234_9_t n_wl_235_9_t n_wl_236_9_t n_wl_237_9_t n_wl_238_9_t n_wl_239_9_t
+ n_wl_240_9_t n_wl_241_9_t n_wl_242_9_t n_wl_243_9_t n_wl_244_9_t n_wl_245_9_t n_wl_246_9_t n_wl_247_9_t n_wl_248_9_t n_wl_249_9_t n_wl_250_9_t n_wl_251_9_t n_wl_252_9_t n_wl_253_9_t n_wl_254_9_t n_wl_255_9_t
+ blprechn_8 wd_8 wrena_8 wrenan_8 sae_8 dout_8
+ yseln_1_8 yseln_2_8 yseln_3_8 yseln_4_8 ysel_1_8 ysel_2_8 ysel_3_8 ysel_4_8
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_9_t n_wl_33_9_t n_wl_34_9_t n_wl_35_9_t n_wl_36_9_t n_wl_37_9_t n_wl_38_9_t n_wl_39_9_t n_wl_40_9_t n_wl_41_9_t n_wl_42_9_t n_wl_43_9_t n_wl_44_9_t n_wl_45_9_t n_wl_46_9_t n_wl_47_9_t
+ n_wl_48_9_t n_wl_49_9_t n_wl_50_9_t n_wl_51_9_t n_wl_52_9_t n_wl_53_9_t n_wl_54_9_t n_wl_55_9_t n_wl_56_9_t n_wl_57_9_t n_wl_58_9_t n_wl_59_9_t n_wl_60_9_t n_wl_61_9_t n_wl_62_9_t n_wl_63_9_t
+ n_wl_64_9_t n_wl_65_9_t n_wl_66_9_t n_wl_67_9_t n_wl_68_9_t n_wl_69_9_t n_wl_70_9_t n_wl_71_9_t n_wl_72_9_t n_wl_73_9_t n_wl_74_9_t n_wl_75_9_t n_wl_76_9_t n_wl_77_9_t n_wl_78_9_t n_wl_79_9_t
+ n_wl_80_9_t n_wl_81_9_t n_wl_82_9_t n_wl_83_9_t n_wl_84_9_t n_wl_85_9_t n_wl_86_9_t n_wl_87_9_t n_wl_88_9_t n_wl_89_9_t n_wl_90_9_t n_wl_91_9_t n_wl_92_9_t n_wl_93_9_t n_wl_94_9_t n_wl_95_9_t
+ n_wl_96_9_t n_wl_97_9_t n_wl_98_9_t n_wl_99_9_t n_wl_100_9_t n_wl_101_9_t n_wl_102_9_t n_wl_103_9_t n_wl_104_9_t n_wl_105_9_t n_wl_106_9_t n_wl_107_9_t n_wl_108_9_t n_wl_109_9_t n_wl_110_9_t n_wl_111_9_t
+ n_wl_112_9_t n_wl_113_9_t n_wl_114_9_t n_wl_115_9_t n_wl_116_9_t n_wl_117_9_t n_wl_118_9_t n_wl_119_9_t n_wl_120_9_t n_wl_121_9_t n_wl_122_9_t n_wl_123_9_t n_wl_124_9_t n_wl_125_9_t n_wl_126_9_t n_wl_127_9_t
+ n_wl_128_9_t n_wl_129_9_t n_wl_130_9_t n_wl_131_9_t n_wl_132_9_t n_wl_133_9_t n_wl_134_9_t n_wl_135_9_t n_wl_136_9_t n_wl_137_9_t n_wl_138_9_t n_wl_139_9_t n_wl_140_9_t n_wl_141_9_t n_wl_142_9_t n_wl_143_9_t
+ n_wl_144_9_t n_wl_145_9_t n_wl_146_9_t n_wl_147_9_t n_wl_148_9_t n_wl_149_9_t n_wl_150_9_t n_wl_151_9_t n_wl_152_9_t n_wl_153_9_t n_wl_154_9_t n_wl_155_9_t n_wl_156_9_t n_wl_157_9_t n_wl_158_9_t n_wl_159_9_t
+ n_wl_160_9_t n_wl_161_9_t n_wl_162_9_t n_wl_163_9_t n_wl_164_9_t n_wl_165_9_t n_wl_166_9_t n_wl_167_9_t n_wl_168_9_t n_wl_169_9_t n_wl_170_9_t n_wl_171_9_t n_wl_172_9_t n_wl_173_9_t n_wl_174_9_t n_wl_175_9_t
+ n_wl_176_9_t n_wl_177_9_t n_wl_178_9_t n_wl_179_9_t n_wl_180_9_t n_wl_181_9_t n_wl_182_9_t n_wl_183_9_t n_wl_184_9_t n_wl_185_9_t n_wl_186_9_t n_wl_187_9_t n_wl_188_9_t n_wl_189_9_t n_wl_190_9_t n_wl_191_9_t
+ n_wl_192_9_t n_wl_193_9_t n_wl_194_9_t n_wl_195_9_t n_wl_196_9_t n_wl_197_9_t n_wl_198_9_t n_wl_199_9_t n_wl_200_9_t n_wl_201_9_t n_wl_202_9_t n_wl_203_9_t n_wl_204_9_t n_wl_205_9_t n_wl_206_9_t n_wl_207_9_t
+ n_wl_208_9_t n_wl_209_9_t n_wl_210_9_t n_wl_211_9_t n_wl_212_9_t n_wl_213_9_t n_wl_214_9_t n_wl_215_9_t n_wl_216_9_t n_wl_217_9_t n_wl_218_9_t n_wl_219_9_t n_wl_220_9_t n_wl_221_9_t n_wl_222_9_t n_wl_223_9_t
+ n_wl_224_9_t n_wl_225_9_t n_wl_226_9_t n_wl_227_9_t n_wl_228_9_t n_wl_229_9_t n_wl_230_9_t n_wl_231_9_t n_wl_232_9_t n_wl_233_9_t n_wl_234_9_t n_wl_235_9_t n_wl_236_9_t n_wl_237_9_t n_wl_238_9_t n_wl_239_9_t
+ n_wl_240_9_t n_wl_241_9_t n_wl_242_9_t n_wl_243_9_t n_wl_244_9_t n_wl_245_9_t n_wl_246_9_t n_wl_247_9_t n_wl_248_9_t n_wl_249_9_t n_wl_250_9_t n_wl_251_9_t n_wl_252_9_t n_wl_253_9_t n_wl_254_9_t n_wl_255_9_t
+ n_wl_0_10_t n_wl_1_10_t n_wl_2_10_t n_wl_3_10_t n_wl_4_10_t n_wl_5_10_t n_wl_6_10_t n_wl_7_10_t n_wl_8_10_t n_wl_9_10_t n_wl_10_10_t n_wl_11_10_t n_wl_12_10_t n_wl_13_10_t n_wl_14_10_t n_wl_15_10_t
+ n_wl_16_10_t n_wl_17_10_t n_wl_18_10_t n_wl_19_10_t n_wl_20_10_t n_wl_21_10_t n_wl_22_10_t n_wl_23_10_t n_wl_24_10_t n_wl_25_10_t n_wl_26_10_t n_wl_27_10_t n_wl_28_10_t n_wl_29_10_t n_wl_30_10_t n_wl_31_10_t
+ n_wl_32_10_t n_wl_33_10_t n_wl_34_10_t n_wl_35_10_t n_wl_36_10_t n_wl_37_10_t n_wl_38_10_t n_wl_39_10_t n_wl_40_10_t n_wl_41_10_t n_wl_42_10_t n_wl_43_10_t n_wl_44_10_t n_wl_45_10_t n_wl_46_10_t n_wl_47_10_t
+ n_wl_48_10_t n_wl_49_10_t n_wl_50_10_t n_wl_51_10_t n_wl_52_10_t n_wl_53_10_t n_wl_54_10_t n_wl_55_10_t n_wl_56_10_t n_wl_57_10_t n_wl_58_10_t n_wl_59_10_t n_wl_60_10_t n_wl_61_10_t n_wl_62_10_t n_wl_63_10_t
+ n_wl_64_10_t n_wl_65_10_t n_wl_66_10_t n_wl_67_10_t n_wl_68_10_t n_wl_69_10_t n_wl_70_10_t n_wl_71_10_t n_wl_72_10_t n_wl_73_10_t n_wl_74_10_t n_wl_75_10_t n_wl_76_10_t n_wl_77_10_t n_wl_78_10_t n_wl_79_10_t
+ n_wl_80_10_t n_wl_81_10_t n_wl_82_10_t n_wl_83_10_t n_wl_84_10_t n_wl_85_10_t n_wl_86_10_t n_wl_87_10_t n_wl_88_10_t n_wl_89_10_t n_wl_90_10_t n_wl_91_10_t n_wl_92_10_t n_wl_93_10_t n_wl_94_10_t n_wl_95_10_t
+ n_wl_96_10_t n_wl_97_10_t n_wl_98_10_t n_wl_99_10_t n_wl_100_10_t n_wl_101_10_t n_wl_102_10_t n_wl_103_10_t n_wl_104_10_t n_wl_105_10_t n_wl_106_10_t n_wl_107_10_t n_wl_108_10_t n_wl_109_10_t n_wl_110_10_t n_wl_111_10_t
+ n_wl_112_10_t n_wl_113_10_t n_wl_114_10_t n_wl_115_10_t n_wl_116_10_t n_wl_117_10_t n_wl_118_10_t n_wl_119_10_t n_wl_120_10_t n_wl_121_10_t n_wl_122_10_t n_wl_123_10_t n_wl_124_10_t n_wl_125_10_t n_wl_126_10_t n_wl_127_10_t
+ n_wl_128_10_t n_wl_129_10_t n_wl_130_10_t n_wl_131_10_t n_wl_132_10_t n_wl_133_10_t n_wl_134_10_t n_wl_135_10_t n_wl_136_10_t n_wl_137_10_t n_wl_138_10_t n_wl_139_10_t n_wl_140_10_t n_wl_141_10_t n_wl_142_10_t n_wl_143_10_t
+ n_wl_144_10_t n_wl_145_10_t n_wl_146_10_t n_wl_147_10_t n_wl_148_10_t n_wl_149_10_t n_wl_150_10_t n_wl_151_10_t n_wl_152_10_t n_wl_153_10_t n_wl_154_10_t n_wl_155_10_t n_wl_156_10_t n_wl_157_10_t n_wl_158_10_t n_wl_159_10_t
+ n_wl_160_10_t n_wl_161_10_t n_wl_162_10_t n_wl_163_10_t n_wl_164_10_t n_wl_165_10_t n_wl_166_10_t n_wl_167_10_t n_wl_168_10_t n_wl_169_10_t n_wl_170_10_t n_wl_171_10_t n_wl_172_10_t n_wl_173_10_t n_wl_174_10_t n_wl_175_10_t
+ n_wl_176_10_t n_wl_177_10_t n_wl_178_10_t n_wl_179_10_t n_wl_180_10_t n_wl_181_10_t n_wl_182_10_t n_wl_183_10_t n_wl_184_10_t n_wl_185_10_t n_wl_186_10_t n_wl_187_10_t n_wl_188_10_t n_wl_189_10_t n_wl_190_10_t n_wl_191_10_t
+ n_wl_192_10_t n_wl_193_10_t n_wl_194_10_t n_wl_195_10_t n_wl_196_10_t n_wl_197_10_t n_wl_198_10_t n_wl_199_10_t n_wl_200_10_t n_wl_201_10_t n_wl_202_10_t n_wl_203_10_t n_wl_204_10_t n_wl_205_10_t n_wl_206_10_t n_wl_207_10_t
+ n_wl_208_10_t n_wl_209_10_t n_wl_210_10_t n_wl_211_10_t n_wl_212_10_t n_wl_213_10_t n_wl_214_10_t n_wl_215_10_t n_wl_216_10_t n_wl_217_10_t n_wl_218_10_t n_wl_219_10_t n_wl_220_10_t n_wl_221_10_t n_wl_222_10_t n_wl_223_10_t
+ n_wl_224_10_t n_wl_225_10_t n_wl_226_10_t n_wl_227_10_t n_wl_228_10_t n_wl_229_10_t n_wl_230_10_t n_wl_231_10_t n_wl_232_10_t n_wl_233_10_t n_wl_234_10_t n_wl_235_10_t n_wl_236_10_t n_wl_237_10_t n_wl_238_10_t n_wl_239_10_t
+ n_wl_240_10_t n_wl_241_10_t n_wl_242_10_t n_wl_243_10_t n_wl_244_10_t n_wl_245_10_t n_wl_246_10_t n_wl_247_10_t n_wl_248_10_t n_wl_249_10_t n_wl_250_10_t n_wl_251_10_t n_wl_252_10_t n_wl_253_10_t n_wl_254_10_t n_wl_255_10_t
+ blprechn_9 wd_9 wrena_9 wrenan_9 sae_9 dout_9
+ yseln_1_9 yseln_2_9 yseln_3_9 yseln_4_9 ysel_1_9 ysel_2_9 ysel_3_9 ysel_4_9
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_10_t n_wl_33_10_t n_wl_34_10_t n_wl_35_10_t n_wl_36_10_t n_wl_37_10_t n_wl_38_10_t n_wl_39_10_t n_wl_40_10_t n_wl_41_10_t n_wl_42_10_t n_wl_43_10_t n_wl_44_10_t n_wl_45_10_t n_wl_46_10_t n_wl_47_10_t
+ n_wl_48_10_t n_wl_49_10_t n_wl_50_10_t n_wl_51_10_t n_wl_52_10_t n_wl_53_10_t n_wl_54_10_t n_wl_55_10_t n_wl_56_10_t n_wl_57_10_t n_wl_58_10_t n_wl_59_10_t n_wl_60_10_t n_wl_61_10_t n_wl_62_10_t n_wl_63_10_t
+ n_wl_64_10_t n_wl_65_10_t n_wl_66_10_t n_wl_67_10_t n_wl_68_10_t n_wl_69_10_t n_wl_70_10_t n_wl_71_10_t n_wl_72_10_t n_wl_73_10_t n_wl_74_10_t n_wl_75_10_t n_wl_76_10_t n_wl_77_10_t n_wl_78_10_t n_wl_79_10_t
+ n_wl_80_10_t n_wl_81_10_t n_wl_82_10_t n_wl_83_10_t n_wl_84_10_t n_wl_85_10_t n_wl_86_10_t n_wl_87_10_t n_wl_88_10_t n_wl_89_10_t n_wl_90_10_t n_wl_91_10_t n_wl_92_10_t n_wl_93_10_t n_wl_94_10_t n_wl_95_10_t
+ n_wl_96_10_t n_wl_97_10_t n_wl_98_10_t n_wl_99_10_t n_wl_100_10_t n_wl_101_10_t n_wl_102_10_t n_wl_103_10_t n_wl_104_10_t n_wl_105_10_t n_wl_106_10_t n_wl_107_10_t n_wl_108_10_t n_wl_109_10_t n_wl_110_10_t n_wl_111_10_t
+ n_wl_112_10_t n_wl_113_10_t n_wl_114_10_t n_wl_115_10_t n_wl_116_10_t n_wl_117_10_t n_wl_118_10_t n_wl_119_10_t n_wl_120_10_t n_wl_121_10_t n_wl_122_10_t n_wl_123_10_t n_wl_124_10_t n_wl_125_10_t n_wl_126_10_t n_wl_127_10_t
+ n_wl_128_10_t n_wl_129_10_t n_wl_130_10_t n_wl_131_10_t n_wl_132_10_t n_wl_133_10_t n_wl_134_10_t n_wl_135_10_t n_wl_136_10_t n_wl_137_10_t n_wl_138_10_t n_wl_139_10_t n_wl_140_10_t n_wl_141_10_t n_wl_142_10_t n_wl_143_10_t
+ n_wl_144_10_t n_wl_145_10_t n_wl_146_10_t n_wl_147_10_t n_wl_148_10_t n_wl_149_10_t n_wl_150_10_t n_wl_151_10_t n_wl_152_10_t n_wl_153_10_t n_wl_154_10_t n_wl_155_10_t n_wl_156_10_t n_wl_157_10_t n_wl_158_10_t n_wl_159_10_t
+ n_wl_160_10_t n_wl_161_10_t n_wl_162_10_t n_wl_163_10_t n_wl_164_10_t n_wl_165_10_t n_wl_166_10_t n_wl_167_10_t n_wl_168_10_t n_wl_169_10_t n_wl_170_10_t n_wl_171_10_t n_wl_172_10_t n_wl_173_10_t n_wl_174_10_t n_wl_175_10_t
+ n_wl_176_10_t n_wl_177_10_t n_wl_178_10_t n_wl_179_10_t n_wl_180_10_t n_wl_181_10_t n_wl_182_10_t n_wl_183_10_t n_wl_184_10_t n_wl_185_10_t n_wl_186_10_t n_wl_187_10_t n_wl_188_10_t n_wl_189_10_t n_wl_190_10_t n_wl_191_10_t
+ n_wl_192_10_t n_wl_193_10_t n_wl_194_10_t n_wl_195_10_t n_wl_196_10_t n_wl_197_10_t n_wl_198_10_t n_wl_199_10_t n_wl_200_10_t n_wl_201_10_t n_wl_202_10_t n_wl_203_10_t n_wl_204_10_t n_wl_205_10_t n_wl_206_10_t n_wl_207_10_t
+ n_wl_208_10_t n_wl_209_10_t n_wl_210_10_t n_wl_211_10_t n_wl_212_10_t n_wl_213_10_t n_wl_214_10_t n_wl_215_10_t n_wl_216_10_t n_wl_217_10_t n_wl_218_10_t n_wl_219_10_t n_wl_220_10_t n_wl_221_10_t n_wl_222_10_t n_wl_223_10_t
+ n_wl_224_10_t n_wl_225_10_t n_wl_226_10_t n_wl_227_10_t n_wl_228_10_t n_wl_229_10_t n_wl_230_10_t n_wl_231_10_t n_wl_232_10_t n_wl_233_10_t n_wl_234_10_t n_wl_235_10_t n_wl_236_10_t n_wl_237_10_t n_wl_238_10_t n_wl_239_10_t
+ n_wl_240_10_t n_wl_241_10_t n_wl_242_10_t n_wl_243_10_t n_wl_244_10_t n_wl_245_10_t n_wl_246_10_t n_wl_247_10_t n_wl_248_10_t n_wl_249_10_t n_wl_250_10_t n_wl_251_10_t n_wl_252_10_t n_wl_253_10_t n_wl_254_10_t n_wl_255_10_t
+ n_wl_0_11_t n_wl_1_11_t n_wl_2_11_t n_wl_3_11_t n_wl_4_11_t n_wl_5_11_t n_wl_6_11_t n_wl_7_11_t n_wl_8_11_t n_wl_9_11_t n_wl_10_11_t n_wl_11_11_t n_wl_12_11_t n_wl_13_11_t n_wl_14_11_t n_wl_15_11_t
+ n_wl_16_11_t n_wl_17_11_t n_wl_18_11_t n_wl_19_11_t n_wl_20_11_t n_wl_21_11_t n_wl_22_11_t n_wl_23_11_t n_wl_24_11_t n_wl_25_11_t n_wl_26_11_t n_wl_27_11_t n_wl_28_11_t n_wl_29_11_t n_wl_30_11_t n_wl_31_11_t
+ n_wl_32_11_t n_wl_33_11_t n_wl_34_11_t n_wl_35_11_t n_wl_36_11_t n_wl_37_11_t n_wl_38_11_t n_wl_39_11_t n_wl_40_11_t n_wl_41_11_t n_wl_42_11_t n_wl_43_11_t n_wl_44_11_t n_wl_45_11_t n_wl_46_11_t n_wl_47_11_t
+ n_wl_48_11_t n_wl_49_11_t n_wl_50_11_t n_wl_51_11_t n_wl_52_11_t n_wl_53_11_t n_wl_54_11_t n_wl_55_11_t n_wl_56_11_t n_wl_57_11_t n_wl_58_11_t n_wl_59_11_t n_wl_60_11_t n_wl_61_11_t n_wl_62_11_t n_wl_63_11_t
+ n_wl_64_11_t n_wl_65_11_t n_wl_66_11_t n_wl_67_11_t n_wl_68_11_t n_wl_69_11_t n_wl_70_11_t n_wl_71_11_t n_wl_72_11_t n_wl_73_11_t n_wl_74_11_t n_wl_75_11_t n_wl_76_11_t n_wl_77_11_t n_wl_78_11_t n_wl_79_11_t
+ n_wl_80_11_t n_wl_81_11_t n_wl_82_11_t n_wl_83_11_t n_wl_84_11_t n_wl_85_11_t n_wl_86_11_t n_wl_87_11_t n_wl_88_11_t n_wl_89_11_t n_wl_90_11_t n_wl_91_11_t n_wl_92_11_t n_wl_93_11_t n_wl_94_11_t n_wl_95_11_t
+ n_wl_96_11_t n_wl_97_11_t n_wl_98_11_t n_wl_99_11_t n_wl_100_11_t n_wl_101_11_t n_wl_102_11_t n_wl_103_11_t n_wl_104_11_t n_wl_105_11_t n_wl_106_11_t n_wl_107_11_t n_wl_108_11_t n_wl_109_11_t n_wl_110_11_t n_wl_111_11_t
+ n_wl_112_11_t n_wl_113_11_t n_wl_114_11_t n_wl_115_11_t n_wl_116_11_t n_wl_117_11_t n_wl_118_11_t n_wl_119_11_t n_wl_120_11_t n_wl_121_11_t n_wl_122_11_t n_wl_123_11_t n_wl_124_11_t n_wl_125_11_t n_wl_126_11_t n_wl_127_11_t
+ n_wl_128_11_t n_wl_129_11_t n_wl_130_11_t n_wl_131_11_t n_wl_132_11_t n_wl_133_11_t n_wl_134_11_t n_wl_135_11_t n_wl_136_11_t n_wl_137_11_t n_wl_138_11_t n_wl_139_11_t n_wl_140_11_t n_wl_141_11_t n_wl_142_11_t n_wl_143_11_t
+ n_wl_144_11_t n_wl_145_11_t n_wl_146_11_t n_wl_147_11_t n_wl_148_11_t n_wl_149_11_t n_wl_150_11_t n_wl_151_11_t n_wl_152_11_t n_wl_153_11_t n_wl_154_11_t n_wl_155_11_t n_wl_156_11_t n_wl_157_11_t n_wl_158_11_t n_wl_159_11_t
+ n_wl_160_11_t n_wl_161_11_t n_wl_162_11_t n_wl_163_11_t n_wl_164_11_t n_wl_165_11_t n_wl_166_11_t n_wl_167_11_t n_wl_168_11_t n_wl_169_11_t n_wl_170_11_t n_wl_171_11_t n_wl_172_11_t n_wl_173_11_t n_wl_174_11_t n_wl_175_11_t
+ n_wl_176_11_t n_wl_177_11_t n_wl_178_11_t n_wl_179_11_t n_wl_180_11_t n_wl_181_11_t n_wl_182_11_t n_wl_183_11_t n_wl_184_11_t n_wl_185_11_t n_wl_186_11_t n_wl_187_11_t n_wl_188_11_t n_wl_189_11_t n_wl_190_11_t n_wl_191_11_t
+ n_wl_192_11_t n_wl_193_11_t n_wl_194_11_t n_wl_195_11_t n_wl_196_11_t n_wl_197_11_t n_wl_198_11_t n_wl_199_11_t n_wl_200_11_t n_wl_201_11_t n_wl_202_11_t n_wl_203_11_t n_wl_204_11_t n_wl_205_11_t n_wl_206_11_t n_wl_207_11_t
+ n_wl_208_11_t n_wl_209_11_t n_wl_210_11_t n_wl_211_11_t n_wl_212_11_t n_wl_213_11_t n_wl_214_11_t n_wl_215_11_t n_wl_216_11_t n_wl_217_11_t n_wl_218_11_t n_wl_219_11_t n_wl_220_11_t n_wl_221_11_t n_wl_222_11_t n_wl_223_11_t
+ n_wl_224_11_t n_wl_225_11_t n_wl_226_11_t n_wl_227_11_t n_wl_228_11_t n_wl_229_11_t n_wl_230_11_t n_wl_231_11_t n_wl_232_11_t n_wl_233_11_t n_wl_234_11_t n_wl_235_11_t n_wl_236_11_t n_wl_237_11_t n_wl_238_11_t n_wl_239_11_t
+ n_wl_240_11_t n_wl_241_11_t n_wl_242_11_t n_wl_243_11_t n_wl_244_11_t n_wl_245_11_t n_wl_246_11_t n_wl_247_11_t n_wl_248_11_t n_wl_249_11_t n_wl_250_11_t n_wl_251_11_t n_wl_252_11_t n_wl_253_11_t n_wl_254_11_t n_wl_255_11_t
+ blprechn_10 wd_10 wrena_10 wrenan_10 sae_10 dout_10
+ yseln_1_10 yseln_2_10 yseln_3_10 yseln_4_10 ysel_1_10 ysel_2_10 ysel_3_10 ysel_4_10
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_11_t n_wl_33_11_t n_wl_34_11_t n_wl_35_11_t n_wl_36_11_t n_wl_37_11_t n_wl_38_11_t n_wl_39_11_t n_wl_40_11_t n_wl_41_11_t n_wl_42_11_t n_wl_43_11_t n_wl_44_11_t n_wl_45_11_t n_wl_46_11_t n_wl_47_11_t
+ n_wl_48_11_t n_wl_49_11_t n_wl_50_11_t n_wl_51_11_t n_wl_52_11_t n_wl_53_11_t n_wl_54_11_t n_wl_55_11_t n_wl_56_11_t n_wl_57_11_t n_wl_58_11_t n_wl_59_11_t n_wl_60_11_t n_wl_61_11_t n_wl_62_11_t n_wl_63_11_t
+ n_wl_64_11_t n_wl_65_11_t n_wl_66_11_t n_wl_67_11_t n_wl_68_11_t n_wl_69_11_t n_wl_70_11_t n_wl_71_11_t n_wl_72_11_t n_wl_73_11_t n_wl_74_11_t n_wl_75_11_t n_wl_76_11_t n_wl_77_11_t n_wl_78_11_t n_wl_79_11_t
+ n_wl_80_11_t n_wl_81_11_t n_wl_82_11_t n_wl_83_11_t n_wl_84_11_t n_wl_85_11_t n_wl_86_11_t n_wl_87_11_t n_wl_88_11_t n_wl_89_11_t n_wl_90_11_t n_wl_91_11_t n_wl_92_11_t n_wl_93_11_t n_wl_94_11_t n_wl_95_11_t
+ n_wl_96_11_t n_wl_97_11_t n_wl_98_11_t n_wl_99_11_t n_wl_100_11_t n_wl_101_11_t n_wl_102_11_t n_wl_103_11_t n_wl_104_11_t n_wl_105_11_t n_wl_106_11_t n_wl_107_11_t n_wl_108_11_t n_wl_109_11_t n_wl_110_11_t n_wl_111_11_t
+ n_wl_112_11_t n_wl_113_11_t n_wl_114_11_t n_wl_115_11_t n_wl_116_11_t n_wl_117_11_t n_wl_118_11_t n_wl_119_11_t n_wl_120_11_t n_wl_121_11_t n_wl_122_11_t n_wl_123_11_t n_wl_124_11_t n_wl_125_11_t n_wl_126_11_t n_wl_127_11_t
+ n_wl_128_11_t n_wl_129_11_t n_wl_130_11_t n_wl_131_11_t n_wl_132_11_t n_wl_133_11_t n_wl_134_11_t n_wl_135_11_t n_wl_136_11_t n_wl_137_11_t n_wl_138_11_t n_wl_139_11_t n_wl_140_11_t n_wl_141_11_t n_wl_142_11_t n_wl_143_11_t
+ n_wl_144_11_t n_wl_145_11_t n_wl_146_11_t n_wl_147_11_t n_wl_148_11_t n_wl_149_11_t n_wl_150_11_t n_wl_151_11_t n_wl_152_11_t n_wl_153_11_t n_wl_154_11_t n_wl_155_11_t n_wl_156_11_t n_wl_157_11_t n_wl_158_11_t n_wl_159_11_t
+ n_wl_160_11_t n_wl_161_11_t n_wl_162_11_t n_wl_163_11_t n_wl_164_11_t n_wl_165_11_t n_wl_166_11_t n_wl_167_11_t n_wl_168_11_t n_wl_169_11_t n_wl_170_11_t n_wl_171_11_t n_wl_172_11_t n_wl_173_11_t n_wl_174_11_t n_wl_175_11_t
+ n_wl_176_11_t n_wl_177_11_t n_wl_178_11_t n_wl_179_11_t n_wl_180_11_t n_wl_181_11_t n_wl_182_11_t n_wl_183_11_t n_wl_184_11_t n_wl_185_11_t n_wl_186_11_t n_wl_187_11_t n_wl_188_11_t n_wl_189_11_t n_wl_190_11_t n_wl_191_11_t
+ n_wl_192_11_t n_wl_193_11_t n_wl_194_11_t n_wl_195_11_t n_wl_196_11_t n_wl_197_11_t n_wl_198_11_t n_wl_199_11_t n_wl_200_11_t n_wl_201_11_t n_wl_202_11_t n_wl_203_11_t n_wl_204_11_t n_wl_205_11_t n_wl_206_11_t n_wl_207_11_t
+ n_wl_208_11_t n_wl_209_11_t n_wl_210_11_t n_wl_211_11_t n_wl_212_11_t n_wl_213_11_t n_wl_214_11_t n_wl_215_11_t n_wl_216_11_t n_wl_217_11_t n_wl_218_11_t n_wl_219_11_t n_wl_220_11_t n_wl_221_11_t n_wl_222_11_t n_wl_223_11_t
+ n_wl_224_11_t n_wl_225_11_t n_wl_226_11_t n_wl_227_11_t n_wl_228_11_t n_wl_229_11_t n_wl_230_11_t n_wl_231_11_t n_wl_232_11_t n_wl_233_11_t n_wl_234_11_t n_wl_235_11_t n_wl_236_11_t n_wl_237_11_t n_wl_238_11_t n_wl_239_11_t
+ n_wl_240_11_t n_wl_241_11_t n_wl_242_11_t n_wl_243_11_t n_wl_244_11_t n_wl_245_11_t n_wl_246_11_t n_wl_247_11_t n_wl_248_11_t n_wl_249_11_t n_wl_250_11_t n_wl_251_11_t n_wl_252_11_t n_wl_253_11_t n_wl_254_11_t n_wl_255_11_t
+ n_wl_0_12_t n_wl_1_12_t n_wl_2_12_t n_wl_3_12_t n_wl_4_12_t n_wl_5_12_t n_wl_6_12_t n_wl_7_12_t n_wl_8_12_t n_wl_9_12_t n_wl_10_12_t n_wl_11_12_t n_wl_12_12_t n_wl_13_12_t n_wl_14_12_t n_wl_15_12_t
+ n_wl_16_12_t n_wl_17_12_t n_wl_18_12_t n_wl_19_12_t n_wl_20_12_t n_wl_21_12_t n_wl_22_12_t n_wl_23_12_t n_wl_24_12_t n_wl_25_12_t n_wl_26_12_t n_wl_27_12_t n_wl_28_12_t n_wl_29_12_t n_wl_30_12_t n_wl_31_12_t
+ n_wl_32_12_t n_wl_33_12_t n_wl_34_12_t n_wl_35_12_t n_wl_36_12_t n_wl_37_12_t n_wl_38_12_t n_wl_39_12_t n_wl_40_12_t n_wl_41_12_t n_wl_42_12_t n_wl_43_12_t n_wl_44_12_t n_wl_45_12_t n_wl_46_12_t n_wl_47_12_t
+ n_wl_48_12_t n_wl_49_12_t n_wl_50_12_t n_wl_51_12_t n_wl_52_12_t n_wl_53_12_t n_wl_54_12_t n_wl_55_12_t n_wl_56_12_t n_wl_57_12_t n_wl_58_12_t n_wl_59_12_t n_wl_60_12_t n_wl_61_12_t n_wl_62_12_t n_wl_63_12_t
+ n_wl_64_12_t n_wl_65_12_t n_wl_66_12_t n_wl_67_12_t n_wl_68_12_t n_wl_69_12_t n_wl_70_12_t n_wl_71_12_t n_wl_72_12_t n_wl_73_12_t n_wl_74_12_t n_wl_75_12_t n_wl_76_12_t n_wl_77_12_t n_wl_78_12_t n_wl_79_12_t
+ n_wl_80_12_t n_wl_81_12_t n_wl_82_12_t n_wl_83_12_t n_wl_84_12_t n_wl_85_12_t n_wl_86_12_t n_wl_87_12_t n_wl_88_12_t n_wl_89_12_t n_wl_90_12_t n_wl_91_12_t n_wl_92_12_t n_wl_93_12_t n_wl_94_12_t n_wl_95_12_t
+ n_wl_96_12_t n_wl_97_12_t n_wl_98_12_t n_wl_99_12_t n_wl_100_12_t n_wl_101_12_t n_wl_102_12_t n_wl_103_12_t n_wl_104_12_t n_wl_105_12_t n_wl_106_12_t n_wl_107_12_t n_wl_108_12_t n_wl_109_12_t n_wl_110_12_t n_wl_111_12_t
+ n_wl_112_12_t n_wl_113_12_t n_wl_114_12_t n_wl_115_12_t n_wl_116_12_t n_wl_117_12_t n_wl_118_12_t n_wl_119_12_t n_wl_120_12_t n_wl_121_12_t n_wl_122_12_t n_wl_123_12_t n_wl_124_12_t n_wl_125_12_t n_wl_126_12_t n_wl_127_12_t
+ n_wl_128_12_t n_wl_129_12_t n_wl_130_12_t n_wl_131_12_t n_wl_132_12_t n_wl_133_12_t n_wl_134_12_t n_wl_135_12_t n_wl_136_12_t n_wl_137_12_t n_wl_138_12_t n_wl_139_12_t n_wl_140_12_t n_wl_141_12_t n_wl_142_12_t n_wl_143_12_t
+ n_wl_144_12_t n_wl_145_12_t n_wl_146_12_t n_wl_147_12_t n_wl_148_12_t n_wl_149_12_t n_wl_150_12_t n_wl_151_12_t n_wl_152_12_t n_wl_153_12_t n_wl_154_12_t n_wl_155_12_t n_wl_156_12_t n_wl_157_12_t n_wl_158_12_t n_wl_159_12_t
+ n_wl_160_12_t n_wl_161_12_t n_wl_162_12_t n_wl_163_12_t n_wl_164_12_t n_wl_165_12_t n_wl_166_12_t n_wl_167_12_t n_wl_168_12_t n_wl_169_12_t n_wl_170_12_t n_wl_171_12_t n_wl_172_12_t n_wl_173_12_t n_wl_174_12_t n_wl_175_12_t
+ n_wl_176_12_t n_wl_177_12_t n_wl_178_12_t n_wl_179_12_t n_wl_180_12_t n_wl_181_12_t n_wl_182_12_t n_wl_183_12_t n_wl_184_12_t n_wl_185_12_t n_wl_186_12_t n_wl_187_12_t n_wl_188_12_t n_wl_189_12_t n_wl_190_12_t n_wl_191_12_t
+ n_wl_192_12_t n_wl_193_12_t n_wl_194_12_t n_wl_195_12_t n_wl_196_12_t n_wl_197_12_t n_wl_198_12_t n_wl_199_12_t n_wl_200_12_t n_wl_201_12_t n_wl_202_12_t n_wl_203_12_t n_wl_204_12_t n_wl_205_12_t n_wl_206_12_t n_wl_207_12_t
+ n_wl_208_12_t n_wl_209_12_t n_wl_210_12_t n_wl_211_12_t n_wl_212_12_t n_wl_213_12_t n_wl_214_12_t n_wl_215_12_t n_wl_216_12_t n_wl_217_12_t n_wl_218_12_t n_wl_219_12_t n_wl_220_12_t n_wl_221_12_t n_wl_222_12_t n_wl_223_12_t
+ n_wl_224_12_t n_wl_225_12_t n_wl_226_12_t n_wl_227_12_t n_wl_228_12_t n_wl_229_12_t n_wl_230_12_t n_wl_231_12_t n_wl_232_12_t n_wl_233_12_t n_wl_234_12_t n_wl_235_12_t n_wl_236_12_t n_wl_237_12_t n_wl_238_12_t n_wl_239_12_t
+ n_wl_240_12_t n_wl_241_12_t n_wl_242_12_t n_wl_243_12_t n_wl_244_12_t n_wl_245_12_t n_wl_246_12_t n_wl_247_12_t n_wl_248_12_t n_wl_249_12_t n_wl_250_12_t n_wl_251_12_t n_wl_252_12_t n_wl_253_12_t n_wl_254_12_t n_wl_255_12_t
+ blprechn_11 wd_11 wrena_11 wrenan_11 sae_11 dout_11
+ yseln_1_11 yseln_2_11 yseln_3_11 yseln_4_11 ysel_1_11 ysel_2_11 ysel_3_11 ysel_4_11
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_12_t n_wl_33_12_t n_wl_34_12_t n_wl_35_12_t n_wl_36_12_t n_wl_37_12_t n_wl_38_12_t n_wl_39_12_t n_wl_40_12_t n_wl_41_12_t n_wl_42_12_t n_wl_43_12_t n_wl_44_12_t n_wl_45_12_t n_wl_46_12_t n_wl_47_12_t
+ n_wl_48_12_t n_wl_49_12_t n_wl_50_12_t n_wl_51_12_t n_wl_52_12_t n_wl_53_12_t n_wl_54_12_t n_wl_55_12_t n_wl_56_12_t n_wl_57_12_t n_wl_58_12_t n_wl_59_12_t n_wl_60_12_t n_wl_61_12_t n_wl_62_12_t n_wl_63_12_t
+ n_wl_64_12_t n_wl_65_12_t n_wl_66_12_t n_wl_67_12_t n_wl_68_12_t n_wl_69_12_t n_wl_70_12_t n_wl_71_12_t n_wl_72_12_t n_wl_73_12_t n_wl_74_12_t n_wl_75_12_t n_wl_76_12_t n_wl_77_12_t n_wl_78_12_t n_wl_79_12_t
+ n_wl_80_12_t n_wl_81_12_t n_wl_82_12_t n_wl_83_12_t n_wl_84_12_t n_wl_85_12_t n_wl_86_12_t n_wl_87_12_t n_wl_88_12_t n_wl_89_12_t n_wl_90_12_t n_wl_91_12_t n_wl_92_12_t n_wl_93_12_t n_wl_94_12_t n_wl_95_12_t
+ n_wl_96_12_t n_wl_97_12_t n_wl_98_12_t n_wl_99_12_t n_wl_100_12_t n_wl_101_12_t n_wl_102_12_t n_wl_103_12_t n_wl_104_12_t n_wl_105_12_t n_wl_106_12_t n_wl_107_12_t n_wl_108_12_t n_wl_109_12_t n_wl_110_12_t n_wl_111_12_t
+ n_wl_112_12_t n_wl_113_12_t n_wl_114_12_t n_wl_115_12_t n_wl_116_12_t n_wl_117_12_t n_wl_118_12_t n_wl_119_12_t n_wl_120_12_t n_wl_121_12_t n_wl_122_12_t n_wl_123_12_t n_wl_124_12_t n_wl_125_12_t n_wl_126_12_t n_wl_127_12_t
+ n_wl_128_12_t n_wl_129_12_t n_wl_130_12_t n_wl_131_12_t n_wl_132_12_t n_wl_133_12_t n_wl_134_12_t n_wl_135_12_t n_wl_136_12_t n_wl_137_12_t n_wl_138_12_t n_wl_139_12_t n_wl_140_12_t n_wl_141_12_t n_wl_142_12_t n_wl_143_12_t
+ n_wl_144_12_t n_wl_145_12_t n_wl_146_12_t n_wl_147_12_t n_wl_148_12_t n_wl_149_12_t n_wl_150_12_t n_wl_151_12_t n_wl_152_12_t n_wl_153_12_t n_wl_154_12_t n_wl_155_12_t n_wl_156_12_t n_wl_157_12_t n_wl_158_12_t n_wl_159_12_t
+ n_wl_160_12_t n_wl_161_12_t n_wl_162_12_t n_wl_163_12_t n_wl_164_12_t n_wl_165_12_t n_wl_166_12_t n_wl_167_12_t n_wl_168_12_t n_wl_169_12_t n_wl_170_12_t n_wl_171_12_t n_wl_172_12_t n_wl_173_12_t n_wl_174_12_t n_wl_175_12_t
+ n_wl_176_12_t n_wl_177_12_t n_wl_178_12_t n_wl_179_12_t n_wl_180_12_t n_wl_181_12_t n_wl_182_12_t n_wl_183_12_t n_wl_184_12_t n_wl_185_12_t n_wl_186_12_t n_wl_187_12_t n_wl_188_12_t n_wl_189_12_t n_wl_190_12_t n_wl_191_12_t
+ n_wl_192_12_t n_wl_193_12_t n_wl_194_12_t n_wl_195_12_t n_wl_196_12_t n_wl_197_12_t n_wl_198_12_t n_wl_199_12_t n_wl_200_12_t n_wl_201_12_t n_wl_202_12_t n_wl_203_12_t n_wl_204_12_t n_wl_205_12_t n_wl_206_12_t n_wl_207_12_t
+ n_wl_208_12_t n_wl_209_12_t n_wl_210_12_t n_wl_211_12_t n_wl_212_12_t n_wl_213_12_t n_wl_214_12_t n_wl_215_12_t n_wl_216_12_t n_wl_217_12_t n_wl_218_12_t n_wl_219_12_t n_wl_220_12_t n_wl_221_12_t n_wl_222_12_t n_wl_223_12_t
+ n_wl_224_12_t n_wl_225_12_t n_wl_226_12_t n_wl_227_12_t n_wl_228_12_t n_wl_229_12_t n_wl_230_12_t n_wl_231_12_t n_wl_232_12_t n_wl_233_12_t n_wl_234_12_t n_wl_235_12_t n_wl_236_12_t n_wl_237_12_t n_wl_238_12_t n_wl_239_12_t
+ n_wl_240_12_t n_wl_241_12_t n_wl_242_12_t n_wl_243_12_t n_wl_244_12_t n_wl_245_12_t n_wl_246_12_t n_wl_247_12_t n_wl_248_12_t n_wl_249_12_t n_wl_250_12_t n_wl_251_12_t n_wl_252_12_t n_wl_253_12_t n_wl_254_12_t n_wl_255_12_t
+ n_wl_0_13_t n_wl_1_13_t n_wl_2_13_t n_wl_3_13_t n_wl_4_13_t n_wl_5_13_t n_wl_6_13_t n_wl_7_13_t n_wl_8_13_t n_wl_9_13_t n_wl_10_13_t n_wl_11_13_t n_wl_12_13_t n_wl_13_13_t n_wl_14_13_t n_wl_15_13_t
+ n_wl_16_13_t n_wl_17_13_t n_wl_18_13_t n_wl_19_13_t n_wl_20_13_t n_wl_21_13_t n_wl_22_13_t n_wl_23_13_t n_wl_24_13_t n_wl_25_13_t n_wl_26_13_t n_wl_27_13_t n_wl_28_13_t n_wl_29_13_t n_wl_30_13_t n_wl_31_13_t
+ n_wl_32_13_t n_wl_33_13_t n_wl_34_13_t n_wl_35_13_t n_wl_36_13_t n_wl_37_13_t n_wl_38_13_t n_wl_39_13_t n_wl_40_13_t n_wl_41_13_t n_wl_42_13_t n_wl_43_13_t n_wl_44_13_t n_wl_45_13_t n_wl_46_13_t n_wl_47_13_t
+ n_wl_48_13_t n_wl_49_13_t n_wl_50_13_t n_wl_51_13_t n_wl_52_13_t n_wl_53_13_t n_wl_54_13_t n_wl_55_13_t n_wl_56_13_t n_wl_57_13_t n_wl_58_13_t n_wl_59_13_t n_wl_60_13_t n_wl_61_13_t n_wl_62_13_t n_wl_63_13_t
+ n_wl_64_13_t n_wl_65_13_t n_wl_66_13_t n_wl_67_13_t n_wl_68_13_t n_wl_69_13_t n_wl_70_13_t n_wl_71_13_t n_wl_72_13_t n_wl_73_13_t n_wl_74_13_t n_wl_75_13_t n_wl_76_13_t n_wl_77_13_t n_wl_78_13_t n_wl_79_13_t
+ n_wl_80_13_t n_wl_81_13_t n_wl_82_13_t n_wl_83_13_t n_wl_84_13_t n_wl_85_13_t n_wl_86_13_t n_wl_87_13_t n_wl_88_13_t n_wl_89_13_t n_wl_90_13_t n_wl_91_13_t n_wl_92_13_t n_wl_93_13_t n_wl_94_13_t n_wl_95_13_t
+ n_wl_96_13_t n_wl_97_13_t n_wl_98_13_t n_wl_99_13_t n_wl_100_13_t n_wl_101_13_t n_wl_102_13_t n_wl_103_13_t n_wl_104_13_t n_wl_105_13_t n_wl_106_13_t n_wl_107_13_t n_wl_108_13_t n_wl_109_13_t n_wl_110_13_t n_wl_111_13_t
+ n_wl_112_13_t n_wl_113_13_t n_wl_114_13_t n_wl_115_13_t n_wl_116_13_t n_wl_117_13_t n_wl_118_13_t n_wl_119_13_t n_wl_120_13_t n_wl_121_13_t n_wl_122_13_t n_wl_123_13_t n_wl_124_13_t n_wl_125_13_t n_wl_126_13_t n_wl_127_13_t
+ n_wl_128_13_t n_wl_129_13_t n_wl_130_13_t n_wl_131_13_t n_wl_132_13_t n_wl_133_13_t n_wl_134_13_t n_wl_135_13_t n_wl_136_13_t n_wl_137_13_t n_wl_138_13_t n_wl_139_13_t n_wl_140_13_t n_wl_141_13_t n_wl_142_13_t n_wl_143_13_t
+ n_wl_144_13_t n_wl_145_13_t n_wl_146_13_t n_wl_147_13_t n_wl_148_13_t n_wl_149_13_t n_wl_150_13_t n_wl_151_13_t n_wl_152_13_t n_wl_153_13_t n_wl_154_13_t n_wl_155_13_t n_wl_156_13_t n_wl_157_13_t n_wl_158_13_t n_wl_159_13_t
+ n_wl_160_13_t n_wl_161_13_t n_wl_162_13_t n_wl_163_13_t n_wl_164_13_t n_wl_165_13_t n_wl_166_13_t n_wl_167_13_t n_wl_168_13_t n_wl_169_13_t n_wl_170_13_t n_wl_171_13_t n_wl_172_13_t n_wl_173_13_t n_wl_174_13_t n_wl_175_13_t
+ n_wl_176_13_t n_wl_177_13_t n_wl_178_13_t n_wl_179_13_t n_wl_180_13_t n_wl_181_13_t n_wl_182_13_t n_wl_183_13_t n_wl_184_13_t n_wl_185_13_t n_wl_186_13_t n_wl_187_13_t n_wl_188_13_t n_wl_189_13_t n_wl_190_13_t n_wl_191_13_t
+ n_wl_192_13_t n_wl_193_13_t n_wl_194_13_t n_wl_195_13_t n_wl_196_13_t n_wl_197_13_t n_wl_198_13_t n_wl_199_13_t n_wl_200_13_t n_wl_201_13_t n_wl_202_13_t n_wl_203_13_t n_wl_204_13_t n_wl_205_13_t n_wl_206_13_t n_wl_207_13_t
+ n_wl_208_13_t n_wl_209_13_t n_wl_210_13_t n_wl_211_13_t n_wl_212_13_t n_wl_213_13_t n_wl_214_13_t n_wl_215_13_t n_wl_216_13_t n_wl_217_13_t n_wl_218_13_t n_wl_219_13_t n_wl_220_13_t n_wl_221_13_t n_wl_222_13_t n_wl_223_13_t
+ n_wl_224_13_t n_wl_225_13_t n_wl_226_13_t n_wl_227_13_t n_wl_228_13_t n_wl_229_13_t n_wl_230_13_t n_wl_231_13_t n_wl_232_13_t n_wl_233_13_t n_wl_234_13_t n_wl_235_13_t n_wl_236_13_t n_wl_237_13_t n_wl_238_13_t n_wl_239_13_t
+ n_wl_240_13_t n_wl_241_13_t n_wl_242_13_t n_wl_243_13_t n_wl_244_13_t n_wl_245_13_t n_wl_246_13_t n_wl_247_13_t n_wl_248_13_t n_wl_249_13_t n_wl_250_13_t n_wl_251_13_t n_wl_252_13_t n_wl_253_13_t n_wl_254_13_t n_wl_255_13_t
+ blprechn_12 wd_12 wrena_12 wrenan_12 sae_12 dout_12
+ yseln_1_12 yseln_2_12 yseln_3_12 yseln_4_12 ysel_1_12 ysel_2_12 ysel_3_12 ysel_4_12
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_13_t n_wl_33_13_t n_wl_34_13_t n_wl_35_13_t n_wl_36_13_t n_wl_37_13_t n_wl_38_13_t n_wl_39_13_t n_wl_40_13_t n_wl_41_13_t n_wl_42_13_t n_wl_43_13_t n_wl_44_13_t n_wl_45_13_t n_wl_46_13_t n_wl_47_13_t
+ n_wl_48_13_t n_wl_49_13_t n_wl_50_13_t n_wl_51_13_t n_wl_52_13_t n_wl_53_13_t n_wl_54_13_t n_wl_55_13_t n_wl_56_13_t n_wl_57_13_t n_wl_58_13_t n_wl_59_13_t n_wl_60_13_t n_wl_61_13_t n_wl_62_13_t n_wl_63_13_t
+ n_wl_64_13_t n_wl_65_13_t n_wl_66_13_t n_wl_67_13_t n_wl_68_13_t n_wl_69_13_t n_wl_70_13_t n_wl_71_13_t n_wl_72_13_t n_wl_73_13_t n_wl_74_13_t n_wl_75_13_t n_wl_76_13_t n_wl_77_13_t n_wl_78_13_t n_wl_79_13_t
+ n_wl_80_13_t n_wl_81_13_t n_wl_82_13_t n_wl_83_13_t n_wl_84_13_t n_wl_85_13_t n_wl_86_13_t n_wl_87_13_t n_wl_88_13_t n_wl_89_13_t n_wl_90_13_t n_wl_91_13_t n_wl_92_13_t n_wl_93_13_t n_wl_94_13_t n_wl_95_13_t
+ n_wl_96_13_t n_wl_97_13_t n_wl_98_13_t n_wl_99_13_t n_wl_100_13_t n_wl_101_13_t n_wl_102_13_t n_wl_103_13_t n_wl_104_13_t n_wl_105_13_t n_wl_106_13_t n_wl_107_13_t n_wl_108_13_t n_wl_109_13_t n_wl_110_13_t n_wl_111_13_t
+ n_wl_112_13_t n_wl_113_13_t n_wl_114_13_t n_wl_115_13_t n_wl_116_13_t n_wl_117_13_t n_wl_118_13_t n_wl_119_13_t n_wl_120_13_t n_wl_121_13_t n_wl_122_13_t n_wl_123_13_t n_wl_124_13_t n_wl_125_13_t n_wl_126_13_t n_wl_127_13_t
+ n_wl_128_13_t n_wl_129_13_t n_wl_130_13_t n_wl_131_13_t n_wl_132_13_t n_wl_133_13_t n_wl_134_13_t n_wl_135_13_t n_wl_136_13_t n_wl_137_13_t n_wl_138_13_t n_wl_139_13_t n_wl_140_13_t n_wl_141_13_t n_wl_142_13_t n_wl_143_13_t
+ n_wl_144_13_t n_wl_145_13_t n_wl_146_13_t n_wl_147_13_t n_wl_148_13_t n_wl_149_13_t n_wl_150_13_t n_wl_151_13_t n_wl_152_13_t n_wl_153_13_t n_wl_154_13_t n_wl_155_13_t n_wl_156_13_t n_wl_157_13_t n_wl_158_13_t n_wl_159_13_t
+ n_wl_160_13_t n_wl_161_13_t n_wl_162_13_t n_wl_163_13_t n_wl_164_13_t n_wl_165_13_t n_wl_166_13_t n_wl_167_13_t n_wl_168_13_t n_wl_169_13_t n_wl_170_13_t n_wl_171_13_t n_wl_172_13_t n_wl_173_13_t n_wl_174_13_t n_wl_175_13_t
+ n_wl_176_13_t n_wl_177_13_t n_wl_178_13_t n_wl_179_13_t n_wl_180_13_t n_wl_181_13_t n_wl_182_13_t n_wl_183_13_t n_wl_184_13_t n_wl_185_13_t n_wl_186_13_t n_wl_187_13_t n_wl_188_13_t n_wl_189_13_t n_wl_190_13_t n_wl_191_13_t
+ n_wl_192_13_t n_wl_193_13_t n_wl_194_13_t n_wl_195_13_t n_wl_196_13_t n_wl_197_13_t n_wl_198_13_t n_wl_199_13_t n_wl_200_13_t n_wl_201_13_t n_wl_202_13_t n_wl_203_13_t n_wl_204_13_t n_wl_205_13_t n_wl_206_13_t n_wl_207_13_t
+ n_wl_208_13_t n_wl_209_13_t n_wl_210_13_t n_wl_211_13_t n_wl_212_13_t n_wl_213_13_t n_wl_214_13_t n_wl_215_13_t n_wl_216_13_t n_wl_217_13_t n_wl_218_13_t n_wl_219_13_t n_wl_220_13_t n_wl_221_13_t n_wl_222_13_t n_wl_223_13_t
+ n_wl_224_13_t n_wl_225_13_t n_wl_226_13_t n_wl_227_13_t n_wl_228_13_t n_wl_229_13_t n_wl_230_13_t n_wl_231_13_t n_wl_232_13_t n_wl_233_13_t n_wl_234_13_t n_wl_235_13_t n_wl_236_13_t n_wl_237_13_t n_wl_238_13_t n_wl_239_13_t
+ n_wl_240_13_t n_wl_241_13_t n_wl_242_13_t n_wl_243_13_t n_wl_244_13_t n_wl_245_13_t n_wl_246_13_t n_wl_247_13_t n_wl_248_13_t n_wl_249_13_t n_wl_250_13_t n_wl_251_13_t n_wl_252_13_t n_wl_253_13_t n_wl_254_13_t n_wl_255_13_t
+ n_wl_0_14_t n_wl_1_14_t n_wl_2_14_t n_wl_3_14_t n_wl_4_14_t n_wl_5_14_t n_wl_6_14_t n_wl_7_14_t n_wl_8_14_t n_wl_9_14_t n_wl_10_14_t n_wl_11_14_t n_wl_12_14_t n_wl_13_14_t n_wl_14_14_t n_wl_15_14_t
+ n_wl_16_14_t n_wl_17_14_t n_wl_18_14_t n_wl_19_14_t n_wl_20_14_t n_wl_21_14_t n_wl_22_14_t n_wl_23_14_t n_wl_24_14_t n_wl_25_14_t n_wl_26_14_t n_wl_27_14_t n_wl_28_14_t n_wl_29_14_t n_wl_30_14_t n_wl_31_14_t
+ n_wl_32_14_t n_wl_33_14_t n_wl_34_14_t n_wl_35_14_t n_wl_36_14_t n_wl_37_14_t n_wl_38_14_t n_wl_39_14_t n_wl_40_14_t n_wl_41_14_t n_wl_42_14_t n_wl_43_14_t n_wl_44_14_t n_wl_45_14_t n_wl_46_14_t n_wl_47_14_t
+ n_wl_48_14_t n_wl_49_14_t n_wl_50_14_t n_wl_51_14_t n_wl_52_14_t n_wl_53_14_t n_wl_54_14_t n_wl_55_14_t n_wl_56_14_t n_wl_57_14_t n_wl_58_14_t n_wl_59_14_t n_wl_60_14_t n_wl_61_14_t n_wl_62_14_t n_wl_63_14_t
+ n_wl_64_14_t n_wl_65_14_t n_wl_66_14_t n_wl_67_14_t n_wl_68_14_t n_wl_69_14_t n_wl_70_14_t n_wl_71_14_t n_wl_72_14_t n_wl_73_14_t n_wl_74_14_t n_wl_75_14_t n_wl_76_14_t n_wl_77_14_t n_wl_78_14_t n_wl_79_14_t
+ n_wl_80_14_t n_wl_81_14_t n_wl_82_14_t n_wl_83_14_t n_wl_84_14_t n_wl_85_14_t n_wl_86_14_t n_wl_87_14_t n_wl_88_14_t n_wl_89_14_t n_wl_90_14_t n_wl_91_14_t n_wl_92_14_t n_wl_93_14_t n_wl_94_14_t n_wl_95_14_t
+ n_wl_96_14_t n_wl_97_14_t n_wl_98_14_t n_wl_99_14_t n_wl_100_14_t n_wl_101_14_t n_wl_102_14_t n_wl_103_14_t n_wl_104_14_t n_wl_105_14_t n_wl_106_14_t n_wl_107_14_t n_wl_108_14_t n_wl_109_14_t n_wl_110_14_t n_wl_111_14_t
+ n_wl_112_14_t n_wl_113_14_t n_wl_114_14_t n_wl_115_14_t n_wl_116_14_t n_wl_117_14_t n_wl_118_14_t n_wl_119_14_t n_wl_120_14_t n_wl_121_14_t n_wl_122_14_t n_wl_123_14_t n_wl_124_14_t n_wl_125_14_t n_wl_126_14_t n_wl_127_14_t
+ n_wl_128_14_t n_wl_129_14_t n_wl_130_14_t n_wl_131_14_t n_wl_132_14_t n_wl_133_14_t n_wl_134_14_t n_wl_135_14_t n_wl_136_14_t n_wl_137_14_t n_wl_138_14_t n_wl_139_14_t n_wl_140_14_t n_wl_141_14_t n_wl_142_14_t n_wl_143_14_t
+ n_wl_144_14_t n_wl_145_14_t n_wl_146_14_t n_wl_147_14_t n_wl_148_14_t n_wl_149_14_t n_wl_150_14_t n_wl_151_14_t n_wl_152_14_t n_wl_153_14_t n_wl_154_14_t n_wl_155_14_t n_wl_156_14_t n_wl_157_14_t n_wl_158_14_t n_wl_159_14_t
+ n_wl_160_14_t n_wl_161_14_t n_wl_162_14_t n_wl_163_14_t n_wl_164_14_t n_wl_165_14_t n_wl_166_14_t n_wl_167_14_t n_wl_168_14_t n_wl_169_14_t n_wl_170_14_t n_wl_171_14_t n_wl_172_14_t n_wl_173_14_t n_wl_174_14_t n_wl_175_14_t
+ n_wl_176_14_t n_wl_177_14_t n_wl_178_14_t n_wl_179_14_t n_wl_180_14_t n_wl_181_14_t n_wl_182_14_t n_wl_183_14_t n_wl_184_14_t n_wl_185_14_t n_wl_186_14_t n_wl_187_14_t n_wl_188_14_t n_wl_189_14_t n_wl_190_14_t n_wl_191_14_t
+ n_wl_192_14_t n_wl_193_14_t n_wl_194_14_t n_wl_195_14_t n_wl_196_14_t n_wl_197_14_t n_wl_198_14_t n_wl_199_14_t n_wl_200_14_t n_wl_201_14_t n_wl_202_14_t n_wl_203_14_t n_wl_204_14_t n_wl_205_14_t n_wl_206_14_t n_wl_207_14_t
+ n_wl_208_14_t n_wl_209_14_t n_wl_210_14_t n_wl_211_14_t n_wl_212_14_t n_wl_213_14_t n_wl_214_14_t n_wl_215_14_t n_wl_216_14_t n_wl_217_14_t n_wl_218_14_t n_wl_219_14_t n_wl_220_14_t n_wl_221_14_t n_wl_222_14_t n_wl_223_14_t
+ n_wl_224_14_t n_wl_225_14_t n_wl_226_14_t n_wl_227_14_t n_wl_228_14_t n_wl_229_14_t n_wl_230_14_t n_wl_231_14_t n_wl_232_14_t n_wl_233_14_t n_wl_234_14_t n_wl_235_14_t n_wl_236_14_t n_wl_237_14_t n_wl_238_14_t n_wl_239_14_t
+ n_wl_240_14_t n_wl_241_14_t n_wl_242_14_t n_wl_243_14_t n_wl_244_14_t n_wl_245_14_t n_wl_246_14_t n_wl_247_14_t n_wl_248_14_t n_wl_249_14_t n_wl_250_14_t n_wl_251_14_t n_wl_252_14_t n_wl_253_14_t n_wl_254_14_t n_wl_255_14_t
+ blprechn_13 wd_13 wrena_13 wrenan_13 sae_13 dout_13
+ yseln_1_13 yseln_2_13 yseln_3_13 yseln_4_13 ysel_1_13 ysel_2_13 ysel_3_13 ysel_4_13
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_14_t n_wl_33_14_t n_wl_34_14_t n_wl_35_14_t n_wl_36_14_t n_wl_37_14_t n_wl_38_14_t n_wl_39_14_t n_wl_40_14_t n_wl_41_14_t n_wl_42_14_t n_wl_43_14_t n_wl_44_14_t n_wl_45_14_t n_wl_46_14_t n_wl_47_14_t
+ n_wl_48_14_t n_wl_49_14_t n_wl_50_14_t n_wl_51_14_t n_wl_52_14_t n_wl_53_14_t n_wl_54_14_t n_wl_55_14_t n_wl_56_14_t n_wl_57_14_t n_wl_58_14_t n_wl_59_14_t n_wl_60_14_t n_wl_61_14_t n_wl_62_14_t n_wl_63_14_t
+ n_wl_64_14_t n_wl_65_14_t n_wl_66_14_t n_wl_67_14_t n_wl_68_14_t n_wl_69_14_t n_wl_70_14_t n_wl_71_14_t n_wl_72_14_t n_wl_73_14_t n_wl_74_14_t n_wl_75_14_t n_wl_76_14_t n_wl_77_14_t n_wl_78_14_t n_wl_79_14_t
+ n_wl_80_14_t n_wl_81_14_t n_wl_82_14_t n_wl_83_14_t n_wl_84_14_t n_wl_85_14_t n_wl_86_14_t n_wl_87_14_t n_wl_88_14_t n_wl_89_14_t n_wl_90_14_t n_wl_91_14_t n_wl_92_14_t n_wl_93_14_t n_wl_94_14_t n_wl_95_14_t
+ n_wl_96_14_t n_wl_97_14_t n_wl_98_14_t n_wl_99_14_t n_wl_100_14_t n_wl_101_14_t n_wl_102_14_t n_wl_103_14_t n_wl_104_14_t n_wl_105_14_t n_wl_106_14_t n_wl_107_14_t n_wl_108_14_t n_wl_109_14_t n_wl_110_14_t n_wl_111_14_t
+ n_wl_112_14_t n_wl_113_14_t n_wl_114_14_t n_wl_115_14_t n_wl_116_14_t n_wl_117_14_t n_wl_118_14_t n_wl_119_14_t n_wl_120_14_t n_wl_121_14_t n_wl_122_14_t n_wl_123_14_t n_wl_124_14_t n_wl_125_14_t n_wl_126_14_t n_wl_127_14_t
+ n_wl_128_14_t n_wl_129_14_t n_wl_130_14_t n_wl_131_14_t n_wl_132_14_t n_wl_133_14_t n_wl_134_14_t n_wl_135_14_t n_wl_136_14_t n_wl_137_14_t n_wl_138_14_t n_wl_139_14_t n_wl_140_14_t n_wl_141_14_t n_wl_142_14_t n_wl_143_14_t
+ n_wl_144_14_t n_wl_145_14_t n_wl_146_14_t n_wl_147_14_t n_wl_148_14_t n_wl_149_14_t n_wl_150_14_t n_wl_151_14_t n_wl_152_14_t n_wl_153_14_t n_wl_154_14_t n_wl_155_14_t n_wl_156_14_t n_wl_157_14_t n_wl_158_14_t n_wl_159_14_t
+ n_wl_160_14_t n_wl_161_14_t n_wl_162_14_t n_wl_163_14_t n_wl_164_14_t n_wl_165_14_t n_wl_166_14_t n_wl_167_14_t n_wl_168_14_t n_wl_169_14_t n_wl_170_14_t n_wl_171_14_t n_wl_172_14_t n_wl_173_14_t n_wl_174_14_t n_wl_175_14_t
+ n_wl_176_14_t n_wl_177_14_t n_wl_178_14_t n_wl_179_14_t n_wl_180_14_t n_wl_181_14_t n_wl_182_14_t n_wl_183_14_t n_wl_184_14_t n_wl_185_14_t n_wl_186_14_t n_wl_187_14_t n_wl_188_14_t n_wl_189_14_t n_wl_190_14_t n_wl_191_14_t
+ n_wl_192_14_t n_wl_193_14_t n_wl_194_14_t n_wl_195_14_t n_wl_196_14_t n_wl_197_14_t n_wl_198_14_t n_wl_199_14_t n_wl_200_14_t n_wl_201_14_t n_wl_202_14_t n_wl_203_14_t n_wl_204_14_t n_wl_205_14_t n_wl_206_14_t n_wl_207_14_t
+ n_wl_208_14_t n_wl_209_14_t n_wl_210_14_t n_wl_211_14_t n_wl_212_14_t n_wl_213_14_t n_wl_214_14_t n_wl_215_14_t n_wl_216_14_t n_wl_217_14_t n_wl_218_14_t n_wl_219_14_t n_wl_220_14_t n_wl_221_14_t n_wl_222_14_t n_wl_223_14_t
+ n_wl_224_14_t n_wl_225_14_t n_wl_226_14_t n_wl_227_14_t n_wl_228_14_t n_wl_229_14_t n_wl_230_14_t n_wl_231_14_t n_wl_232_14_t n_wl_233_14_t n_wl_234_14_t n_wl_235_14_t n_wl_236_14_t n_wl_237_14_t n_wl_238_14_t n_wl_239_14_t
+ n_wl_240_14_t n_wl_241_14_t n_wl_242_14_t n_wl_243_14_t n_wl_244_14_t n_wl_245_14_t n_wl_246_14_t n_wl_247_14_t n_wl_248_14_t n_wl_249_14_t n_wl_250_14_t n_wl_251_14_t n_wl_252_14_t n_wl_253_14_t n_wl_254_14_t n_wl_255_14_t
+ n_wl_0_15_t n_wl_1_15_t n_wl_2_15_t n_wl_3_15_t n_wl_4_15_t n_wl_5_15_t n_wl_6_15_t n_wl_7_15_t n_wl_8_15_t n_wl_9_15_t n_wl_10_15_t n_wl_11_15_t n_wl_12_15_t n_wl_13_15_t n_wl_14_15_t n_wl_15_15_t
+ n_wl_16_15_t n_wl_17_15_t n_wl_18_15_t n_wl_19_15_t n_wl_20_15_t n_wl_21_15_t n_wl_22_15_t n_wl_23_15_t n_wl_24_15_t n_wl_25_15_t n_wl_26_15_t n_wl_27_15_t n_wl_28_15_t n_wl_29_15_t n_wl_30_15_t n_wl_31_15_t
+ n_wl_32_15_t n_wl_33_15_t n_wl_34_15_t n_wl_35_15_t n_wl_36_15_t n_wl_37_15_t n_wl_38_15_t n_wl_39_15_t n_wl_40_15_t n_wl_41_15_t n_wl_42_15_t n_wl_43_15_t n_wl_44_15_t n_wl_45_15_t n_wl_46_15_t n_wl_47_15_t
+ n_wl_48_15_t n_wl_49_15_t n_wl_50_15_t n_wl_51_15_t n_wl_52_15_t n_wl_53_15_t n_wl_54_15_t n_wl_55_15_t n_wl_56_15_t n_wl_57_15_t n_wl_58_15_t n_wl_59_15_t n_wl_60_15_t n_wl_61_15_t n_wl_62_15_t n_wl_63_15_t
+ n_wl_64_15_t n_wl_65_15_t n_wl_66_15_t n_wl_67_15_t n_wl_68_15_t n_wl_69_15_t n_wl_70_15_t n_wl_71_15_t n_wl_72_15_t n_wl_73_15_t n_wl_74_15_t n_wl_75_15_t n_wl_76_15_t n_wl_77_15_t n_wl_78_15_t n_wl_79_15_t
+ n_wl_80_15_t n_wl_81_15_t n_wl_82_15_t n_wl_83_15_t n_wl_84_15_t n_wl_85_15_t n_wl_86_15_t n_wl_87_15_t n_wl_88_15_t n_wl_89_15_t n_wl_90_15_t n_wl_91_15_t n_wl_92_15_t n_wl_93_15_t n_wl_94_15_t n_wl_95_15_t
+ n_wl_96_15_t n_wl_97_15_t n_wl_98_15_t n_wl_99_15_t n_wl_100_15_t n_wl_101_15_t n_wl_102_15_t n_wl_103_15_t n_wl_104_15_t n_wl_105_15_t n_wl_106_15_t n_wl_107_15_t n_wl_108_15_t n_wl_109_15_t n_wl_110_15_t n_wl_111_15_t
+ n_wl_112_15_t n_wl_113_15_t n_wl_114_15_t n_wl_115_15_t n_wl_116_15_t n_wl_117_15_t n_wl_118_15_t n_wl_119_15_t n_wl_120_15_t n_wl_121_15_t n_wl_122_15_t n_wl_123_15_t n_wl_124_15_t n_wl_125_15_t n_wl_126_15_t n_wl_127_15_t
+ n_wl_128_15_t n_wl_129_15_t n_wl_130_15_t n_wl_131_15_t n_wl_132_15_t n_wl_133_15_t n_wl_134_15_t n_wl_135_15_t n_wl_136_15_t n_wl_137_15_t n_wl_138_15_t n_wl_139_15_t n_wl_140_15_t n_wl_141_15_t n_wl_142_15_t n_wl_143_15_t
+ n_wl_144_15_t n_wl_145_15_t n_wl_146_15_t n_wl_147_15_t n_wl_148_15_t n_wl_149_15_t n_wl_150_15_t n_wl_151_15_t n_wl_152_15_t n_wl_153_15_t n_wl_154_15_t n_wl_155_15_t n_wl_156_15_t n_wl_157_15_t n_wl_158_15_t n_wl_159_15_t
+ n_wl_160_15_t n_wl_161_15_t n_wl_162_15_t n_wl_163_15_t n_wl_164_15_t n_wl_165_15_t n_wl_166_15_t n_wl_167_15_t n_wl_168_15_t n_wl_169_15_t n_wl_170_15_t n_wl_171_15_t n_wl_172_15_t n_wl_173_15_t n_wl_174_15_t n_wl_175_15_t
+ n_wl_176_15_t n_wl_177_15_t n_wl_178_15_t n_wl_179_15_t n_wl_180_15_t n_wl_181_15_t n_wl_182_15_t n_wl_183_15_t n_wl_184_15_t n_wl_185_15_t n_wl_186_15_t n_wl_187_15_t n_wl_188_15_t n_wl_189_15_t n_wl_190_15_t n_wl_191_15_t
+ n_wl_192_15_t n_wl_193_15_t n_wl_194_15_t n_wl_195_15_t n_wl_196_15_t n_wl_197_15_t n_wl_198_15_t n_wl_199_15_t n_wl_200_15_t n_wl_201_15_t n_wl_202_15_t n_wl_203_15_t n_wl_204_15_t n_wl_205_15_t n_wl_206_15_t n_wl_207_15_t
+ n_wl_208_15_t n_wl_209_15_t n_wl_210_15_t n_wl_211_15_t n_wl_212_15_t n_wl_213_15_t n_wl_214_15_t n_wl_215_15_t n_wl_216_15_t n_wl_217_15_t n_wl_218_15_t n_wl_219_15_t n_wl_220_15_t n_wl_221_15_t n_wl_222_15_t n_wl_223_15_t
+ n_wl_224_15_t n_wl_225_15_t n_wl_226_15_t n_wl_227_15_t n_wl_228_15_t n_wl_229_15_t n_wl_230_15_t n_wl_231_15_t n_wl_232_15_t n_wl_233_15_t n_wl_234_15_t n_wl_235_15_t n_wl_236_15_t n_wl_237_15_t n_wl_238_15_t n_wl_239_15_t
+ n_wl_240_15_t n_wl_241_15_t n_wl_242_15_t n_wl_243_15_t n_wl_244_15_t n_wl_245_15_t n_wl_246_15_t n_wl_247_15_t n_wl_248_15_t n_wl_249_15_t n_wl_250_15_t n_wl_251_15_t n_wl_252_15_t n_wl_253_15_t n_wl_254_15_t n_wl_255_15_t
+ blprechn_14 wd_14 wrena_14 wrenan_14 sae_14 dout_14
+ yseln_1_14 yseln_2_14 yseln_3_14 yseln_4_14 ysel_1_14 ysel_2_14 ysel_3_14 ysel_4_14
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_15_t n_wl_33_15_t n_wl_34_15_t n_wl_35_15_t n_wl_36_15_t n_wl_37_15_t n_wl_38_15_t n_wl_39_15_t n_wl_40_15_t n_wl_41_15_t n_wl_42_15_t n_wl_43_15_t n_wl_44_15_t n_wl_45_15_t n_wl_46_15_t n_wl_47_15_t
+ n_wl_48_15_t n_wl_49_15_t n_wl_50_15_t n_wl_51_15_t n_wl_52_15_t n_wl_53_15_t n_wl_54_15_t n_wl_55_15_t n_wl_56_15_t n_wl_57_15_t n_wl_58_15_t n_wl_59_15_t n_wl_60_15_t n_wl_61_15_t n_wl_62_15_t n_wl_63_15_t
+ n_wl_64_15_t n_wl_65_15_t n_wl_66_15_t n_wl_67_15_t n_wl_68_15_t n_wl_69_15_t n_wl_70_15_t n_wl_71_15_t n_wl_72_15_t n_wl_73_15_t n_wl_74_15_t n_wl_75_15_t n_wl_76_15_t n_wl_77_15_t n_wl_78_15_t n_wl_79_15_t
+ n_wl_80_15_t n_wl_81_15_t n_wl_82_15_t n_wl_83_15_t n_wl_84_15_t n_wl_85_15_t n_wl_86_15_t n_wl_87_15_t n_wl_88_15_t n_wl_89_15_t n_wl_90_15_t n_wl_91_15_t n_wl_92_15_t n_wl_93_15_t n_wl_94_15_t n_wl_95_15_t
+ n_wl_96_15_t n_wl_97_15_t n_wl_98_15_t n_wl_99_15_t n_wl_100_15_t n_wl_101_15_t n_wl_102_15_t n_wl_103_15_t n_wl_104_15_t n_wl_105_15_t n_wl_106_15_t n_wl_107_15_t n_wl_108_15_t n_wl_109_15_t n_wl_110_15_t n_wl_111_15_t
+ n_wl_112_15_t n_wl_113_15_t n_wl_114_15_t n_wl_115_15_t n_wl_116_15_t n_wl_117_15_t n_wl_118_15_t n_wl_119_15_t n_wl_120_15_t n_wl_121_15_t n_wl_122_15_t n_wl_123_15_t n_wl_124_15_t n_wl_125_15_t n_wl_126_15_t n_wl_127_15_t
+ n_wl_128_15_t n_wl_129_15_t n_wl_130_15_t n_wl_131_15_t n_wl_132_15_t n_wl_133_15_t n_wl_134_15_t n_wl_135_15_t n_wl_136_15_t n_wl_137_15_t n_wl_138_15_t n_wl_139_15_t n_wl_140_15_t n_wl_141_15_t n_wl_142_15_t n_wl_143_15_t
+ n_wl_144_15_t n_wl_145_15_t n_wl_146_15_t n_wl_147_15_t n_wl_148_15_t n_wl_149_15_t n_wl_150_15_t n_wl_151_15_t n_wl_152_15_t n_wl_153_15_t n_wl_154_15_t n_wl_155_15_t n_wl_156_15_t n_wl_157_15_t n_wl_158_15_t n_wl_159_15_t
+ n_wl_160_15_t n_wl_161_15_t n_wl_162_15_t n_wl_163_15_t n_wl_164_15_t n_wl_165_15_t n_wl_166_15_t n_wl_167_15_t n_wl_168_15_t n_wl_169_15_t n_wl_170_15_t n_wl_171_15_t n_wl_172_15_t n_wl_173_15_t n_wl_174_15_t n_wl_175_15_t
+ n_wl_176_15_t n_wl_177_15_t n_wl_178_15_t n_wl_179_15_t n_wl_180_15_t n_wl_181_15_t n_wl_182_15_t n_wl_183_15_t n_wl_184_15_t n_wl_185_15_t n_wl_186_15_t n_wl_187_15_t n_wl_188_15_t n_wl_189_15_t n_wl_190_15_t n_wl_191_15_t
+ n_wl_192_15_t n_wl_193_15_t n_wl_194_15_t n_wl_195_15_t n_wl_196_15_t n_wl_197_15_t n_wl_198_15_t n_wl_199_15_t n_wl_200_15_t n_wl_201_15_t n_wl_202_15_t n_wl_203_15_t n_wl_204_15_t n_wl_205_15_t n_wl_206_15_t n_wl_207_15_t
+ n_wl_208_15_t n_wl_209_15_t n_wl_210_15_t n_wl_211_15_t n_wl_212_15_t n_wl_213_15_t n_wl_214_15_t n_wl_215_15_t n_wl_216_15_t n_wl_217_15_t n_wl_218_15_t n_wl_219_15_t n_wl_220_15_t n_wl_221_15_t n_wl_222_15_t n_wl_223_15_t
+ n_wl_224_15_t n_wl_225_15_t n_wl_226_15_t n_wl_227_15_t n_wl_228_15_t n_wl_229_15_t n_wl_230_15_t n_wl_231_15_t n_wl_232_15_t n_wl_233_15_t n_wl_234_15_t n_wl_235_15_t n_wl_236_15_t n_wl_237_15_t n_wl_238_15_t n_wl_239_15_t
+ n_wl_240_15_t n_wl_241_15_t n_wl_242_15_t n_wl_243_15_t n_wl_244_15_t n_wl_245_15_t n_wl_246_15_t n_wl_247_15_t n_wl_248_15_t n_wl_249_15_t n_wl_250_15_t n_wl_251_15_t n_wl_252_15_t n_wl_253_15_t n_wl_254_15_t n_wl_255_15_t
+ n_wl_0_16_t n_wl_1_16_t n_wl_2_16_t n_wl_3_16_t n_wl_4_16_t n_wl_5_16_t n_wl_6_16_t n_wl_7_16_t n_wl_8_16_t n_wl_9_16_t n_wl_10_16_t n_wl_11_16_t n_wl_12_16_t n_wl_13_16_t n_wl_14_16_t n_wl_15_16_t
+ n_wl_16_16_t n_wl_17_16_t n_wl_18_16_t n_wl_19_16_t n_wl_20_16_t n_wl_21_16_t n_wl_22_16_t n_wl_23_16_t n_wl_24_16_t n_wl_25_16_t n_wl_26_16_t n_wl_27_16_t n_wl_28_16_t n_wl_29_16_t n_wl_30_16_t n_wl_31_16_t
+ n_wl_32_16_t n_wl_33_16_t n_wl_34_16_t n_wl_35_16_t n_wl_36_16_t n_wl_37_16_t n_wl_38_16_t n_wl_39_16_t n_wl_40_16_t n_wl_41_16_t n_wl_42_16_t n_wl_43_16_t n_wl_44_16_t n_wl_45_16_t n_wl_46_16_t n_wl_47_16_t
+ n_wl_48_16_t n_wl_49_16_t n_wl_50_16_t n_wl_51_16_t n_wl_52_16_t n_wl_53_16_t n_wl_54_16_t n_wl_55_16_t n_wl_56_16_t n_wl_57_16_t n_wl_58_16_t n_wl_59_16_t n_wl_60_16_t n_wl_61_16_t n_wl_62_16_t n_wl_63_16_t
+ n_wl_64_16_t n_wl_65_16_t n_wl_66_16_t n_wl_67_16_t n_wl_68_16_t n_wl_69_16_t n_wl_70_16_t n_wl_71_16_t n_wl_72_16_t n_wl_73_16_t n_wl_74_16_t n_wl_75_16_t n_wl_76_16_t n_wl_77_16_t n_wl_78_16_t n_wl_79_16_t
+ n_wl_80_16_t n_wl_81_16_t n_wl_82_16_t n_wl_83_16_t n_wl_84_16_t n_wl_85_16_t n_wl_86_16_t n_wl_87_16_t n_wl_88_16_t n_wl_89_16_t n_wl_90_16_t n_wl_91_16_t n_wl_92_16_t n_wl_93_16_t n_wl_94_16_t n_wl_95_16_t
+ n_wl_96_16_t n_wl_97_16_t n_wl_98_16_t n_wl_99_16_t n_wl_100_16_t n_wl_101_16_t n_wl_102_16_t n_wl_103_16_t n_wl_104_16_t n_wl_105_16_t n_wl_106_16_t n_wl_107_16_t n_wl_108_16_t n_wl_109_16_t n_wl_110_16_t n_wl_111_16_t
+ n_wl_112_16_t n_wl_113_16_t n_wl_114_16_t n_wl_115_16_t n_wl_116_16_t n_wl_117_16_t n_wl_118_16_t n_wl_119_16_t n_wl_120_16_t n_wl_121_16_t n_wl_122_16_t n_wl_123_16_t n_wl_124_16_t n_wl_125_16_t n_wl_126_16_t n_wl_127_16_t
+ n_wl_128_16_t n_wl_129_16_t n_wl_130_16_t n_wl_131_16_t n_wl_132_16_t n_wl_133_16_t n_wl_134_16_t n_wl_135_16_t n_wl_136_16_t n_wl_137_16_t n_wl_138_16_t n_wl_139_16_t n_wl_140_16_t n_wl_141_16_t n_wl_142_16_t n_wl_143_16_t
+ n_wl_144_16_t n_wl_145_16_t n_wl_146_16_t n_wl_147_16_t n_wl_148_16_t n_wl_149_16_t n_wl_150_16_t n_wl_151_16_t n_wl_152_16_t n_wl_153_16_t n_wl_154_16_t n_wl_155_16_t n_wl_156_16_t n_wl_157_16_t n_wl_158_16_t n_wl_159_16_t
+ n_wl_160_16_t n_wl_161_16_t n_wl_162_16_t n_wl_163_16_t n_wl_164_16_t n_wl_165_16_t n_wl_166_16_t n_wl_167_16_t n_wl_168_16_t n_wl_169_16_t n_wl_170_16_t n_wl_171_16_t n_wl_172_16_t n_wl_173_16_t n_wl_174_16_t n_wl_175_16_t
+ n_wl_176_16_t n_wl_177_16_t n_wl_178_16_t n_wl_179_16_t n_wl_180_16_t n_wl_181_16_t n_wl_182_16_t n_wl_183_16_t n_wl_184_16_t n_wl_185_16_t n_wl_186_16_t n_wl_187_16_t n_wl_188_16_t n_wl_189_16_t n_wl_190_16_t n_wl_191_16_t
+ n_wl_192_16_t n_wl_193_16_t n_wl_194_16_t n_wl_195_16_t n_wl_196_16_t n_wl_197_16_t n_wl_198_16_t n_wl_199_16_t n_wl_200_16_t n_wl_201_16_t n_wl_202_16_t n_wl_203_16_t n_wl_204_16_t n_wl_205_16_t n_wl_206_16_t n_wl_207_16_t
+ n_wl_208_16_t n_wl_209_16_t n_wl_210_16_t n_wl_211_16_t n_wl_212_16_t n_wl_213_16_t n_wl_214_16_t n_wl_215_16_t n_wl_216_16_t n_wl_217_16_t n_wl_218_16_t n_wl_219_16_t n_wl_220_16_t n_wl_221_16_t n_wl_222_16_t n_wl_223_16_t
+ n_wl_224_16_t n_wl_225_16_t n_wl_226_16_t n_wl_227_16_t n_wl_228_16_t n_wl_229_16_t n_wl_230_16_t n_wl_231_16_t n_wl_232_16_t n_wl_233_16_t n_wl_234_16_t n_wl_235_16_t n_wl_236_16_t n_wl_237_16_t n_wl_238_16_t n_wl_239_16_t
+ n_wl_240_16_t n_wl_241_16_t n_wl_242_16_t n_wl_243_16_t n_wl_244_16_t n_wl_245_16_t n_wl_246_16_t n_wl_247_16_t n_wl_248_16_t n_wl_249_16_t n_wl_250_16_t n_wl_251_16_t n_wl_252_16_t n_wl_253_16_t n_wl_254_16_t n_wl_255_16_t
+ blprechn_15 wd_15 wrena_15 wrenan_15 sae_15 dout_15
+ yseln_1_15 yseln_2_15 yseln_3_15 yseln_4_15 ysel_1_15 ysel_2_15 ysel_3_15 ysel_4_15
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_16_t n_wl_33_16_t n_wl_34_16_t n_wl_35_16_t n_wl_36_16_t n_wl_37_16_t n_wl_38_16_t n_wl_39_16_t n_wl_40_16_t n_wl_41_16_t n_wl_42_16_t n_wl_43_16_t n_wl_44_16_t n_wl_45_16_t n_wl_46_16_t n_wl_47_16_t
+ n_wl_48_16_t n_wl_49_16_t n_wl_50_16_t n_wl_51_16_t n_wl_52_16_t n_wl_53_16_t n_wl_54_16_t n_wl_55_16_t n_wl_56_16_t n_wl_57_16_t n_wl_58_16_t n_wl_59_16_t n_wl_60_16_t n_wl_61_16_t n_wl_62_16_t n_wl_63_16_t
+ n_wl_64_16_t n_wl_65_16_t n_wl_66_16_t n_wl_67_16_t n_wl_68_16_t n_wl_69_16_t n_wl_70_16_t n_wl_71_16_t n_wl_72_16_t n_wl_73_16_t n_wl_74_16_t n_wl_75_16_t n_wl_76_16_t n_wl_77_16_t n_wl_78_16_t n_wl_79_16_t
+ n_wl_80_16_t n_wl_81_16_t n_wl_82_16_t n_wl_83_16_t n_wl_84_16_t n_wl_85_16_t n_wl_86_16_t n_wl_87_16_t n_wl_88_16_t n_wl_89_16_t n_wl_90_16_t n_wl_91_16_t n_wl_92_16_t n_wl_93_16_t n_wl_94_16_t n_wl_95_16_t
+ n_wl_96_16_t n_wl_97_16_t n_wl_98_16_t n_wl_99_16_t n_wl_100_16_t n_wl_101_16_t n_wl_102_16_t n_wl_103_16_t n_wl_104_16_t n_wl_105_16_t n_wl_106_16_t n_wl_107_16_t n_wl_108_16_t n_wl_109_16_t n_wl_110_16_t n_wl_111_16_t
+ n_wl_112_16_t n_wl_113_16_t n_wl_114_16_t n_wl_115_16_t n_wl_116_16_t n_wl_117_16_t n_wl_118_16_t n_wl_119_16_t n_wl_120_16_t n_wl_121_16_t n_wl_122_16_t n_wl_123_16_t n_wl_124_16_t n_wl_125_16_t n_wl_126_16_t n_wl_127_16_t
+ n_wl_128_16_t n_wl_129_16_t n_wl_130_16_t n_wl_131_16_t n_wl_132_16_t n_wl_133_16_t n_wl_134_16_t n_wl_135_16_t n_wl_136_16_t n_wl_137_16_t n_wl_138_16_t n_wl_139_16_t n_wl_140_16_t n_wl_141_16_t n_wl_142_16_t n_wl_143_16_t
+ n_wl_144_16_t n_wl_145_16_t n_wl_146_16_t n_wl_147_16_t n_wl_148_16_t n_wl_149_16_t n_wl_150_16_t n_wl_151_16_t n_wl_152_16_t n_wl_153_16_t n_wl_154_16_t n_wl_155_16_t n_wl_156_16_t n_wl_157_16_t n_wl_158_16_t n_wl_159_16_t
+ n_wl_160_16_t n_wl_161_16_t n_wl_162_16_t n_wl_163_16_t n_wl_164_16_t n_wl_165_16_t n_wl_166_16_t n_wl_167_16_t n_wl_168_16_t n_wl_169_16_t n_wl_170_16_t n_wl_171_16_t n_wl_172_16_t n_wl_173_16_t n_wl_174_16_t n_wl_175_16_t
+ n_wl_176_16_t n_wl_177_16_t n_wl_178_16_t n_wl_179_16_t n_wl_180_16_t n_wl_181_16_t n_wl_182_16_t n_wl_183_16_t n_wl_184_16_t n_wl_185_16_t n_wl_186_16_t n_wl_187_16_t n_wl_188_16_t n_wl_189_16_t n_wl_190_16_t n_wl_191_16_t
+ n_wl_192_16_t n_wl_193_16_t n_wl_194_16_t n_wl_195_16_t n_wl_196_16_t n_wl_197_16_t n_wl_198_16_t n_wl_199_16_t n_wl_200_16_t n_wl_201_16_t n_wl_202_16_t n_wl_203_16_t n_wl_204_16_t n_wl_205_16_t n_wl_206_16_t n_wl_207_16_t
+ n_wl_208_16_t n_wl_209_16_t n_wl_210_16_t n_wl_211_16_t n_wl_212_16_t n_wl_213_16_t n_wl_214_16_t n_wl_215_16_t n_wl_216_16_t n_wl_217_16_t n_wl_218_16_t n_wl_219_16_t n_wl_220_16_t n_wl_221_16_t n_wl_222_16_t n_wl_223_16_t
+ n_wl_224_16_t n_wl_225_16_t n_wl_226_16_t n_wl_227_16_t n_wl_228_16_t n_wl_229_16_t n_wl_230_16_t n_wl_231_16_t n_wl_232_16_t n_wl_233_16_t n_wl_234_16_t n_wl_235_16_t n_wl_236_16_t n_wl_237_16_t n_wl_238_16_t n_wl_239_16_t
+ n_wl_240_16_t n_wl_241_16_t n_wl_242_16_t n_wl_243_16_t n_wl_244_16_t n_wl_245_16_t n_wl_246_16_t n_wl_247_16_t n_wl_248_16_t n_wl_249_16_t n_wl_250_16_t n_wl_251_16_t n_wl_252_16_t n_wl_253_16_t n_wl_254_16_t n_wl_255_16_t
+ n_wl_0_17_t n_wl_1_17_t n_wl_2_17_t n_wl_3_17_t n_wl_4_17_t n_wl_5_17_t n_wl_6_17_t n_wl_7_17_t n_wl_8_17_t n_wl_9_17_t n_wl_10_17_t n_wl_11_17_t n_wl_12_17_t n_wl_13_17_t n_wl_14_17_t n_wl_15_17_t
+ n_wl_16_17_t n_wl_17_17_t n_wl_18_17_t n_wl_19_17_t n_wl_20_17_t n_wl_21_17_t n_wl_22_17_t n_wl_23_17_t n_wl_24_17_t n_wl_25_17_t n_wl_26_17_t n_wl_27_17_t n_wl_28_17_t n_wl_29_17_t n_wl_30_17_t n_wl_31_17_t
+ n_wl_32_17_t n_wl_33_17_t n_wl_34_17_t n_wl_35_17_t n_wl_36_17_t n_wl_37_17_t n_wl_38_17_t n_wl_39_17_t n_wl_40_17_t n_wl_41_17_t n_wl_42_17_t n_wl_43_17_t n_wl_44_17_t n_wl_45_17_t n_wl_46_17_t n_wl_47_17_t
+ n_wl_48_17_t n_wl_49_17_t n_wl_50_17_t n_wl_51_17_t n_wl_52_17_t n_wl_53_17_t n_wl_54_17_t n_wl_55_17_t n_wl_56_17_t n_wl_57_17_t n_wl_58_17_t n_wl_59_17_t n_wl_60_17_t n_wl_61_17_t n_wl_62_17_t n_wl_63_17_t
+ n_wl_64_17_t n_wl_65_17_t n_wl_66_17_t n_wl_67_17_t n_wl_68_17_t n_wl_69_17_t n_wl_70_17_t n_wl_71_17_t n_wl_72_17_t n_wl_73_17_t n_wl_74_17_t n_wl_75_17_t n_wl_76_17_t n_wl_77_17_t n_wl_78_17_t n_wl_79_17_t
+ n_wl_80_17_t n_wl_81_17_t n_wl_82_17_t n_wl_83_17_t n_wl_84_17_t n_wl_85_17_t n_wl_86_17_t n_wl_87_17_t n_wl_88_17_t n_wl_89_17_t n_wl_90_17_t n_wl_91_17_t n_wl_92_17_t n_wl_93_17_t n_wl_94_17_t n_wl_95_17_t
+ n_wl_96_17_t n_wl_97_17_t n_wl_98_17_t n_wl_99_17_t n_wl_100_17_t n_wl_101_17_t n_wl_102_17_t n_wl_103_17_t n_wl_104_17_t n_wl_105_17_t n_wl_106_17_t n_wl_107_17_t n_wl_108_17_t n_wl_109_17_t n_wl_110_17_t n_wl_111_17_t
+ n_wl_112_17_t n_wl_113_17_t n_wl_114_17_t n_wl_115_17_t n_wl_116_17_t n_wl_117_17_t n_wl_118_17_t n_wl_119_17_t n_wl_120_17_t n_wl_121_17_t n_wl_122_17_t n_wl_123_17_t n_wl_124_17_t n_wl_125_17_t n_wl_126_17_t n_wl_127_17_t
+ n_wl_128_17_t n_wl_129_17_t n_wl_130_17_t n_wl_131_17_t n_wl_132_17_t n_wl_133_17_t n_wl_134_17_t n_wl_135_17_t n_wl_136_17_t n_wl_137_17_t n_wl_138_17_t n_wl_139_17_t n_wl_140_17_t n_wl_141_17_t n_wl_142_17_t n_wl_143_17_t
+ n_wl_144_17_t n_wl_145_17_t n_wl_146_17_t n_wl_147_17_t n_wl_148_17_t n_wl_149_17_t n_wl_150_17_t n_wl_151_17_t n_wl_152_17_t n_wl_153_17_t n_wl_154_17_t n_wl_155_17_t n_wl_156_17_t n_wl_157_17_t n_wl_158_17_t n_wl_159_17_t
+ n_wl_160_17_t n_wl_161_17_t n_wl_162_17_t n_wl_163_17_t n_wl_164_17_t n_wl_165_17_t n_wl_166_17_t n_wl_167_17_t n_wl_168_17_t n_wl_169_17_t n_wl_170_17_t n_wl_171_17_t n_wl_172_17_t n_wl_173_17_t n_wl_174_17_t n_wl_175_17_t
+ n_wl_176_17_t n_wl_177_17_t n_wl_178_17_t n_wl_179_17_t n_wl_180_17_t n_wl_181_17_t n_wl_182_17_t n_wl_183_17_t n_wl_184_17_t n_wl_185_17_t n_wl_186_17_t n_wl_187_17_t n_wl_188_17_t n_wl_189_17_t n_wl_190_17_t n_wl_191_17_t
+ n_wl_192_17_t n_wl_193_17_t n_wl_194_17_t n_wl_195_17_t n_wl_196_17_t n_wl_197_17_t n_wl_198_17_t n_wl_199_17_t n_wl_200_17_t n_wl_201_17_t n_wl_202_17_t n_wl_203_17_t n_wl_204_17_t n_wl_205_17_t n_wl_206_17_t n_wl_207_17_t
+ n_wl_208_17_t n_wl_209_17_t n_wl_210_17_t n_wl_211_17_t n_wl_212_17_t n_wl_213_17_t n_wl_214_17_t n_wl_215_17_t n_wl_216_17_t n_wl_217_17_t n_wl_218_17_t n_wl_219_17_t n_wl_220_17_t n_wl_221_17_t n_wl_222_17_t n_wl_223_17_t
+ n_wl_224_17_t n_wl_225_17_t n_wl_226_17_t n_wl_227_17_t n_wl_228_17_t n_wl_229_17_t n_wl_230_17_t n_wl_231_17_t n_wl_232_17_t n_wl_233_17_t n_wl_234_17_t n_wl_235_17_t n_wl_236_17_t n_wl_237_17_t n_wl_238_17_t n_wl_239_17_t
+ n_wl_240_17_t n_wl_241_17_t n_wl_242_17_t n_wl_243_17_t n_wl_244_17_t n_wl_245_17_t n_wl_246_17_t n_wl_247_17_t n_wl_248_17_t n_wl_249_17_t n_wl_250_17_t n_wl_251_17_t n_wl_252_17_t n_wl_253_17_t n_wl_254_17_t n_wl_255_17_t
+ blprechn_16 wd_16 wrena_16 wrenan_16 sae_16 dout_16
+ yseln_1_16 yseln_2_16 yseln_3_16 yseln_4_16 ysel_1_16 ysel_2_16 ysel_3_16 ysel_4_16
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_17_t n_wl_33_17_t n_wl_34_17_t n_wl_35_17_t n_wl_36_17_t n_wl_37_17_t n_wl_38_17_t n_wl_39_17_t n_wl_40_17_t n_wl_41_17_t n_wl_42_17_t n_wl_43_17_t n_wl_44_17_t n_wl_45_17_t n_wl_46_17_t n_wl_47_17_t
+ n_wl_48_17_t n_wl_49_17_t n_wl_50_17_t n_wl_51_17_t n_wl_52_17_t n_wl_53_17_t n_wl_54_17_t n_wl_55_17_t n_wl_56_17_t n_wl_57_17_t n_wl_58_17_t n_wl_59_17_t n_wl_60_17_t n_wl_61_17_t n_wl_62_17_t n_wl_63_17_t
+ n_wl_64_17_t n_wl_65_17_t n_wl_66_17_t n_wl_67_17_t n_wl_68_17_t n_wl_69_17_t n_wl_70_17_t n_wl_71_17_t n_wl_72_17_t n_wl_73_17_t n_wl_74_17_t n_wl_75_17_t n_wl_76_17_t n_wl_77_17_t n_wl_78_17_t n_wl_79_17_t
+ n_wl_80_17_t n_wl_81_17_t n_wl_82_17_t n_wl_83_17_t n_wl_84_17_t n_wl_85_17_t n_wl_86_17_t n_wl_87_17_t n_wl_88_17_t n_wl_89_17_t n_wl_90_17_t n_wl_91_17_t n_wl_92_17_t n_wl_93_17_t n_wl_94_17_t n_wl_95_17_t
+ n_wl_96_17_t n_wl_97_17_t n_wl_98_17_t n_wl_99_17_t n_wl_100_17_t n_wl_101_17_t n_wl_102_17_t n_wl_103_17_t n_wl_104_17_t n_wl_105_17_t n_wl_106_17_t n_wl_107_17_t n_wl_108_17_t n_wl_109_17_t n_wl_110_17_t n_wl_111_17_t
+ n_wl_112_17_t n_wl_113_17_t n_wl_114_17_t n_wl_115_17_t n_wl_116_17_t n_wl_117_17_t n_wl_118_17_t n_wl_119_17_t n_wl_120_17_t n_wl_121_17_t n_wl_122_17_t n_wl_123_17_t n_wl_124_17_t n_wl_125_17_t n_wl_126_17_t n_wl_127_17_t
+ n_wl_128_17_t n_wl_129_17_t n_wl_130_17_t n_wl_131_17_t n_wl_132_17_t n_wl_133_17_t n_wl_134_17_t n_wl_135_17_t n_wl_136_17_t n_wl_137_17_t n_wl_138_17_t n_wl_139_17_t n_wl_140_17_t n_wl_141_17_t n_wl_142_17_t n_wl_143_17_t
+ n_wl_144_17_t n_wl_145_17_t n_wl_146_17_t n_wl_147_17_t n_wl_148_17_t n_wl_149_17_t n_wl_150_17_t n_wl_151_17_t n_wl_152_17_t n_wl_153_17_t n_wl_154_17_t n_wl_155_17_t n_wl_156_17_t n_wl_157_17_t n_wl_158_17_t n_wl_159_17_t
+ n_wl_160_17_t n_wl_161_17_t n_wl_162_17_t n_wl_163_17_t n_wl_164_17_t n_wl_165_17_t n_wl_166_17_t n_wl_167_17_t n_wl_168_17_t n_wl_169_17_t n_wl_170_17_t n_wl_171_17_t n_wl_172_17_t n_wl_173_17_t n_wl_174_17_t n_wl_175_17_t
+ n_wl_176_17_t n_wl_177_17_t n_wl_178_17_t n_wl_179_17_t n_wl_180_17_t n_wl_181_17_t n_wl_182_17_t n_wl_183_17_t n_wl_184_17_t n_wl_185_17_t n_wl_186_17_t n_wl_187_17_t n_wl_188_17_t n_wl_189_17_t n_wl_190_17_t n_wl_191_17_t
+ n_wl_192_17_t n_wl_193_17_t n_wl_194_17_t n_wl_195_17_t n_wl_196_17_t n_wl_197_17_t n_wl_198_17_t n_wl_199_17_t n_wl_200_17_t n_wl_201_17_t n_wl_202_17_t n_wl_203_17_t n_wl_204_17_t n_wl_205_17_t n_wl_206_17_t n_wl_207_17_t
+ n_wl_208_17_t n_wl_209_17_t n_wl_210_17_t n_wl_211_17_t n_wl_212_17_t n_wl_213_17_t n_wl_214_17_t n_wl_215_17_t n_wl_216_17_t n_wl_217_17_t n_wl_218_17_t n_wl_219_17_t n_wl_220_17_t n_wl_221_17_t n_wl_222_17_t n_wl_223_17_t
+ n_wl_224_17_t n_wl_225_17_t n_wl_226_17_t n_wl_227_17_t n_wl_228_17_t n_wl_229_17_t n_wl_230_17_t n_wl_231_17_t n_wl_232_17_t n_wl_233_17_t n_wl_234_17_t n_wl_235_17_t n_wl_236_17_t n_wl_237_17_t n_wl_238_17_t n_wl_239_17_t
+ n_wl_240_17_t n_wl_241_17_t n_wl_242_17_t n_wl_243_17_t n_wl_244_17_t n_wl_245_17_t n_wl_246_17_t n_wl_247_17_t n_wl_248_17_t n_wl_249_17_t n_wl_250_17_t n_wl_251_17_t n_wl_252_17_t n_wl_253_17_t n_wl_254_17_t n_wl_255_17_t
+ n_wl_0_18_t n_wl_1_18_t n_wl_2_18_t n_wl_3_18_t n_wl_4_18_t n_wl_5_18_t n_wl_6_18_t n_wl_7_18_t n_wl_8_18_t n_wl_9_18_t n_wl_10_18_t n_wl_11_18_t n_wl_12_18_t n_wl_13_18_t n_wl_14_18_t n_wl_15_18_t
+ n_wl_16_18_t n_wl_17_18_t n_wl_18_18_t n_wl_19_18_t n_wl_20_18_t n_wl_21_18_t n_wl_22_18_t n_wl_23_18_t n_wl_24_18_t n_wl_25_18_t n_wl_26_18_t n_wl_27_18_t n_wl_28_18_t n_wl_29_18_t n_wl_30_18_t n_wl_31_18_t
+ n_wl_32_18_t n_wl_33_18_t n_wl_34_18_t n_wl_35_18_t n_wl_36_18_t n_wl_37_18_t n_wl_38_18_t n_wl_39_18_t n_wl_40_18_t n_wl_41_18_t n_wl_42_18_t n_wl_43_18_t n_wl_44_18_t n_wl_45_18_t n_wl_46_18_t n_wl_47_18_t
+ n_wl_48_18_t n_wl_49_18_t n_wl_50_18_t n_wl_51_18_t n_wl_52_18_t n_wl_53_18_t n_wl_54_18_t n_wl_55_18_t n_wl_56_18_t n_wl_57_18_t n_wl_58_18_t n_wl_59_18_t n_wl_60_18_t n_wl_61_18_t n_wl_62_18_t n_wl_63_18_t
+ n_wl_64_18_t n_wl_65_18_t n_wl_66_18_t n_wl_67_18_t n_wl_68_18_t n_wl_69_18_t n_wl_70_18_t n_wl_71_18_t n_wl_72_18_t n_wl_73_18_t n_wl_74_18_t n_wl_75_18_t n_wl_76_18_t n_wl_77_18_t n_wl_78_18_t n_wl_79_18_t
+ n_wl_80_18_t n_wl_81_18_t n_wl_82_18_t n_wl_83_18_t n_wl_84_18_t n_wl_85_18_t n_wl_86_18_t n_wl_87_18_t n_wl_88_18_t n_wl_89_18_t n_wl_90_18_t n_wl_91_18_t n_wl_92_18_t n_wl_93_18_t n_wl_94_18_t n_wl_95_18_t
+ n_wl_96_18_t n_wl_97_18_t n_wl_98_18_t n_wl_99_18_t n_wl_100_18_t n_wl_101_18_t n_wl_102_18_t n_wl_103_18_t n_wl_104_18_t n_wl_105_18_t n_wl_106_18_t n_wl_107_18_t n_wl_108_18_t n_wl_109_18_t n_wl_110_18_t n_wl_111_18_t
+ n_wl_112_18_t n_wl_113_18_t n_wl_114_18_t n_wl_115_18_t n_wl_116_18_t n_wl_117_18_t n_wl_118_18_t n_wl_119_18_t n_wl_120_18_t n_wl_121_18_t n_wl_122_18_t n_wl_123_18_t n_wl_124_18_t n_wl_125_18_t n_wl_126_18_t n_wl_127_18_t
+ n_wl_128_18_t n_wl_129_18_t n_wl_130_18_t n_wl_131_18_t n_wl_132_18_t n_wl_133_18_t n_wl_134_18_t n_wl_135_18_t n_wl_136_18_t n_wl_137_18_t n_wl_138_18_t n_wl_139_18_t n_wl_140_18_t n_wl_141_18_t n_wl_142_18_t n_wl_143_18_t
+ n_wl_144_18_t n_wl_145_18_t n_wl_146_18_t n_wl_147_18_t n_wl_148_18_t n_wl_149_18_t n_wl_150_18_t n_wl_151_18_t n_wl_152_18_t n_wl_153_18_t n_wl_154_18_t n_wl_155_18_t n_wl_156_18_t n_wl_157_18_t n_wl_158_18_t n_wl_159_18_t
+ n_wl_160_18_t n_wl_161_18_t n_wl_162_18_t n_wl_163_18_t n_wl_164_18_t n_wl_165_18_t n_wl_166_18_t n_wl_167_18_t n_wl_168_18_t n_wl_169_18_t n_wl_170_18_t n_wl_171_18_t n_wl_172_18_t n_wl_173_18_t n_wl_174_18_t n_wl_175_18_t
+ n_wl_176_18_t n_wl_177_18_t n_wl_178_18_t n_wl_179_18_t n_wl_180_18_t n_wl_181_18_t n_wl_182_18_t n_wl_183_18_t n_wl_184_18_t n_wl_185_18_t n_wl_186_18_t n_wl_187_18_t n_wl_188_18_t n_wl_189_18_t n_wl_190_18_t n_wl_191_18_t
+ n_wl_192_18_t n_wl_193_18_t n_wl_194_18_t n_wl_195_18_t n_wl_196_18_t n_wl_197_18_t n_wl_198_18_t n_wl_199_18_t n_wl_200_18_t n_wl_201_18_t n_wl_202_18_t n_wl_203_18_t n_wl_204_18_t n_wl_205_18_t n_wl_206_18_t n_wl_207_18_t
+ n_wl_208_18_t n_wl_209_18_t n_wl_210_18_t n_wl_211_18_t n_wl_212_18_t n_wl_213_18_t n_wl_214_18_t n_wl_215_18_t n_wl_216_18_t n_wl_217_18_t n_wl_218_18_t n_wl_219_18_t n_wl_220_18_t n_wl_221_18_t n_wl_222_18_t n_wl_223_18_t
+ n_wl_224_18_t n_wl_225_18_t n_wl_226_18_t n_wl_227_18_t n_wl_228_18_t n_wl_229_18_t n_wl_230_18_t n_wl_231_18_t n_wl_232_18_t n_wl_233_18_t n_wl_234_18_t n_wl_235_18_t n_wl_236_18_t n_wl_237_18_t n_wl_238_18_t n_wl_239_18_t
+ n_wl_240_18_t n_wl_241_18_t n_wl_242_18_t n_wl_243_18_t n_wl_244_18_t n_wl_245_18_t n_wl_246_18_t n_wl_247_18_t n_wl_248_18_t n_wl_249_18_t n_wl_250_18_t n_wl_251_18_t n_wl_252_18_t n_wl_253_18_t n_wl_254_18_t n_wl_255_18_t
+ blprechn_17 wd_17 wrena_17 wrenan_17 sae_17 dout_17
+ yseln_1_17 yseln_2_17 yseln_3_17 yseln_4_17 ysel_1_17 ysel_2_17 ysel_3_17 ysel_4_17
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_18_t n_wl_33_18_t n_wl_34_18_t n_wl_35_18_t n_wl_36_18_t n_wl_37_18_t n_wl_38_18_t n_wl_39_18_t n_wl_40_18_t n_wl_41_18_t n_wl_42_18_t n_wl_43_18_t n_wl_44_18_t n_wl_45_18_t n_wl_46_18_t n_wl_47_18_t
+ n_wl_48_18_t n_wl_49_18_t n_wl_50_18_t n_wl_51_18_t n_wl_52_18_t n_wl_53_18_t n_wl_54_18_t n_wl_55_18_t n_wl_56_18_t n_wl_57_18_t n_wl_58_18_t n_wl_59_18_t n_wl_60_18_t n_wl_61_18_t n_wl_62_18_t n_wl_63_18_t
+ n_wl_64_18_t n_wl_65_18_t n_wl_66_18_t n_wl_67_18_t n_wl_68_18_t n_wl_69_18_t n_wl_70_18_t n_wl_71_18_t n_wl_72_18_t n_wl_73_18_t n_wl_74_18_t n_wl_75_18_t n_wl_76_18_t n_wl_77_18_t n_wl_78_18_t n_wl_79_18_t
+ n_wl_80_18_t n_wl_81_18_t n_wl_82_18_t n_wl_83_18_t n_wl_84_18_t n_wl_85_18_t n_wl_86_18_t n_wl_87_18_t n_wl_88_18_t n_wl_89_18_t n_wl_90_18_t n_wl_91_18_t n_wl_92_18_t n_wl_93_18_t n_wl_94_18_t n_wl_95_18_t
+ n_wl_96_18_t n_wl_97_18_t n_wl_98_18_t n_wl_99_18_t n_wl_100_18_t n_wl_101_18_t n_wl_102_18_t n_wl_103_18_t n_wl_104_18_t n_wl_105_18_t n_wl_106_18_t n_wl_107_18_t n_wl_108_18_t n_wl_109_18_t n_wl_110_18_t n_wl_111_18_t
+ n_wl_112_18_t n_wl_113_18_t n_wl_114_18_t n_wl_115_18_t n_wl_116_18_t n_wl_117_18_t n_wl_118_18_t n_wl_119_18_t n_wl_120_18_t n_wl_121_18_t n_wl_122_18_t n_wl_123_18_t n_wl_124_18_t n_wl_125_18_t n_wl_126_18_t n_wl_127_18_t
+ n_wl_128_18_t n_wl_129_18_t n_wl_130_18_t n_wl_131_18_t n_wl_132_18_t n_wl_133_18_t n_wl_134_18_t n_wl_135_18_t n_wl_136_18_t n_wl_137_18_t n_wl_138_18_t n_wl_139_18_t n_wl_140_18_t n_wl_141_18_t n_wl_142_18_t n_wl_143_18_t
+ n_wl_144_18_t n_wl_145_18_t n_wl_146_18_t n_wl_147_18_t n_wl_148_18_t n_wl_149_18_t n_wl_150_18_t n_wl_151_18_t n_wl_152_18_t n_wl_153_18_t n_wl_154_18_t n_wl_155_18_t n_wl_156_18_t n_wl_157_18_t n_wl_158_18_t n_wl_159_18_t
+ n_wl_160_18_t n_wl_161_18_t n_wl_162_18_t n_wl_163_18_t n_wl_164_18_t n_wl_165_18_t n_wl_166_18_t n_wl_167_18_t n_wl_168_18_t n_wl_169_18_t n_wl_170_18_t n_wl_171_18_t n_wl_172_18_t n_wl_173_18_t n_wl_174_18_t n_wl_175_18_t
+ n_wl_176_18_t n_wl_177_18_t n_wl_178_18_t n_wl_179_18_t n_wl_180_18_t n_wl_181_18_t n_wl_182_18_t n_wl_183_18_t n_wl_184_18_t n_wl_185_18_t n_wl_186_18_t n_wl_187_18_t n_wl_188_18_t n_wl_189_18_t n_wl_190_18_t n_wl_191_18_t
+ n_wl_192_18_t n_wl_193_18_t n_wl_194_18_t n_wl_195_18_t n_wl_196_18_t n_wl_197_18_t n_wl_198_18_t n_wl_199_18_t n_wl_200_18_t n_wl_201_18_t n_wl_202_18_t n_wl_203_18_t n_wl_204_18_t n_wl_205_18_t n_wl_206_18_t n_wl_207_18_t
+ n_wl_208_18_t n_wl_209_18_t n_wl_210_18_t n_wl_211_18_t n_wl_212_18_t n_wl_213_18_t n_wl_214_18_t n_wl_215_18_t n_wl_216_18_t n_wl_217_18_t n_wl_218_18_t n_wl_219_18_t n_wl_220_18_t n_wl_221_18_t n_wl_222_18_t n_wl_223_18_t
+ n_wl_224_18_t n_wl_225_18_t n_wl_226_18_t n_wl_227_18_t n_wl_228_18_t n_wl_229_18_t n_wl_230_18_t n_wl_231_18_t n_wl_232_18_t n_wl_233_18_t n_wl_234_18_t n_wl_235_18_t n_wl_236_18_t n_wl_237_18_t n_wl_238_18_t n_wl_239_18_t
+ n_wl_240_18_t n_wl_241_18_t n_wl_242_18_t n_wl_243_18_t n_wl_244_18_t n_wl_245_18_t n_wl_246_18_t n_wl_247_18_t n_wl_248_18_t n_wl_249_18_t n_wl_250_18_t n_wl_251_18_t n_wl_252_18_t n_wl_253_18_t n_wl_254_18_t n_wl_255_18_t
+ n_wl_0_19_t n_wl_1_19_t n_wl_2_19_t n_wl_3_19_t n_wl_4_19_t n_wl_5_19_t n_wl_6_19_t n_wl_7_19_t n_wl_8_19_t n_wl_9_19_t n_wl_10_19_t n_wl_11_19_t n_wl_12_19_t n_wl_13_19_t n_wl_14_19_t n_wl_15_19_t
+ n_wl_16_19_t n_wl_17_19_t n_wl_18_19_t n_wl_19_19_t n_wl_20_19_t n_wl_21_19_t n_wl_22_19_t n_wl_23_19_t n_wl_24_19_t n_wl_25_19_t n_wl_26_19_t n_wl_27_19_t n_wl_28_19_t n_wl_29_19_t n_wl_30_19_t n_wl_31_19_t
+ n_wl_32_19_t n_wl_33_19_t n_wl_34_19_t n_wl_35_19_t n_wl_36_19_t n_wl_37_19_t n_wl_38_19_t n_wl_39_19_t n_wl_40_19_t n_wl_41_19_t n_wl_42_19_t n_wl_43_19_t n_wl_44_19_t n_wl_45_19_t n_wl_46_19_t n_wl_47_19_t
+ n_wl_48_19_t n_wl_49_19_t n_wl_50_19_t n_wl_51_19_t n_wl_52_19_t n_wl_53_19_t n_wl_54_19_t n_wl_55_19_t n_wl_56_19_t n_wl_57_19_t n_wl_58_19_t n_wl_59_19_t n_wl_60_19_t n_wl_61_19_t n_wl_62_19_t n_wl_63_19_t
+ n_wl_64_19_t n_wl_65_19_t n_wl_66_19_t n_wl_67_19_t n_wl_68_19_t n_wl_69_19_t n_wl_70_19_t n_wl_71_19_t n_wl_72_19_t n_wl_73_19_t n_wl_74_19_t n_wl_75_19_t n_wl_76_19_t n_wl_77_19_t n_wl_78_19_t n_wl_79_19_t
+ n_wl_80_19_t n_wl_81_19_t n_wl_82_19_t n_wl_83_19_t n_wl_84_19_t n_wl_85_19_t n_wl_86_19_t n_wl_87_19_t n_wl_88_19_t n_wl_89_19_t n_wl_90_19_t n_wl_91_19_t n_wl_92_19_t n_wl_93_19_t n_wl_94_19_t n_wl_95_19_t
+ n_wl_96_19_t n_wl_97_19_t n_wl_98_19_t n_wl_99_19_t n_wl_100_19_t n_wl_101_19_t n_wl_102_19_t n_wl_103_19_t n_wl_104_19_t n_wl_105_19_t n_wl_106_19_t n_wl_107_19_t n_wl_108_19_t n_wl_109_19_t n_wl_110_19_t n_wl_111_19_t
+ n_wl_112_19_t n_wl_113_19_t n_wl_114_19_t n_wl_115_19_t n_wl_116_19_t n_wl_117_19_t n_wl_118_19_t n_wl_119_19_t n_wl_120_19_t n_wl_121_19_t n_wl_122_19_t n_wl_123_19_t n_wl_124_19_t n_wl_125_19_t n_wl_126_19_t n_wl_127_19_t
+ n_wl_128_19_t n_wl_129_19_t n_wl_130_19_t n_wl_131_19_t n_wl_132_19_t n_wl_133_19_t n_wl_134_19_t n_wl_135_19_t n_wl_136_19_t n_wl_137_19_t n_wl_138_19_t n_wl_139_19_t n_wl_140_19_t n_wl_141_19_t n_wl_142_19_t n_wl_143_19_t
+ n_wl_144_19_t n_wl_145_19_t n_wl_146_19_t n_wl_147_19_t n_wl_148_19_t n_wl_149_19_t n_wl_150_19_t n_wl_151_19_t n_wl_152_19_t n_wl_153_19_t n_wl_154_19_t n_wl_155_19_t n_wl_156_19_t n_wl_157_19_t n_wl_158_19_t n_wl_159_19_t
+ n_wl_160_19_t n_wl_161_19_t n_wl_162_19_t n_wl_163_19_t n_wl_164_19_t n_wl_165_19_t n_wl_166_19_t n_wl_167_19_t n_wl_168_19_t n_wl_169_19_t n_wl_170_19_t n_wl_171_19_t n_wl_172_19_t n_wl_173_19_t n_wl_174_19_t n_wl_175_19_t
+ n_wl_176_19_t n_wl_177_19_t n_wl_178_19_t n_wl_179_19_t n_wl_180_19_t n_wl_181_19_t n_wl_182_19_t n_wl_183_19_t n_wl_184_19_t n_wl_185_19_t n_wl_186_19_t n_wl_187_19_t n_wl_188_19_t n_wl_189_19_t n_wl_190_19_t n_wl_191_19_t
+ n_wl_192_19_t n_wl_193_19_t n_wl_194_19_t n_wl_195_19_t n_wl_196_19_t n_wl_197_19_t n_wl_198_19_t n_wl_199_19_t n_wl_200_19_t n_wl_201_19_t n_wl_202_19_t n_wl_203_19_t n_wl_204_19_t n_wl_205_19_t n_wl_206_19_t n_wl_207_19_t
+ n_wl_208_19_t n_wl_209_19_t n_wl_210_19_t n_wl_211_19_t n_wl_212_19_t n_wl_213_19_t n_wl_214_19_t n_wl_215_19_t n_wl_216_19_t n_wl_217_19_t n_wl_218_19_t n_wl_219_19_t n_wl_220_19_t n_wl_221_19_t n_wl_222_19_t n_wl_223_19_t
+ n_wl_224_19_t n_wl_225_19_t n_wl_226_19_t n_wl_227_19_t n_wl_228_19_t n_wl_229_19_t n_wl_230_19_t n_wl_231_19_t n_wl_232_19_t n_wl_233_19_t n_wl_234_19_t n_wl_235_19_t n_wl_236_19_t n_wl_237_19_t n_wl_238_19_t n_wl_239_19_t
+ n_wl_240_19_t n_wl_241_19_t n_wl_242_19_t n_wl_243_19_t n_wl_244_19_t n_wl_245_19_t n_wl_246_19_t n_wl_247_19_t n_wl_248_19_t n_wl_249_19_t n_wl_250_19_t n_wl_251_19_t n_wl_252_19_t n_wl_253_19_t n_wl_254_19_t n_wl_255_19_t
+ blprechn_18 wd_18 wrena_18 wrenan_18 sae_18 dout_18
+ yseln_1_18 yseln_2_18 yseln_3_18 yseln_4_18 ysel_1_18 ysel_2_18 ysel_3_18 ysel_4_18
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_19_t n_wl_33_19_t n_wl_34_19_t n_wl_35_19_t n_wl_36_19_t n_wl_37_19_t n_wl_38_19_t n_wl_39_19_t n_wl_40_19_t n_wl_41_19_t n_wl_42_19_t n_wl_43_19_t n_wl_44_19_t n_wl_45_19_t n_wl_46_19_t n_wl_47_19_t
+ n_wl_48_19_t n_wl_49_19_t n_wl_50_19_t n_wl_51_19_t n_wl_52_19_t n_wl_53_19_t n_wl_54_19_t n_wl_55_19_t n_wl_56_19_t n_wl_57_19_t n_wl_58_19_t n_wl_59_19_t n_wl_60_19_t n_wl_61_19_t n_wl_62_19_t n_wl_63_19_t
+ n_wl_64_19_t n_wl_65_19_t n_wl_66_19_t n_wl_67_19_t n_wl_68_19_t n_wl_69_19_t n_wl_70_19_t n_wl_71_19_t n_wl_72_19_t n_wl_73_19_t n_wl_74_19_t n_wl_75_19_t n_wl_76_19_t n_wl_77_19_t n_wl_78_19_t n_wl_79_19_t
+ n_wl_80_19_t n_wl_81_19_t n_wl_82_19_t n_wl_83_19_t n_wl_84_19_t n_wl_85_19_t n_wl_86_19_t n_wl_87_19_t n_wl_88_19_t n_wl_89_19_t n_wl_90_19_t n_wl_91_19_t n_wl_92_19_t n_wl_93_19_t n_wl_94_19_t n_wl_95_19_t
+ n_wl_96_19_t n_wl_97_19_t n_wl_98_19_t n_wl_99_19_t n_wl_100_19_t n_wl_101_19_t n_wl_102_19_t n_wl_103_19_t n_wl_104_19_t n_wl_105_19_t n_wl_106_19_t n_wl_107_19_t n_wl_108_19_t n_wl_109_19_t n_wl_110_19_t n_wl_111_19_t
+ n_wl_112_19_t n_wl_113_19_t n_wl_114_19_t n_wl_115_19_t n_wl_116_19_t n_wl_117_19_t n_wl_118_19_t n_wl_119_19_t n_wl_120_19_t n_wl_121_19_t n_wl_122_19_t n_wl_123_19_t n_wl_124_19_t n_wl_125_19_t n_wl_126_19_t n_wl_127_19_t
+ n_wl_128_19_t n_wl_129_19_t n_wl_130_19_t n_wl_131_19_t n_wl_132_19_t n_wl_133_19_t n_wl_134_19_t n_wl_135_19_t n_wl_136_19_t n_wl_137_19_t n_wl_138_19_t n_wl_139_19_t n_wl_140_19_t n_wl_141_19_t n_wl_142_19_t n_wl_143_19_t
+ n_wl_144_19_t n_wl_145_19_t n_wl_146_19_t n_wl_147_19_t n_wl_148_19_t n_wl_149_19_t n_wl_150_19_t n_wl_151_19_t n_wl_152_19_t n_wl_153_19_t n_wl_154_19_t n_wl_155_19_t n_wl_156_19_t n_wl_157_19_t n_wl_158_19_t n_wl_159_19_t
+ n_wl_160_19_t n_wl_161_19_t n_wl_162_19_t n_wl_163_19_t n_wl_164_19_t n_wl_165_19_t n_wl_166_19_t n_wl_167_19_t n_wl_168_19_t n_wl_169_19_t n_wl_170_19_t n_wl_171_19_t n_wl_172_19_t n_wl_173_19_t n_wl_174_19_t n_wl_175_19_t
+ n_wl_176_19_t n_wl_177_19_t n_wl_178_19_t n_wl_179_19_t n_wl_180_19_t n_wl_181_19_t n_wl_182_19_t n_wl_183_19_t n_wl_184_19_t n_wl_185_19_t n_wl_186_19_t n_wl_187_19_t n_wl_188_19_t n_wl_189_19_t n_wl_190_19_t n_wl_191_19_t
+ n_wl_192_19_t n_wl_193_19_t n_wl_194_19_t n_wl_195_19_t n_wl_196_19_t n_wl_197_19_t n_wl_198_19_t n_wl_199_19_t n_wl_200_19_t n_wl_201_19_t n_wl_202_19_t n_wl_203_19_t n_wl_204_19_t n_wl_205_19_t n_wl_206_19_t n_wl_207_19_t
+ n_wl_208_19_t n_wl_209_19_t n_wl_210_19_t n_wl_211_19_t n_wl_212_19_t n_wl_213_19_t n_wl_214_19_t n_wl_215_19_t n_wl_216_19_t n_wl_217_19_t n_wl_218_19_t n_wl_219_19_t n_wl_220_19_t n_wl_221_19_t n_wl_222_19_t n_wl_223_19_t
+ n_wl_224_19_t n_wl_225_19_t n_wl_226_19_t n_wl_227_19_t n_wl_228_19_t n_wl_229_19_t n_wl_230_19_t n_wl_231_19_t n_wl_232_19_t n_wl_233_19_t n_wl_234_19_t n_wl_235_19_t n_wl_236_19_t n_wl_237_19_t n_wl_238_19_t n_wl_239_19_t
+ n_wl_240_19_t n_wl_241_19_t n_wl_242_19_t n_wl_243_19_t n_wl_244_19_t n_wl_245_19_t n_wl_246_19_t n_wl_247_19_t n_wl_248_19_t n_wl_249_19_t n_wl_250_19_t n_wl_251_19_t n_wl_252_19_t n_wl_253_19_t n_wl_254_19_t n_wl_255_19_t
+ n_wl_0_20_t n_wl_1_20_t n_wl_2_20_t n_wl_3_20_t n_wl_4_20_t n_wl_5_20_t n_wl_6_20_t n_wl_7_20_t n_wl_8_20_t n_wl_9_20_t n_wl_10_20_t n_wl_11_20_t n_wl_12_20_t n_wl_13_20_t n_wl_14_20_t n_wl_15_20_t
+ n_wl_16_20_t n_wl_17_20_t n_wl_18_20_t n_wl_19_20_t n_wl_20_20_t n_wl_21_20_t n_wl_22_20_t n_wl_23_20_t n_wl_24_20_t n_wl_25_20_t n_wl_26_20_t n_wl_27_20_t n_wl_28_20_t n_wl_29_20_t n_wl_30_20_t n_wl_31_20_t
+ n_wl_32_20_t n_wl_33_20_t n_wl_34_20_t n_wl_35_20_t n_wl_36_20_t n_wl_37_20_t n_wl_38_20_t n_wl_39_20_t n_wl_40_20_t n_wl_41_20_t n_wl_42_20_t n_wl_43_20_t n_wl_44_20_t n_wl_45_20_t n_wl_46_20_t n_wl_47_20_t
+ n_wl_48_20_t n_wl_49_20_t n_wl_50_20_t n_wl_51_20_t n_wl_52_20_t n_wl_53_20_t n_wl_54_20_t n_wl_55_20_t n_wl_56_20_t n_wl_57_20_t n_wl_58_20_t n_wl_59_20_t n_wl_60_20_t n_wl_61_20_t n_wl_62_20_t n_wl_63_20_t
+ n_wl_64_20_t n_wl_65_20_t n_wl_66_20_t n_wl_67_20_t n_wl_68_20_t n_wl_69_20_t n_wl_70_20_t n_wl_71_20_t n_wl_72_20_t n_wl_73_20_t n_wl_74_20_t n_wl_75_20_t n_wl_76_20_t n_wl_77_20_t n_wl_78_20_t n_wl_79_20_t
+ n_wl_80_20_t n_wl_81_20_t n_wl_82_20_t n_wl_83_20_t n_wl_84_20_t n_wl_85_20_t n_wl_86_20_t n_wl_87_20_t n_wl_88_20_t n_wl_89_20_t n_wl_90_20_t n_wl_91_20_t n_wl_92_20_t n_wl_93_20_t n_wl_94_20_t n_wl_95_20_t
+ n_wl_96_20_t n_wl_97_20_t n_wl_98_20_t n_wl_99_20_t n_wl_100_20_t n_wl_101_20_t n_wl_102_20_t n_wl_103_20_t n_wl_104_20_t n_wl_105_20_t n_wl_106_20_t n_wl_107_20_t n_wl_108_20_t n_wl_109_20_t n_wl_110_20_t n_wl_111_20_t
+ n_wl_112_20_t n_wl_113_20_t n_wl_114_20_t n_wl_115_20_t n_wl_116_20_t n_wl_117_20_t n_wl_118_20_t n_wl_119_20_t n_wl_120_20_t n_wl_121_20_t n_wl_122_20_t n_wl_123_20_t n_wl_124_20_t n_wl_125_20_t n_wl_126_20_t n_wl_127_20_t
+ n_wl_128_20_t n_wl_129_20_t n_wl_130_20_t n_wl_131_20_t n_wl_132_20_t n_wl_133_20_t n_wl_134_20_t n_wl_135_20_t n_wl_136_20_t n_wl_137_20_t n_wl_138_20_t n_wl_139_20_t n_wl_140_20_t n_wl_141_20_t n_wl_142_20_t n_wl_143_20_t
+ n_wl_144_20_t n_wl_145_20_t n_wl_146_20_t n_wl_147_20_t n_wl_148_20_t n_wl_149_20_t n_wl_150_20_t n_wl_151_20_t n_wl_152_20_t n_wl_153_20_t n_wl_154_20_t n_wl_155_20_t n_wl_156_20_t n_wl_157_20_t n_wl_158_20_t n_wl_159_20_t
+ n_wl_160_20_t n_wl_161_20_t n_wl_162_20_t n_wl_163_20_t n_wl_164_20_t n_wl_165_20_t n_wl_166_20_t n_wl_167_20_t n_wl_168_20_t n_wl_169_20_t n_wl_170_20_t n_wl_171_20_t n_wl_172_20_t n_wl_173_20_t n_wl_174_20_t n_wl_175_20_t
+ n_wl_176_20_t n_wl_177_20_t n_wl_178_20_t n_wl_179_20_t n_wl_180_20_t n_wl_181_20_t n_wl_182_20_t n_wl_183_20_t n_wl_184_20_t n_wl_185_20_t n_wl_186_20_t n_wl_187_20_t n_wl_188_20_t n_wl_189_20_t n_wl_190_20_t n_wl_191_20_t
+ n_wl_192_20_t n_wl_193_20_t n_wl_194_20_t n_wl_195_20_t n_wl_196_20_t n_wl_197_20_t n_wl_198_20_t n_wl_199_20_t n_wl_200_20_t n_wl_201_20_t n_wl_202_20_t n_wl_203_20_t n_wl_204_20_t n_wl_205_20_t n_wl_206_20_t n_wl_207_20_t
+ n_wl_208_20_t n_wl_209_20_t n_wl_210_20_t n_wl_211_20_t n_wl_212_20_t n_wl_213_20_t n_wl_214_20_t n_wl_215_20_t n_wl_216_20_t n_wl_217_20_t n_wl_218_20_t n_wl_219_20_t n_wl_220_20_t n_wl_221_20_t n_wl_222_20_t n_wl_223_20_t
+ n_wl_224_20_t n_wl_225_20_t n_wl_226_20_t n_wl_227_20_t n_wl_228_20_t n_wl_229_20_t n_wl_230_20_t n_wl_231_20_t n_wl_232_20_t n_wl_233_20_t n_wl_234_20_t n_wl_235_20_t n_wl_236_20_t n_wl_237_20_t n_wl_238_20_t n_wl_239_20_t
+ n_wl_240_20_t n_wl_241_20_t n_wl_242_20_t n_wl_243_20_t n_wl_244_20_t n_wl_245_20_t n_wl_246_20_t n_wl_247_20_t n_wl_248_20_t n_wl_249_20_t n_wl_250_20_t n_wl_251_20_t n_wl_252_20_t n_wl_253_20_t n_wl_254_20_t n_wl_255_20_t
+ blprechn_19 wd_19 wrena_19 wrenan_19 sae_19 dout_19
+ yseln_1_19 yseln_2_19 yseln_3_19 yseln_4_19 ysel_1_19 ysel_2_19 ysel_3_19 ysel_4_19
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_20_t n_wl_33_20_t n_wl_34_20_t n_wl_35_20_t n_wl_36_20_t n_wl_37_20_t n_wl_38_20_t n_wl_39_20_t n_wl_40_20_t n_wl_41_20_t n_wl_42_20_t n_wl_43_20_t n_wl_44_20_t n_wl_45_20_t n_wl_46_20_t n_wl_47_20_t
+ n_wl_48_20_t n_wl_49_20_t n_wl_50_20_t n_wl_51_20_t n_wl_52_20_t n_wl_53_20_t n_wl_54_20_t n_wl_55_20_t n_wl_56_20_t n_wl_57_20_t n_wl_58_20_t n_wl_59_20_t n_wl_60_20_t n_wl_61_20_t n_wl_62_20_t n_wl_63_20_t
+ n_wl_64_20_t n_wl_65_20_t n_wl_66_20_t n_wl_67_20_t n_wl_68_20_t n_wl_69_20_t n_wl_70_20_t n_wl_71_20_t n_wl_72_20_t n_wl_73_20_t n_wl_74_20_t n_wl_75_20_t n_wl_76_20_t n_wl_77_20_t n_wl_78_20_t n_wl_79_20_t
+ n_wl_80_20_t n_wl_81_20_t n_wl_82_20_t n_wl_83_20_t n_wl_84_20_t n_wl_85_20_t n_wl_86_20_t n_wl_87_20_t n_wl_88_20_t n_wl_89_20_t n_wl_90_20_t n_wl_91_20_t n_wl_92_20_t n_wl_93_20_t n_wl_94_20_t n_wl_95_20_t
+ n_wl_96_20_t n_wl_97_20_t n_wl_98_20_t n_wl_99_20_t n_wl_100_20_t n_wl_101_20_t n_wl_102_20_t n_wl_103_20_t n_wl_104_20_t n_wl_105_20_t n_wl_106_20_t n_wl_107_20_t n_wl_108_20_t n_wl_109_20_t n_wl_110_20_t n_wl_111_20_t
+ n_wl_112_20_t n_wl_113_20_t n_wl_114_20_t n_wl_115_20_t n_wl_116_20_t n_wl_117_20_t n_wl_118_20_t n_wl_119_20_t n_wl_120_20_t n_wl_121_20_t n_wl_122_20_t n_wl_123_20_t n_wl_124_20_t n_wl_125_20_t n_wl_126_20_t n_wl_127_20_t
+ n_wl_128_20_t n_wl_129_20_t n_wl_130_20_t n_wl_131_20_t n_wl_132_20_t n_wl_133_20_t n_wl_134_20_t n_wl_135_20_t n_wl_136_20_t n_wl_137_20_t n_wl_138_20_t n_wl_139_20_t n_wl_140_20_t n_wl_141_20_t n_wl_142_20_t n_wl_143_20_t
+ n_wl_144_20_t n_wl_145_20_t n_wl_146_20_t n_wl_147_20_t n_wl_148_20_t n_wl_149_20_t n_wl_150_20_t n_wl_151_20_t n_wl_152_20_t n_wl_153_20_t n_wl_154_20_t n_wl_155_20_t n_wl_156_20_t n_wl_157_20_t n_wl_158_20_t n_wl_159_20_t
+ n_wl_160_20_t n_wl_161_20_t n_wl_162_20_t n_wl_163_20_t n_wl_164_20_t n_wl_165_20_t n_wl_166_20_t n_wl_167_20_t n_wl_168_20_t n_wl_169_20_t n_wl_170_20_t n_wl_171_20_t n_wl_172_20_t n_wl_173_20_t n_wl_174_20_t n_wl_175_20_t
+ n_wl_176_20_t n_wl_177_20_t n_wl_178_20_t n_wl_179_20_t n_wl_180_20_t n_wl_181_20_t n_wl_182_20_t n_wl_183_20_t n_wl_184_20_t n_wl_185_20_t n_wl_186_20_t n_wl_187_20_t n_wl_188_20_t n_wl_189_20_t n_wl_190_20_t n_wl_191_20_t
+ n_wl_192_20_t n_wl_193_20_t n_wl_194_20_t n_wl_195_20_t n_wl_196_20_t n_wl_197_20_t n_wl_198_20_t n_wl_199_20_t n_wl_200_20_t n_wl_201_20_t n_wl_202_20_t n_wl_203_20_t n_wl_204_20_t n_wl_205_20_t n_wl_206_20_t n_wl_207_20_t
+ n_wl_208_20_t n_wl_209_20_t n_wl_210_20_t n_wl_211_20_t n_wl_212_20_t n_wl_213_20_t n_wl_214_20_t n_wl_215_20_t n_wl_216_20_t n_wl_217_20_t n_wl_218_20_t n_wl_219_20_t n_wl_220_20_t n_wl_221_20_t n_wl_222_20_t n_wl_223_20_t
+ n_wl_224_20_t n_wl_225_20_t n_wl_226_20_t n_wl_227_20_t n_wl_228_20_t n_wl_229_20_t n_wl_230_20_t n_wl_231_20_t n_wl_232_20_t n_wl_233_20_t n_wl_234_20_t n_wl_235_20_t n_wl_236_20_t n_wl_237_20_t n_wl_238_20_t n_wl_239_20_t
+ n_wl_240_20_t n_wl_241_20_t n_wl_242_20_t n_wl_243_20_t n_wl_244_20_t n_wl_245_20_t n_wl_246_20_t n_wl_247_20_t n_wl_248_20_t n_wl_249_20_t n_wl_250_20_t n_wl_251_20_t n_wl_252_20_t n_wl_253_20_t n_wl_254_20_t n_wl_255_20_t
+ n_wl_0_21_t n_wl_1_21_t n_wl_2_21_t n_wl_3_21_t n_wl_4_21_t n_wl_5_21_t n_wl_6_21_t n_wl_7_21_t n_wl_8_21_t n_wl_9_21_t n_wl_10_21_t n_wl_11_21_t n_wl_12_21_t n_wl_13_21_t n_wl_14_21_t n_wl_15_21_t
+ n_wl_16_21_t n_wl_17_21_t n_wl_18_21_t n_wl_19_21_t n_wl_20_21_t n_wl_21_21_t n_wl_22_21_t n_wl_23_21_t n_wl_24_21_t n_wl_25_21_t n_wl_26_21_t n_wl_27_21_t n_wl_28_21_t n_wl_29_21_t n_wl_30_21_t n_wl_31_21_t
+ n_wl_32_21_t n_wl_33_21_t n_wl_34_21_t n_wl_35_21_t n_wl_36_21_t n_wl_37_21_t n_wl_38_21_t n_wl_39_21_t n_wl_40_21_t n_wl_41_21_t n_wl_42_21_t n_wl_43_21_t n_wl_44_21_t n_wl_45_21_t n_wl_46_21_t n_wl_47_21_t
+ n_wl_48_21_t n_wl_49_21_t n_wl_50_21_t n_wl_51_21_t n_wl_52_21_t n_wl_53_21_t n_wl_54_21_t n_wl_55_21_t n_wl_56_21_t n_wl_57_21_t n_wl_58_21_t n_wl_59_21_t n_wl_60_21_t n_wl_61_21_t n_wl_62_21_t n_wl_63_21_t
+ n_wl_64_21_t n_wl_65_21_t n_wl_66_21_t n_wl_67_21_t n_wl_68_21_t n_wl_69_21_t n_wl_70_21_t n_wl_71_21_t n_wl_72_21_t n_wl_73_21_t n_wl_74_21_t n_wl_75_21_t n_wl_76_21_t n_wl_77_21_t n_wl_78_21_t n_wl_79_21_t
+ n_wl_80_21_t n_wl_81_21_t n_wl_82_21_t n_wl_83_21_t n_wl_84_21_t n_wl_85_21_t n_wl_86_21_t n_wl_87_21_t n_wl_88_21_t n_wl_89_21_t n_wl_90_21_t n_wl_91_21_t n_wl_92_21_t n_wl_93_21_t n_wl_94_21_t n_wl_95_21_t
+ n_wl_96_21_t n_wl_97_21_t n_wl_98_21_t n_wl_99_21_t n_wl_100_21_t n_wl_101_21_t n_wl_102_21_t n_wl_103_21_t n_wl_104_21_t n_wl_105_21_t n_wl_106_21_t n_wl_107_21_t n_wl_108_21_t n_wl_109_21_t n_wl_110_21_t n_wl_111_21_t
+ n_wl_112_21_t n_wl_113_21_t n_wl_114_21_t n_wl_115_21_t n_wl_116_21_t n_wl_117_21_t n_wl_118_21_t n_wl_119_21_t n_wl_120_21_t n_wl_121_21_t n_wl_122_21_t n_wl_123_21_t n_wl_124_21_t n_wl_125_21_t n_wl_126_21_t n_wl_127_21_t
+ n_wl_128_21_t n_wl_129_21_t n_wl_130_21_t n_wl_131_21_t n_wl_132_21_t n_wl_133_21_t n_wl_134_21_t n_wl_135_21_t n_wl_136_21_t n_wl_137_21_t n_wl_138_21_t n_wl_139_21_t n_wl_140_21_t n_wl_141_21_t n_wl_142_21_t n_wl_143_21_t
+ n_wl_144_21_t n_wl_145_21_t n_wl_146_21_t n_wl_147_21_t n_wl_148_21_t n_wl_149_21_t n_wl_150_21_t n_wl_151_21_t n_wl_152_21_t n_wl_153_21_t n_wl_154_21_t n_wl_155_21_t n_wl_156_21_t n_wl_157_21_t n_wl_158_21_t n_wl_159_21_t
+ n_wl_160_21_t n_wl_161_21_t n_wl_162_21_t n_wl_163_21_t n_wl_164_21_t n_wl_165_21_t n_wl_166_21_t n_wl_167_21_t n_wl_168_21_t n_wl_169_21_t n_wl_170_21_t n_wl_171_21_t n_wl_172_21_t n_wl_173_21_t n_wl_174_21_t n_wl_175_21_t
+ n_wl_176_21_t n_wl_177_21_t n_wl_178_21_t n_wl_179_21_t n_wl_180_21_t n_wl_181_21_t n_wl_182_21_t n_wl_183_21_t n_wl_184_21_t n_wl_185_21_t n_wl_186_21_t n_wl_187_21_t n_wl_188_21_t n_wl_189_21_t n_wl_190_21_t n_wl_191_21_t
+ n_wl_192_21_t n_wl_193_21_t n_wl_194_21_t n_wl_195_21_t n_wl_196_21_t n_wl_197_21_t n_wl_198_21_t n_wl_199_21_t n_wl_200_21_t n_wl_201_21_t n_wl_202_21_t n_wl_203_21_t n_wl_204_21_t n_wl_205_21_t n_wl_206_21_t n_wl_207_21_t
+ n_wl_208_21_t n_wl_209_21_t n_wl_210_21_t n_wl_211_21_t n_wl_212_21_t n_wl_213_21_t n_wl_214_21_t n_wl_215_21_t n_wl_216_21_t n_wl_217_21_t n_wl_218_21_t n_wl_219_21_t n_wl_220_21_t n_wl_221_21_t n_wl_222_21_t n_wl_223_21_t
+ n_wl_224_21_t n_wl_225_21_t n_wl_226_21_t n_wl_227_21_t n_wl_228_21_t n_wl_229_21_t n_wl_230_21_t n_wl_231_21_t n_wl_232_21_t n_wl_233_21_t n_wl_234_21_t n_wl_235_21_t n_wl_236_21_t n_wl_237_21_t n_wl_238_21_t n_wl_239_21_t
+ n_wl_240_21_t n_wl_241_21_t n_wl_242_21_t n_wl_243_21_t n_wl_244_21_t n_wl_245_21_t n_wl_246_21_t n_wl_247_21_t n_wl_248_21_t n_wl_249_21_t n_wl_250_21_t n_wl_251_21_t n_wl_252_21_t n_wl_253_21_t n_wl_254_21_t n_wl_255_21_t
+ blprechn_20 wd_20 wrena_20 wrenan_20 sae_20 dout_20
+ yseln_1_20 yseln_2_20 yseln_3_20 yseln_4_20 ysel_1_20 ysel_2_20 ysel_3_20 ysel_4_20
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_21_t n_wl_33_21_t n_wl_34_21_t n_wl_35_21_t n_wl_36_21_t n_wl_37_21_t n_wl_38_21_t n_wl_39_21_t n_wl_40_21_t n_wl_41_21_t n_wl_42_21_t n_wl_43_21_t n_wl_44_21_t n_wl_45_21_t n_wl_46_21_t n_wl_47_21_t
+ n_wl_48_21_t n_wl_49_21_t n_wl_50_21_t n_wl_51_21_t n_wl_52_21_t n_wl_53_21_t n_wl_54_21_t n_wl_55_21_t n_wl_56_21_t n_wl_57_21_t n_wl_58_21_t n_wl_59_21_t n_wl_60_21_t n_wl_61_21_t n_wl_62_21_t n_wl_63_21_t
+ n_wl_64_21_t n_wl_65_21_t n_wl_66_21_t n_wl_67_21_t n_wl_68_21_t n_wl_69_21_t n_wl_70_21_t n_wl_71_21_t n_wl_72_21_t n_wl_73_21_t n_wl_74_21_t n_wl_75_21_t n_wl_76_21_t n_wl_77_21_t n_wl_78_21_t n_wl_79_21_t
+ n_wl_80_21_t n_wl_81_21_t n_wl_82_21_t n_wl_83_21_t n_wl_84_21_t n_wl_85_21_t n_wl_86_21_t n_wl_87_21_t n_wl_88_21_t n_wl_89_21_t n_wl_90_21_t n_wl_91_21_t n_wl_92_21_t n_wl_93_21_t n_wl_94_21_t n_wl_95_21_t
+ n_wl_96_21_t n_wl_97_21_t n_wl_98_21_t n_wl_99_21_t n_wl_100_21_t n_wl_101_21_t n_wl_102_21_t n_wl_103_21_t n_wl_104_21_t n_wl_105_21_t n_wl_106_21_t n_wl_107_21_t n_wl_108_21_t n_wl_109_21_t n_wl_110_21_t n_wl_111_21_t
+ n_wl_112_21_t n_wl_113_21_t n_wl_114_21_t n_wl_115_21_t n_wl_116_21_t n_wl_117_21_t n_wl_118_21_t n_wl_119_21_t n_wl_120_21_t n_wl_121_21_t n_wl_122_21_t n_wl_123_21_t n_wl_124_21_t n_wl_125_21_t n_wl_126_21_t n_wl_127_21_t
+ n_wl_128_21_t n_wl_129_21_t n_wl_130_21_t n_wl_131_21_t n_wl_132_21_t n_wl_133_21_t n_wl_134_21_t n_wl_135_21_t n_wl_136_21_t n_wl_137_21_t n_wl_138_21_t n_wl_139_21_t n_wl_140_21_t n_wl_141_21_t n_wl_142_21_t n_wl_143_21_t
+ n_wl_144_21_t n_wl_145_21_t n_wl_146_21_t n_wl_147_21_t n_wl_148_21_t n_wl_149_21_t n_wl_150_21_t n_wl_151_21_t n_wl_152_21_t n_wl_153_21_t n_wl_154_21_t n_wl_155_21_t n_wl_156_21_t n_wl_157_21_t n_wl_158_21_t n_wl_159_21_t
+ n_wl_160_21_t n_wl_161_21_t n_wl_162_21_t n_wl_163_21_t n_wl_164_21_t n_wl_165_21_t n_wl_166_21_t n_wl_167_21_t n_wl_168_21_t n_wl_169_21_t n_wl_170_21_t n_wl_171_21_t n_wl_172_21_t n_wl_173_21_t n_wl_174_21_t n_wl_175_21_t
+ n_wl_176_21_t n_wl_177_21_t n_wl_178_21_t n_wl_179_21_t n_wl_180_21_t n_wl_181_21_t n_wl_182_21_t n_wl_183_21_t n_wl_184_21_t n_wl_185_21_t n_wl_186_21_t n_wl_187_21_t n_wl_188_21_t n_wl_189_21_t n_wl_190_21_t n_wl_191_21_t
+ n_wl_192_21_t n_wl_193_21_t n_wl_194_21_t n_wl_195_21_t n_wl_196_21_t n_wl_197_21_t n_wl_198_21_t n_wl_199_21_t n_wl_200_21_t n_wl_201_21_t n_wl_202_21_t n_wl_203_21_t n_wl_204_21_t n_wl_205_21_t n_wl_206_21_t n_wl_207_21_t
+ n_wl_208_21_t n_wl_209_21_t n_wl_210_21_t n_wl_211_21_t n_wl_212_21_t n_wl_213_21_t n_wl_214_21_t n_wl_215_21_t n_wl_216_21_t n_wl_217_21_t n_wl_218_21_t n_wl_219_21_t n_wl_220_21_t n_wl_221_21_t n_wl_222_21_t n_wl_223_21_t
+ n_wl_224_21_t n_wl_225_21_t n_wl_226_21_t n_wl_227_21_t n_wl_228_21_t n_wl_229_21_t n_wl_230_21_t n_wl_231_21_t n_wl_232_21_t n_wl_233_21_t n_wl_234_21_t n_wl_235_21_t n_wl_236_21_t n_wl_237_21_t n_wl_238_21_t n_wl_239_21_t
+ n_wl_240_21_t n_wl_241_21_t n_wl_242_21_t n_wl_243_21_t n_wl_244_21_t n_wl_245_21_t n_wl_246_21_t n_wl_247_21_t n_wl_248_21_t n_wl_249_21_t n_wl_250_21_t n_wl_251_21_t n_wl_252_21_t n_wl_253_21_t n_wl_254_21_t n_wl_255_21_t
+ n_wl_0_22_t n_wl_1_22_t n_wl_2_22_t n_wl_3_22_t n_wl_4_22_t n_wl_5_22_t n_wl_6_22_t n_wl_7_22_t n_wl_8_22_t n_wl_9_22_t n_wl_10_22_t n_wl_11_22_t n_wl_12_22_t n_wl_13_22_t n_wl_14_22_t n_wl_15_22_t
+ n_wl_16_22_t n_wl_17_22_t n_wl_18_22_t n_wl_19_22_t n_wl_20_22_t n_wl_21_22_t n_wl_22_22_t n_wl_23_22_t n_wl_24_22_t n_wl_25_22_t n_wl_26_22_t n_wl_27_22_t n_wl_28_22_t n_wl_29_22_t n_wl_30_22_t n_wl_31_22_t
+ n_wl_32_22_t n_wl_33_22_t n_wl_34_22_t n_wl_35_22_t n_wl_36_22_t n_wl_37_22_t n_wl_38_22_t n_wl_39_22_t n_wl_40_22_t n_wl_41_22_t n_wl_42_22_t n_wl_43_22_t n_wl_44_22_t n_wl_45_22_t n_wl_46_22_t n_wl_47_22_t
+ n_wl_48_22_t n_wl_49_22_t n_wl_50_22_t n_wl_51_22_t n_wl_52_22_t n_wl_53_22_t n_wl_54_22_t n_wl_55_22_t n_wl_56_22_t n_wl_57_22_t n_wl_58_22_t n_wl_59_22_t n_wl_60_22_t n_wl_61_22_t n_wl_62_22_t n_wl_63_22_t
+ n_wl_64_22_t n_wl_65_22_t n_wl_66_22_t n_wl_67_22_t n_wl_68_22_t n_wl_69_22_t n_wl_70_22_t n_wl_71_22_t n_wl_72_22_t n_wl_73_22_t n_wl_74_22_t n_wl_75_22_t n_wl_76_22_t n_wl_77_22_t n_wl_78_22_t n_wl_79_22_t
+ n_wl_80_22_t n_wl_81_22_t n_wl_82_22_t n_wl_83_22_t n_wl_84_22_t n_wl_85_22_t n_wl_86_22_t n_wl_87_22_t n_wl_88_22_t n_wl_89_22_t n_wl_90_22_t n_wl_91_22_t n_wl_92_22_t n_wl_93_22_t n_wl_94_22_t n_wl_95_22_t
+ n_wl_96_22_t n_wl_97_22_t n_wl_98_22_t n_wl_99_22_t n_wl_100_22_t n_wl_101_22_t n_wl_102_22_t n_wl_103_22_t n_wl_104_22_t n_wl_105_22_t n_wl_106_22_t n_wl_107_22_t n_wl_108_22_t n_wl_109_22_t n_wl_110_22_t n_wl_111_22_t
+ n_wl_112_22_t n_wl_113_22_t n_wl_114_22_t n_wl_115_22_t n_wl_116_22_t n_wl_117_22_t n_wl_118_22_t n_wl_119_22_t n_wl_120_22_t n_wl_121_22_t n_wl_122_22_t n_wl_123_22_t n_wl_124_22_t n_wl_125_22_t n_wl_126_22_t n_wl_127_22_t
+ n_wl_128_22_t n_wl_129_22_t n_wl_130_22_t n_wl_131_22_t n_wl_132_22_t n_wl_133_22_t n_wl_134_22_t n_wl_135_22_t n_wl_136_22_t n_wl_137_22_t n_wl_138_22_t n_wl_139_22_t n_wl_140_22_t n_wl_141_22_t n_wl_142_22_t n_wl_143_22_t
+ n_wl_144_22_t n_wl_145_22_t n_wl_146_22_t n_wl_147_22_t n_wl_148_22_t n_wl_149_22_t n_wl_150_22_t n_wl_151_22_t n_wl_152_22_t n_wl_153_22_t n_wl_154_22_t n_wl_155_22_t n_wl_156_22_t n_wl_157_22_t n_wl_158_22_t n_wl_159_22_t
+ n_wl_160_22_t n_wl_161_22_t n_wl_162_22_t n_wl_163_22_t n_wl_164_22_t n_wl_165_22_t n_wl_166_22_t n_wl_167_22_t n_wl_168_22_t n_wl_169_22_t n_wl_170_22_t n_wl_171_22_t n_wl_172_22_t n_wl_173_22_t n_wl_174_22_t n_wl_175_22_t
+ n_wl_176_22_t n_wl_177_22_t n_wl_178_22_t n_wl_179_22_t n_wl_180_22_t n_wl_181_22_t n_wl_182_22_t n_wl_183_22_t n_wl_184_22_t n_wl_185_22_t n_wl_186_22_t n_wl_187_22_t n_wl_188_22_t n_wl_189_22_t n_wl_190_22_t n_wl_191_22_t
+ n_wl_192_22_t n_wl_193_22_t n_wl_194_22_t n_wl_195_22_t n_wl_196_22_t n_wl_197_22_t n_wl_198_22_t n_wl_199_22_t n_wl_200_22_t n_wl_201_22_t n_wl_202_22_t n_wl_203_22_t n_wl_204_22_t n_wl_205_22_t n_wl_206_22_t n_wl_207_22_t
+ n_wl_208_22_t n_wl_209_22_t n_wl_210_22_t n_wl_211_22_t n_wl_212_22_t n_wl_213_22_t n_wl_214_22_t n_wl_215_22_t n_wl_216_22_t n_wl_217_22_t n_wl_218_22_t n_wl_219_22_t n_wl_220_22_t n_wl_221_22_t n_wl_222_22_t n_wl_223_22_t
+ n_wl_224_22_t n_wl_225_22_t n_wl_226_22_t n_wl_227_22_t n_wl_228_22_t n_wl_229_22_t n_wl_230_22_t n_wl_231_22_t n_wl_232_22_t n_wl_233_22_t n_wl_234_22_t n_wl_235_22_t n_wl_236_22_t n_wl_237_22_t n_wl_238_22_t n_wl_239_22_t
+ n_wl_240_22_t n_wl_241_22_t n_wl_242_22_t n_wl_243_22_t n_wl_244_22_t n_wl_245_22_t n_wl_246_22_t n_wl_247_22_t n_wl_248_22_t n_wl_249_22_t n_wl_250_22_t n_wl_251_22_t n_wl_252_22_t n_wl_253_22_t n_wl_254_22_t n_wl_255_22_t
+ blprechn_21 wd_21 wrena_21 wrenan_21 sae_21 dout_21
+ yseln_1_21 yseln_2_21 yseln_3_21 yseln_4_21 ysel_1_21 ysel_2_21 ysel_3_21 ysel_4_21
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_22_t n_wl_33_22_t n_wl_34_22_t n_wl_35_22_t n_wl_36_22_t n_wl_37_22_t n_wl_38_22_t n_wl_39_22_t n_wl_40_22_t n_wl_41_22_t n_wl_42_22_t n_wl_43_22_t n_wl_44_22_t n_wl_45_22_t n_wl_46_22_t n_wl_47_22_t
+ n_wl_48_22_t n_wl_49_22_t n_wl_50_22_t n_wl_51_22_t n_wl_52_22_t n_wl_53_22_t n_wl_54_22_t n_wl_55_22_t n_wl_56_22_t n_wl_57_22_t n_wl_58_22_t n_wl_59_22_t n_wl_60_22_t n_wl_61_22_t n_wl_62_22_t n_wl_63_22_t
+ n_wl_64_22_t n_wl_65_22_t n_wl_66_22_t n_wl_67_22_t n_wl_68_22_t n_wl_69_22_t n_wl_70_22_t n_wl_71_22_t n_wl_72_22_t n_wl_73_22_t n_wl_74_22_t n_wl_75_22_t n_wl_76_22_t n_wl_77_22_t n_wl_78_22_t n_wl_79_22_t
+ n_wl_80_22_t n_wl_81_22_t n_wl_82_22_t n_wl_83_22_t n_wl_84_22_t n_wl_85_22_t n_wl_86_22_t n_wl_87_22_t n_wl_88_22_t n_wl_89_22_t n_wl_90_22_t n_wl_91_22_t n_wl_92_22_t n_wl_93_22_t n_wl_94_22_t n_wl_95_22_t
+ n_wl_96_22_t n_wl_97_22_t n_wl_98_22_t n_wl_99_22_t n_wl_100_22_t n_wl_101_22_t n_wl_102_22_t n_wl_103_22_t n_wl_104_22_t n_wl_105_22_t n_wl_106_22_t n_wl_107_22_t n_wl_108_22_t n_wl_109_22_t n_wl_110_22_t n_wl_111_22_t
+ n_wl_112_22_t n_wl_113_22_t n_wl_114_22_t n_wl_115_22_t n_wl_116_22_t n_wl_117_22_t n_wl_118_22_t n_wl_119_22_t n_wl_120_22_t n_wl_121_22_t n_wl_122_22_t n_wl_123_22_t n_wl_124_22_t n_wl_125_22_t n_wl_126_22_t n_wl_127_22_t
+ n_wl_128_22_t n_wl_129_22_t n_wl_130_22_t n_wl_131_22_t n_wl_132_22_t n_wl_133_22_t n_wl_134_22_t n_wl_135_22_t n_wl_136_22_t n_wl_137_22_t n_wl_138_22_t n_wl_139_22_t n_wl_140_22_t n_wl_141_22_t n_wl_142_22_t n_wl_143_22_t
+ n_wl_144_22_t n_wl_145_22_t n_wl_146_22_t n_wl_147_22_t n_wl_148_22_t n_wl_149_22_t n_wl_150_22_t n_wl_151_22_t n_wl_152_22_t n_wl_153_22_t n_wl_154_22_t n_wl_155_22_t n_wl_156_22_t n_wl_157_22_t n_wl_158_22_t n_wl_159_22_t
+ n_wl_160_22_t n_wl_161_22_t n_wl_162_22_t n_wl_163_22_t n_wl_164_22_t n_wl_165_22_t n_wl_166_22_t n_wl_167_22_t n_wl_168_22_t n_wl_169_22_t n_wl_170_22_t n_wl_171_22_t n_wl_172_22_t n_wl_173_22_t n_wl_174_22_t n_wl_175_22_t
+ n_wl_176_22_t n_wl_177_22_t n_wl_178_22_t n_wl_179_22_t n_wl_180_22_t n_wl_181_22_t n_wl_182_22_t n_wl_183_22_t n_wl_184_22_t n_wl_185_22_t n_wl_186_22_t n_wl_187_22_t n_wl_188_22_t n_wl_189_22_t n_wl_190_22_t n_wl_191_22_t
+ n_wl_192_22_t n_wl_193_22_t n_wl_194_22_t n_wl_195_22_t n_wl_196_22_t n_wl_197_22_t n_wl_198_22_t n_wl_199_22_t n_wl_200_22_t n_wl_201_22_t n_wl_202_22_t n_wl_203_22_t n_wl_204_22_t n_wl_205_22_t n_wl_206_22_t n_wl_207_22_t
+ n_wl_208_22_t n_wl_209_22_t n_wl_210_22_t n_wl_211_22_t n_wl_212_22_t n_wl_213_22_t n_wl_214_22_t n_wl_215_22_t n_wl_216_22_t n_wl_217_22_t n_wl_218_22_t n_wl_219_22_t n_wl_220_22_t n_wl_221_22_t n_wl_222_22_t n_wl_223_22_t
+ n_wl_224_22_t n_wl_225_22_t n_wl_226_22_t n_wl_227_22_t n_wl_228_22_t n_wl_229_22_t n_wl_230_22_t n_wl_231_22_t n_wl_232_22_t n_wl_233_22_t n_wl_234_22_t n_wl_235_22_t n_wl_236_22_t n_wl_237_22_t n_wl_238_22_t n_wl_239_22_t
+ n_wl_240_22_t n_wl_241_22_t n_wl_242_22_t n_wl_243_22_t n_wl_244_22_t n_wl_245_22_t n_wl_246_22_t n_wl_247_22_t n_wl_248_22_t n_wl_249_22_t n_wl_250_22_t n_wl_251_22_t n_wl_252_22_t n_wl_253_22_t n_wl_254_22_t n_wl_255_22_t
+ n_wl_0_23_t n_wl_1_23_t n_wl_2_23_t n_wl_3_23_t n_wl_4_23_t n_wl_5_23_t n_wl_6_23_t n_wl_7_23_t n_wl_8_23_t n_wl_9_23_t n_wl_10_23_t n_wl_11_23_t n_wl_12_23_t n_wl_13_23_t n_wl_14_23_t n_wl_15_23_t
+ n_wl_16_23_t n_wl_17_23_t n_wl_18_23_t n_wl_19_23_t n_wl_20_23_t n_wl_21_23_t n_wl_22_23_t n_wl_23_23_t n_wl_24_23_t n_wl_25_23_t n_wl_26_23_t n_wl_27_23_t n_wl_28_23_t n_wl_29_23_t n_wl_30_23_t n_wl_31_23_t
+ n_wl_32_23_t n_wl_33_23_t n_wl_34_23_t n_wl_35_23_t n_wl_36_23_t n_wl_37_23_t n_wl_38_23_t n_wl_39_23_t n_wl_40_23_t n_wl_41_23_t n_wl_42_23_t n_wl_43_23_t n_wl_44_23_t n_wl_45_23_t n_wl_46_23_t n_wl_47_23_t
+ n_wl_48_23_t n_wl_49_23_t n_wl_50_23_t n_wl_51_23_t n_wl_52_23_t n_wl_53_23_t n_wl_54_23_t n_wl_55_23_t n_wl_56_23_t n_wl_57_23_t n_wl_58_23_t n_wl_59_23_t n_wl_60_23_t n_wl_61_23_t n_wl_62_23_t n_wl_63_23_t
+ n_wl_64_23_t n_wl_65_23_t n_wl_66_23_t n_wl_67_23_t n_wl_68_23_t n_wl_69_23_t n_wl_70_23_t n_wl_71_23_t n_wl_72_23_t n_wl_73_23_t n_wl_74_23_t n_wl_75_23_t n_wl_76_23_t n_wl_77_23_t n_wl_78_23_t n_wl_79_23_t
+ n_wl_80_23_t n_wl_81_23_t n_wl_82_23_t n_wl_83_23_t n_wl_84_23_t n_wl_85_23_t n_wl_86_23_t n_wl_87_23_t n_wl_88_23_t n_wl_89_23_t n_wl_90_23_t n_wl_91_23_t n_wl_92_23_t n_wl_93_23_t n_wl_94_23_t n_wl_95_23_t
+ n_wl_96_23_t n_wl_97_23_t n_wl_98_23_t n_wl_99_23_t n_wl_100_23_t n_wl_101_23_t n_wl_102_23_t n_wl_103_23_t n_wl_104_23_t n_wl_105_23_t n_wl_106_23_t n_wl_107_23_t n_wl_108_23_t n_wl_109_23_t n_wl_110_23_t n_wl_111_23_t
+ n_wl_112_23_t n_wl_113_23_t n_wl_114_23_t n_wl_115_23_t n_wl_116_23_t n_wl_117_23_t n_wl_118_23_t n_wl_119_23_t n_wl_120_23_t n_wl_121_23_t n_wl_122_23_t n_wl_123_23_t n_wl_124_23_t n_wl_125_23_t n_wl_126_23_t n_wl_127_23_t
+ n_wl_128_23_t n_wl_129_23_t n_wl_130_23_t n_wl_131_23_t n_wl_132_23_t n_wl_133_23_t n_wl_134_23_t n_wl_135_23_t n_wl_136_23_t n_wl_137_23_t n_wl_138_23_t n_wl_139_23_t n_wl_140_23_t n_wl_141_23_t n_wl_142_23_t n_wl_143_23_t
+ n_wl_144_23_t n_wl_145_23_t n_wl_146_23_t n_wl_147_23_t n_wl_148_23_t n_wl_149_23_t n_wl_150_23_t n_wl_151_23_t n_wl_152_23_t n_wl_153_23_t n_wl_154_23_t n_wl_155_23_t n_wl_156_23_t n_wl_157_23_t n_wl_158_23_t n_wl_159_23_t
+ n_wl_160_23_t n_wl_161_23_t n_wl_162_23_t n_wl_163_23_t n_wl_164_23_t n_wl_165_23_t n_wl_166_23_t n_wl_167_23_t n_wl_168_23_t n_wl_169_23_t n_wl_170_23_t n_wl_171_23_t n_wl_172_23_t n_wl_173_23_t n_wl_174_23_t n_wl_175_23_t
+ n_wl_176_23_t n_wl_177_23_t n_wl_178_23_t n_wl_179_23_t n_wl_180_23_t n_wl_181_23_t n_wl_182_23_t n_wl_183_23_t n_wl_184_23_t n_wl_185_23_t n_wl_186_23_t n_wl_187_23_t n_wl_188_23_t n_wl_189_23_t n_wl_190_23_t n_wl_191_23_t
+ n_wl_192_23_t n_wl_193_23_t n_wl_194_23_t n_wl_195_23_t n_wl_196_23_t n_wl_197_23_t n_wl_198_23_t n_wl_199_23_t n_wl_200_23_t n_wl_201_23_t n_wl_202_23_t n_wl_203_23_t n_wl_204_23_t n_wl_205_23_t n_wl_206_23_t n_wl_207_23_t
+ n_wl_208_23_t n_wl_209_23_t n_wl_210_23_t n_wl_211_23_t n_wl_212_23_t n_wl_213_23_t n_wl_214_23_t n_wl_215_23_t n_wl_216_23_t n_wl_217_23_t n_wl_218_23_t n_wl_219_23_t n_wl_220_23_t n_wl_221_23_t n_wl_222_23_t n_wl_223_23_t
+ n_wl_224_23_t n_wl_225_23_t n_wl_226_23_t n_wl_227_23_t n_wl_228_23_t n_wl_229_23_t n_wl_230_23_t n_wl_231_23_t n_wl_232_23_t n_wl_233_23_t n_wl_234_23_t n_wl_235_23_t n_wl_236_23_t n_wl_237_23_t n_wl_238_23_t n_wl_239_23_t
+ n_wl_240_23_t n_wl_241_23_t n_wl_242_23_t n_wl_243_23_t n_wl_244_23_t n_wl_245_23_t n_wl_246_23_t n_wl_247_23_t n_wl_248_23_t n_wl_249_23_t n_wl_250_23_t n_wl_251_23_t n_wl_252_23_t n_wl_253_23_t n_wl_254_23_t n_wl_255_23_t
+ blprechn_22 wd_22 wrena_22 wrenan_22 sae_22 dout_22
+ yseln_1_22 yseln_2_22 yseln_3_22 yseln_4_22 ysel_1_22 ysel_2_22 ysel_3_22 ysel_4_22
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_23_t n_wl_33_23_t n_wl_34_23_t n_wl_35_23_t n_wl_36_23_t n_wl_37_23_t n_wl_38_23_t n_wl_39_23_t n_wl_40_23_t n_wl_41_23_t n_wl_42_23_t n_wl_43_23_t n_wl_44_23_t n_wl_45_23_t n_wl_46_23_t n_wl_47_23_t
+ n_wl_48_23_t n_wl_49_23_t n_wl_50_23_t n_wl_51_23_t n_wl_52_23_t n_wl_53_23_t n_wl_54_23_t n_wl_55_23_t n_wl_56_23_t n_wl_57_23_t n_wl_58_23_t n_wl_59_23_t n_wl_60_23_t n_wl_61_23_t n_wl_62_23_t n_wl_63_23_t
+ n_wl_64_23_t n_wl_65_23_t n_wl_66_23_t n_wl_67_23_t n_wl_68_23_t n_wl_69_23_t n_wl_70_23_t n_wl_71_23_t n_wl_72_23_t n_wl_73_23_t n_wl_74_23_t n_wl_75_23_t n_wl_76_23_t n_wl_77_23_t n_wl_78_23_t n_wl_79_23_t
+ n_wl_80_23_t n_wl_81_23_t n_wl_82_23_t n_wl_83_23_t n_wl_84_23_t n_wl_85_23_t n_wl_86_23_t n_wl_87_23_t n_wl_88_23_t n_wl_89_23_t n_wl_90_23_t n_wl_91_23_t n_wl_92_23_t n_wl_93_23_t n_wl_94_23_t n_wl_95_23_t
+ n_wl_96_23_t n_wl_97_23_t n_wl_98_23_t n_wl_99_23_t n_wl_100_23_t n_wl_101_23_t n_wl_102_23_t n_wl_103_23_t n_wl_104_23_t n_wl_105_23_t n_wl_106_23_t n_wl_107_23_t n_wl_108_23_t n_wl_109_23_t n_wl_110_23_t n_wl_111_23_t
+ n_wl_112_23_t n_wl_113_23_t n_wl_114_23_t n_wl_115_23_t n_wl_116_23_t n_wl_117_23_t n_wl_118_23_t n_wl_119_23_t n_wl_120_23_t n_wl_121_23_t n_wl_122_23_t n_wl_123_23_t n_wl_124_23_t n_wl_125_23_t n_wl_126_23_t n_wl_127_23_t
+ n_wl_128_23_t n_wl_129_23_t n_wl_130_23_t n_wl_131_23_t n_wl_132_23_t n_wl_133_23_t n_wl_134_23_t n_wl_135_23_t n_wl_136_23_t n_wl_137_23_t n_wl_138_23_t n_wl_139_23_t n_wl_140_23_t n_wl_141_23_t n_wl_142_23_t n_wl_143_23_t
+ n_wl_144_23_t n_wl_145_23_t n_wl_146_23_t n_wl_147_23_t n_wl_148_23_t n_wl_149_23_t n_wl_150_23_t n_wl_151_23_t n_wl_152_23_t n_wl_153_23_t n_wl_154_23_t n_wl_155_23_t n_wl_156_23_t n_wl_157_23_t n_wl_158_23_t n_wl_159_23_t
+ n_wl_160_23_t n_wl_161_23_t n_wl_162_23_t n_wl_163_23_t n_wl_164_23_t n_wl_165_23_t n_wl_166_23_t n_wl_167_23_t n_wl_168_23_t n_wl_169_23_t n_wl_170_23_t n_wl_171_23_t n_wl_172_23_t n_wl_173_23_t n_wl_174_23_t n_wl_175_23_t
+ n_wl_176_23_t n_wl_177_23_t n_wl_178_23_t n_wl_179_23_t n_wl_180_23_t n_wl_181_23_t n_wl_182_23_t n_wl_183_23_t n_wl_184_23_t n_wl_185_23_t n_wl_186_23_t n_wl_187_23_t n_wl_188_23_t n_wl_189_23_t n_wl_190_23_t n_wl_191_23_t
+ n_wl_192_23_t n_wl_193_23_t n_wl_194_23_t n_wl_195_23_t n_wl_196_23_t n_wl_197_23_t n_wl_198_23_t n_wl_199_23_t n_wl_200_23_t n_wl_201_23_t n_wl_202_23_t n_wl_203_23_t n_wl_204_23_t n_wl_205_23_t n_wl_206_23_t n_wl_207_23_t
+ n_wl_208_23_t n_wl_209_23_t n_wl_210_23_t n_wl_211_23_t n_wl_212_23_t n_wl_213_23_t n_wl_214_23_t n_wl_215_23_t n_wl_216_23_t n_wl_217_23_t n_wl_218_23_t n_wl_219_23_t n_wl_220_23_t n_wl_221_23_t n_wl_222_23_t n_wl_223_23_t
+ n_wl_224_23_t n_wl_225_23_t n_wl_226_23_t n_wl_227_23_t n_wl_228_23_t n_wl_229_23_t n_wl_230_23_t n_wl_231_23_t n_wl_232_23_t n_wl_233_23_t n_wl_234_23_t n_wl_235_23_t n_wl_236_23_t n_wl_237_23_t n_wl_238_23_t n_wl_239_23_t
+ n_wl_240_23_t n_wl_241_23_t n_wl_242_23_t n_wl_243_23_t n_wl_244_23_t n_wl_245_23_t n_wl_246_23_t n_wl_247_23_t n_wl_248_23_t n_wl_249_23_t n_wl_250_23_t n_wl_251_23_t n_wl_252_23_t n_wl_253_23_t n_wl_254_23_t n_wl_255_23_t
+ n_wl_0_24_t n_wl_1_24_t n_wl_2_24_t n_wl_3_24_t n_wl_4_24_t n_wl_5_24_t n_wl_6_24_t n_wl_7_24_t n_wl_8_24_t n_wl_9_24_t n_wl_10_24_t n_wl_11_24_t n_wl_12_24_t n_wl_13_24_t n_wl_14_24_t n_wl_15_24_t
+ n_wl_16_24_t n_wl_17_24_t n_wl_18_24_t n_wl_19_24_t n_wl_20_24_t n_wl_21_24_t n_wl_22_24_t n_wl_23_24_t n_wl_24_24_t n_wl_25_24_t n_wl_26_24_t n_wl_27_24_t n_wl_28_24_t n_wl_29_24_t n_wl_30_24_t n_wl_31_24_t
+ n_wl_32_24_t n_wl_33_24_t n_wl_34_24_t n_wl_35_24_t n_wl_36_24_t n_wl_37_24_t n_wl_38_24_t n_wl_39_24_t n_wl_40_24_t n_wl_41_24_t n_wl_42_24_t n_wl_43_24_t n_wl_44_24_t n_wl_45_24_t n_wl_46_24_t n_wl_47_24_t
+ n_wl_48_24_t n_wl_49_24_t n_wl_50_24_t n_wl_51_24_t n_wl_52_24_t n_wl_53_24_t n_wl_54_24_t n_wl_55_24_t n_wl_56_24_t n_wl_57_24_t n_wl_58_24_t n_wl_59_24_t n_wl_60_24_t n_wl_61_24_t n_wl_62_24_t n_wl_63_24_t
+ n_wl_64_24_t n_wl_65_24_t n_wl_66_24_t n_wl_67_24_t n_wl_68_24_t n_wl_69_24_t n_wl_70_24_t n_wl_71_24_t n_wl_72_24_t n_wl_73_24_t n_wl_74_24_t n_wl_75_24_t n_wl_76_24_t n_wl_77_24_t n_wl_78_24_t n_wl_79_24_t
+ n_wl_80_24_t n_wl_81_24_t n_wl_82_24_t n_wl_83_24_t n_wl_84_24_t n_wl_85_24_t n_wl_86_24_t n_wl_87_24_t n_wl_88_24_t n_wl_89_24_t n_wl_90_24_t n_wl_91_24_t n_wl_92_24_t n_wl_93_24_t n_wl_94_24_t n_wl_95_24_t
+ n_wl_96_24_t n_wl_97_24_t n_wl_98_24_t n_wl_99_24_t n_wl_100_24_t n_wl_101_24_t n_wl_102_24_t n_wl_103_24_t n_wl_104_24_t n_wl_105_24_t n_wl_106_24_t n_wl_107_24_t n_wl_108_24_t n_wl_109_24_t n_wl_110_24_t n_wl_111_24_t
+ n_wl_112_24_t n_wl_113_24_t n_wl_114_24_t n_wl_115_24_t n_wl_116_24_t n_wl_117_24_t n_wl_118_24_t n_wl_119_24_t n_wl_120_24_t n_wl_121_24_t n_wl_122_24_t n_wl_123_24_t n_wl_124_24_t n_wl_125_24_t n_wl_126_24_t n_wl_127_24_t
+ n_wl_128_24_t n_wl_129_24_t n_wl_130_24_t n_wl_131_24_t n_wl_132_24_t n_wl_133_24_t n_wl_134_24_t n_wl_135_24_t n_wl_136_24_t n_wl_137_24_t n_wl_138_24_t n_wl_139_24_t n_wl_140_24_t n_wl_141_24_t n_wl_142_24_t n_wl_143_24_t
+ n_wl_144_24_t n_wl_145_24_t n_wl_146_24_t n_wl_147_24_t n_wl_148_24_t n_wl_149_24_t n_wl_150_24_t n_wl_151_24_t n_wl_152_24_t n_wl_153_24_t n_wl_154_24_t n_wl_155_24_t n_wl_156_24_t n_wl_157_24_t n_wl_158_24_t n_wl_159_24_t
+ n_wl_160_24_t n_wl_161_24_t n_wl_162_24_t n_wl_163_24_t n_wl_164_24_t n_wl_165_24_t n_wl_166_24_t n_wl_167_24_t n_wl_168_24_t n_wl_169_24_t n_wl_170_24_t n_wl_171_24_t n_wl_172_24_t n_wl_173_24_t n_wl_174_24_t n_wl_175_24_t
+ n_wl_176_24_t n_wl_177_24_t n_wl_178_24_t n_wl_179_24_t n_wl_180_24_t n_wl_181_24_t n_wl_182_24_t n_wl_183_24_t n_wl_184_24_t n_wl_185_24_t n_wl_186_24_t n_wl_187_24_t n_wl_188_24_t n_wl_189_24_t n_wl_190_24_t n_wl_191_24_t
+ n_wl_192_24_t n_wl_193_24_t n_wl_194_24_t n_wl_195_24_t n_wl_196_24_t n_wl_197_24_t n_wl_198_24_t n_wl_199_24_t n_wl_200_24_t n_wl_201_24_t n_wl_202_24_t n_wl_203_24_t n_wl_204_24_t n_wl_205_24_t n_wl_206_24_t n_wl_207_24_t
+ n_wl_208_24_t n_wl_209_24_t n_wl_210_24_t n_wl_211_24_t n_wl_212_24_t n_wl_213_24_t n_wl_214_24_t n_wl_215_24_t n_wl_216_24_t n_wl_217_24_t n_wl_218_24_t n_wl_219_24_t n_wl_220_24_t n_wl_221_24_t n_wl_222_24_t n_wl_223_24_t
+ n_wl_224_24_t n_wl_225_24_t n_wl_226_24_t n_wl_227_24_t n_wl_228_24_t n_wl_229_24_t n_wl_230_24_t n_wl_231_24_t n_wl_232_24_t n_wl_233_24_t n_wl_234_24_t n_wl_235_24_t n_wl_236_24_t n_wl_237_24_t n_wl_238_24_t n_wl_239_24_t
+ n_wl_240_24_t n_wl_241_24_t n_wl_242_24_t n_wl_243_24_t n_wl_244_24_t n_wl_245_24_t n_wl_246_24_t n_wl_247_24_t n_wl_248_24_t n_wl_249_24_t n_wl_250_24_t n_wl_251_24_t n_wl_252_24_t n_wl_253_24_t n_wl_254_24_t n_wl_255_24_t
+ blprechn_23 wd_23 wrena_23 wrenan_23 sae_23 dout_23
+ yseln_1_23 yseln_2_23 yseln_3_23 yseln_4_23 ysel_1_23 ysel_2_23 ysel_3_23 ysel_4_23
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_24_t n_wl_33_24_t n_wl_34_24_t n_wl_35_24_t n_wl_36_24_t n_wl_37_24_t n_wl_38_24_t n_wl_39_24_t n_wl_40_24_t n_wl_41_24_t n_wl_42_24_t n_wl_43_24_t n_wl_44_24_t n_wl_45_24_t n_wl_46_24_t n_wl_47_24_t
+ n_wl_48_24_t n_wl_49_24_t n_wl_50_24_t n_wl_51_24_t n_wl_52_24_t n_wl_53_24_t n_wl_54_24_t n_wl_55_24_t n_wl_56_24_t n_wl_57_24_t n_wl_58_24_t n_wl_59_24_t n_wl_60_24_t n_wl_61_24_t n_wl_62_24_t n_wl_63_24_t
+ n_wl_64_24_t n_wl_65_24_t n_wl_66_24_t n_wl_67_24_t n_wl_68_24_t n_wl_69_24_t n_wl_70_24_t n_wl_71_24_t n_wl_72_24_t n_wl_73_24_t n_wl_74_24_t n_wl_75_24_t n_wl_76_24_t n_wl_77_24_t n_wl_78_24_t n_wl_79_24_t
+ n_wl_80_24_t n_wl_81_24_t n_wl_82_24_t n_wl_83_24_t n_wl_84_24_t n_wl_85_24_t n_wl_86_24_t n_wl_87_24_t n_wl_88_24_t n_wl_89_24_t n_wl_90_24_t n_wl_91_24_t n_wl_92_24_t n_wl_93_24_t n_wl_94_24_t n_wl_95_24_t
+ n_wl_96_24_t n_wl_97_24_t n_wl_98_24_t n_wl_99_24_t n_wl_100_24_t n_wl_101_24_t n_wl_102_24_t n_wl_103_24_t n_wl_104_24_t n_wl_105_24_t n_wl_106_24_t n_wl_107_24_t n_wl_108_24_t n_wl_109_24_t n_wl_110_24_t n_wl_111_24_t
+ n_wl_112_24_t n_wl_113_24_t n_wl_114_24_t n_wl_115_24_t n_wl_116_24_t n_wl_117_24_t n_wl_118_24_t n_wl_119_24_t n_wl_120_24_t n_wl_121_24_t n_wl_122_24_t n_wl_123_24_t n_wl_124_24_t n_wl_125_24_t n_wl_126_24_t n_wl_127_24_t
+ n_wl_128_24_t n_wl_129_24_t n_wl_130_24_t n_wl_131_24_t n_wl_132_24_t n_wl_133_24_t n_wl_134_24_t n_wl_135_24_t n_wl_136_24_t n_wl_137_24_t n_wl_138_24_t n_wl_139_24_t n_wl_140_24_t n_wl_141_24_t n_wl_142_24_t n_wl_143_24_t
+ n_wl_144_24_t n_wl_145_24_t n_wl_146_24_t n_wl_147_24_t n_wl_148_24_t n_wl_149_24_t n_wl_150_24_t n_wl_151_24_t n_wl_152_24_t n_wl_153_24_t n_wl_154_24_t n_wl_155_24_t n_wl_156_24_t n_wl_157_24_t n_wl_158_24_t n_wl_159_24_t
+ n_wl_160_24_t n_wl_161_24_t n_wl_162_24_t n_wl_163_24_t n_wl_164_24_t n_wl_165_24_t n_wl_166_24_t n_wl_167_24_t n_wl_168_24_t n_wl_169_24_t n_wl_170_24_t n_wl_171_24_t n_wl_172_24_t n_wl_173_24_t n_wl_174_24_t n_wl_175_24_t
+ n_wl_176_24_t n_wl_177_24_t n_wl_178_24_t n_wl_179_24_t n_wl_180_24_t n_wl_181_24_t n_wl_182_24_t n_wl_183_24_t n_wl_184_24_t n_wl_185_24_t n_wl_186_24_t n_wl_187_24_t n_wl_188_24_t n_wl_189_24_t n_wl_190_24_t n_wl_191_24_t
+ n_wl_192_24_t n_wl_193_24_t n_wl_194_24_t n_wl_195_24_t n_wl_196_24_t n_wl_197_24_t n_wl_198_24_t n_wl_199_24_t n_wl_200_24_t n_wl_201_24_t n_wl_202_24_t n_wl_203_24_t n_wl_204_24_t n_wl_205_24_t n_wl_206_24_t n_wl_207_24_t
+ n_wl_208_24_t n_wl_209_24_t n_wl_210_24_t n_wl_211_24_t n_wl_212_24_t n_wl_213_24_t n_wl_214_24_t n_wl_215_24_t n_wl_216_24_t n_wl_217_24_t n_wl_218_24_t n_wl_219_24_t n_wl_220_24_t n_wl_221_24_t n_wl_222_24_t n_wl_223_24_t
+ n_wl_224_24_t n_wl_225_24_t n_wl_226_24_t n_wl_227_24_t n_wl_228_24_t n_wl_229_24_t n_wl_230_24_t n_wl_231_24_t n_wl_232_24_t n_wl_233_24_t n_wl_234_24_t n_wl_235_24_t n_wl_236_24_t n_wl_237_24_t n_wl_238_24_t n_wl_239_24_t
+ n_wl_240_24_t n_wl_241_24_t n_wl_242_24_t n_wl_243_24_t n_wl_244_24_t n_wl_245_24_t n_wl_246_24_t n_wl_247_24_t n_wl_248_24_t n_wl_249_24_t n_wl_250_24_t n_wl_251_24_t n_wl_252_24_t n_wl_253_24_t n_wl_254_24_t n_wl_255_24_t
+ n_wl_0_25_t n_wl_1_25_t n_wl_2_25_t n_wl_3_25_t n_wl_4_25_t n_wl_5_25_t n_wl_6_25_t n_wl_7_25_t n_wl_8_25_t n_wl_9_25_t n_wl_10_25_t n_wl_11_25_t n_wl_12_25_t n_wl_13_25_t n_wl_14_25_t n_wl_15_25_t
+ n_wl_16_25_t n_wl_17_25_t n_wl_18_25_t n_wl_19_25_t n_wl_20_25_t n_wl_21_25_t n_wl_22_25_t n_wl_23_25_t n_wl_24_25_t n_wl_25_25_t n_wl_26_25_t n_wl_27_25_t n_wl_28_25_t n_wl_29_25_t n_wl_30_25_t n_wl_31_25_t
+ n_wl_32_25_t n_wl_33_25_t n_wl_34_25_t n_wl_35_25_t n_wl_36_25_t n_wl_37_25_t n_wl_38_25_t n_wl_39_25_t n_wl_40_25_t n_wl_41_25_t n_wl_42_25_t n_wl_43_25_t n_wl_44_25_t n_wl_45_25_t n_wl_46_25_t n_wl_47_25_t
+ n_wl_48_25_t n_wl_49_25_t n_wl_50_25_t n_wl_51_25_t n_wl_52_25_t n_wl_53_25_t n_wl_54_25_t n_wl_55_25_t n_wl_56_25_t n_wl_57_25_t n_wl_58_25_t n_wl_59_25_t n_wl_60_25_t n_wl_61_25_t n_wl_62_25_t n_wl_63_25_t
+ n_wl_64_25_t n_wl_65_25_t n_wl_66_25_t n_wl_67_25_t n_wl_68_25_t n_wl_69_25_t n_wl_70_25_t n_wl_71_25_t n_wl_72_25_t n_wl_73_25_t n_wl_74_25_t n_wl_75_25_t n_wl_76_25_t n_wl_77_25_t n_wl_78_25_t n_wl_79_25_t
+ n_wl_80_25_t n_wl_81_25_t n_wl_82_25_t n_wl_83_25_t n_wl_84_25_t n_wl_85_25_t n_wl_86_25_t n_wl_87_25_t n_wl_88_25_t n_wl_89_25_t n_wl_90_25_t n_wl_91_25_t n_wl_92_25_t n_wl_93_25_t n_wl_94_25_t n_wl_95_25_t
+ n_wl_96_25_t n_wl_97_25_t n_wl_98_25_t n_wl_99_25_t n_wl_100_25_t n_wl_101_25_t n_wl_102_25_t n_wl_103_25_t n_wl_104_25_t n_wl_105_25_t n_wl_106_25_t n_wl_107_25_t n_wl_108_25_t n_wl_109_25_t n_wl_110_25_t n_wl_111_25_t
+ n_wl_112_25_t n_wl_113_25_t n_wl_114_25_t n_wl_115_25_t n_wl_116_25_t n_wl_117_25_t n_wl_118_25_t n_wl_119_25_t n_wl_120_25_t n_wl_121_25_t n_wl_122_25_t n_wl_123_25_t n_wl_124_25_t n_wl_125_25_t n_wl_126_25_t n_wl_127_25_t
+ n_wl_128_25_t n_wl_129_25_t n_wl_130_25_t n_wl_131_25_t n_wl_132_25_t n_wl_133_25_t n_wl_134_25_t n_wl_135_25_t n_wl_136_25_t n_wl_137_25_t n_wl_138_25_t n_wl_139_25_t n_wl_140_25_t n_wl_141_25_t n_wl_142_25_t n_wl_143_25_t
+ n_wl_144_25_t n_wl_145_25_t n_wl_146_25_t n_wl_147_25_t n_wl_148_25_t n_wl_149_25_t n_wl_150_25_t n_wl_151_25_t n_wl_152_25_t n_wl_153_25_t n_wl_154_25_t n_wl_155_25_t n_wl_156_25_t n_wl_157_25_t n_wl_158_25_t n_wl_159_25_t
+ n_wl_160_25_t n_wl_161_25_t n_wl_162_25_t n_wl_163_25_t n_wl_164_25_t n_wl_165_25_t n_wl_166_25_t n_wl_167_25_t n_wl_168_25_t n_wl_169_25_t n_wl_170_25_t n_wl_171_25_t n_wl_172_25_t n_wl_173_25_t n_wl_174_25_t n_wl_175_25_t
+ n_wl_176_25_t n_wl_177_25_t n_wl_178_25_t n_wl_179_25_t n_wl_180_25_t n_wl_181_25_t n_wl_182_25_t n_wl_183_25_t n_wl_184_25_t n_wl_185_25_t n_wl_186_25_t n_wl_187_25_t n_wl_188_25_t n_wl_189_25_t n_wl_190_25_t n_wl_191_25_t
+ n_wl_192_25_t n_wl_193_25_t n_wl_194_25_t n_wl_195_25_t n_wl_196_25_t n_wl_197_25_t n_wl_198_25_t n_wl_199_25_t n_wl_200_25_t n_wl_201_25_t n_wl_202_25_t n_wl_203_25_t n_wl_204_25_t n_wl_205_25_t n_wl_206_25_t n_wl_207_25_t
+ n_wl_208_25_t n_wl_209_25_t n_wl_210_25_t n_wl_211_25_t n_wl_212_25_t n_wl_213_25_t n_wl_214_25_t n_wl_215_25_t n_wl_216_25_t n_wl_217_25_t n_wl_218_25_t n_wl_219_25_t n_wl_220_25_t n_wl_221_25_t n_wl_222_25_t n_wl_223_25_t
+ n_wl_224_25_t n_wl_225_25_t n_wl_226_25_t n_wl_227_25_t n_wl_228_25_t n_wl_229_25_t n_wl_230_25_t n_wl_231_25_t n_wl_232_25_t n_wl_233_25_t n_wl_234_25_t n_wl_235_25_t n_wl_236_25_t n_wl_237_25_t n_wl_238_25_t n_wl_239_25_t
+ n_wl_240_25_t n_wl_241_25_t n_wl_242_25_t n_wl_243_25_t n_wl_244_25_t n_wl_245_25_t n_wl_246_25_t n_wl_247_25_t n_wl_248_25_t n_wl_249_25_t n_wl_250_25_t n_wl_251_25_t n_wl_252_25_t n_wl_253_25_t n_wl_254_25_t n_wl_255_25_t
+ blprechn_24 wd_24 wrena_24 wrenan_24 sae_24 dout_24
+ yseln_1_24 yseln_2_24 yseln_3_24 yseln_4_24 ysel_1_24 ysel_2_24 ysel_3_24 ysel_4_24
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_25_t n_wl_33_25_t n_wl_34_25_t n_wl_35_25_t n_wl_36_25_t n_wl_37_25_t n_wl_38_25_t n_wl_39_25_t n_wl_40_25_t n_wl_41_25_t n_wl_42_25_t n_wl_43_25_t n_wl_44_25_t n_wl_45_25_t n_wl_46_25_t n_wl_47_25_t
+ n_wl_48_25_t n_wl_49_25_t n_wl_50_25_t n_wl_51_25_t n_wl_52_25_t n_wl_53_25_t n_wl_54_25_t n_wl_55_25_t n_wl_56_25_t n_wl_57_25_t n_wl_58_25_t n_wl_59_25_t n_wl_60_25_t n_wl_61_25_t n_wl_62_25_t n_wl_63_25_t
+ n_wl_64_25_t n_wl_65_25_t n_wl_66_25_t n_wl_67_25_t n_wl_68_25_t n_wl_69_25_t n_wl_70_25_t n_wl_71_25_t n_wl_72_25_t n_wl_73_25_t n_wl_74_25_t n_wl_75_25_t n_wl_76_25_t n_wl_77_25_t n_wl_78_25_t n_wl_79_25_t
+ n_wl_80_25_t n_wl_81_25_t n_wl_82_25_t n_wl_83_25_t n_wl_84_25_t n_wl_85_25_t n_wl_86_25_t n_wl_87_25_t n_wl_88_25_t n_wl_89_25_t n_wl_90_25_t n_wl_91_25_t n_wl_92_25_t n_wl_93_25_t n_wl_94_25_t n_wl_95_25_t
+ n_wl_96_25_t n_wl_97_25_t n_wl_98_25_t n_wl_99_25_t n_wl_100_25_t n_wl_101_25_t n_wl_102_25_t n_wl_103_25_t n_wl_104_25_t n_wl_105_25_t n_wl_106_25_t n_wl_107_25_t n_wl_108_25_t n_wl_109_25_t n_wl_110_25_t n_wl_111_25_t
+ n_wl_112_25_t n_wl_113_25_t n_wl_114_25_t n_wl_115_25_t n_wl_116_25_t n_wl_117_25_t n_wl_118_25_t n_wl_119_25_t n_wl_120_25_t n_wl_121_25_t n_wl_122_25_t n_wl_123_25_t n_wl_124_25_t n_wl_125_25_t n_wl_126_25_t n_wl_127_25_t
+ n_wl_128_25_t n_wl_129_25_t n_wl_130_25_t n_wl_131_25_t n_wl_132_25_t n_wl_133_25_t n_wl_134_25_t n_wl_135_25_t n_wl_136_25_t n_wl_137_25_t n_wl_138_25_t n_wl_139_25_t n_wl_140_25_t n_wl_141_25_t n_wl_142_25_t n_wl_143_25_t
+ n_wl_144_25_t n_wl_145_25_t n_wl_146_25_t n_wl_147_25_t n_wl_148_25_t n_wl_149_25_t n_wl_150_25_t n_wl_151_25_t n_wl_152_25_t n_wl_153_25_t n_wl_154_25_t n_wl_155_25_t n_wl_156_25_t n_wl_157_25_t n_wl_158_25_t n_wl_159_25_t
+ n_wl_160_25_t n_wl_161_25_t n_wl_162_25_t n_wl_163_25_t n_wl_164_25_t n_wl_165_25_t n_wl_166_25_t n_wl_167_25_t n_wl_168_25_t n_wl_169_25_t n_wl_170_25_t n_wl_171_25_t n_wl_172_25_t n_wl_173_25_t n_wl_174_25_t n_wl_175_25_t
+ n_wl_176_25_t n_wl_177_25_t n_wl_178_25_t n_wl_179_25_t n_wl_180_25_t n_wl_181_25_t n_wl_182_25_t n_wl_183_25_t n_wl_184_25_t n_wl_185_25_t n_wl_186_25_t n_wl_187_25_t n_wl_188_25_t n_wl_189_25_t n_wl_190_25_t n_wl_191_25_t
+ n_wl_192_25_t n_wl_193_25_t n_wl_194_25_t n_wl_195_25_t n_wl_196_25_t n_wl_197_25_t n_wl_198_25_t n_wl_199_25_t n_wl_200_25_t n_wl_201_25_t n_wl_202_25_t n_wl_203_25_t n_wl_204_25_t n_wl_205_25_t n_wl_206_25_t n_wl_207_25_t
+ n_wl_208_25_t n_wl_209_25_t n_wl_210_25_t n_wl_211_25_t n_wl_212_25_t n_wl_213_25_t n_wl_214_25_t n_wl_215_25_t n_wl_216_25_t n_wl_217_25_t n_wl_218_25_t n_wl_219_25_t n_wl_220_25_t n_wl_221_25_t n_wl_222_25_t n_wl_223_25_t
+ n_wl_224_25_t n_wl_225_25_t n_wl_226_25_t n_wl_227_25_t n_wl_228_25_t n_wl_229_25_t n_wl_230_25_t n_wl_231_25_t n_wl_232_25_t n_wl_233_25_t n_wl_234_25_t n_wl_235_25_t n_wl_236_25_t n_wl_237_25_t n_wl_238_25_t n_wl_239_25_t
+ n_wl_240_25_t n_wl_241_25_t n_wl_242_25_t n_wl_243_25_t n_wl_244_25_t n_wl_245_25_t n_wl_246_25_t n_wl_247_25_t n_wl_248_25_t n_wl_249_25_t n_wl_250_25_t n_wl_251_25_t n_wl_252_25_t n_wl_253_25_t n_wl_254_25_t n_wl_255_25_t
+ n_wl_0_26_t n_wl_1_26_t n_wl_2_26_t n_wl_3_26_t n_wl_4_26_t n_wl_5_26_t n_wl_6_26_t n_wl_7_26_t n_wl_8_26_t n_wl_9_26_t n_wl_10_26_t n_wl_11_26_t n_wl_12_26_t n_wl_13_26_t n_wl_14_26_t n_wl_15_26_t
+ n_wl_16_26_t n_wl_17_26_t n_wl_18_26_t n_wl_19_26_t n_wl_20_26_t n_wl_21_26_t n_wl_22_26_t n_wl_23_26_t n_wl_24_26_t n_wl_25_26_t n_wl_26_26_t n_wl_27_26_t n_wl_28_26_t n_wl_29_26_t n_wl_30_26_t n_wl_31_26_t
+ n_wl_32_26_t n_wl_33_26_t n_wl_34_26_t n_wl_35_26_t n_wl_36_26_t n_wl_37_26_t n_wl_38_26_t n_wl_39_26_t n_wl_40_26_t n_wl_41_26_t n_wl_42_26_t n_wl_43_26_t n_wl_44_26_t n_wl_45_26_t n_wl_46_26_t n_wl_47_26_t
+ n_wl_48_26_t n_wl_49_26_t n_wl_50_26_t n_wl_51_26_t n_wl_52_26_t n_wl_53_26_t n_wl_54_26_t n_wl_55_26_t n_wl_56_26_t n_wl_57_26_t n_wl_58_26_t n_wl_59_26_t n_wl_60_26_t n_wl_61_26_t n_wl_62_26_t n_wl_63_26_t
+ n_wl_64_26_t n_wl_65_26_t n_wl_66_26_t n_wl_67_26_t n_wl_68_26_t n_wl_69_26_t n_wl_70_26_t n_wl_71_26_t n_wl_72_26_t n_wl_73_26_t n_wl_74_26_t n_wl_75_26_t n_wl_76_26_t n_wl_77_26_t n_wl_78_26_t n_wl_79_26_t
+ n_wl_80_26_t n_wl_81_26_t n_wl_82_26_t n_wl_83_26_t n_wl_84_26_t n_wl_85_26_t n_wl_86_26_t n_wl_87_26_t n_wl_88_26_t n_wl_89_26_t n_wl_90_26_t n_wl_91_26_t n_wl_92_26_t n_wl_93_26_t n_wl_94_26_t n_wl_95_26_t
+ n_wl_96_26_t n_wl_97_26_t n_wl_98_26_t n_wl_99_26_t n_wl_100_26_t n_wl_101_26_t n_wl_102_26_t n_wl_103_26_t n_wl_104_26_t n_wl_105_26_t n_wl_106_26_t n_wl_107_26_t n_wl_108_26_t n_wl_109_26_t n_wl_110_26_t n_wl_111_26_t
+ n_wl_112_26_t n_wl_113_26_t n_wl_114_26_t n_wl_115_26_t n_wl_116_26_t n_wl_117_26_t n_wl_118_26_t n_wl_119_26_t n_wl_120_26_t n_wl_121_26_t n_wl_122_26_t n_wl_123_26_t n_wl_124_26_t n_wl_125_26_t n_wl_126_26_t n_wl_127_26_t
+ n_wl_128_26_t n_wl_129_26_t n_wl_130_26_t n_wl_131_26_t n_wl_132_26_t n_wl_133_26_t n_wl_134_26_t n_wl_135_26_t n_wl_136_26_t n_wl_137_26_t n_wl_138_26_t n_wl_139_26_t n_wl_140_26_t n_wl_141_26_t n_wl_142_26_t n_wl_143_26_t
+ n_wl_144_26_t n_wl_145_26_t n_wl_146_26_t n_wl_147_26_t n_wl_148_26_t n_wl_149_26_t n_wl_150_26_t n_wl_151_26_t n_wl_152_26_t n_wl_153_26_t n_wl_154_26_t n_wl_155_26_t n_wl_156_26_t n_wl_157_26_t n_wl_158_26_t n_wl_159_26_t
+ n_wl_160_26_t n_wl_161_26_t n_wl_162_26_t n_wl_163_26_t n_wl_164_26_t n_wl_165_26_t n_wl_166_26_t n_wl_167_26_t n_wl_168_26_t n_wl_169_26_t n_wl_170_26_t n_wl_171_26_t n_wl_172_26_t n_wl_173_26_t n_wl_174_26_t n_wl_175_26_t
+ n_wl_176_26_t n_wl_177_26_t n_wl_178_26_t n_wl_179_26_t n_wl_180_26_t n_wl_181_26_t n_wl_182_26_t n_wl_183_26_t n_wl_184_26_t n_wl_185_26_t n_wl_186_26_t n_wl_187_26_t n_wl_188_26_t n_wl_189_26_t n_wl_190_26_t n_wl_191_26_t
+ n_wl_192_26_t n_wl_193_26_t n_wl_194_26_t n_wl_195_26_t n_wl_196_26_t n_wl_197_26_t n_wl_198_26_t n_wl_199_26_t n_wl_200_26_t n_wl_201_26_t n_wl_202_26_t n_wl_203_26_t n_wl_204_26_t n_wl_205_26_t n_wl_206_26_t n_wl_207_26_t
+ n_wl_208_26_t n_wl_209_26_t n_wl_210_26_t n_wl_211_26_t n_wl_212_26_t n_wl_213_26_t n_wl_214_26_t n_wl_215_26_t n_wl_216_26_t n_wl_217_26_t n_wl_218_26_t n_wl_219_26_t n_wl_220_26_t n_wl_221_26_t n_wl_222_26_t n_wl_223_26_t
+ n_wl_224_26_t n_wl_225_26_t n_wl_226_26_t n_wl_227_26_t n_wl_228_26_t n_wl_229_26_t n_wl_230_26_t n_wl_231_26_t n_wl_232_26_t n_wl_233_26_t n_wl_234_26_t n_wl_235_26_t n_wl_236_26_t n_wl_237_26_t n_wl_238_26_t n_wl_239_26_t
+ n_wl_240_26_t n_wl_241_26_t n_wl_242_26_t n_wl_243_26_t n_wl_244_26_t n_wl_245_26_t n_wl_246_26_t n_wl_247_26_t n_wl_248_26_t n_wl_249_26_t n_wl_250_26_t n_wl_251_26_t n_wl_252_26_t n_wl_253_26_t n_wl_254_26_t n_wl_255_26_t
+ blprechn_25 wd_25 wrena_25 wrenan_25 sae_25 dout_25
+ yseln_1_25 yseln_2_25 yseln_3_25 yseln_4_25 ysel_1_25 ysel_2_25 ysel_3_25 ysel_4_25
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_26_t n_wl_33_26_t n_wl_34_26_t n_wl_35_26_t n_wl_36_26_t n_wl_37_26_t n_wl_38_26_t n_wl_39_26_t n_wl_40_26_t n_wl_41_26_t n_wl_42_26_t n_wl_43_26_t n_wl_44_26_t n_wl_45_26_t n_wl_46_26_t n_wl_47_26_t
+ n_wl_48_26_t n_wl_49_26_t n_wl_50_26_t n_wl_51_26_t n_wl_52_26_t n_wl_53_26_t n_wl_54_26_t n_wl_55_26_t n_wl_56_26_t n_wl_57_26_t n_wl_58_26_t n_wl_59_26_t n_wl_60_26_t n_wl_61_26_t n_wl_62_26_t n_wl_63_26_t
+ n_wl_64_26_t n_wl_65_26_t n_wl_66_26_t n_wl_67_26_t n_wl_68_26_t n_wl_69_26_t n_wl_70_26_t n_wl_71_26_t n_wl_72_26_t n_wl_73_26_t n_wl_74_26_t n_wl_75_26_t n_wl_76_26_t n_wl_77_26_t n_wl_78_26_t n_wl_79_26_t
+ n_wl_80_26_t n_wl_81_26_t n_wl_82_26_t n_wl_83_26_t n_wl_84_26_t n_wl_85_26_t n_wl_86_26_t n_wl_87_26_t n_wl_88_26_t n_wl_89_26_t n_wl_90_26_t n_wl_91_26_t n_wl_92_26_t n_wl_93_26_t n_wl_94_26_t n_wl_95_26_t
+ n_wl_96_26_t n_wl_97_26_t n_wl_98_26_t n_wl_99_26_t n_wl_100_26_t n_wl_101_26_t n_wl_102_26_t n_wl_103_26_t n_wl_104_26_t n_wl_105_26_t n_wl_106_26_t n_wl_107_26_t n_wl_108_26_t n_wl_109_26_t n_wl_110_26_t n_wl_111_26_t
+ n_wl_112_26_t n_wl_113_26_t n_wl_114_26_t n_wl_115_26_t n_wl_116_26_t n_wl_117_26_t n_wl_118_26_t n_wl_119_26_t n_wl_120_26_t n_wl_121_26_t n_wl_122_26_t n_wl_123_26_t n_wl_124_26_t n_wl_125_26_t n_wl_126_26_t n_wl_127_26_t
+ n_wl_128_26_t n_wl_129_26_t n_wl_130_26_t n_wl_131_26_t n_wl_132_26_t n_wl_133_26_t n_wl_134_26_t n_wl_135_26_t n_wl_136_26_t n_wl_137_26_t n_wl_138_26_t n_wl_139_26_t n_wl_140_26_t n_wl_141_26_t n_wl_142_26_t n_wl_143_26_t
+ n_wl_144_26_t n_wl_145_26_t n_wl_146_26_t n_wl_147_26_t n_wl_148_26_t n_wl_149_26_t n_wl_150_26_t n_wl_151_26_t n_wl_152_26_t n_wl_153_26_t n_wl_154_26_t n_wl_155_26_t n_wl_156_26_t n_wl_157_26_t n_wl_158_26_t n_wl_159_26_t
+ n_wl_160_26_t n_wl_161_26_t n_wl_162_26_t n_wl_163_26_t n_wl_164_26_t n_wl_165_26_t n_wl_166_26_t n_wl_167_26_t n_wl_168_26_t n_wl_169_26_t n_wl_170_26_t n_wl_171_26_t n_wl_172_26_t n_wl_173_26_t n_wl_174_26_t n_wl_175_26_t
+ n_wl_176_26_t n_wl_177_26_t n_wl_178_26_t n_wl_179_26_t n_wl_180_26_t n_wl_181_26_t n_wl_182_26_t n_wl_183_26_t n_wl_184_26_t n_wl_185_26_t n_wl_186_26_t n_wl_187_26_t n_wl_188_26_t n_wl_189_26_t n_wl_190_26_t n_wl_191_26_t
+ n_wl_192_26_t n_wl_193_26_t n_wl_194_26_t n_wl_195_26_t n_wl_196_26_t n_wl_197_26_t n_wl_198_26_t n_wl_199_26_t n_wl_200_26_t n_wl_201_26_t n_wl_202_26_t n_wl_203_26_t n_wl_204_26_t n_wl_205_26_t n_wl_206_26_t n_wl_207_26_t
+ n_wl_208_26_t n_wl_209_26_t n_wl_210_26_t n_wl_211_26_t n_wl_212_26_t n_wl_213_26_t n_wl_214_26_t n_wl_215_26_t n_wl_216_26_t n_wl_217_26_t n_wl_218_26_t n_wl_219_26_t n_wl_220_26_t n_wl_221_26_t n_wl_222_26_t n_wl_223_26_t
+ n_wl_224_26_t n_wl_225_26_t n_wl_226_26_t n_wl_227_26_t n_wl_228_26_t n_wl_229_26_t n_wl_230_26_t n_wl_231_26_t n_wl_232_26_t n_wl_233_26_t n_wl_234_26_t n_wl_235_26_t n_wl_236_26_t n_wl_237_26_t n_wl_238_26_t n_wl_239_26_t
+ n_wl_240_26_t n_wl_241_26_t n_wl_242_26_t n_wl_243_26_t n_wl_244_26_t n_wl_245_26_t n_wl_246_26_t n_wl_247_26_t n_wl_248_26_t n_wl_249_26_t n_wl_250_26_t n_wl_251_26_t n_wl_252_26_t n_wl_253_26_t n_wl_254_26_t n_wl_255_26_t
+ n_wl_0_27_t n_wl_1_27_t n_wl_2_27_t n_wl_3_27_t n_wl_4_27_t n_wl_5_27_t n_wl_6_27_t n_wl_7_27_t n_wl_8_27_t n_wl_9_27_t n_wl_10_27_t n_wl_11_27_t n_wl_12_27_t n_wl_13_27_t n_wl_14_27_t n_wl_15_27_t
+ n_wl_16_27_t n_wl_17_27_t n_wl_18_27_t n_wl_19_27_t n_wl_20_27_t n_wl_21_27_t n_wl_22_27_t n_wl_23_27_t n_wl_24_27_t n_wl_25_27_t n_wl_26_27_t n_wl_27_27_t n_wl_28_27_t n_wl_29_27_t n_wl_30_27_t n_wl_31_27_t
+ n_wl_32_27_t n_wl_33_27_t n_wl_34_27_t n_wl_35_27_t n_wl_36_27_t n_wl_37_27_t n_wl_38_27_t n_wl_39_27_t n_wl_40_27_t n_wl_41_27_t n_wl_42_27_t n_wl_43_27_t n_wl_44_27_t n_wl_45_27_t n_wl_46_27_t n_wl_47_27_t
+ n_wl_48_27_t n_wl_49_27_t n_wl_50_27_t n_wl_51_27_t n_wl_52_27_t n_wl_53_27_t n_wl_54_27_t n_wl_55_27_t n_wl_56_27_t n_wl_57_27_t n_wl_58_27_t n_wl_59_27_t n_wl_60_27_t n_wl_61_27_t n_wl_62_27_t n_wl_63_27_t
+ n_wl_64_27_t n_wl_65_27_t n_wl_66_27_t n_wl_67_27_t n_wl_68_27_t n_wl_69_27_t n_wl_70_27_t n_wl_71_27_t n_wl_72_27_t n_wl_73_27_t n_wl_74_27_t n_wl_75_27_t n_wl_76_27_t n_wl_77_27_t n_wl_78_27_t n_wl_79_27_t
+ n_wl_80_27_t n_wl_81_27_t n_wl_82_27_t n_wl_83_27_t n_wl_84_27_t n_wl_85_27_t n_wl_86_27_t n_wl_87_27_t n_wl_88_27_t n_wl_89_27_t n_wl_90_27_t n_wl_91_27_t n_wl_92_27_t n_wl_93_27_t n_wl_94_27_t n_wl_95_27_t
+ n_wl_96_27_t n_wl_97_27_t n_wl_98_27_t n_wl_99_27_t n_wl_100_27_t n_wl_101_27_t n_wl_102_27_t n_wl_103_27_t n_wl_104_27_t n_wl_105_27_t n_wl_106_27_t n_wl_107_27_t n_wl_108_27_t n_wl_109_27_t n_wl_110_27_t n_wl_111_27_t
+ n_wl_112_27_t n_wl_113_27_t n_wl_114_27_t n_wl_115_27_t n_wl_116_27_t n_wl_117_27_t n_wl_118_27_t n_wl_119_27_t n_wl_120_27_t n_wl_121_27_t n_wl_122_27_t n_wl_123_27_t n_wl_124_27_t n_wl_125_27_t n_wl_126_27_t n_wl_127_27_t
+ n_wl_128_27_t n_wl_129_27_t n_wl_130_27_t n_wl_131_27_t n_wl_132_27_t n_wl_133_27_t n_wl_134_27_t n_wl_135_27_t n_wl_136_27_t n_wl_137_27_t n_wl_138_27_t n_wl_139_27_t n_wl_140_27_t n_wl_141_27_t n_wl_142_27_t n_wl_143_27_t
+ n_wl_144_27_t n_wl_145_27_t n_wl_146_27_t n_wl_147_27_t n_wl_148_27_t n_wl_149_27_t n_wl_150_27_t n_wl_151_27_t n_wl_152_27_t n_wl_153_27_t n_wl_154_27_t n_wl_155_27_t n_wl_156_27_t n_wl_157_27_t n_wl_158_27_t n_wl_159_27_t
+ n_wl_160_27_t n_wl_161_27_t n_wl_162_27_t n_wl_163_27_t n_wl_164_27_t n_wl_165_27_t n_wl_166_27_t n_wl_167_27_t n_wl_168_27_t n_wl_169_27_t n_wl_170_27_t n_wl_171_27_t n_wl_172_27_t n_wl_173_27_t n_wl_174_27_t n_wl_175_27_t
+ n_wl_176_27_t n_wl_177_27_t n_wl_178_27_t n_wl_179_27_t n_wl_180_27_t n_wl_181_27_t n_wl_182_27_t n_wl_183_27_t n_wl_184_27_t n_wl_185_27_t n_wl_186_27_t n_wl_187_27_t n_wl_188_27_t n_wl_189_27_t n_wl_190_27_t n_wl_191_27_t
+ n_wl_192_27_t n_wl_193_27_t n_wl_194_27_t n_wl_195_27_t n_wl_196_27_t n_wl_197_27_t n_wl_198_27_t n_wl_199_27_t n_wl_200_27_t n_wl_201_27_t n_wl_202_27_t n_wl_203_27_t n_wl_204_27_t n_wl_205_27_t n_wl_206_27_t n_wl_207_27_t
+ n_wl_208_27_t n_wl_209_27_t n_wl_210_27_t n_wl_211_27_t n_wl_212_27_t n_wl_213_27_t n_wl_214_27_t n_wl_215_27_t n_wl_216_27_t n_wl_217_27_t n_wl_218_27_t n_wl_219_27_t n_wl_220_27_t n_wl_221_27_t n_wl_222_27_t n_wl_223_27_t
+ n_wl_224_27_t n_wl_225_27_t n_wl_226_27_t n_wl_227_27_t n_wl_228_27_t n_wl_229_27_t n_wl_230_27_t n_wl_231_27_t n_wl_232_27_t n_wl_233_27_t n_wl_234_27_t n_wl_235_27_t n_wl_236_27_t n_wl_237_27_t n_wl_238_27_t n_wl_239_27_t
+ n_wl_240_27_t n_wl_241_27_t n_wl_242_27_t n_wl_243_27_t n_wl_244_27_t n_wl_245_27_t n_wl_246_27_t n_wl_247_27_t n_wl_248_27_t n_wl_249_27_t n_wl_250_27_t n_wl_251_27_t n_wl_252_27_t n_wl_253_27_t n_wl_254_27_t n_wl_255_27_t
+ blprechn_26 wd_26 wrena_26 wrenan_26 sae_26 dout_26
+ yseln_1_26 yseln_2_26 yseln_3_26 yseln_4_26 ysel_1_26 ysel_2_26 ysel_3_26 ysel_4_26
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_27_t n_wl_33_27_t n_wl_34_27_t n_wl_35_27_t n_wl_36_27_t n_wl_37_27_t n_wl_38_27_t n_wl_39_27_t n_wl_40_27_t n_wl_41_27_t n_wl_42_27_t n_wl_43_27_t n_wl_44_27_t n_wl_45_27_t n_wl_46_27_t n_wl_47_27_t
+ n_wl_48_27_t n_wl_49_27_t n_wl_50_27_t n_wl_51_27_t n_wl_52_27_t n_wl_53_27_t n_wl_54_27_t n_wl_55_27_t n_wl_56_27_t n_wl_57_27_t n_wl_58_27_t n_wl_59_27_t n_wl_60_27_t n_wl_61_27_t n_wl_62_27_t n_wl_63_27_t
+ n_wl_64_27_t n_wl_65_27_t n_wl_66_27_t n_wl_67_27_t n_wl_68_27_t n_wl_69_27_t n_wl_70_27_t n_wl_71_27_t n_wl_72_27_t n_wl_73_27_t n_wl_74_27_t n_wl_75_27_t n_wl_76_27_t n_wl_77_27_t n_wl_78_27_t n_wl_79_27_t
+ n_wl_80_27_t n_wl_81_27_t n_wl_82_27_t n_wl_83_27_t n_wl_84_27_t n_wl_85_27_t n_wl_86_27_t n_wl_87_27_t n_wl_88_27_t n_wl_89_27_t n_wl_90_27_t n_wl_91_27_t n_wl_92_27_t n_wl_93_27_t n_wl_94_27_t n_wl_95_27_t
+ n_wl_96_27_t n_wl_97_27_t n_wl_98_27_t n_wl_99_27_t n_wl_100_27_t n_wl_101_27_t n_wl_102_27_t n_wl_103_27_t n_wl_104_27_t n_wl_105_27_t n_wl_106_27_t n_wl_107_27_t n_wl_108_27_t n_wl_109_27_t n_wl_110_27_t n_wl_111_27_t
+ n_wl_112_27_t n_wl_113_27_t n_wl_114_27_t n_wl_115_27_t n_wl_116_27_t n_wl_117_27_t n_wl_118_27_t n_wl_119_27_t n_wl_120_27_t n_wl_121_27_t n_wl_122_27_t n_wl_123_27_t n_wl_124_27_t n_wl_125_27_t n_wl_126_27_t n_wl_127_27_t
+ n_wl_128_27_t n_wl_129_27_t n_wl_130_27_t n_wl_131_27_t n_wl_132_27_t n_wl_133_27_t n_wl_134_27_t n_wl_135_27_t n_wl_136_27_t n_wl_137_27_t n_wl_138_27_t n_wl_139_27_t n_wl_140_27_t n_wl_141_27_t n_wl_142_27_t n_wl_143_27_t
+ n_wl_144_27_t n_wl_145_27_t n_wl_146_27_t n_wl_147_27_t n_wl_148_27_t n_wl_149_27_t n_wl_150_27_t n_wl_151_27_t n_wl_152_27_t n_wl_153_27_t n_wl_154_27_t n_wl_155_27_t n_wl_156_27_t n_wl_157_27_t n_wl_158_27_t n_wl_159_27_t
+ n_wl_160_27_t n_wl_161_27_t n_wl_162_27_t n_wl_163_27_t n_wl_164_27_t n_wl_165_27_t n_wl_166_27_t n_wl_167_27_t n_wl_168_27_t n_wl_169_27_t n_wl_170_27_t n_wl_171_27_t n_wl_172_27_t n_wl_173_27_t n_wl_174_27_t n_wl_175_27_t
+ n_wl_176_27_t n_wl_177_27_t n_wl_178_27_t n_wl_179_27_t n_wl_180_27_t n_wl_181_27_t n_wl_182_27_t n_wl_183_27_t n_wl_184_27_t n_wl_185_27_t n_wl_186_27_t n_wl_187_27_t n_wl_188_27_t n_wl_189_27_t n_wl_190_27_t n_wl_191_27_t
+ n_wl_192_27_t n_wl_193_27_t n_wl_194_27_t n_wl_195_27_t n_wl_196_27_t n_wl_197_27_t n_wl_198_27_t n_wl_199_27_t n_wl_200_27_t n_wl_201_27_t n_wl_202_27_t n_wl_203_27_t n_wl_204_27_t n_wl_205_27_t n_wl_206_27_t n_wl_207_27_t
+ n_wl_208_27_t n_wl_209_27_t n_wl_210_27_t n_wl_211_27_t n_wl_212_27_t n_wl_213_27_t n_wl_214_27_t n_wl_215_27_t n_wl_216_27_t n_wl_217_27_t n_wl_218_27_t n_wl_219_27_t n_wl_220_27_t n_wl_221_27_t n_wl_222_27_t n_wl_223_27_t
+ n_wl_224_27_t n_wl_225_27_t n_wl_226_27_t n_wl_227_27_t n_wl_228_27_t n_wl_229_27_t n_wl_230_27_t n_wl_231_27_t n_wl_232_27_t n_wl_233_27_t n_wl_234_27_t n_wl_235_27_t n_wl_236_27_t n_wl_237_27_t n_wl_238_27_t n_wl_239_27_t
+ n_wl_240_27_t n_wl_241_27_t n_wl_242_27_t n_wl_243_27_t n_wl_244_27_t n_wl_245_27_t n_wl_246_27_t n_wl_247_27_t n_wl_248_27_t n_wl_249_27_t n_wl_250_27_t n_wl_251_27_t n_wl_252_27_t n_wl_253_27_t n_wl_254_27_t n_wl_255_27_t
+ n_wl_0_28_t n_wl_1_28_t n_wl_2_28_t n_wl_3_28_t n_wl_4_28_t n_wl_5_28_t n_wl_6_28_t n_wl_7_28_t n_wl_8_28_t n_wl_9_28_t n_wl_10_28_t n_wl_11_28_t n_wl_12_28_t n_wl_13_28_t n_wl_14_28_t n_wl_15_28_t
+ n_wl_16_28_t n_wl_17_28_t n_wl_18_28_t n_wl_19_28_t n_wl_20_28_t n_wl_21_28_t n_wl_22_28_t n_wl_23_28_t n_wl_24_28_t n_wl_25_28_t n_wl_26_28_t n_wl_27_28_t n_wl_28_28_t n_wl_29_28_t n_wl_30_28_t n_wl_31_28_t
+ n_wl_32_28_t n_wl_33_28_t n_wl_34_28_t n_wl_35_28_t n_wl_36_28_t n_wl_37_28_t n_wl_38_28_t n_wl_39_28_t n_wl_40_28_t n_wl_41_28_t n_wl_42_28_t n_wl_43_28_t n_wl_44_28_t n_wl_45_28_t n_wl_46_28_t n_wl_47_28_t
+ n_wl_48_28_t n_wl_49_28_t n_wl_50_28_t n_wl_51_28_t n_wl_52_28_t n_wl_53_28_t n_wl_54_28_t n_wl_55_28_t n_wl_56_28_t n_wl_57_28_t n_wl_58_28_t n_wl_59_28_t n_wl_60_28_t n_wl_61_28_t n_wl_62_28_t n_wl_63_28_t
+ n_wl_64_28_t n_wl_65_28_t n_wl_66_28_t n_wl_67_28_t n_wl_68_28_t n_wl_69_28_t n_wl_70_28_t n_wl_71_28_t n_wl_72_28_t n_wl_73_28_t n_wl_74_28_t n_wl_75_28_t n_wl_76_28_t n_wl_77_28_t n_wl_78_28_t n_wl_79_28_t
+ n_wl_80_28_t n_wl_81_28_t n_wl_82_28_t n_wl_83_28_t n_wl_84_28_t n_wl_85_28_t n_wl_86_28_t n_wl_87_28_t n_wl_88_28_t n_wl_89_28_t n_wl_90_28_t n_wl_91_28_t n_wl_92_28_t n_wl_93_28_t n_wl_94_28_t n_wl_95_28_t
+ n_wl_96_28_t n_wl_97_28_t n_wl_98_28_t n_wl_99_28_t n_wl_100_28_t n_wl_101_28_t n_wl_102_28_t n_wl_103_28_t n_wl_104_28_t n_wl_105_28_t n_wl_106_28_t n_wl_107_28_t n_wl_108_28_t n_wl_109_28_t n_wl_110_28_t n_wl_111_28_t
+ n_wl_112_28_t n_wl_113_28_t n_wl_114_28_t n_wl_115_28_t n_wl_116_28_t n_wl_117_28_t n_wl_118_28_t n_wl_119_28_t n_wl_120_28_t n_wl_121_28_t n_wl_122_28_t n_wl_123_28_t n_wl_124_28_t n_wl_125_28_t n_wl_126_28_t n_wl_127_28_t
+ n_wl_128_28_t n_wl_129_28_t n_wl_130_28_t n_wl_131_28_t n_wl_132_28_t n_wl_133_28_t n_wl_134_28_t n_wl_135_28_t n_wl_136_28_t n_wl_137_28_t n_wl_138_28_t n_wl_139_28_t n_wl_140_28_t n_wl_141_28_t n_wl_142_28_t n_wl_143_28_t
+ n_wl_144_28_t n_wl_145_28_t n_wl_146_28_t n_wl_147_28_t n_wl_148_28_t n_wl_149_28_t n_wl_150_28_t n_wl_151_28_t n_wl_152_28_t n_wl_153_28_t n_wl_154_28_t n_wl_155_28_t n_wl_156_28_t n_wl_157_28_t n_wl_158_28_t n_wl_159_28_t
+ n_wl_160_28_t n_wl_161_28_t n_wl_162_28_t n_wl_163_28_t n_wl_164_28_t n_wl_165_28_t n_wl_166_28_t n_wl_167_28_t n_wl_168_28_t n_wl_169_28_t n_wl_170_28_t n_wl_171_28_t n_wl_172_28_t n_wl_173_28_t n_wl_174_28_t n_wl_175_28_t
+ n_wl_176_28_t n_wl_177_28_t n_wl_178_28_t n_wl_179_28_t n_wl_180_28_t n_wl_181_28_t n_wl_182_28_t n_wl_183_28_t n_wl_184_28_t n_wl_185_28_t n_wl_186_28_t n_wl_187_28_t n_wl_188_28_t n_wl_189_28_t n_wl_190_28_t n_wl_191_28_t
+ n_wl_192_28_t n_wl_193_28_t n_wl_194_28_t n_wl_195_28_t n_wl_196_28_t n_wl_197_28_t n_wl_198_28_t n_wl_199_28_t n_wl_200_28_t n_wl_201_28_t n_wl_202_28_t n_wl_203_28_t n_wl_204_28_t n_wl_205_28_t n_wl_206_28_t n_wl_207_28_t
+ n_wl_208_28_t n_wl_209_28_t n_wl_210_28_t n_wl_211_28_t n_wl_212_28_t n_wl_213_28_t n_wl_214_28_t n_wl_215_28_t n_wl_216_28_t n_wl_217_28_t n_wl_218_28_t n_wl_219_28_t n_wl_220_28_t n_wl_221_28_t n_wl_222_28_t n_wl_223_28_t
+ n_wl_224_28_t n_wl_225_28_t n_wl_226_28_t n_wl_227_28_t n_wl_228_28_t n_wl_229_28_t n_wl_230_28_t n_wl_231_28_t n_wl_232_28_t n_wl_233_28_t n_wl_234_28_t n_wl_235_28_t n_wl_236_28_t n_wl_237_28_t n_wl_238_28_t n_wl_239_28_t
+ n_wl_240_28_t n_wl_241_28_t n_wl_242_28_t n_wl_243_28_t n_wl_244_28_t n_wl_245_28_t n_wl_246_28_t n_wl_247_28_t n_wl_248_28_t n_wl_249_28_t n_wl_250_28_t n_wl_251_28_t n_wl_252_28_t n_wl_253_28_t n_wl_254_28_t n_wl_255_28_t
+ blprechn_27 wd_27 wrena_27 wrenan_27 sae_27 dout_27
+ yseln_1_27 yseln_2_27 yseln_3_27 yseln_4_27 ysel_1_27 ysel_2_27 ysel_3_27 ysel_4_27
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_28_t n_wl_33_28_t n_wl_34_28_t n_wl_35_28_t n_wl_36_28_t n_wl_37_28_t n_wl_38_28_t n_wl_39_28_t n_wl_40_28_t n_wl_41_28_t n_wl_42_28_t n_wl_43_28_t n_wl_44_28_t n_wl_45_28_t n_wl_46_28_t n_wl_47_28_t
+ n_wl_48_28_t n_wl_49_28_t n_wl_50_28_t n_wl_51_28_t n_wl_52_28_t n_wl_53_28_t n_wl_54_28_t n_wl_55_28_t n_wl_56_28_t n_wl_57_28_t n_wl_58_28_t n_wl_59_28_t n_wl_60_28_t n_wl_61_28_t n_wl_62_28_t n_wl_63_28_t
+ n_wl_64_28_t n_wl_65_28_t n_wl_66_28_t n_wl_67_28_t n_wl_68_28_t n_wl_69_28_t n_wl_70_28_t n_wl_71_28_t n_wl_72_28_t n_wl_73_28_t n_wl_74_28_t n_wl_75_28_t n_wl_76_28_t n_wl_77_28_t n_wl_78_28_t n_wl_79_28_t
+ n_wl_80_28_t n_wl_81_28_t n_wl_82_28_t n_wl_83_28_t n_wl_84_28_t n_wl_85_28_t n_wl_86_28_t n_wl_87_28_t n_wl_88_28_t n_wl_89_28_t n_wl_90_28_t n_wl_91_28_t n_wl_92_28_t n_wl_93_28_t n_wl_94_28_t n_wl_95_28_t
+ n_wl_96_28_t n_wl_97_28_t n_wl_98_28_t n_wl_99_28_t n_wl_100_28_t n_wl_101_28_t n_wl_102_28_t n_wl_103_28_t n_wl_104_28_t n_wl_105_28_t n_wl_106_28_t n_wl_107_28_t n_wl_108_28_t n_wl_109_28_t n_wl_110_28_t n_wl_111_28_t
+ n_wl_112_28_t n_wl_113_28_t n_wl_114_28_t n_wl_115_28_t n_wl_116_28_t n_wl_117_28_t n_wl_118_28_t n_wl_119_28_t n_wl_120_28_t n_wl_121_28_t n_wl_122_28_t n_wl_123_28_t n_wl_124_28_t n_wl_125_28_t n_wl_126_28_t n_wl_127_28_t
+ n_wl_128_28_t n_wl_129_28_t n_wl_130_28_t n_wl_131_28_t n_wl_132_28_t n_wl_133_28_t n_wl_134_28_t n_wl_135_28_t n_wl_136_28_t n_wl_137_28_t n_wl_138_28_t n_wl_139_28_t n_wl_140_28_t n_wl_141_28_t n_wl_142_28_t n_wl_143_28_t
+ n_wl_144_28_t n_wl_145_28_t n_wl_146_28_t n_wl_147_28_t n_wl_148_28_t n_wl_149_28_t n_wl_150_28_t n_wl_151_28_t n_wl_152_28_t n_wl_153_28_t n_wl_154_28_t n_wl_155_28_t n_wl_156_28_t n_wl_157_28_t n_wl_158_28_t n_wl_159_28_t
+ n_wl_160_28_t n_wl_161_28_t n_wl_162_28_t n_wl_163_28_t n_wl_164_28_t n_wl_165_28_t n_wl_166_28_t n_wl_167_28_t n_wl_168_28_t n_wl_169_28_t n_wl_170_28_t n_wl_171_28_t n_wl_172_28_t n_wl_173_28_t n_wl_174_28_t n_wl_175_28_t
+ n_wl_176_28_t n_wl_177_28_t n_wl_178_28_t n_wl_179_28_t n_wl_180_28_t n_wl_181_28_t n_wl_182_28_t n_wl_183_28_t n_wl_184_28_t n_wl_185_28_t n_wl_186_28_t n_wl_187_28_t n_wl_188_28_t n_wl_189_28_t n_wl_190_28_t n_wl_191_28_t
+ n_wl_192_28_t n_wl_193_28_t n_wl_194_28_t n_wl_195_28_t n_wl_196_28_t n_wl_197_28_t n_wl_198_28_t n_wl_199_28_t n_wl_200_28_t n_wl_201_28_t n_wl_202_28_t n_wl_203_28_t n_wl_204_28_t n_wl_205_28_t n_wl_206_28_t n_wl_207_28_t
+ n_wl_208_28_t n_wl_209_28_t n_wl_210_28_t n_wl_211_28_t n_wl_212_28_t n_wl_213_28_t n_wl_214_28_t n_wl_215_28_t n_wl_216_28_t n_wl_217_28_t n_wl_218_28_t n_wl_219_28_t n_wl_220_28_t n_wl_221_28_t n_wl_222_28_t n_wl_223_28_t
+ n_wl_224_28_t n_wl_225_28_t n_wl_226_28_t n_wl_227_28_t n_wl_228_28_t n_wl_229_28_t n_wl_230_28_t n_wl_231_28_t n_wl_232_28_t n_wl_233_28_t n_wl_234_28_t n_wl_235_28_t n_wl_236_28_t n_wl_237_28_t n_wl_238_28_t n_wl_239_28_t
+ n_wl_240_28_t n_wl_241_28_t n_wl_242_28_t n_wl_243_28_t n_wl_244_28_t n_wl_245_28_t n_wl_246_28_t n_wl_247_28_t n_wl_248_28_t n_wl_249_28_t n_wl_250_28_t n_wl_251_28_t n_wl_252_28_t n_wl_253_28_t n_wl_254_28_t n_wl_255_28_t
+ n_wl_0_29_t n_wl_1_29_t n_wl_2_29_t n_wl_3_29_t n_wl_4_29_t n_wl_5_29_t n_wl_6_29_t n_wl_7_29_t n_wl_8_29_t n_wl_9_29_t n_wl_10_29_t n_wl_11_29_t n_wl_12_29_t n_wl_13_29_t n_wl_14_29_t n_wl_15_29_t
+ n_wl_16_29_t n_wl_17_29_t n_wl_18_29_t n_wl_19_29_t n_wl_20_29_t n_wl_21_29_t n_wl_22_29_t n_wl_23_29_t n_wl_24_29_t n_wl_25_29_t n_wl_26_29_t n_wl_27_29_t n_wl_28_29_t n_wl_29_29_t n_wl_30_29_t n_wl_31_29_t
+ n_wl_32_29_t n_wl_33_29_t n_wl_34_29_t n_wl_35_29_t n_wl_36_29_t n_wl_37_29_t n_wl_38_29_t n_wl_39_29_t n_wl_40_29_t n_wl_41_29_t n_wl_42_29_t n_wl_43_29_t n_wl_44_29_t n_wl_45_29_t n_wl_46_29_t n_wl_47_29_t
+ n_wl_48_29_t n_wl_49_29_t n_wl_50_29_t n_wl_51_29_t n_wl_52_29_t n_wl_53_29_t n_wl_54_29_t n_wl_55_29_t n_wl_56_29_t n_wl_57_29_t n_wl_58_29_t n_wl_59_29_t n_wl_60_29_t n_wl_61_29_t n_wl_62_29_t n_wl_63_29_t
+ n_wl_64_29_t n_wl_65_29_t n_wl_66_29_t n_wl_67_29_t n_wl_68_29_t n_wl_69_29_t n_wl_70_29_t n_wl_71_29_t n_wl_72_29_t n_wl_73_29_t n_wl_74_29_t n_wl_75_29_t n_wl_76_29_t n_wl_77_29_t n_wl_78_29_t n_wl_79_29_t
+ n_wl_80_29_t n_wl_81_29_t n_wl_82_29_t n_wl_83_29_t n_wl_84_29_t n_wl_85_29_t n_wl_86_29_t n_wl_87_29_t n_wl_88_29_t n_wl_89_29_t n_wl_90_29_t n_wl_91_29_t n_wl_92_29_t n_wl_93_29_t n_wl_94_29_t n_wl_95_29_t
+ n_wl_96_29_t n_wl_97_29_t n_wl_98_29_t n_wl_99_29_t n_wl_100_29_t n_wl_101_29_t n_wl_102_29_t n_wl_103_29_t n_wl_104_29_t n_wl_105_29_t n_wl_106_29_t n_wl_107_29_t n_wl_108_29_t n_wl_109_29_t n_wl_110_29_t n_wl_111_29_t
+ n_wl_112_29_t n_wl_113_29_t n_wl_114_29_t n_wl_115_29_t n_wl_116_29_t n_wl_117_29_t n_wl_118_29_t n_wl_119_29_t n_wl_120_29_t n_wl_121_29_t n_wl_122_29_t n_wl_123_29_t n_wl_124_29_t n_wl_125_29_t n_wl_126_29_t n_wl_127_29_t
+ n_wl_128_29_t n_wl_129_29_t n_wl_130_29_t n_wl_131_29_t n_wl_132_29_t n_wl_133_29_t n_wl_134_29_t n_wl_135_29_t n_wl_136_29_t n_wl_137_29_t n_wl_138_29_t n_wl_139_29_t n_wl_140_29_t n_wl_141_29_t n_wl_142_29_t n_wl_143_29_t
+ n_wl_144_29_t n_wl_145_29_t n_wl_146_29_t n_wl_147_29_t n_wl_148_29_t n_wl_149_29_t n_wl_150_29_t n_wl_151_29_t n_wl_152_29_t n_wl_153_29_t n_wl_154_29_t n_wl_155_29_t n_wl_156_29_t n_wl_157_29_t n_wl_158_29_t n_wl_159_29_t
+ n_wl_160_29_t n_wl_161_29_t n_wl_162_29_t n_wl_163_29_t n_wl_164_29_t n_wl_165_29_t n_wl_166_29_t n_wl_167_29_t n_wl_168_29_t n_wl_169_29_t n_wl_170_29_t n_wl_171_29_t n_wl_172_29_t n_wl_173_29_t n_wl_174_29_t n_wl_175_29_t
+ n_wl_176_29_t n_wl_177_29_t n_wl_178_29_t n_wl_179_29_t n_wl_180_29_t n_wl_181_29_t n_wl_182_29_t n_wl_183_29_t n_wl_184_29_t n_wl_185_29_t n_wl_186_29_t n_wl_187_29_t n_wl_188_29_t n_wl_189_29_t n_wl_190_29_t n_wl_191_29_t
+ n_wl_192_29_t n_wl_193_29_t n_wl_194_29_t n_wl_195_29_t n_wl_196_29_t n_wl_197_29_t n_wl_198_29_t n_wl_199_29_t n_wl_200_29_t n_wl_201_29_t n_wl_202_29_t n_wl_203_29_t n_wl_204_29_t n_wl_205_29_t n_wl_206_29_t n_wl_207_29_t
+ n_wl_208_29_t n_wl_209_29_t n_wl_210_29_t n_wl_211_29_t n_wl_212_29_t n_wl_213_29_t n_wl_214_29_t n_wl_215_29_t n_wl_216_29_t n_wl_217_29_t n_wl_218_29_t n_wl_219_29_t n_wl_220_29_t n_wl_221_29_t n_wl_222_29_t n_wl_223_29_t
+ n_wl_224_29_t n_wl_225_29_t n_wl_226_29_t n_wl_227_29_t n_wl_228_29_t n_wl_229_29_t n_wl_230_29_t n_wl_231_29_t n_wl_232_29_t n_wl_233_29_t n_wl_234_29_t n_wl_235_29_t n_wl_236_29_t n_wl_237_29_t n_wl_238_29_t n_wl_239_29_t
+ n_wl_240_29_t n_wl_241_29_t n_wl_242_29_t n_wl_243_29_t n_wl_244_29_t n_wl_245_29_t n_wl_246_29_t n_wl_247_29_t n_wl_248_29_t n_wl_249_29_t n_wl_250_29_t n_wl_251_29_t n_wl_252_29_t n_wl_253_29_t n_wl_254_29_t n_wl_255_29_t
+ blprechn_28 wd_28 wrena_28 wrenan_28 sae_28 dout_28
+ yseln_1_28 yseln_2_28 yseln_3_28 yseln_4_28 ysel_1_28 ysel_2_28 ysel_3_28 ysel_4_28
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_29_t n_wl_33_29_t n_wl_34_29_t n_wl_35_29_t n_wl_36_29_t n_wl_37_29_t n_wl_38_29_t n_wl_39_29_t n_wl_40_29_t n_wl_41_29_t n_wl_42_29_t n_wl_43_29_t n_wl_44_29_t n_wl_45_29_t n_wl_46_29_t n_wl_47_29_t
+ n_wl_48_29_t n_wl_49_29_t n_wl_50_29_t n_wl_51_29_t n_wl_52_29_t n_wl_53_29_t n_wl_54_29_t n_wl_55_29_t n_wl_56_29_t n_wl_57_29_t n_wl_58_29_t n_wl_59_29_t n_wl_60_29_t n_wl_61_29_t n_wl_62_29_t n_wl_63_29_t
+ n_wl_64_29_t n_wl_65_29_t n_wl_66_29_t n_wl_67_29_t n_wl_68_29_t n_wl_69_29_t n_wl_70_29_t n_wl_71_29_t n_wl_72_29_t n_wl_73_29_t n_wl_74_29_t n_wl_75_29_t n_wl_76_29_t n_wl_77_29_t n_wl_78_29_t n_wl_79_29_t
+ n_wl_80_29_t n_wl_81_29_t n_wl_82_29_t n_wl_83_29_t n_wl_84_29_t n_wl_85_29_t n_wl_86_29_t n_wl_87_29_t n_wl_88_29_t n_wl_89_29_t n_wl_90_29_t n_wl_91_29_t n_wl_92_29_t n_wl_93_29_t n_wl_94_29_t n_wl_95_29_t
+ n_wl_96_29_t n_wl_97_29_t n_wl_98_29_t n_wl_99_29_t n_wl_100_29_t n_wl_101_29_t n_wl_102_29_t n_wl_103_29_t n_wl_104_29_t n_wl_105_29_t n_wl_106_29_t n_wl_107_29_t n_wl_108_29_t n_wl_109_29_t n_wl_110_29_t n_wl_111_29_t
+ n_wl_112_29_t n_wl_113_29_t n_wl_114_29_t n_wl_115_29_t n_wl_116_29_t n_wl_117_29_t n_wl_118_29_t n_wl_119_29_t n_wl_120_29_t n_wl_121_29_t n_wl_122_29_t n_wl_123_29_t n_wl_124_29_t n_wl_125_29_t n_wl_126_29_t n_wl_127_29_t
+ n_wl_128_29_t n_wl_129_29_t n_wl_130_29_t n_wl_131_29_t n_wl_132_29_t n_wl_133_29_t n_wl_134_29_t n_wl_135_29_t n_wl_136_29_t n_wl_137_29_t n_wl_138_29_t n_wl_139_29_t n_wl_140_29_t n_wl_141_29_t n_wl_142_29_t n_wl_143_29_t
+ n_wl_144_29_t n_wl_145_29_t n_wl_146_29_t n_wl_147_29_t n_wl_148_29_t n_wl_149_29_t n_wl_150_29_t n_wl_151_29_t n_wl_152_29_t n_wl_153_29_t n_wl_154_29_t n_wl_155_29_t n_wl_156_29_t n_wl_157_29_t n_wl_158_29_t n_wl_159_29_t
+ n_wl_160_29_t n_wl_161_29_t n_wl_162_29_t n_wl_163_29_t n_wl_164_29_t n_wl_165_29_t n_wl_166_29_t n_wl_167_29_t n_wl_168_29_t n_wl_169_29_t n_wl_170_29_t n_wl_171_29_t n_wl_172_29_t n_wl_173_29_t n_wl_174_29_t n_wl_175_29_t
+ n_wl_176_29_t n_wl_177_29_t n_wl_178_29_t n_wl_179_29_t n_wl_180_29_t n_wl_181_29_t n_wl_182_29_t n_wl_183_29_t n_wl_184_29_t n_wl_185_29_t n_wl_186_29_t n_wl_187_29_t n_wl_188_29_t n_wl_189_29_t n_wl_190_29_t n_wl_191_29_t
+ n_wl_192_29_t n_wl_193_29_t n_wl_194_29_t n_wl_195_29_t n_wl_196_29_t n_wl_197_29_t n_wl_198_29_t n_wl_199_29_t n_wl_200_29_t n_wl_201_29_t n_wl_202_29_t n_wl_203_29_t n_wl_204_29_t n_wl_205_29_t n_wl_206_29_t n_wl_207_29_t
+ n_wl_208_29_t n_wl_209_29_t n_wl_210_29_t n_wl_211_29_t n_wl_212_29_t n_wl_213_29_t n_wl_214_29_t n_wl_215_29_t n_wl_216_29_t n_wl_217_29_t n_wl_218_29_t n_wl_219_29_t n_wl_220_29_t n_wl_221_29_t n_wl_222_29_t n_wl_223_29_t
+ n_wl_224_29_t n_wl_225_29_t n_wl_226_29_t n_wl_227_29_t n_wl_228_29_t n_wl_229_29_t n_wl_230_29_t n_wl_231_29_t n_wl_232_29_t n_wl_233_29_t n_wl_234_29_t n_wl_235_29_t n_wl_236_29_t n_wl_237_29_t n_wl_238_29_t n_wl_239_29_t
+ n_wl_240_29_t n_wl_241_29_t n_wl_242_29_t n_wl_243_29_t n_wl_244_29_t n_wl_245_29_t n_wl_246_29_t n_wl_247_29_t n_wl_248_29_t n_wl_249_29_t n_wl_250_29_t n_wl_251_29_t n_wl_252_29_t n_wl_253_29_t n_wl_254_29_t n_wl_255_29_t
+ n_wl_0_30_t n_wl_1_30_t n_wl_2_30_t n_wl_3_30_t n_wl_4_30_t n_wl_5_30_t n_wl_6_30_t n_wl_7_30_t n_wl_8_30_t n_wl_9_30_t n_wl_10_30_t n_wl_11_30_t n_wl_12_30_t n_wl_13_30_t n_wl_14_30_t n_wl_15_30_t
+ n_wl_16_30_t n_wl_17_30_t n_wl_18_30_t n_wl_19_30_t n_wl_20_30_t n_wl_21_30_t n_wl_22_30_t n_wl_23_30_t n_wl_24_30_t n_wl_25_30_t n_wl_26_30_t n_wl_27_30_t n_wl_28_30_t n_wl_29_30_t n_wl_30_30_t n_wl_31_30_t
+ n_wl_32_30_t n_wl_33_30_t n_wl_34_30_t n_wl_35_30_t n_wl_36_30_t n_wl_37_30_t n_wl_38_30_t n_wl_39_30_t n_wl_40_30_t n_wl_41_30_t n_wl_42_30_t n_wl_43_30_t n_wl_44_30_t n_wl_45_30_t n_wl_46_30_t n_wl_47_30_t
+ n_wl_48_30_t n_wl_49_30_t n_wl_50_30_t n_wl_51_30_t n_wl_52_30_t n_wl_53_30_t n_wl_54_30_t n_wl_55_30_t n_wl_56_30_t n_wl_57_30_t n_wl_58_30_t n_wl_59_30_t n_wl_60_30_t n_wl_61_30_t n_wl_62_30_t n_wl_63_30_t
+ n_wl_64_30_t n_wl_65_30_t n_wl_66_30_t n_wl_67_30_t n_wl_68_30_t n_wl_69_30_t n_wl_70_30_t n_wl_71_30_t n_wl_72_30_t n_wl_73_30_t n_wl_74_30_t n_wl_75_30_t n_wl_76_30_t n_wl_77_30_t n_wl_78_30_t n_wl_79_30_t
+ n_wl_80_30_t n_wl_81_30_t n_wl_82_30_t n_wl_83_30_t n_wl_84_30_t n_wl_85_30_t n_wl_86_30_t n_wl_87_30_t n_wl_88_30_t n_wl_89_30_t n_wl_90_30_t n_wl_91_30_t n_wl_92_30_t n_wl_93_30_t n_wl_94_30_t n_wl_95_30_t
+ n_wl_96_30_t n_wl_97_30_t n_wl_98_30_t n_wl_99_30_t n_wl_100_30_t n_wl_101_30_t n_wl_102_30_t n_wl_103_30_t n_wl_104_30_t n_wl_105_30_t n_wl_106_30_t n_wl_107_30_t n_wl_108_30_t n_wl_109_30_t n_wl_110_30_t n_wl_111_30_t
+ n_wl_112_30_t n_wl_113_30_t n_wl_114_30_t n_wl_115_30_t n_wl_116_30_t n_wl_117_30_t n_wl_118_30_t n_wl_119_30_t n_wl_120_30_t n_wl_121_30_t n_wl_122_30_t n_wl_123_30_t n_wl_124_30_t n_wl_125_30_t n_wl_126_30_t n_wl_127_30_t
+ n_wl_128_30_t n_wl_129_30_t n_wl_130_30_t n_wl_131_30_t n_wl_132_30_t n_wl_133_30_t n_wl_134_30_t n_wl_135_30_t n_wl_136_30_t n_wl_137_30_t n_wl_138_30_t n_wl_139_30_t n_wl_140_30_t n_wl_141_30_t n_wl_142_30_t n_wl_143_30_t
+ n_wl_144_30_t n_wl_145_30_t n_wl_146_30_t n_wl_147_30_t n_wl_148_30_t n_wl_149_30_t n_wl_150_30_t n_wl_151_30_t n_wl_152_30_t n_wl_153_30_t n_wl_154_30_t n_wl_155_30_t n_wl_156_30_t n_wl_157_30_t n_wl_158_30_t n_wl_159_30_t
+ n_wl_160_30_t n_wl_161_30_t n_wl_162_30_t n_wl_163_30_t n_wl_164_30_t n_wl_165_30_t n_wl_166_30_t n_wl_167_30_t n_wl_168_30_t n_wl_169_30_t n_wl_170_30_t n_wl_171_30_t n_wl_172_30_t n_wl_173_30_t n_wl_174_30_t n_wl_175_30_t
+ n_wl_176_30_t n_wl_177_30_t n_wl_178_30_t n_wl_179_30_t n_wl_180_30_t n_wl_181_30_t n_wl_182_30_t n_wl_183_30_t n_wl_184_30_t n_wl_185_30_t n_wl_186_30_t n_wl_187_30_t n_wl_188_30_t n_wl_189_30_t n_wl_190_30_t n_wl_191_30_t
+ n_wl_192_30_t n_wl_193_30_t n_wl_194_30_t n_wl_195_30_t n_wl_196_30_t n_wl_197_30_t n_wl_198_30_t n_wl_199_30_t n_wl_200_30_t n_wl_201_30_t n_wl_202_30_t n_wl_203_30_t n_wl_204_30_t n_wl_205_30_t n_wl_206_30_t n_wl_207_30_t
+ n_wl_208_30_t n_wl_209_30_t n_wl_210_30_t n_wl_211_30_t n_wl_212_30_t n_wl_213_30_t n_wl_214_30_t n_wl_215_30_t n_wl_216_30_t n_wl_217_30_t n_wl_218_30_t n_wl_219_30_t n_wl_220_30_t n_wl_221_30_t n_wl_222_30_t n_wl_223_30_t
+ n_wl_224_30_t n_wl_225_30_t n_wl_226_30_t n_wl_227_30_t n_wl_228_30_t n_wl_229_30_t n_wl_230_30_t n_wl_231_30_t n_wl_232_30_t n_wl_233_30_t n_wl_234_30_t n_wl_235_30_t n_wl_236_30_t n_wl_237_30_t n_wl_238_30_t n_wl_239_30_t
+ n_wl_240_30_t n_wl_241_30_t n_wl_242_30_t n_wl_243_30_t n_wl_244_30_t n_wl_245_30_t n_wl_246_30_t n_wl_247_30_t n_wl_248_30_t n_wl_249_30_t n_wl_250_30_t n_wl_251_30_t n_wl_252_30_t n_wl_253_30_t n_wl_254_30_t n_wl_255_30_t
+ blprechn_29 wd_29 wrena_29 wrenan_29 sae_29 dout_29
+ yseln_1_29 yseln_2_29 yseln_3_29 yseln_4_29 ysel_1_29 ysel_2_29 ysel_3_29 ysel_4_29
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_30_t n_wl_33_30_t n_wl_34_30_t n_wl_35_30_t n_wl_36_30_t n_wl_37_30_t n_wl_38_30_t n_wl_39_30_t n_wl_40_30_t n_wl_41_30_t n_wl_42_30_t n_wl_43_30_t n_wl_44_30_t n_wl_45_30_t n_wl_46_30_t n_wl_47_30_t
+ n_wl_48_30_t n_wl_49_30_t n_wl_50_30_t n_wl_51_30_t n_wl_52_30_t n_wl_53_30_t n_wl_54_30_t n_wl_55_30_t n_wl_56_30_t n_wl_57_30_t n_wl_58_30_t n_wl_59_30_t n_wl_60_30_t n_wl_61_30_t n_wl_62_30_t n_wl_63_30_t
+ n_wl_64_30_t n_wl_65_30_t n_wl_66_30_t n_wl_67_30_t n_wl_68_30_t n_wl_69_30_t n_wl_70_30_t n_wl_71_30_t n_wl_72_30_t n_wl_73_30_t n_wl_74_30_t n_wl_75_30_t n_wl_76_30_t n_wl_77_30_t n_wl_78_30_t n_wl_79_30_t
+ n_wl_80_30_t n_wl_81_30_t n_wl_82_30_t n_wl_83_30_t n_wl_84_30_t n_wl_85_30_t n_wl_86_30_t n_wl_87_30_t n_wl_88_30_t n_wl_89_30_t n_wl_90_30_t n_wl_91_30_t n_wl_92_30_t n_wl_93_30_t n_wl_94_30_t n_wl_95_30_t
+ n_wl_96_30_t n_wl_97_30_t n_wl_98_30_t n_wl_99_30_t n_wl_100_30_t n_wl_101_30_t n_wl_102_30_t n_wl_103_30_t n_wl_104_30_t n_wl_105_30_t n_wl_106_30_t n_wl_107_30_t n_wl_108_30_t n_wl_109_30_t n_wl_110_30_t n_wl_111_30_t
+ n_wl_112_30_t n_wl_113_30_t n_wl_114_30_t n_wl_115_30_t n_wl_116_30_t n_wl_117_30_t n_wl_118_30_t n_wl_119_30_t n_wl_120_30_t n_wl_121_30_t n_wl_122_30_t n_wl_123_30_t n_wl_124_30_t n_wl_125_30_t n_wl_126_30_t n_wl_127_30_t
+ n_wl_128_30_t n_wl_129_30_t n_wl_130_30_t n_wl_131_30_t n_wl_132_30_t n_wl_133_30_t n_wl_134_30_t n_wl_135_30_t n_wl_136_30_t n_wl_137_30_t n_wl_138_30_t n_wl_139_30_t n_wl_140_30_t n_wl_141_30_t n_wl_142_30_t n_wl_143_30_t
+ n_wl_144_30_t n_wl_145_30_t n_wl_146_30_t n_wl_147_30_t n_wl_148_30_t n_wl_149_30_t n_wl_150_30_t n_wl_151_30_t n_wl_152_30_t n_wl_153_30_t n_wl_154_30_t n_wl_155_30_t n_wl_156_30_t n_wl_157_30_t n_wl_158_30_t n_wl_159_30_t
+ n_wl_160_30_t n_wl_161_30_t n_wl_162_30_t n_wl_163_30_t n_wl_164_30_t n_wl_165_30_t n_wl_166_30_t n_wl_167_30_t n_wl_168_30_t n_wl_169_30_t n_wl_170_30_t n_wl_171_30_t n_wl_172_30_t n_wl_173_30_t n_wl_174_30_t n_wl_175_30_t
+ n_wl_176_30_t n_wl_177_30_t n_wl_178_30_t n_wl_179_30_t n_wl_180_30_t n_wl_181_30_t n_wl_182_30_t n_wl_183_30_t n_wl_184_30_t n_wl_185_30_t n_wl_186_30_t n_wl_187_30_t n_wl_188_30_t n_wl_189_30_t n_wl_190_30_t n_wl_191_30_t
+ n_wl_192_30_t n_wl_193_30_t n_wl_194_30_t n_wl_195_30_t n_wl_196_30_t n_wl_197_30_t n_wl_198_30_t n_wl_199_30_t n_wl_200_30_t n_wl_201_30_t n_wl_202_30_t n_wl_203_30_t n_wl_204_30_t n_wl_205_30_t n_wl_206_30_t n_wl_207_30_t
+ n_wl_208_30_t n_wl_209_30_t n_wl_210_30_t n_wl_211_30_t n_wl_212_30_t n_wl_213_30_t n_wl_214_30_t n_wl_215_30_t n_wl_216_30_t n_wl_217_30_t n_wl_218_30_t n_wl_219_30_t n_wl_220_30_t n_wl_221_30_t n_wl_222_30_t n_wl_223_30_t
+ n_wl_224_30_t n_wl_225_30_t n_wl_226_30_t n_wl_227_30_t n_wl_228_30_t n_wl_229_30_t n_wl_230_30_t n_wl_231_30_t n_wl_232_30_t n_wl_233_30_t n_wl_234_30_t n_wl_235_30_t n_wl_236_30_t n_wl_237_30_t n_wl_238_30_t n_wl_239_30_t
+ n_wl_240_30_t n_wl_241_30_t n_wl_242_30_t n_wl_243_30_t n_wl_244_30_t n_wl_245_30_t n_wl_246_30_t n_wl_247_30_t n_wl_248_30_t n_wl_249_30_t n_wl_250_30_t n_wl_251_30_t n_wl_252_30_t n_wl_253_30_t n_wl_254_30_t n_wl_255_30_t
+ n_wl_0_31_t n_wl_1_31_t n_wl_2_31_t n_wl_3_31_t n_wl_4_31_t n_wl_5_31_t n_wl_6_31_t n_wl_7_31_t n_wl_8_31_t n_wl_9_31_t n_wl_10_31_t n_wl_11_31_t n_wl_12_31_t n_wl_13_31_t n_wl_14_31_t n_wl_15_31_t
+ n_wl_16_31_t n_wl_17_31_t n_wl_18_31_t n_wl_19_31_t n_wl_20_31_t n_wl_21_31_t n_wl_22_31_t n_wl_23_31_t n_wl_24_31_t n_wl_25_31_t n_wl_26_31_t n_wl_27_31_t n_wl_28_31_t n_wl_29_31_t n_wl_30_31_t n_wl_31_31_t
+ n_wl_32_31_t n_wl_33_31_t n_wl_34_31_t n_wl_35_31_t n_wl_36_31_t n_wl_37_31_t n_wl_38_31_t n_wl_39_31_t n_wl_40_31_t n_wl_41_31_t n_wl_42_31_t n_wl_43_31_t n_wl_44_31_t n_wl_45_31_t n_wl_46_31_t n_wl_47_31_t
+ n_wl_48_31_t n_wl_49_31_t n_wl_50_31_t n_wl_51_31_t n_wl_52_31_t n_wl_53_31_t n_wl_54_31_t n_wl_55_31_t n_wl_56_31_t n_wl_57_31_t n_wl_58_31_t n_wl_59_31_t n_wl_60_31_t n_wl_61_31_t n_wl_62_31_t n_wl_63_31_t
+ n_wl_64_31_t n_wl_65_31_t n_wl_66_31_t n_wl_67_31_t n_wl_68_31_t n_wl_69_31_t n_wl_70_31_t n_wl_71_31_t n_wl_72_31_t n_wl_73_31_t n_wl_74_31_t n_wl_75_31_t n_wl_76_31_t n_wl_77_31_t n_wl_78_31_t n_wl_79_31_t
+ n_wl_80_31_t n_wl_81_31_t n_wl_82_31_t n_wl_83_31_t n_wl_84_31_t n_wl_85_31_t n_wl_86_31_t n_wl_87_31_t n_wl_88_31_t n_wl_89_31_t n_wl_90_31_t n_wl_91_31_t n_wl_92_31_t n_wl_93_31_t n_wl_94_31_t n_wl_95_31_t
+ n_wl_96_31_t n_wl_97_31_t n_wl_98_31_t n_wl_99_31_t n_wl_100_31_t n_wl_101_31_t n_wl_102_31_t n_wl_103_31_t n_wl_104_31_t n_wl_105_31_t n_wl_106_31_t n_wl_107_31_t n_wl_108_31_t n_wl_109_31_t n_wl_110_31_t n_wl_111_31_t
+ n_wl_112_31_t n_wl_113_31_t n_wl_114_31_t n_wl_115_31_t n_wl_116_31_t n_wl_117_31_t n_wl_118_31_t n_wl_119_31_t n_wl_120_31_t n_wl_121_31_t n_wl_122_31_t n_wl_123_31_t n_wl_124_31_t n_wl_125_31_t n_wl_126_31_t n_wl_127_31_t
+ n_wl_128_31_t n_wl_129_31_t n_wl_130_31_t n_wl_131_31_t n_wl_132_31_t n_wl_133_31_t n_wl_134_31_t n_wl_135_31_t n_wl_136_31_t n_wl_137_31_t n_wl_138_31_t n_wl_139_31_t n_wl_140_31_t n_wl_141_31_t n_wl_142_31_t n_wl_143_31_t
+ n_wl_144_31_t n_wl_145_31_t n_wl_146_31_t n_wl_147_31_t n_wl_148_31_t n_wl_149_31_t n_wl_150_31_t n_wl_151_31_t n_wl_152_31_t n_wl_153_31_t n_wl_154_31_t n_wl_155_31_t n_wl_156_31_t n_wl_157_31_t n_wl_158_31_t n_wl_159_31_t
+ n_wl_160_31_t n_wl_161_31_t n_wl_162_31_t n_wl_163_31_t n_wl_164_31_t n_wl_165_31_t n_wl_166_31_t n_wl_167_31_t n_wl_168_31_t n_wl_169_31_t n_wl_170_31_t n_wl_171_31_t n_wl_172_31_t n_wl_173_31_t n_wl_174_31_t n_wl_175_31_t
+ n_wl_176_31_t n_wl_177_31_t n_wl_178_31_t n_wl_179_31_t n_wl_180_31_t n_wl_181_31_t n_wl_182_31_t n_wl_183_31_t n_wl_184_31_t n_wl_185_31_t n_wl_186_31_t n_wl_187_31_t n_wl_188_31_t n_wl_189_31_t n_wl_190_31_t n_wl_191_31_t
+ n_wl_192_31_t n_wl_193_31_t n_wl_194_31_t n_wl_195_31_t n_wl_196_31_t n_wl_197_31_t n_wl_198_31_t n_wl_199_31_t n_wl_200_31_t n_wl_201_31_t n_wl_202_31_t n_wl_203_31_t n_wl_204_31_t n_wl_205_31_t n_wl_206_31_t n_wl_207_31_t
+ n_wl_208_31_t n_wl_209_31_t n_wl_210_31_t n_wl_211_31_t n_wl_212_31_t n_wl_213_31_t n_wl_214_31_t n_wl_215_31_t n_wl_216_31_t n_wl_217_31_t n_wl_218_31_t n_wl_219_31_t n_wl_220_31_t n_wl_221_31_t n_wl_222_31_t n_wl_223_31_t
+ n_wl_224_31_t n_wl_225_31_t n_wl_226_31_t n_wl_227_31_t n_wl_228_31_t n_wl_229_31_t n_wl_230_31_t n_wl_231_31_t n_wl_232_31_t n_wl_233_31_t n_wl_234_31_t n_wl_235_31_t n_wl_236_31_t n_wl_237_31_t n_wl_238_31_t n_wl_239_31_t
+ n_wl_240_31_t n_wl_241_31_t n_wl_242_31_t n_wl_243_31_t n_wl_244_31_t n_wl_245_31_t n_wl_246_31_t n_wl_247_31_t n_wl_248_31_t n_wl_249_31_t n_wl_250_31_t n_wl_251_31_t n_wl_252_31_t n_wl_253_31_t n_wl_254_31_t n_wl_255_31_t
+ blprechn_30 wd_30 wrena_30 wrenan_30 sae_30 dout_30
+ yseln_1_30 yseln_2_30 yseln_3_30 yseln_4_30 ysel_1_30 ysel_2_30 ysel_3_30 ysel_4_30
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_31_t n_wl_33_31_t n_wl_34_31_t n_wl_35_31_t n_wl_36_31_t n_wl_37_31_t n_wl_38_31_t n_wl_39_31_t n_wl_40_31_t n_wl_41_31_t n_wl_42_31_t n_wl_43_31_t n_wl_44_31_t n_wl_45_31_t n_wl_46_31_t n_wl_47_31_t
+ n_wl_48_31_t n_wl_49_31_t n_wl_50_31_t n_wl_51_31_t n_wl_52_31_t n_wl_53_31_t n_wl_54_31_t n_wl_55_31_t n_wl_56_31_t n_wl_57_31_t n_wl_58_31_t n_wl_59_31_t n_wl_60_31_t n_wl_61_31_t n_wl_62_31_t n_wl_63_31_t
+ n_wl_64_31_t n_wl_65_31_t n_wl_66_31_t n_wl_67_31_t n_wl_68_31_t n_wl_69_31_t n_wl_70_31_t n_wl_71_31_t n_wl_72_31_t n_wl_73_31_t n_wl_74_31_t n_wl_75_31_t n_wl_76_31_t n_wl_77_31_t n_wl_78_31_t n_wl_79_31_t
+ n_wl_80_31_t n_wl_81_31_t n_wl_82_31_t n_wl_83_31_t n_wl_84_31_t n_wl_85_31_t n_wl_86_31_t n_wl_87_31_t n_wl_88_31_t n_wl_89_31_t n_wl_90_31_t n_wl_91_31_t n_wl_92_31_t n_wl_93_31_t n_wl_94_31_t n_wl_95_31_t
+ n_wl_96_31_t n_wl_97_31_t n_wl_98_31_t n_wl_99_31_t n_wl_100_31_t n_wl_101_31_t n_wl_102_31_t n_wl_103_31_t n_wl_104_31_t n_wl_105_31_t n_wl_106_31_t n_wl_107_31_t n_wl_108_31_t n_wl_109_31_t n_wl_110_31_t n_wl_111_31_t
+ n_wl_112_31_t n_wl_113_31_t n_wl_114_31_t n_wl_115_31_t n_wl_116_31_t n_wl_117_31_t n_wl_118_31_t n_wl_119_31_t n_wl_120_31_t n_wl_121_31_t n_wl_122_31_t n_wl_123_31_t n_wl_124_31_t n_wl_125_31_t n_wl_126_31_t n_wl_127_31_t
+ n_wl_128_31_t n_wl_129_31_t n_wl_130_31_t n_wl_131_31_t n_wl_132_31_t n_wl_133_31_t n_wl_134_31_t n_wl_135_31_t n_wl_136_31_t n_wl_137_31_t n_wl_138_31_t n_wl_139_31_t n_wl_140_31_t n_wl_141_31_t n_wl_142_31_t n_wl_143_31_t
+ n_wl_144_31_t n_wl_145_31_t n_wl_146_31_t n_wl_147_31_t n_wl_148_31_t n_wl_149_31_t n_wl_150_31_t n_wl_151_31_t n_wl_152_31_t n_wl_153_31_t n_wl_154_31_t n_wl_155_31_t n_wl_156_31_t n_wl_157_31_t n_wl_158_31_t n_wl_159_31_t
+ n_wl_160_31_t n_wl_161_31_t n_wl_162_31_t n_wl_163_31_t n_wl_164_31_t n_wl_165_31_t n_wl_166_31_t n_wl_167_31_t n_wl_168_31_t n_wl_169_31_t n_wl_170_31_t n_wl_171_31_t n_wl_172_31_t n_wl_173_31_t n_wl_174_31_t n_wl_175_31_t
+ n_wl_176_31_t n_wl_177_31_t n_wl_178_31_t n_wl_179_31_t n_wl_180_31_t n_wl_181_31_t n_wl_182_31_t n_wl_183_31_t n_wl_184_31_t n_wl_185_31_t n_wl_186_31_t n_wl_187_31_t n_wl_188_31_t n_wl_189_31_t n_wl_190_31_t n_wl_191_31_t
+ n_wl_192_31_t n_wl_193_31_t n_wl_194_31_t n_wl_195_31_t n_wl_196_31_t n_wl_197_31_t n_wl_198_31_t n_wl_199_31_t n_wl_200_31_t n_wl_201_31_t n_wl_202_31_t n_wl_203_31_t n_wl_204_31_t n_wl_205_31_t n_wl_206_31_t n_wl_207_31_t
+ n_wl_208_31_t n_wl_209_31_t n_wl_210_31_t n_wl_211_31_t n_wl_212_31_t n_wl_213_31_t n_wl_214_31_t n_wl_215_31_t n_wl_216_31_t n_wl_217_31_t n_wl_218_31_t n_wl_219_31_t n_wl_220_31_t n_wl_221_31_t n_wl_222_31_t n_wl_223_31_t
+ n_wl_224_31_t n_wl_225_31_t n_wl_226_31_t n_wl_227_31_t n_wl_228_31_t n_wl_229_31_t n_wl_230_31_t n_wl_231_31_t n_wl_232_31_t n_wl_233_31_t n_wl_234_31_t n_wl_235_31_t n_wl_236_31_t n_wl_237_31_t n_wl_238_31_t n_wl_239_31_t
+ n_wl_240_31_t n_wl_241_31_t n_wl_242_31_t n_wl_243_31_t n_wl_244_31_t n_wl_245_31_t n_wl_246_31_t n_wl_247_31_t n_wl_248_31_t n_wl_249_31_t n_wl_250_31_t n_wl_251_31_t n_wl_252_31_t n_wl_253_31_t n_wl_254_31_t n_wl_255_31_t
+ wl_0_con1 wl_1_con1 wl_2_con1 wl_3_con1 wl_4_con1 wl_5_con1 wl_6_con1 wl_7_con1 wl_8_con1 wl_9_con1 wl_10_con1 wl_11_con1 wl_12_con1 wl_13_con1 wl_14_con1 wl_15_con1
+ wl_16_con1 wl_17_con1 wl_18_con1 wl_19_con1 wl_20_con1 wl_21_con1 wl_22_con1 wl_23_con1 wl_24_con1 wl_25_con1 wl_26_con1 wl_27_con1 wl_28_con1 wl_29_con1 wl_30_con1 wl_31_con1
+ wl_32_con1 wl_33_con1 wl_34_con1 wl_35_con1 wl_36_con1 wl_37_con1 wl_38_con1 wl_39_con1 wl_40_con1 wl_41_con1 wl_42_con1 wl_43_con1 wl_44_con1 wl_45_con1 wl_46_con1 wl_47_con1
+ wl_48_con1 wl_49_con1 wl_50_con1 wl_51_con1 wl_52_con1 wl_53_con1 wl_54_con1 wl_55_con1 wl_56_con1 wl_57_con1 wl_58_con1 wl_59_con1 wl_60_con1 wl_61_con1 wl_62_con1 wl_63_con1
+ wl_64_con1 wl_65_con1 wl_66_con1 wl_67_con1 wl_68_con1 wl_69_con1 wl_70_con1 wl_71_con1 wl_72_con1 wl_73_con1 wl_74_con1 wl_75_con1 wl_76_con1 wl_77_con1 wl_78_con1 wl_79_con1
+ wl_80_con1 wl_81_con1 wl_82_con1 wl_83_con1 wl_84_con1 wl_85_con1 wl_86_con1 wl_87_con1 wl_88_con1 wl_89_con1 wl_90_con1 wl_91_con1 wl_92_con1 wl_93_con1 wl_94_con1 wl_95_con1
+ wl_96_con1 wl_97_con1 wl_98_con1 wl_99_con1 wl_100_con1 wl_101_con1 wl_102_con1 wl_103_con1 wl_104_con1 wl_105_con1 wl_106_con1 wl_107_con1 wl_108_con1 wl_109_con1 wl_110_con1 wl_111_con1
+ wl_112_con1 wl_113_con1 wl_114_con1 wl_115_con1 wl_116_con1 wl_117_con1 wl_118_con1 wl_119_con1 wl_120_con1 wl_121_con1 wl_122_con1 wl_123_con1 wl_124_con1 wl_125_con1 wl_126_con1 wl_127_con1
+ wl_128_con1 wl_129_con1 wl_130_con1 wl_131_con1 wl_132_con1 wl_133_con1 wl_134_con1 wl_135_con1 wl_136_con1 wl_137_con1 wl_138_con1 wl_139_con1 wl_140_con1 wl_141_con1 wl_142_con1 wl_143_con1
+ wl_144_con1 wl_145_con1 wl_146_con1 wl_147_con1 wl_148_con1 wl_149_con1 wl_150_con1 wl_151_con1 wl_152_con1 wl_153_con1 wl_154_con1 wl_155_con1 wl_156_con1 wl_157_con1 wl_158_con1 wl_159_con1
+ wl_160_con1 wl_161_con1 wl_162_con1 wl_163_con1 wl_164_con1 wl_165_con1 wl_166_con1 wl_167_con1 wl_168_con1 wl_169_con1 wl_170_con1 wl_171_con1 wl_172_con1 wl_173_con1 wl_174_con1 wl_175_con1
+ wl_176_con1 wl_177_con1 wl_178_con1 wl_179_con1 wl_180_con1 wl_181_con1 wl_182_con1 wl_183_con1 wl_184_con1 wl_185_con1 wl_186_con1 wl_187_con1 wl_188_con1 wl_189_con1 wl_190_con1 wl_191_con1
+ wl_192_con1 wl_193_con1 wl_194_con1 wl_195_con1 wl_196_con1 wl_197_con1 wl_198_con1 wl_199_con1 wl_200_con1 wl_201_con1 wl_202_con1 wl_203_con1 wl_204_con1 wl_205_con1 wl_206_con1 wl_207_con1
+ wl_208_con1 wl_209_con1 wl_210_con1 wl_211_con1 wl_212_con1 wl_213_con1 wl_214_con1 wl_215_con1 wl_216_con1 wl_217_con1 wl_218_con1 wl_219_con1 wl_220_con1 wl_221_con1 wl_222_con1 wl_223_con1
+ wl_224_con1 wl_225_con1 wl_226_con1 wl_227_con1 wl_228_con1 wl_229_con1 wl_230_con1 wl_231_con1 wl_232_con1 wl_233_con1 wl_234_con1 wl_235_con1 wl_236_con1 wl_237_con1 wl_238_con1 wl_239_con1
+ wl_240_con1 wl_241_con1 wl_242_con1 wl_243_con1 wl_244_con1 wl_245_con1 wl_246_con1 wl_247_con1 wl_248_con1 wl_249_con1 wl_250_con1 wl_251_con1 wl_252_con1 wl_253_con1 wl_254_con1 wl_255_con1
+ blprechn_31 wd_31 wrena_31 wrenan_31 sae_31 dout_31
+ yseln_1_31 yseln_2_31 yseln_3_31 yseln_4_31 ysel_1_31 ysel_2_31 ysel_3_31 ysel_4_31
+ vdd vss
+ col_grp_256x4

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
+ wl_32_con2 wl_33_con2 wl_34_con2 wl_35_con2 wl_36_con2 wl_37_con2 wl_38_con2 wl_39_con2 wl_40_con2 wl_41_con2 wl_42_con2 wl_43_con2 wl_44_con2 wl_45_con2 wl_46_con2 wl_47_con2
+ wl_48_con2 wl_49_con2 wl_50_con2 wl_51_con2 wl_52_con2 wl_53_con2 wl_54_con2 wl_55_con2 wl_56_con2 wl_57_con2 wl_58_con2 wl_59_con2 wl_60_con2 wl_61_con2 wl_62_con2 wl_63_con2
+ wl_64_con2 wl_65_con2 wl_66_con2 wl_67_con2 wl_68_con2 wl_69_con2 wl_70_con2 wl_71_con2 wl_72_con2 wl_73_con2 wl_74_con2 wl_75_con2 wl_76_con2 wl_77_con2 wl_78_con2 wl_79_con2
+ wl_80_con2 wl_81_con2 wl_82_con2 wl_83_con2 wl_84_con2 wl_85_con2 wl_86_con2 wl_87_con2 wl_88_con2 wl_89_con2 wl_90_con2 wl_91_con2 wl_92_con2 wl_93_con2 wl_94_con2 wl_95_con2
+ wl_96_con2 wl_97_con2 wl_98_con2 wl_99_con2 wl_100_con2 wl_101_con2 wl_102_con2 wl_103_con2 wl_104_con2 wl_105_con2 wl_106_con2 wl_107_con2 wl_108_con2 wl_109_con2 wl_110_con2 wl_111_con2
+ wl_112_con2 wl_113_con2 wl_114_con2 wl_115_con2 wl_116_con2 wl_117_con2 wl_118_con2 wl_119_con2 wl_120_con2 wl_121_con2 wl_122_con2 wl_123_con2 wl_124_con2 wl_125_con2 wl_126_con2 wl_127_con2
+ wl_128_con2 wl_129_con2 wl_130_con2 wl_131_con2 wl_132_con2 wl_133_con2 wl_134_con2 wl_135_con2 wl_136_con2 wl_137_con2 wl_138_con2 wl_139_con2 wl_140_con2 wl_141_con2 wl_142_con2 wl_143_con2
+ wl_144_con2 wl_145_con2 wl_146_con2 wl_147_con2 wl_148_con2 wl_149_con2 wl_150_con2 wl_151_con2 wl_152_con2 wl_153_con2 wl_154_con2 wl_155_con2 wl_156_con2 wl_157_con2 wl_158_con2 wl_159_con2
+ wl_160_con2 wl_161_con2 wl_162_con2 wl_163_con2 wl_164_con2 wl_165_con2 wl_166_con2 wl_167_con2 wl_168_con2 wl_169_con2 wl_170_con2 wl_171_con2 wl_172_con2 wl_173_con2 wl_174_con2 wl_175_con2
+ wl_176_con2 wl_177_con2 wl_178_con2 wl_179_con2 wl_180_con2 wl_181_con2 wl_182_con2 wl_183_con2 wl_184_con2 wl_185_con2 wl_186_con2 wl_187_con2 wl_188_con2 wl_189_con2 wl_190_con2 wl_191_con2
+ wl_192_con2 wl_193_con2 wl_194_con2 wl_195_con2 wl_196_con2 wl_197_con2 wl_198_con2 wl_199_con2 wl_200_con2 wl_201_con2 wl_202_con2 wl_203_con2 wl_204_con2 wl_205_con2 wl_206_con2 wl_207_con2
+ wl_208_con2 wl_209_con2 wl_210_con2 wl_211_con2 wl_212_con2 wl_213_con2 wl_214_con2 wl_215_con2 wl_216_con2 wl_217_con2 wl_218_con2 wl_219_con2 wl_220_con2 wl_221_con2 wl_222_con2 wl_223_con2
+ wl_224_con2 wl_225_con2 wl_226_con2 wl_227_con2 wl_228_con2 wl_229_con2 wl_230_con2 wl_231_con2 wl_232_con2 wl_233_con2 wl_234_con2 wl_235_con2 wl_236_con2 wl_237_con2 wl_238_con2 wl_239_con2
+ wl_240_con2 wl_241_con2 wl_242_con2 wl_243_con2 wl_244_con2 wl_245_con2 wl_246_con2 wl_247_con2 wl_248_con2 wl_249_con2 wl_250_con2 wl_251_con2 wl_252_con2 wl_253_con2 wl_254_con2 wl_255_con2
+ n_wl_0_33_t n_wl_1_33_t n_wl_2_33_t n_wl_3_33_t n_wl_4_33_t n_wl_5_33_t n_wl_6_33_t n_wl_7_33_t n_wl_8_33_t n_wl_9_33_t n_wl_10_33_t n_wl_11_33_t n_wl_12_33_t n_wl_13_33_t n_wl_14_33_t n_wl_15_33_t
+ n_wl_16_33_t n_wl_17_33_t n_wl_18_33_t n_wl_19_33_t n_wl_20_33_t n_wl_21_33_t n_wl_22_33_t n_wl_23_33_t n_wl_24_33_t n_wl_25_33_t n_wl_26_33_t n_wl_27_33_t n_wl_28_33_t n_wl_29_33_t n_wl_30_33_t n_wl_31_33_t
+ n_wl_32_33_t n_wl_33_33_t n_wl_34_33_t n_wl_35_33_t n_wl_36_33_t n_wl_37_33_t n_wl_38_33_t n_wl_39_33_t n_wl_40_33_t n_wl_41_33_t n_wl_42_33_t n_wl_43_33_t n_wl_44_33_t n_wl_45_33_t n_wl_46_33_t n_wl_47_33_t
+ n_wl_48_33_t n_wl_49_33_t n_wl_50_33_t n_wl_51_33_t n_wl_52_33_t n_wl_53_33_t n_wl_54_33_t n_wl_55_33_t n_wl_56_33_t n_wl_57_33_t n_wl_58_33_t n_wl_59_33_t n_wl_60_33_t n_wl_61_33_t n_wl_62_33_t n_wl_63_33_t
+ n_wl_64_33_t n_wl_65_33_t n_wl_66_33_t n_wl_67_33_t n_wl_68_33_t n_wl_69_33_t n_wl_70_33_t n_wl_71_33_t n_wl_72_33_t n_wl_73_33_t n_wl_74_33_t n_wl_75_33_t n_wl_76_33_t n_wl_77_33_t n_wl_78_33_t n_wl_79_33_t
+ n_wl_80_33_t n_wl_81_33_t n_wl_82_33_t n_wl_83_33_t n_wl_84_33_t n_wl_85_33_t n_wl_86_33_t n_wl_87_33_t n_wl_88_33_t n_wl_89_33_t n_wl_90_33_t n_wl_91_33_t n_wl_92_33_t n_wl_93_33_t n_wl_94_33_t n_wl_95_33_t
+ n_wl_96_33_t n_wl_97_33_t n_wl_98_33_t n_wl_99_33_t n_wl_100_33_t n_wl_101_33_t n_wl_102_33_t n_wl_103_33_t n_wl_104_33_t n_wl_105_33_t n_wl_106_33_t n_wl_107_33_t n_wl_108_33_t n_wl_109_33_t n_wl_110_33_t n_wl_111_33_t
+ n_wl_112_33_t n_wl_113_33_t n_wl_114_33_t n_wl_115_33_t n_wl_116_33_t n_wl_117_33_t n_wl_118_33_t n_wl_119_33_t n_wl_120_33_t n_wl_121_33_t n_wl_122_33_t n_wl_123_33_t n_wl_124_33_t n_wl_125_33_t n_wl_126_33_t n_wl_127_33_t
+ n_wl_128_33_t n_wl_129_33_t n_wl_130_33_t n_wl_131_33_t n_wl_132_33_t n_wl_133_33_t n_wl_134_33_t n_wl_135_33_t n_wl_136_33_t n_wl_137_33_t n_wl_138_33_t n_wl_139_33_t n_wl_140_33_t n_wl_141_33_t n_wl_142_33_t n_wl_143_33_t
+ n_wl_144_33_t n_wl_145_33_t n_wl_146_33_t n_wl_147_33_t n_wl_148_33_t n_wl_149_33_t n_wl_150_33_t n_wl_151_33_t n_wl_152_33_t n_wl_153_33_t n_wl_154_33_t n_wl_155_33_t n_wl_156_33_t n_wl_157_33_t n_wl_158_33_t n_wl_159_33_t
+ n_wl_160_33_t n_wl_161_33_t n_wl_162_33_t n_wl_163_33_t n_wl_164_33_t n_wl_165_33_t n_wl_166_33_t n_wl_167_33_t n_wl_168_33_t n_wl_169_33_t n_wl_170_33_t n_wl_171_33_t n_wl_172_33_t n_wl_173_33_t n_wl_174_33_t n_wl_175_33_t
+ n_wl_176_33_t n_wl_177_33_t n_wl_178_33_t n_wl_179_33_t n_wl_180_33_t n_wl_181_33_t n_wl_182_33_t n_wl_183_33_t n_wl_184_33_t n_wl_185_33_t n_wl_186_33_t n_wl_187_33_t n_wl_188_33_t n_wl_189_33_t n_wl_190_33_t n_wl_191_33_t
+ n_wl_192_33_t n_wl_193_33_t n_wl_194_33_t n_wl_195_33_t n_wl_196_33_t n_wl_197_33_t n_wl_198_33_t n_wl_199_33_t n_wl_200_33_t n_wl_201_33_t n_wl_202_33_t n_wl_203_33_t n_wl_204_33_t n_wl_205_33_t n_wl_206_33_t n_wl_207_33_t
+ n_wl_208_33_t n_wl_209_33_t n_wl_210_33_t n_wl_211_33_t n_wl_212_33_t n_wl_213_33_t n_wl_214_33_t n_wl_215_33_t n_wl_216_33_t n_wl_217_33_t n_wl_218_33_t n_wl_219_33_t n_wl_220_33_t n_wl_221_33_t n_wl_222_33_t n_wl_223_33_t
+ n_wl_224_33_t n_wl_225_33_t n_wl_226_33_t n_wl_227_33_t n_wl_228_33_t n_wl_229_33_t n_wl_230_33_t n_wl_231_33_t n_wl_232_33_t n_wl_233_33_t n_wl_234_33_t n_wl_235_33_t n_wl_236_33_t n_wl_237_33_t n_wl_238_33_t n_wl_239_33_t
+ n_wl_240_33_t n_wl_241_33_t n_wl_242_33_t n_wl_243_33_t n_wl_244_33_t n_wl_245_33_t n_wl_246_33_t n_wl_247_33_t n_wl_248_33_t n_wl_249_33_t n_wl_250_33_t n_wl_251_33_t n_wl_252_33_t n_wl_253_33_t n_wl_254_33_t n_wl_255_33_t
+ blprechn_32 wd_32 wrena_32 wrenan_32 sae_32 dout_32
+ yseln_1_32 yseln_2_32 yseln_3_32 yseln_4_32 ysel_1_32 ysel_2_32 ysel_3_32 ysel_4_32
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_33_t n_wl_33_33_t n_wl_34_33_t n_wl_35_33_t n_wl_36_33_t n_wl_37_33_t n_wl_38_33_t n_wl_39_33_t n_wl_40_33_t n_wl_41_33_t n_wl_42_33_t n_wl_43_33_t n_wl_44_33_t n_wl_45_33_t n_wl_46_33_t n_wl_47_33_t
+ n_wl_48_33_t n_wl_49_33_t n_wl_50_33_t n_wl_51_33_t n_wl_52_33_t n_wl_53_33_t n_wl_54_33_t n_wl_55_33_t n_wl_56_33_t n_wl_57_33_t n_wl_58_33_t n_wl_59_33_t n_wl_60_33_t n_wl_61_33_t n_wl_62_33_t n_wl_63_33_t
+ n_wl_64_33_t n_wl_65_33_t n_wl_66_33_t n_wl_67_33_t n_wl_68_33_t n_wl_69_33_t n_wl_70_33_t n_wl_71_33_t n_wl_72_33_t n_wl_73_33_t n_wl_74_33_t n_wl_75_33_t n_wl_76_33_t n_wl_77_33_t n_wl_78_33_t n_wl_79_33_t
+ n_wl_80_33_t n_wl_81_33_t n_wl_82_33_t n_wl_83_33_t n_wl_84_33_t n_wl_85_33_t n_wl_86_33_t n_wl_87_33_t n_wl_88_33_t n_wl_89_33_t n_wl_90_33_t n_wl_91_33_t n_wl_92_33_t n_wl_93_33_t n_wl_94_33_t n_wl_95_33_t
+ n_wl_96_33_t n_wl_97_33_t n_wl_98_33_t n_wl_99_33_t n_wl_100_33_t n_wl_101_33_t n_wl_102_33_t n_wl_103_33_t n_wl_104_33_t n_wl_105_33_t n_wl_106_33_t n_wl_107_33_t n_wl_108_33_t n_wl_109_33_t n_wl_110_33_t n_wl_111_33_t
+ n_wl_112_33_t n_wl_113_33_t n_wl_114_33_t n_wl_115_33_t n_wl_116_33_t n_wl_117_33_t n_wl_118_33_t n_wl_119_33_t n_wl_120_33_t n_wl_121_33_t n_wl_122_33_t n_wl_123_33_t n_wl_124_33_t n_wl_125_33_t n_wl_126_33_t n_wl_127_33_t
+ n_wl_128_33_t n_wl_129_33_t n_wl_130_33_t n_wl_131_33_t n_wl_132_33_t n_wl_133_33_t n_wl_134_33_t n_wl_135_33_t n_wl_136_33_t n_wl_137_33_t n_wl_138_33_t n_wl_139_33_t n_wl_140_33_t n_wl_141_33_t n_wl_142_33_t n_wl_143_33_t
+ n_wl_144_33_t n_wl_145_33_t n_wl_146_33_t n_wl_147_33_t n_wl_148_33_t n_wl_149_33_t n_wl_150_33_t n_wl_151_33_t n_wl_152_33_t n_wl_153_33_t n_wl_154_33_t n_wl_155_33_t n_wl_156_33_t n_wl_157_33_t n_wl_158_33_t n_wl_159_33_t
+ n_wl_160_33_t n_wl_161_33_t n_wl_162_33_t n_wl_163_33_t n_wl_164_33_t n_wl_165_33_t n_wl_166_33_t n_wl_167_33_t n_wl_168_33_t n_wl_169_33_t n_wl_170_33_t n_wl_171_33_t n_wl_172_33_t n_wl_173_33_t n_wl_174_33_t n_wl_175_33_t
+ n_wl_176_33_t n_wl_177_33_t n_wl_178_33_t n_wl_179_33_t n_wl_180_33_t n_wl_181_33_t n_wl_182_33_t n_wl_183_33_t n_wl_184_33_t n_wl_185_33_t n_wl_186_33_t n_wl_187_33_t n_wl_188_33_t n_wl_189_33_t n_wl_190_33_t n_wl_191_33_t
+ n_wl_192_33_t n_wl_193_33_t n_wl_194_33_t n_wl_195_33_t n_wl_196_33_t n_wl_197_33_t n_wl_198_33_t n_wl_199_33_t n_wl_200_33_t n_wl_201_33_t n_wl_202_33_t n_wl_203_33_t n_wl_204_33_t n_wl_205_33_t n_wl_206_33_t n_wl_207_33_t
+ n_wl_208_33_t n_wl_209_33_t n_wl_210_33_t n_wl_211_33_t n_wl_212_33_t n_wl_213_33_t n_wl_214_33_t n_wl_215_33_t n_wl_216_33_t n_wl_217_33_t n_wl_218_33_t n_wl_219_33_t n_wl_220_33_t n_wl_221_33_t n_wl_222_33_t n_wl_223_33_t
+ n_wl_224_33_t n_wl_225_33_t n_wl_226_33_t n_wl_227_33_t n_wl_228_33_t n_wl_229_33_t n_wl_230_33_t n_wl_231_33_t n_wl_232_33_t n_wl_233_33_t n_wl_234_33_t n_wl_235_33_t n_wl_236_33_t n_wl_237_33_t n_wl_238_33_t n_wl_239_33_t
+ n_wl_240_33_t n_wl_241_33_t n_wl_242_33_t n_wl_243_33_t n_wl_244_33_t n_wl_245_33_t n_wl_246_33_t n_wl_247_33_t n_wl_248_33_t n_wl_249_33_t n_wl_250_33_t n_wl_251_33_t n_wl_252_33_t n_wl_253_33_t n_wl_254_33_t n_wl_255_33_t
+ n_wl_0_34_t n_wl_1_34_t n_wl_2_34_t n_wl_3_34_t n_wl_4_34_t n_wl_5_34_t n_wl_6_34_t n_wl_7_34_t n_wl_8_34_t n_wl_9_34_t n_wl_10_34_t n_wl_11_34_t n_wl_12_34_t n_wl_13_34_t n_wl_14_34_t n_wl_15_34_t
+ n_wl_16_34_t n_wl_17_34_t n_wl_18_34_t n_wl_19_34_t n_wl_20_34_t n_wl_21_34_t n_wl_22_34_t n_wl_23_34_t n_wl_24_34_t n_wl_25_34_t n_wl_26_34_t n_wl_27_34_t n_wl_28_34_t n_wl_29_34_t n_wl_30_34_t n_wl_31_34_t
+ n_wl_32_34_t n_wl_33_34_t n_wl_34_34_t n_wl_35_34_t n_wl_36_34_t n_wl_37_34_t n_wl_38_34_t n_wl_39_34_t n_wl_40_34_t n_wl_41_34_t n_wl_42_34_t n_wl_43_34_t n_wl_44_34_t n_wl_45_34_t n_wl_46_34_t n_wl_47_34_t
+ n_wl_48_34_t n_wl_49_34_t n_wl_50_34_t n_wl_51_34_t n_wl_52_34_t n_wl_53_34_t n_wl_54_34_t n_wl_55_34_t n_wl_56_34_t n_wl_57_34_t n_wl_58_34_t n_wl_59_34_t n_wl_60_34_t n_wl_61_34_t n_wl_62_34_t n_wl_63_34_t
+ n_wl_64_34_t n_wl_65_34_t n_wl_66_34_t n_wl_67_34_t n_wl_68_34_t n_wl_69_34_t n_wl_70_34_t n_wl_71_34_t n_wl_72_34_t n_wl_73_34_t n_wl_74_34_t n_wl_75_34_t n_wl_76_34_t n_wl_77_34_t n_wl_78_34_t n_wl_79_34_t
+ n_wl_80_34_t n_wl_81_34_t n_wl_82_34_t n_wl_83_34_t n_wl_84_34_t n_wl_85_34_t n_wl_86_34_t n_wl_87_34_t n_wl_88_34_t n_wl_89_34_t n_wl_90_34_t n_wl_91_34_t n_wl_92_34_t n_wl_93_34_t n_wl_94_34_t n_wl_95_34_t
+ n_wl_96_34_t n_wl_97_34_t n_wl_98_34_t n_wl_99_34_t n_wl_100_34_t n_wl_101_34_t n_wl_102_34_t n_wl_103_34_t n_wl_104_34_t n_wl_105_34_t n_wl_106_34_t n_wl_107_34_t n_wl_108_34_t n_wl_109_34_t n_wl_110_34_t n_wl_111_34_t
+ n_wl_112_34_t n_wl_113_34_t n_wl_114_34_t n_wl_115_34_t n_wl_116_34_t n_wl_117_34_t n_wl_118_34_t n_wl_119_34_t n_wl_120_34_t n_wl_121_34_t n_wl_122_34_t n_wl_123_34_t n_wl_124_34_t n_wl_125_34_t n_wl_126_34_t n_wl_127_34_t
+ n_wl_128_34_t n_wl_129_34_t n_wl_130_34_t n_wl_131_34_t n_wl_132_34_t n_wl_133_34_t n_wl_134_34_t n_wl_135_34_t n_wl_136_34_t n_wl_137_34_t n_wl_138_34_t n_wl_139_34_t n_wl_140_34_t n_wl_141_34_t n_wl_142_34_t n_wl_143_34_t
+ n_wl_144_34_t n_wl_145_34_t n_wl_146_34_t n_wl_147_34_t n_wl_148_34_t n_wl_149_34_t n_wl_150_34_t n_wl_151_34_t n_wl_152_34_t n_wl_153_34_t n_wl_154_34_t n_wl_155_34_t n_wl_156_34_t n_wl_157_34_t n_wl_158_34_t n_wl_159_34_t
+ n_wl_160_34_t n_wl_161_34_t n_wl_162_34_t n_wl_163_34_t n_wl_164_34_t n_wl_165_34_t n_wl_166_34_t n_wl_167_34_t n_wl_168_34_t n_wl_169_34_t n_wl_170_34_t n_wl_171_34_t n_wl_172_34_t n_wl_173_34_t n_wl_174_34_t n_wl_175_34_t
+ n_wl_176_34_t n_wl_177_34_t n_wl_178_34_t n_wl_179_34_t n_wl_180_34_t n_wl_181_34_t n_wl_182_34_t n_wl_183_34_t n_wl_184_34_t n_wl_185_34_t n_wl_186_34_t n_wl_187_34_t n_wl_188_34_t n_wl_189_34_t n_wl_190_34_t n_wl_191_34_t
+ n_wl_192_34_t n_wl_193_34_t n_wl_194_34_t n_wl_195_34_t n_wl_196_34_t n_wl_197_34_t n_wl_198_34_t n_wl_199_34_t n_wl_200_34_t n_wl_201_34_t n_wl_202_34_t n_wl_203_34_t n_wl_204_34_t n_wl_205_34_t n_wl_206_34_t n_wl_207_34_t
+ n_wl_208_34_t n_wl_209_34_t n_wl_210_34_t n_wl_211_34_t n_wl_212_34_t n_wl_213_34_t n_wl_214_34_t n_wl_215_34_t n_wl_216_34_t n_wl_217_34_t n_wl_218_34_t n_wl_219_34_t n_wl_220_34_t n_wl_221_34_t n_wl_222_34_t n_wl_223_34_t
+ n_wl_224_34_t n_wl_225_34_t n_wl_226_34_t n_wl_227_34_t n_wl_228_34_t n_wl_229_34_t n_wl_230_34_t n_wl_231_34_t n_wl_232_34_t n_wl_233_34_t n_wl_234_34_t n_wl_235_34_t n_wl_236_34_t n_wl_237_34_t n_wl_238_34_t n_wl_239_34_t
+ n_wl_240_34_t n_wl_241_34_t n_wl_242_34_t n_wl_243_34_t n_wl_244_34_t n_wl_245_34_t n_wl_246_34_t n_wl_247_34_t n_wl_248_34_t n_wl_249_34_t n_wl_250_34_t n_wl_251_34_t n_wl_252_34_t n_wl_253_34_t n_wl_254_34_t n_wl_255_34_t
+ blprechn_33 wd_33 wrena_33 wrenan_33 sae_33 dout_33
+ yseln_1_33 yseln_2_33 yseln_3_33 yseln_4_33 ysel_1_33 ysel_2_33 ysel_3_33 ysel_4_33
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_34_t n_wl_33_34_t n_wl_34_34_t n_wl_35_34_t n_wl_36_34_t n_wl_37_34_t n_wl_38_34_t n_wl_39_34_t n_wl_40_34_t n_wl_41_34_t n_wl_42_34_t n_wl_43_34_t n_wl_44_34_t n_wl_45_34_t n_wl_46_34_t n_wl_47_34_t
+ n_wl_48_34_t n_wl_49_34_t n_wl_50_34_t n_wl_51_34_t n_wl_52_34_t n_wl_53_34_t n_wl_54_34_t n_wl_55_34_t n_wl_56_34_t n_wl_57_34_t n_wl_58_34_t n_wl_59_34_t n_wl_60_34_t n_wl_61_34_t n_wl_62_34_t n_wl_63_34_t
+ n_wl_64_34_t n_wl_65_34_t n_wl_66_34_t n_wl_67_34_t n_wl_68_34_t n_wl_69_34_t n_wl_70_34_t n_wl_71_34_t n_wl_72_34_t n_wl_73_34_t n_wl_74_34_t n_wl_75_34_t n_wl_76_34_t n_wl_77_34_t n_wl_78_34_t n_wl_79_34_t
+ n_wl_80_34_t n_wl_81_34_t n_wl_82_34_t n_wl_83_34_t n_wl_84_34_t n_wl_85_34_t n_wl_86_34_t n_wl_87_34_t n_wl_88_34_t n_wl_89_34_t n_wl_90_34_t n_wl_91_34_t n_wl_92_34_t n_wl_93_34_t n_wl_94_34_t n_wl_95_34_t
+ n_wl_96_34_t n_wl_97_34_t n_wl_98_34_t n_wl_99_34_t n_wl_100_34_t n_wl_101_34_t n_wl_102_34_t n_wl_103_34_t n_wl_104_34_t n_wl_105_34_t n_wl_106_34_t n_wl_107_34_t n_wl_108_34_t n_wl_109_34_t n_wl_110_34_t n_wl_111_34_t
+ n_wl_112_34_t n_wl_113_34_t n_wl_114_34_t n_wl_115_34_t n_wl_116_34_t n_wl_117_34_t n_wl_118_34_t n_wl_119_34_t n_wl_120_34_t n_wl_121_34_t n_wl_122_34_t n_wl_123_34_t n_wl_124_34_t n_wl_125_34_t n_wl_126_34_t n_wl_127_34_t
+ n_wl_128_34_t n_wl_129_34_t n_wl_130_34_t n_wl_131_34_t n_wl_132_34_t n_wl_133_34_t n_wl_134_34_t n_wl_135_34_t n_wl_136_34_t n_wl_137_34_t n_wl_138_34_t n_wl_139_34_t n_wl_140_34_t n_wl_141_34_t n_wl_142_34_t n_wl_143_34_t
+ n_wl_144_34_t n_wl_145_34_t n_wl_146_34_t n_wl_147_34_t n_wl_148_34_t n_wl_149_34_t n_wl_150_34_t n_wl_151_34_t n_wl_152_34_t n_wl_153_34_t n_wl_154_34_t n_wl_155_34_t n_wl_156_34_t n_wl_157_34_t n_wl_158_34_t n_wl_159_34_t
+ n_wl_160_34_t n_wl_161_34_t n_wl_162_34_t n_wl_163_34_t n_wl_164_34_t n_wl_165_34_t n_wl_166_34_t n_wl_167_34_t n_wl_168_34_t n_wl_169_34_t n_wl_170_34_t n_wl_171_34_t n_wl_172_34_t n_wl_173_34_t n_wl_174_34_t n_wl_175_34_t
+ n_wl_176_34_t n_wl_177_34_t n_wl_178_34_t n_wl_179_34_t n_wl_180_34_t n_wl_181_34_t n_wl_182_34_t n_wl_183_34_t n_wl_184_34_t n_wl_185_34_t n_wl_186_34_t n_wl_187_34_t n_wl_188_34_t n_wl_189_34_t n_wl_190_34_t n_wl_191_34_t
+ n_wl_192_34_t n_wl_193_34_t n_wl_194_34_t n_wl_195_34_t n_wl_196_34_t n_wl_197_34_t n_wl_198_34_t n_wl_199_34_t n_wl_200_34_t n_wl_201_34_t n_wl_202_34_t n_wl_203_34_t n_wl_204_34_t n_wl_205_34_t n_wl_206_34_t n_wl_207_34_t
+ n_wl_208_34_t n_wl_209_34_t n_wl_210_34_t n_wl_211_34_t n_wl_212_34_t n_wl_213_34_t n_wl_214_34_t n_wl_215_34_t n_wl_216_34_t n_wl_217_34_t n_wl_218_34_t n_wl_219_34_t n_wl_220_34_t n_wl_221_34_t n_wl_222_34_t n_wl_223_34_t
+ n_wl_224_34_t n_wl_225_34_t n_wl_226_34_t n_wl_227_34_t n_wl_228_34_t n_wl_229_34_t n_wl_230_34_t n_wl_231_34_t n_wl_232_34_t n_wl_233_34_t n_wl_234_34_t n_wl_235_34_t n_wl_236_34_t n_wl_237_34_t n_wl_238_34_t n_wl_239_34_t
+ n_wl_240_34_t n_wl_241_34_t n_wl_242_34_t n_wl_243_34_t n_wl_244_34_t n_wl_245_34_t n_wl_246_34_t n_wl_247_34_t n_wl_248_34_t n_wl_249_34_t n_wl_250_34_t n_wl_251_34_t n_wl_252_34_t n_wl_253_34_t n_wl_254_34_t n_wl_255_34_t
+ n_wl_0_35_t n_wl_1_35_t n_wl_2_35_t n_wl_3_35_t n_wl_4_35_t n_wl_5_35_t n_wl_6_35_t n_wl_7_35_t n_wl_8_35_t n_wl_9_35_t n_wl_10_35_t n_wl_11_35_t n_wl_12_35_t n_wl_13_35_t n_wl_14_35_t n_wl_15_35_t
+ n_wl_16_35_t n_wl_17_35_t n_wl_18_35_t n_wl_19_35_t n_wl_20_35_t n_wl_21_35_t n_wl_22_35_t n_wl_23_35_t n_wl_24_35_t n_wl_25_35_t n_wl_26_35_t n_wl_27_35_t n_wl_28_35_t n_wl_29_35_t n_wl_30_35_t n_wl_31_35_t
+ n_wl_32_35_t n_wl_33_35_t n_wl_34_35_t n_wl_35_35_t n_wl_36_35_t n_wl_37_35_t n_wl_38_35_t n_wl_39_35_t n_wl_40_35_t n_wl_41_35_t n_wl_42_35_t n_wl_43_35_t n_wl_44_35_t n_wl_45_35_t n_wl_46_35_t n_wl_47_35_t
+ n_wl_48_35_t n_wl_49_35_t n_wl_50_35_t n_wl_51_35_t n_wl_52_35_t n_wl_53_35_t n_wl_54_35_t n_wl_55_35_t n_wl_56_35_t n_wl_57_35_t n_wl_58_35_t n_wl_59_35_t n_wl_60_35_t n_wl_61_35_t n_wl_62_35_t n_wl_63_35_t
+ n_wl_64_35_t n_wl_65_35_t n_wl_66_35_t n_wl_67_35_t n_wl_68_35_t n_wl_69_35_t n_wl_70_35_t n_wl_71_35_t n_wl_72_35_t n_wl_73_35_t n_wl_74_35_t n_wl_75_35_t n_wl_76_35_t n_wl_77_35_t n_wl_78_35_t n_wl_79_35_t
+ n_wl_80_35_t n_wl_81_35_t n_wl_82_35_t n_wl_83_35_t n_wl_84_35_t n_wl_85_35_t n_wl_86_35_t n_wl_87_35_t n_wl_88_35_t n_wl_89_35_t n_wl_90_35_t n_wl_91_35_t n_wl_92_35_t n_wl_93_35_t n_wl_94_35_t n_wl_95_35_t
+ n_wl_96_35_t n_wl_97_35_t n_wl_98_35_t n_wl_99_35_t n_wl_100_35_t n_wl_101_35_t n_wl_102_35_t n_wl_103_35_t n_wl_104_35_t n_wl_105_35_t n_wl_106_35_t n_wl_107_35_t n_wl_108_35_t n_wl_109_35_t n_wl_110_35_t n_wl_111_35_t
+ n_wl_112_35_t n_wl_113_35_t n_wl_114_35_t n_wl_115_35_t n_wl_116_35_t n_wl_117_35_t n_wl_118_35_t n_wl_119_35_t n_wl_120_35_t n_wl_121_35_t n_wl_122_35_t n_wl_123_35_t n_wl_124_35_t n_wl_125_35_t n_wl_126_35_t n_wl_127_35_t
+ n_wl_128_35_t n_wl_129_35_t n_wl_130_35_t n_wl_131_35_t n_wl_132_35_t n_wl_133_35_t n_wl_134_35_t n_wl_135_35_t n_wl_136_35_t n_wl_137_35_t n_wl_138_35_t n_wl_139_35_t n_wl_140_35_t n_wl_141_35_t n_wl_142_35_t n_wl_143_35_t
+ n_wl_144_35_t n_wl_145_35_t n_wl_146_35_t n_wl_147_35_t n_wl_148_35_t n_wl_149_35_t n_wl_150_35_t n_wl_151_35_t n_wl_152_35_t n_wl_153_35_t n_wl_154_35_t n_wl_155_35_t n_wl_156_35_t n_wl_157_35_t n_wl_158_35_t n_wl_159_35_t
+ n_wl_160_35_t n_wl_161_35_t n_wl_162_35_t n_wl_163_35_t n_wl_164_35_t n_wl_165_35_t n_wl_166_35_t n_wl_167_35_t n_wl_168_35_t n_wl_169_35_t n_wl_170_35_t n_wl_171_35_t n_wl_172_35_t n_wl_173_35_t n_wl_174_35_t n_wl_175_35_t
+ n_wl_176_35_t n_wl_177_35_t n_wl_178_35_t n_wl_179_35_t n_wl_180_35_t n_wl_181_35_t n_wl_182_35_t n_wl_183_35_t n_wl_184_35_t n_wl_185_35_t n_wl_186_35_t n_wl_187_35_t n_wl_188_35_t n_wl_189_35_t n_wl_190_35_t n_wl_191_35_t
+ n_wl_192_35_t n_wl_193_35_t n_wl_194_35_t n_wl_195_35_t n_wl_196_35_t n_wl_197_35_t n_wl_198_35_t n_wl_199_35_t n_wl_200_35_t n_wl_201_35_t n_wl_202_35_t n_wl_203_35_t n_wl_204_35_t n_wl_205_35_t n_wl_206_35_t n_wl_207_35_t
+ n_wl_208_35_t n_wl_209_35_t n_wl_210_35_t n_wl_211_35_t n_wl_212_35_t n_wl_213_35_t n_wl_214_35_t n_wl_215_35_t n_wl_216_35_t n_wl_217_35_t n_wl_218_35_t n_wl_219_35_t n_wl_220_35_t n_wl_221_35_t n_wl_222_35_t n_wl_223_35_t
+ n_wl_224_35_t n_wl_225_35_t n_wl_226_35_t n_wl_227_35_t n_wl_228_35_t n_wl_229_35_t n_wl_230_35_t n_wl_231_35_t n_wl_232_35_t n_wl_233_35_t n_wl_234_35_t n_wl_235_35_t n_wl_236_35_t n_wl_237_35_t n_wl_238_35_t n_wl_239_35_t
+ n_wl_240_35_t n_wl_241_35_t n_wl_242_35_t n_wl_243_35_t n_wl_244_35_t n_wl_245_35_t n_wl_246_35_t n_wl_247_35_t n_wl_248_35_t n_wl_249_35_t n_wl_250_35_t n_wl_251_35_t n_wl_252_35_t n_wl_253_35_t n_wl_254_35_t n_wl_255_35_t
+ blprechn_34 wd_34 wrena_34 wrenan_34 sae_34 dout_34
+ yseln_1_34 yseln_2_34 yseln_3_34 yseln_4_34 ysel_1_34 ysel_2_34 ysel_3_34 ysel_4_34
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_35_t n_wl_33_35_t n_wl_34_35_t n_wl_35_35_t n_wl_36_35_t n_wl_37_35_t n_wl_38_35_t n_wl_39_35_t n_wl_40_35_t n_wl_41_35_t n_wl_42_35_t n_wl_43_35_t n_wl_44_35_t n_wl_45_35_t n_wl_46_35_t n_wl_47_35_t
+ n_wl_48_35_t n_wl_49_35_t n_wl_50_35_t n_wl_51_35_t n_wl_52_35_t n_wl_53_35_t n_wl_54_35_t n_wl_55_35_t n_wl_56_35_t n_wl_57_35_t n_wl_58_35_t n_wl_59_35_t n_wl_60_35_t n_wl_61_35_t n_wl_62_35_t n_wl_63_35_t
+ n_wl_64_35_t n_wl_65_35_t n_wl_66_35_t n_wl_67_35_t n_wl_68_35_t n_wl_69_35_t n_wl_70_35_t n_wl_71_35_t n_wl_72_35_t n_wl_73_35_t n_wl_74_35_t n_wl_75_35_t n_wl_76_35_t n_wl_77_35_t n_wl_78_35_t n_wl_79_35_t
+ n_wl_80_35_t n_wl_81_35_t n_wl_82_35_t n_wl_83_35_t n_wl_84_35_t n_wl_85_35_t n_wl_86_35_t n_wl_87_35_t n_wl_88_35_t n_wl_89_35_t n_wl_90_35_t n_wl_91_35_t n_wl_92_35_t n_wl_93_35_t n_wl_94_35_t n_wl_95_35_t
+ n_wl_96_35_t n_wl_97_35_t n_wl_98_35_t n_wl_99_35_t n_wl_100_35_t n_wl_101_35_t n_wl_102_35_t n_wl_103_35_t n_wl_104_35_t n_wl_105_35_t n_wl_106_35_t n_wl_107_35_t n_wl_108_35_t n_wl_109_35_t n_wl_110_35_t n_wl_111_35_t
+ n_wl_112_35_t n_wl_113_35_t n_wl_114_35_t n_wl_115_35_t n_wl_116_35_t n_wl_117_35_t n_wl_118_35_t n_wl_119_35_t n_wl_120_35_t n_wl_121_35_t n_wl_122_35_t n_wl_123_35_t n_wl_124_35_t n_wl_125_35_t n_wl_126_35_t n_wl_127_35_t
+ n_wl_128_35_t n_wl_129_35_t n_wl_130_35_t n_wl_131_35_t n_wl_132_35_t n_wl_133_35_t n_wl_134_35_t n_wl_135_35_t n_wl_136_35_t n_wl_137_35_t n_wl_138_35_t n_wl_139_35_t n_wl_140_35_t n_wl_141_35_t n_wl_142_35_t n_wl_143_35_t
+ n_wl_144_35_t n_wl_145_35_t n_wl_146_35_t n_wl_147_35_t n_wl_148_35_t n_wl_149_35_t n_wl_150_35_t n_wl_151_35_t n_wl_152_35_t n_wl_153_35_t n_wl_154_35_t n_wl_155_35_t n_wl_156_35_t n_wl_157_35_t n_wl_158_35_t n_wl_159_35_t
+ n_wl_160_35_t n_wl_161_35_t n_wl_162_35_t n_wl_163_35_t n_wl_164_35_t n_wl_165_35_t n_wl_166_35_t n_wl_167_35_t n_wl_168_35_t n_wl_169_35_t n_wl_170_35_t n_wl_171_35_t n_wl_172_35_t n_wl_173_35_t n_wl_174_35_t n_wl_175_35_t
+ n_wl_176_35_t n_wl_177_35_t n_wl_178_35_t n_wl_179_35_t n_wl_180_35_t n_wl_181_35_t n_wl_182_35_t n_wl_183_35_t n_wl_184_35_t n_wl_185_35_t n_wl_186_35_t n_wl_187_35_t n_wl_188_35_t n_wl_189_35_t n_wl_190_35_t n_wl_191_35_t
+ n_wl_192_35_t n_wl_193_35_t n_wl_194_35_t n_wl_195_35_t n_wl_196_35_t n_wl_197_35_t n_wl_198_35_t n_wl_199_35_t n_wl_200_35_t n_wl_201_35_t n_wl_202_35_t n_wl_203_35_t n_wl_204_35_t n_wl_205_35_t n_wl_206_35_t n_wl_207_35_t
+ n_wl_208_35_t n_wl_209_35_t n_wl_210_35_t n_wl_211_35_t n_wl_212_35_t n_wl_213_35_t n_wl_214_35_t n_wl_215_35_t n_wl_216_35_t n_wl_217_35_t n_wl_218_35_t n_wl_219_35_t n_wl_220_35_t n_wl_221_35_t n_wl_222_35_t n_wl_223_35_t
+ n_wl_224_35_t n_wl_225_35_t n_wl_226_35_t n_wl_227_35_t n_wl_228_35_t n_wl_229_35_t n_wl_230_35_t n_wl_231_35_t n_wl_232_35_t n_wl_233_35_t n_wl_234_35_t n_wl_235_35_t n_wl_236_35_t n_wl_237_35_t n_wl_238_35_t n_wl_239_35_t
+ n_wl_240_35_t n_wl_241_35_t n_wl_242_35_t n_wl_243_35_t n_wl_244_35_t n_wl_245_35_t n_wl_246_35_t n_wl_247_35_t n_wl_248_35_t n_wl_249_35_t n_wl_250_35_t n_wl_251_35_t n_wl_252_35_t n_wl_253_35_t n_wl_254_35_t n_wl_255_35_t
+ n_wl_0_36_t n_wl_1_36_t n_wl_2_36_t n_wl_3_36_t n_wl_4_36_t n_wl_5_36_t n_wl_6_36_t n_wl_7_36_t n_wl_8_36_t n_wl_9_36_t n_wl_10_36_t n_wl_11_36_t n_wl_12_36_t n_wl_13_36_t n_wl_14_36_t n_wl_15_36_t
+ n_wl_16_36_t n_wl_17_36_t n_wl_18_36_t n_wl_19_36_t n_wl_20_36_t n_wl_21_36_t n_wl_22_36_t n_wl_23_36_t n_wl_24_36_t n_wl_25_36_t n_wl_26_36_t n_wl_27_36_t n_wl_28_36_t n_wl_29_36_t n_wl_30_36_t n_wl_31_36_t
+ n_wl_32_36_t n_wl_33_36_t n_wl_34_36_t n_wl_35_36_t n_wl_36_36_t n_wl_37_36_t n_wl_38_36_t n_wl_39_36_t n_wl_40_36_t n_wl_41_36_t n_wl_42_36_t n_wl_43_36_t n_wl_44_36_t n_wl_45_36_t n_wl_46_36_t n_wl_47_36_t
+ n_wl_48_36_t n_wl_49_36_t n_wl_50_36_t n_wl_51_36_t n_wl_52_36_t n_wl_53_36_t n_wl_54_36_t n_wl_55_36_t n_wl_56_36_t n_wl_57_36_t n_wl_58_36_t n_wl_59_36_t n_wl_60_36_t n_wl_61_36_t n_wl_62_36_t n_wl_63_36_t
+ n_wl_64_36_t n_wl_65_36_t n_wl_66_36_t n_wl_67_36_t n_wl_68_36_t n_wl_69_36_t n_wl_70_36_t n_wl_71_36_t n_wl_72_36_t n_wl_73_36_t n_wl_74_36_t n_wl_75_36_t n_wl_76_36_t n_wl_77_36_t n_wl_78_36_t n_wl_79_36_t
+ n_wl_80_36_t n_wl_81_36_t n_wl_82_36_t n_wl_83_36_t n_wl_84_36_t n_wl_85_36_t n_wl_86_36_t n_wl_87_36_t n_wl_88_36_t n_wl_89_36_t n_wl_90_36_t n_wl_91_36_t n_wl_92_36_t n_wl_93_36_t n_wl_94_36_t n_wl_95_36_t
+ n_wl_96_36_t n_wl_97_36_t n_wl_98_36_t n_wl_99_36_t n_wl_100_36_t n_wl_101_36_t n_wl_102_36_t n_wl_103_36_t n_wl_104_36_t n_wl_105_36_t n_wl_106_36_t n_wl_107_36_t n_wl_108_36_t n_wl_109_36_t n_wl_110_36_t n_wl_111_36_t
+ n_wl_112_36_t n_wl_113_36_t n_wl_114_36_t n_wl_115_36_t n_wl_116_36_t n_wl_117_36_t n_wl_118_36_t n_wl_119_36_t n_wl_120_36_t n_wl_121_36_t n_wl_122_36_t n_wl_123_36_t n_wl_124_36_t n_wl_125_36_t n_wl_126_36_t n_wl_127_36_t
+ n_wl_128_36_t n_wl_129_36_t n_wl_130_36_t n_wl_131_36_t n_wl_132_36_t n_wl_133_36_t n_wl_134_36_t n_wl_135_36_t n_wl_136_36_t n_wl_137_36_t n_wl_138_36_t n_wl_139_36_t n_wl_140_36_t n_wl_141_36_t n_wl_142_36_t n_wl_143_36_t
+ n_wl_144_36_t n_wl_145_36_t n_wl_146_36_t n_wl_147_36_t n_wl_148_36_t n_wl_149_36_t n_wl_150_36_t n_wl_151_36_t n_wl_152_36_t n_wl_153_36_t n_wl_154_36_t n_wl_155_36_t n_wl_156_36_t n_wl_157_36_t n_wl_158_36_t n_wl_159_36_t
+ n_wl_160_36_t n_wl_161_36_t n_wl_162_36_t n_wl_163_36_t n_wl_164_36_t n_wl_165_36_t n_wl_166_36_t n_wl_167_36_t n_wl_168_36_t n_wl_169_36_t n_wl_170_36_t n_wl_171_36_t n_wl_172_36_t n_wl_173_36_t n_wl_174_36_t n_wl_175_36_t
+ n_wl_176_36_t n_wl_177_36_t n_wl_178_36_t n_wl_179_36_t n_wl_180_36_t n_wl_181_36_t n_wl_182_36_t n_wl_183_36_t n_wl_184_36_t n_wl_185_36_t n_wl_186_36_t n_wl_187_36_t n_wl_188_36_t n_wl_189_36_t n_wl_190_36_t n_wl_191_36_t
+ n_wl_192_36_t n_wl_193_36_t n_wl_194_36_t n_wl_195_36_t n_wl_196_36_t n_wl_197_36_t n_wl_198_36_t n_wl_199_36_t n_wl_200_36_t n_wl_201_36_t n_wl_202_36_t n_wl_203_36_t n_wl_204_36_t n_wl_205_36_t n_wl_206_36_t n_wl_207_36_t
+ n_wl_208_36_t n_wl_209_36_t n_wl_210_36_t n_wl_211_36_t n_wl_212_36_t n_wl_213_36_t n_wl_214_36_t n_wl_215_36_t n_wl_216_36_t n_wl_217_36_t n_wl_218_36_t n_wl_219_36_t n_wl_220_36_t n_wl_221_36_t n_wl_222_36_t n_wl_223_36_t
+ n_wl_224_36_t n_wl_225_36_t n_wl_226_36_t n_wl_227_36_t n_wl_228_36_t n_wl_229_36_t n_wl_230_36_t n_wl_231_36_t n_wl_232_36_t n_wl_233_36_t n_wl_234_36_t n_wl_235_36_t n_wl_236_36_t n_wl_237_36_t n_wl_238_36_t n_wl_239_36_t
+ n_wl_240_36_t n_wl_241_36_t n_wl_242_36_t n_wl_243_36_t n_wl_244_36_t n_wl_245_36_t n_wl_246_36_t n_wl_247_36_t n_wl_248_36_t n_wl_249_36_t n_wl_250_36_t n_wl_251_36_t n_wl_252_36_t n_wl_253_36_t n_wl_254_36_t n_wl_255_36_t
+ blprechn_35 wd_35 wrena_35 wrenan_35 sae_35 dout_35
+ yseln_1_35 yseln_2_35 yseln_3_35 yseln_4_35 ysel_1_35 ysel_2_35 ysel_3_35 ysel_4_35
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_36_t n_wl_33_36_t n_wl_34_36_t n_wl_35_36_t n_wl_36_36_t n_wl_37_36_t n_wl_38_36_t n_wl_39_36_t n_wl_40_36_t n_wl_41_36_t n_wl_42_36_t n_wl_43_36_t n_wl_44_36_t n_wl_45_36_t n_wl_46_36_t n_wl_47_36_t
+ n_wl_48_36_t n_wl_49_36_t n_wl_50_36_t n_wl_51_36_t n_wl_52_36_t n_wl_53_36_t n_wl_54_36_t n_wl_55_36_t n_wl_56_36_t n_wl_57_36_t n_wl_58_36_t n_wl_59_36_t n_wl_60_36_t n_wl_61_36_t n_wl_62_36_t n_wl_63_36_t
+ n_wl_64_36_t n_wl_65_36_t n_wl_66_36_t n_wl_67_36_t n_wl_68_36_t n_wl_69_36_t n_wl_70_36_t n_wl_71_36_t n_wl_72_36_t n_wl_73_36_t n_wl_74_36_t n_wl_75_36_t n_wl_76_36_t n_wl_77_36_t n_wl_78_36_t n_wl_79_36_t
+ n_wl_80_36_t n_wl_81_36_t n_wl_82_36_t n_wl_83_36_t n_wl_84_36_t n_wl_85_36_t n_wl_86_36_t n_wl_87_36_t n_wl_88_36_t n_wl_89_36_t n_wl_90_36_t n_wl_91_36_t n_wl_92_36_t n_wl_93_36_t n_wl_94_36_t n_wl_95_36_t
+ n_wl_96_36_t n_wl_97_36_t n_wl_98_36_t n_wl_99_36_t n_wl_100_36_t n_wl_101_36_t n_wl_102_36_t n_wl_103_36_t n_wl_104_36_t n_wl_105_36_t n_wl_106_36_t n_wl_107_36_t n_wl_108_36_t n_wl_109_36_t n_wl_110_36_t n_wl_111_36_t
+ n_wl_112_36_t n_wl_113_36_t n_wl_114_36_t n_wl_115_36_t n_wl_116_36_t n_wl_117_36_t n_wl_118_36_t n_wl_119_36_t n_wl_120_36_t n_wl_121_36_t n_wl_122_36_t n_wl_123_36_t n_wl_124_36_t n_wl_125_36_t n_wl_126_36_t n_wl_127_36_t
+ n_wl_128_36_t n_wl_129_36_t n_wl_130_36_t n_wl_131_36_t n_wl_132_36_t n_wl_133_36_t n_wl_134_36_t n_wl_135_36_t n_wl_136_36_t n_wl_137_36_t n_wl_138_36_t n_wl_139_36_t n_wl_140_36_t n_wl_141_36_t n_wl_142_36_t n_wl_143_36_t
+ n_wl_144_36_t n_wl_145_36_t n_wl_146_36_t n_wl_147_36_t n_wl_148_36_t n_wl_149_36_t n_wl_150_36_t n_wl_151_36_t n_wl_152_36_t n_wl_153_36_t n_wl_154_36_t n_wl_155_36_t n_wl_156_36_t n_wl_157_36_t n_wl_158_36_t n_wl_159_36_t
+ n_wl_160_36_t n_wl_161_36_t n_wl_162_36_t n_wl_163_36_t n_wl_164_36_t n_wl_165_36_t n_wl_166_36_t n_wl_167_36_t n_wl_168_36_t n_wl_169_36_t n_wl_170_36_t n_wl_171_36_t n_wl_172_36_t n_wl_173_36_t n_wl_174_36_t n_wl_175_36_t
+ n_wl_176_36_t n_wl_177_36_t n_wl_178_36_t n_wl_179_36_t n_wl_180_36_t n_wl_181_36_t n_wl_182_36_t n_wl_183_36_t n_wl_184_36_t n_wl_185_36_t n_wl_186_36_t n_wl_187_36_t n_wl_188_36_t n_wl_189_36_t n_wl_190_36_t n_wl_191_36_t
+ n_wl_192_36_t n_wl_193_36_t n_wl_194_36_t n_wl_195_36_t n_wl_196_36_t n_wl_197_36_t n_wl_198_36_t n_wl_199_36_t n_wl_200_36_t n_wl_201_36_t n_wl_202_36_t n_wl_203_36_t n_wl_204_36_t n_wl_205_36_t n_wl_206_36_t n_wl_207_36_t
+ n_wl_208_36_t n_wl_209_36_t n_wl_210_36_t n_wl_211_36_t n_wl_212_36_t n_wl_213_36_t n_wl_214_36_t n_wl_215_36_t n_wl_216_36_t n_wl_217_36_t n_wl_218_36_t n_wl_219_36_t n_wl_220_36_t n_wl_221_36_t n_wl_222_36_t n_wl_223_36_t
+ n_wl_224_36_t n_wl_225_36_t n_wl_226_36_t n_wl_227_36_t n_wl_228_36_t n_wl_229_36_t n_wl_230_36_t n_wl_231_36_t n_wl_232_36_t n_wl_233_36_t n_wl_234_36_t n_wl_235_36_t n_wl_236_36_t n_wl_237_36_t n_wl_238_36_t n_wl_239_36_t
+ n_wl_240_36_t n_wl_241_36_t n_wl_242_36_t n_wl_243_36_t n_wl_244_36_t n_wl_245_36_t n_wl_246_36_t n_wl_247_36_t n_wl_248_36_t n_wl_249_36_t n_wl_250_36_t n_wl_251_36_t n_wl_252_36_t n_wl_253_36_t n_wl_254_36_t n_wl_255_36_t
+ n_wl_0_37_t n_wl_1_37_t n_wl_2_37_t n_wl_3_37_t n_wl_4_37_t n_wl_5_37_t n_wl_6_37_t n_wl_7_37_t n_wl_8_37_t n_wl_9_37_t n_wl_10_37_t n_wl_11_37_t n_wl_12_37_t n_wl_13_37_t n_wl_14_37_t n_wl_15_37_t
+ n_wl_16_37_t n_wl_17_37_t n_wl_18_37_t n_wl_19_37_t n_wl_20_37_t n_wl_21_37_t n_wl_22_37_t n_wl_23_37_t n_wl_24_37_t n_wl_25_37_t n_wl_26_37_t n_wl_27_37_t n_wl_28_37_t n_wl_29_37_t n_wl_30_37_t n_wl_31_37_t
+ n_wl_32_37_t n_wl_33_37_t n_wl_34_37_t n_wl_35_37_t n_wl_36_37_t n_wl_37_37_t n_wl_38_37_t n_wl_39_37_t n_wl_40_37_t n_wl_41_37_t n_wl_42_37_t n_wl_43_37_t n_wl_44_37_t n_wl_45_37_t n_wl_46_37_t n_wl_47_37_t
+ n_wl_48_37_t n_wl_49_37_t n_wl_50_37_t n_wl_51_37_t n_wl_52_37_t n_wl_53_37_t n_wl_54_37_t n_wl_55_37_t n_wl_56_37_t n_wl_57_37_t n_wl_58_37_t n_wl_59_37_t n_wl_60_37_t n_wl_61_37_t n_wl_62_37_t n_wl_63_37_t
+ n_wl_64_37_t n_wl_65_37_t n_wl_66_37_t n_wl_67_37_t n_wl_68_37_t n_wl_69_37_t n_wl_70_37_t n_wl_71_37_t n_wl_72_37_t n_wl_73_37_t n_wl_74_37_t n_wl_75_37_t n_wl_76_37_t n_wl_77_37_t n_wl_78_37_t n_wl_79_37_t
+ n_wl_80_37_t n_wl_81_37_t n_wl_82_37_t n_wl_83_37_t n_wl_84_37_t n_wl_85_37_t n_wl_86_37_t n_wl_87_37_t n_wl_88_37_t n_wl_89_37_t n_wl_90_37_t n_wl_91_37_t n_wl_92_37_t n_wl_93_37_t n_wl_94_37_t n_wl_95_37_t
+ n_wl_96_37_t n_wl_97_37_t n_wl_98_37_t n_wl_99_37_t n_wl_100_37_t n_wl_101_37_t n_wl_102_37_t n_wl_103_37_t n_wl_104_37_t n_wl_105_37_t n_wl_106_37_t n_wl_107_37_t n_wl_108_37_t n_wl_109_37_t n_wl_110_37_t n_wl_111_37_t
+ n_wl_112_37_t n_wl_113_37_t n_wl_114_37_t n_wl_115_37_t n_wl_116_37_t n_wl_117_37_t n_wl_118_37_t n_wl_119_37_t n_wl_120_37_t n_wl_121_37_t n_wl_122_37_t n_wl_123_37_t n_wl_124_37_t n_wl_125_37_t n_wl_126_37_t n_wl_127_37_t
+ n_wl_128_37_t n_wl_129_37_t n_wl_130_37_t n_wl_131_37_t n_wl_132_37_t n_wl_133_37_t n_wl_134_37_t n_wl_135_37_t n_wl_136_37_t n_wl_137_37_t n_wl_138_37_t n_wl_139_37_t n_wl_140_37_t n_wl_141_37_t n_wl_142_37_t n_wl_143_37_t
+ n_wl_144_37_t n_wl_145_37_t n_wl_146_37_t n_wl_147_37_t n_wl_148_37_t n_wl_149_37_t n_wl_150_37_t n_wl_151_37_t n_wl_152_37_t n_wl_153_37_t n_wl_154_37_t n_wl_155_37_t n_wl_156_37_t n_wl_157_37_t n_wl_158_37_t n_wl_159_37_t
+ n_wl_160_37_t n_wl_161_37_t n_wl_162_37_t n_wl_163_37_t n_wl_164_37_t n_wl_165_37_t n_wl_166_37_t n_wl_167_37_t n_wl_168_37_t n_wl_169_37_t n_wl_170_37_t n_wl_171_37_t n_wl_172_37_t n_wl_173_37_t n_wl_174_37_t n_wl_175_37_t
+ n_wl_176_37_t n_wl_177_37_t n_wl_178_37_t n_wl_179_37_t n_wl_180_37_t n_wl_181_37_t n_wl_182_37_t n_wl_183_37_t n_wl_184_37_t n_wl_185_37_t n_wl_186_37_t n_wl_187_37_t n_wl_188_37_t n_wl_189_37_t n_wl_190_37_t n_wl_191_37_t
+ n_wl_192_37_t n_wl_193_37_t n_wl_194_37_t n_wl_195_37_t n_wl_196_37_t n_wl_197_37_t n_wl_198_37_t n_wl_199_37_t n_wl_200_37_t n_wl_201_37_t n_wl_202_37_t n_wl_203_37_t n_wl_204_37_t n_wl_205_37_t n_wl_206_37_t n_wl_207_37_t
+ n_wl_208_37_t n_wl_209_37_t n_wl_210_37_t n_wl_211_37_t n_wl_212_37_t n_wl_213_37_t n_wl_214_37_t n_wl_215_37_t n_wl_216_37_t n_wl_217_37_t n_wl_218_37_t n_wl_219_37_t n_wl_220_37_t n_wl_221_37_t n_wl_222_37_t n_wl_223_37_t
+ n_wl_224_37_t n_wl_225_37_t n_wl_226_37_t n_wl_227_37_t n_wl_228_37_t n_wl_229_37_t n_wl_230_37_t n_wl_231_37_t n_wl_232_37_t n_wl_233_37_t n_wl_234_37_t n_wl_235_37_t n_wl_236_37_t n_wl_237_37_t n_wl_238_37_t n_wl_239_37_t
+ n_wl_240_37_t n_wl_241_37_t n_wl_242_37_t n_wl_243_37_t n_wl_244_37_t n_wl_245_37_t n_wl_246_37_t n_wl_247_37_t n_wl_248_37_t n_wl_249_37_t n_wl_250_37_t n_wl_251_37_t n_wl_252_37_t n_wl_253_37_t n_wl_254_37_t n_wl_255_37_t
+ blprechn_36 wd_36 wrena_36 wrenan_36 sae_36 dout_36
+ yseln_1_36 yseln_2_36 yseln_3_36 yseln_4_36 ysel_1_36 ysel_2_36 ysel_3_36 ysel_4_36
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_37_t n_wl_33_37_t n_wl_34_37_t n_wl_35_37_t n_wl_36_37_t n_wl_37_37_t n_wl_38_37_t n_wl_39_37_t n_wl_40_37_t n_wl_41_37_t n_wl_42_37_t n_wl_43_37_t n_wl_44_37_t n_wl_45_37_t n_wl_46_37_t n_wl_47_37_t
+ n_wl_48_37_t n_wl_49_37_t n_wl_50_37_t n_wl_51_37_t n_wl_52_37_t n_wl_53_37_t n_wl_54_37_t n_wl_55_37_t n_wl_56_37_t n_wl_57_37_t n_wl_58_37_t n_wl_59_37_t n_wl_60_37_t n_wl_61_37_t n_wl_62_37_t n_wl_63_37_t
+ n_wl_64_37_t n_wl_65_37_t n_wl_66_37_t n_wl_67_37_t n_wl_68_37_t n_wl_69_37_t n_wl_70_37_t n_wl_71_37_t n_wl_72_37_t n_wl_73_37_t n_wl_74_37_t n_wl_75_37_t n_wl_76_37_t n_wl_77_37_t n_wl_78_37_t n_wl_79_37_t
+ n_wl_80_37_t n_wl_81_37_t n_wl_82_37_t n_wl_83_37_t n_wl_84_37_t n_wl_85_37_t n_wl_86_37_t n_wl_87_37_t n_wl_88_37_t n_wl_89_37_t n_wl_90_37_t n_wl_91_37_t n_wl_92_37_t n_wl_93_37_t n_wl_94_37_t n_wl_95_37_t
+ n_wl_96_37_t n_wl_97_37_t n_wl_98_37_t n_wl_99_37_t n_wl_100_37_t n_wl_101_37_t n_wl_102_37_t n_wl_103_37_t n_wl_104_37_t n_wl_105_37_t n_wl_106_37_t n_wl_107_37_t n_wl_108_37_t n_wl_109_37_t n_wl_110_37_t n_wl_111_37_t
+ n_wl_112_37_t n_wl_113_37_t n_wl_114_37_t n_wl_115_37_t n_wl_116_37_t n_wl_117_37_t n_wl_118_37_t n_wl_119_37_t n_wl_120_37_t n_wl_121_37_t n_wl_122_37_t n_wl_123_37_t n_wl_124_37_t n_wl_125_37_t n_wl_126_37_t n_wl_127_37_t
+ n_wl_128_37_t n_wl_129_37_t n_wl_130_37_t n_wl_131_37_t n_wl_132_37_t n_wl_133_37_t n_wl_134_37_t n_wl_135_37_t n_wl_136_37_t n_wl_137_37_t n_wl_138_37_t n_wl_139_37_t n_wl_140_37_t n_wl_141_37_t n_wl_142_37_t n_wl_143_37_t
+ n_wl_144_37_t n_wl_145_37_t n_wl_146_37_t n_wl_147_37_t n_wl_148_37_t n_wl_149_37_t n_wl_150_37_t n_wl_151_37_t n_wl_152_37_t n_wl_153_37_t n_wl_154_37_t n_wl_155_37_t n_wl_156_37_t n_wl_157_37_t n_wl_158_37_t n_wl_159_37_t
+ n_wl_160_37_t n_wl_161_37_t n_wl_162_37_t n_wl_163_37_t n_wl_164_37_t n_wl_165_37_t n_wl_166_37_t n_wl_167_37_t n_wl_168_37_t n_wl_169_37_t n_wl_170_37_t n_wl_171_37_t n_wl_172_37_t n_wl_173_37_t n_wl_174_37_t n_wl_175_37_t
+ n_wl_176_37_t n_wl_177_37_t n_wl_178_37_t n_wl_179_37_t n_wl_180_37_t n_wl_181_37_t n_wl_182_37_t n_wl_183_37_t n_wl_184_37_t n_wl_185_37_t n_wl_186_37_t n_wl_187_37_t n_wl_188_37_t n_wl_189_37_t n_wl_190_37_t n_wl_191_37_t
+ n_wl_192_37_t n_wl_193_37_t n_wl_194_37_t n_wl_195_37_t n_wl_196_37_t n_wl_197_37_t n_wl_198_37_t n_wl_199_37_t n_wl_200_37_t n_wl_201_37_t n_wl_202_37_t n_wl_203_37_t n_wl_204_37_t n_wl_205_37_t n_wl_206_37_t n_wl_207_37_t
+ n_wl_208_37_t n_wl_209_37_t n_wl_210_37_t n_wl_211_37_t n_wl_212_37_t n_wl_213_37_t n_wl_214_37_t n_wl_215_37_t n_wl_216_37_t n_wl_217_37_t n_wl_218_37_t n_wl_219_37_t n_wl_220_37_t n_wl_221_37_t n_wl_222_37_t n_wl_223_37_t
+ n_wl_224_37_t n_wl_225_37_t n_wl_226_37_t n_wl_227_37_t n_wl_228_37_t n_wl_229_37_t n_wl_230_37_t n_wl_231_37_t n_wl_232_37_t n_wl_233_37_t n_wl_234_37_t n_wl_235_37_t n_wl_236_37_t n_wl_237_37_t n_wl_238_37_t n_wl_239_37_t
+ n_wl_240_37_t n_wl_241_37_t n_wl_242_37_t n_wl_243_37_t n_wl_244_37_t n_wl_245_37_t n_wl_246_37_t n_wl_247_37_t n_wl_248_37_t n_wl_249_37_t n_wl_250_37_t n_wl_251_37_t n_wl_252_37_t n_wl_253_37_t n_wl_254_37_t n_wl_255_37_t
+ n_wl_0_38_t n_wl_1_38_t n_wl_2_38_t n_wl_3_38_t n_wl_4_38_t n_wl_5_38_t n_wl_6_38_t n_wl_7_38_t n_wl_8_38_t n_wl_9_38_t n_wl_10_38_t n_wl_11_38_t n_wl_12_38_t n_wl_13_38_t n_wl_14_38_t n_wl_15_38_t
+ n_wl_16_38_t n_wl_17_38_t n_wl_18_38_t n_wl_19_38_t n_wl_20_38_t n_wl_21_38_t n_wl_22_38_t n_wl_23_38_t n_wl_24_38_t n_wl_25_38_t n_wl_26_38_t n_wl_27_38_t n_wl_28_38_t n_wl_29_38_t n_wl_30_38_t n_wl_31_38_t
+ n_wl_32_38_t n_wl_33_38_t n_wl_34_38_t n_wl_35_38_t n_wl_36_38_t n_wl_37_38_t n_wl_38_38_t n_wl_39_38_t n_wl_40_38_t n_wl_41_38_t n_wl_42_38_t n_wl_43_38_t n_wl_44_38_t n_wl_45_38_t n_wl_46_38_t n_wl_47_38_t
+ n_wl_48_38_t n_wl_49_38_t n_wl_50_38_t n_wl_51_38_t n_wl_52_38_t n_wl_53_38_t n_wl_54_38_t n_wl_55_38_t n_wl_56_38_t n_wl_57_38_t n_wl_58_38_t n_wl_59_38_t n_wl_60_38_t n_wl_61_38_t n_wl_62_38_t n_wl_63_38_t
+ n_wl_64_38_t n_wl_65_38_t n_wl_66_38_t n_wl_67_38_t n_wl_68_38_t n_wl_69_38_t n_wl_70_38_t n_wl_71_38_t n_wl_72_38_t n_wl_73_38_t n_wl_74_38_t n_wl_75_38_t n_wl_76_38_t n_wl_77_38_t n_wl_78_38_t n_wl_79_38_t
+ n_wl_80_38_t n_wl_81_38_t n_wl_82_38_t n_wl_83_38_t n_wl_84_38_t n_wl_85_38_t n_wl_86_38_t n_wl_87_38_t n_wl_88_38_t n_wl_89_38_t n_wl_90_38_t n_wl_91_38_t n_wl_92_38_t n_wl_93_38_t n_wl_94_38_t n_wl_95_38_t
+ n_wl_96_38_t n_wl_97_38_t n_wl_98_38_t n_wl_99_38_t n_wl_100_38_t n_wl_101_38_t n_wl_102_38_t n_wl_103_38_t n_wl_104_38_t n_wl_105_38_t n_wl_106_38_t n_wl_107_38_t n_wl_108_38_t n_wl_109_38_t n_wl_110_38_t n_wl_111_38_t
+ n_wl_112_38_t n_wl_113_38_t n_wl_114_38_t n_wl_115_38_t n_wl_116_38_t n_wl_117_38_t n_wl_118_38_t n_wl_119_38_t n_wl_120_38_t n_wl_121_38_t n_wl_122_38_t n_wl_123_38_t n_wl_124_38_t n_wl_125_38_t n_wl_126_38_t n_wl_127_38_t
+ n_wl_128_38_t n_wl_129_38_t n_wl_130_38_t n_wl_131_38_t n_wl_132_38_t n_wl_133_38_t n_wl_134_38_t n_wl_135_38_t n_wl_136_38_t n_wl_137_38_t n_wl_138_38_t n_wl_139_38_t n_wl_140_38_t n_wl_141_38_t n_wl_142_38_t n_wl_143_38_t
+ n_wl_144_38_t n_wl_145_38_t n_wl_146_38_t n_wl_147_38_t n_wl_148_38_t n_wl_149_38_t n_wl_150_38_t n_wl_151_38_t n_wl_152_38_t n_wl_153_38_t n_wl_154_38_t n_wl_155_38_t n_wl_156_38_t n_wl_157_38_t n_wl_158_38_t n_wl_159_38_t
+ n_wl_160_38_t n_wl_161_38_t n_wl_162_38_t n_wl_163_38_t n_wl_164_38_t n_wl_165_38_t n_wl_166_38_t n_wl_167_38_t n_wl_168_38_t n_wl_169_38_t n_wl_170_38_t n_wl_171_38_t n_wl_172_38_t n_wl_173_38_t n_wl_174_38_t n_wl_175_38_t
+ n_wl_176_38_t n_wl_177_38_t n_wl_178_38_t n_wl_179_38_t n_wl_180_38_t n_wl_181_38_t n_wl_182_38_t n_wl_183_38_t n_wl_184_38_t n_wl_185_38_t n_wl_186_38_t n_wl_187_38_t n_wl_188_38_t n_wl_189_38_t n_wl_190_38_t n_wl_191_38_t
+ n_wl_192_38_t n_wl_193_38_t n_wl_194_38_t n_wl_195_38_t n_wl_196_38_t n_wl_197_38_t n_wl_198_38_t n_wl_199_38_t n_wl_200_38_t n_wl_201_38_t n_wl_202_38_t n_wl_203_38_t n_wl_204_38_t n_wl_205_38_t n_wl_206_38_t n_wl_207_38_t
+ n_wl_208_38_t n_wl_209_38_t n_wl_210_38_t n_wl_211_38_t n_wl_212_38_t n_wl_213_38_t n_wl_214_38_t n_wl_215_38_t n_wl_216_38_t n_wl_217_38_t n_wl_218_38_t n_wl_219_38_t n_wl_220_38_t n_wl_221_38_t n_wl_222_38_t n_wl_223_38_t
+ n_wl_224_38_t n_wl_225_38_t n_wl_226_38_t n_wl_227_38_t n_wl_228_38_t n_wl_229_38_t n_wl_230_38_t n_wl_231_38_t n_wl_232_38_t n_wl_233_38_t n_wl_234_38_t n_wl_235_38_t n_wl_236_38_t n_wl_237_38_t n_wl_238_38_t n_wl_239_38_t
+ n_wl_240_38_t n_wl_241_38_t n_wl_242_38_t n_wl_243_38_t n_wl_244_38_t n_wl_245_38_t n_wl_246_38_t n_wl_247_38_t n_wl_248_38_t n_wl_249_38_t n_wl_250_38_t n_wl_251_38_t n_wl_252_38_t n_wl_253_38_t n_wl_254_38_t n_wl_255_38_t
+ blprechn_37 wd_37 wrena_37 wrenan_37 sae_37 dout_37
+ yseln_1_37 yseln_2_37 yseln_3_37 yseln_4_37 ysel_1_37 ysel_2_37 ysel_3_37 ysel_4_37
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_38_t n_wl_33_38_t n_wl_34_38_t n_wl_35_38_t n_wl_36_38_t n_wl_37_38_t n_wl_38_38_t n_wl_39_38_t n_wl_40_38_t n_wl_41_38_t n_wl_42_38_t n_wl_43_38_t n_wl_44_38_t n_wl_45_38_t n_wl_46_38_t n_wl_47_38_t
+ n_wl_48_38_t n_wl_49_38_t n_wl_50_38_t n_wl_51_38_t n_wl_52_38_t n_wl_53_38_t n_wl_54_38_t n_wl_55_38_t n_wl_56_38_t n_wl_57_38_t n_wl_58_38_t n_wl_59_38_t n_wl_60_38_t n_wl_61_38_t n_wl_62_38_t n_wl_63_38_t
+ n_wl_64_38_t n_wl_65_38_t n_wl_66_38_t n_wl_67_38_t n_wl_68_38_t n_wl_69_38_t n_wl_70_38_t n_wl_71_38_t n_wl_72_38_t n_wl_73_38_t n_wl_74_38_t n_wl_75_38_t n_wl_76_38_t n_wl_77_38_t n_wl_78_38_t n_wl_79_38_t
+ n_wl_80_38_t n_wl_81_38_t n_wl_82_38_t n_wl_83_38_t n_wl_84_38_t n_wl_85_38_t n_wl_86_38_t n_wl_87_38_t n_wl_88_38_t n_wl_89_38_t n_wl_90_38_t n_wl_91_38_t n_wl_92_38_t n_wl_93_38_t n_wl_94_38_t n_wl_95_38_t
+ n_wl_96_38_t n_wl_97_38_t n_wl_98_38_t n_wl_99_38_t n_wl_100_38_t n_wl_101_38_t n_wl_102_38_t n_wl_103_38_t n_wl_104_38_t n_wl_105_38_t n_wl_106_38_t n_wl_107_38_t n_wl_108_38_t n_wl_109_38_t n_wl_110_38_t n_wl_111_38_t
+ n_wl_112_38_t n_wl_113_38_t n_wl_114_38_t n_wl_115_38_t n_wl_116_38_t n_wl_117_38_t n_wl_118_38_t n_wl_119_38_t n_wl_120_38_t n_wl_121_38_t n_wl_122_38_t n_wl_123_38_t n_wl_124_38_t n_wl_125_38_t n_wl_126_38_t n_wl_127_38_t
+ n_wl_128_38_t n_wl_129_38_t n_wl_130_38_t n_wl_131_38_t n_wl_132_38_t n_wl_133_38_t n_wl_134_38_t n_wl_135_38_t n_wl_136_38_t n_wl_137_38_t n_wl_138_38_t n_wl_139_38_t n_wl_140_38_t n_wl_141_38_t n_wl_142_38_t n_wl_143_38_t
+ n_wl_144_38_t n_wl_145_38_t n_wl_146_38_t n_wl_147_38_t n_wl_148_38_t n_wl_149_38_t n_wl_150_38_t n_wl_151_38_t n_wl_152_38_t n_wl_153_38_t n_wl_154_38_t n_wl_155_38_t n_wl_156_38_t n_wl_157_38_t n_wl_158_38_t n_wl_159_38_t
+ n_wl_160_38_t n_wl_161_38_t n_wl_162_38_t n_wl_163_38_t n_wl_164_38_t n_wl_165_38_t n_wl_166_38_t n_wl_167_38_t n_wl_168_38_t n_wl_169_38_t n_wl_170_38_t n_wl_171_38_t n_wl_172_38_t n_wl_173_38_t n_wl_174_38_t n_wl_175_38_t
+ n_wl_176_38_t n_wl_177_38_t n_wl_178_38_t n_wl_179_38_t n_wl_180_38_t n_wl_181_38_t n_wl_182_38_t n_wl_183_38_t n_wl_184_38_t n_wl_185_38_t n_wl_186_38_t n_wl_187_38_t n_wl_188_38_t n_wl_189_38_t n_wl_190_38_t n_wl_191_38_t
+ n_wl_192_38_t n_wl_193_38_t n_wl_194_38_t n_wl_195_38_t n_wl_196_38_t n_wl_197_38_t n_wl_198_38_t n_wl_199_38_t n_wl_200_38_t n_wl_201_38_t n_wl_202_38_t n_wl_203_38_t n_wl_204_38_t n_wl_205_38_t n_wl_206_38_t n_wl_207_38_t
+ n_wl_208_38_t n_wl_209_38_t n_wl_210_38_t n_wl_211_38_t n_wl_212_38_t n_wl_213_38_t n_wl_214_38_t n_wl_215_38_t n_wl_216_38_t n_wl_217_38_t n_wl_218_38_t n_wl_219_38_t n_wl_220_38_t n_wl_221_38_t n_wl_222_38_t n_wl_223_38_t
+ n_wl_224_38_t n_wl_225_38_t n_wl_226_38_t n_wl_227_38_t n_wl_228_38_t n_wl_229_38_t n_wl_230_38_t n_wl_231_38_t n_wl_232_38_t n_wl_233_38_t n_wl_234_38_t n_wl_235_38_t n_wl_236_38_t n_wl_237_38_t n_wl_238_38_t n_wl_239_38_t
+ n_wl_240_38_t n_wl_241_38_t n_wl_242_38_t n_wl_243_38_t n_wl_244_38_t n_wl_245_38_t n_wl_246_38_t n_wl_247_38_t n_wl_248_38_t n_wl_249_38_t n_wl_250_38_t n_wl_251_38_t n_wl_252_38_t n_wl_253_38_t n_wl_254_38_t n_wl_255_38_t
+ n_wl_0_39_t n_wl_1_39_t n_wl_2_39_t n_wl_3_39_t n_wl_4_39_t n_wl_5_39_t n_wl_6_39_t n_wl_7_39_t n_wl_8_39_t n_wl_9_39_t n_wl_10_39_t n_wl_11_39_t n_wl_12_39_t n_wl_13_39_t n_wl_14_39_t n_wl_15_39_t
+ n_wl_16_39_t n_wl_17_39_t n_wl_18_39_t n_wl_19_39_t n_wl_20_39_t n_wl_21_39_t n_wl_22_39_t n_wl_23_39_t n_wl_24_39_t n_wl_25_39_t n_wl_26_39_t n_wl_27_39_t n_wl_28_39_t n_wl_29_39_t n_wl_30_39_t n_wl_31_39_t
+ n_wl_32_39_t n_wl_33_39_t n_wl_34_39_t n_wl_35_39_t n_wl_36_39_t n_wl_37_39_t n_wl_38_39_t n_wl_39_39_t n_wl_40_39_t n_wl_41_39_t n_wl_42_39_t n_wl_43_39_t n_wl_44_39_t n_wl_45_39_t n_wl_46_39_t n_wl_47_39_t
+ n_wl_48_39_t n_wl_49_39_t n_wl_50_39_t n_wl_51_39_t n_wl_52_39_t n_wl_53_39_t n_wl_54_39_t n_wl_55_39_t n_wl_56_39_t n_wl_57_39_t n_wl_58_39_t n_wl_59_39_t n_wl_60_39_t n_wl_61_39_t n_wl_62_39_t n_wl_63_39_t
+ n_wl_64_39_t n_wl_65_39_t n_wl_66_39_t n_wl_67_39_t n_wl_68_39_t n_wl_69_39_t n_wl_70_39_t n_wl_71_39_t n_wl_72_39_t n_wl_73_39_t n_wl_74_39_t n_wl_75_39_t n_wl_76_39_t n_wl_77_39_t n_wl_78_39_t n_wl_79_39_t
+ n_wl_80_39_t n_wl_81_39_t n_wl_82_39_t n_wl_83_39_t n_wl_84_39_t n_wl_85_39_t n_wl_86_39_t n_wl_87_39_t n_wl_88_39_t n_wl_89_39_t n_wl_90_39_t n_wl_91_39_t n_wl_92_39_t n_wl_93_39_t n_wl_94_39_t n_wl_95_39_t
+ n_wl_96_39_t n_wl_97_39_t n_wl_98_39_t n_wl_99_39_t n_wl_100_39_t n_wl_101_39_t n_wl_102_39_t n_wl_103_39_t n_wl_104_39_t n_wl_105_39_t n_wl_106_39_t n_wl_107_39_t n_wl_108_39_t n_wl_109_39_t n_wl_110_39_t n_wl_111_39_t
+ n_wl_112_39_t n_wl_113_39_t n_wl_114_39_t n_wl_115_39_t n_wl_116_39_t n_wl_117_39_t n_wl_118_39_t n_wl_119_39_t n_wl_120_39_t n_wl_121_39_t n_wl_122_39_t n_wl_123_39_t n_wl_124_39_t n_wl_125_39_t n_wl_126_39_t n_wl_127_39_t
+ n_wl_128_39_t n_wl_129_39_t n_wl_130_39_t n_wl_131_39_t n_wl_132_39_t n_wl_133_39_t n_wl_134_39_t n_wl_135_39_t n_wl_136_39_t n_wl_137_39_t n_wl_138_39_t n_wl_139_39_t n_wl_140_39_t n_wl_141_39_t n_wl_142_39_t n_wl_143_39_t
+ n_wl_144_39_t n_wl_145_39_t n_wl_146_39_t n_wl_147_39_t n_wl_148_39_t n_wl_149_39_t n_wl_150_39_t n_wl_151_39_t n_wl_152_39_t n_wl_153_39_t n_wl_154_39_t n_wl_155_39_t n_wl_156_39_t n_wl_157_39_t n_wl_158_39_t n_wl_159_39_t
+ n_wl_160_39_t n_wl_161_39_t n_wl_162_39_t n_wl_163_39_t n_wl_164_39_t n_wl_165_39_t n_wl_166_39_t n_wl_167_39_t n_wl_168_39_t n_wl_169_39_t n_wl_170_39_t n_wl_171_39_t n_wl_172_39_t n_wl_173_39_t n_wl_174_39_t n_wl_175_39_t
+ n_wl_176_39_t n_wl_177_39_t n_wl_178_39_t n_wl_179_39_t n_wl_180_39_t n_wl_181_39_t n_wl_182_39_t n_wl_183_39_t n_wl_184_39_t n_wl_185_39_t n_wl_186_39_t n_wl_187_39_t n_wl_188_39_t n_wl_189_39_t n_wl_190_39_t n_wl_191_39_t
+ n_wl_192_39_t n_wl_193_39_t n_wl_194_39_t n_wl_195_39_t n_wl_196_39_t n_wl_197_39_t n_wl_198_39_t n_wl_199_39_t n_wl_200_39_t n_wl_201_39_t n_wl_202_39_t n_wl_203_39_t n_wl_204_39_t n_wl_205_39_t n_wl_206_39_t n_wl_207_39_t
+ n_wl_208_39_t n_wl_209_39_t n_wl_210_39_t n_wl_211_39_t n_wl_212_39_t n_wl_213_39_t n_wl_214_39_t n_wl_215_39_t n_wl_216_39_t n_wl_217_39_t n_wl_218_39_t n_wl_219_39_t n_wl_220_39_t n_wl_221_39_t n_wl_222_39_t n_wl_223_39_t
+ n_wl_224_39_t n_wl_225_39_t n_wl_226_39_t n_wl_227_39_t n_wl_228_39_t n_wl_229_39_t n_wl_230_39_t n_wl_231_39_t n_wl_232_39_t n_wl_233_39_t n_wl_234_39_t n_wl_235_39_t n_wl_236_39_t n_wl_237_39_t n_wl_238_39_t n_wl_239_39_t
+ n_wl_240_39_t n_wl_241_39_t n_wl_242_39_t n_wl_243_39_t n_wl_244_39_t n_wl_245_39_t n_wl_246_39_t n_wl_247_39_t n_wl_248_39_t n_wl_249_39_t n_wl_250_39_t n_wl_251_39_t n_wl_252_39_t n_wl_253_39_t n_wl_254_39_t n_wl_255_39_t
+ blprechn_38 wd_38 wrena_38 wrenan_38 sae_38 dout_38
+ yseln_1_38 yseln_2_38 yseln_3_38 yseln_4_38 ysel_1_38 ysel_2_38 ysel_3_38 ysel_4_38
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_39_t n_wl_33_39_t n_wl_34_39_t n_wl_35_39_t n_wl_36_39_t n_wl_37_39_t n_wl_38_39_t n_wl_39_39_t n_wl_40_39_t n_wl_41_39_t n_wl_42_39_t n_wl_43_39_t n_wl_44_39_t n_wl_45_39_t n_wl_46_39_t n_wl_47_39_t
+ n_wl_48_39_t n_wl_49_39_t n_wl_50_39_t n_wl_51_39_t n_wl_52_39_t n_wl_53_39_t n_wl_54_39_t n_wl_55_39_t n_wl_56_39_t n_wl_57_39_t n_wl_58_39_t n_wl_59_39_t n_wl_60_39_t n_wl_61_39_t n_wl_62_39_t n_wl_63_39_t
+ n_wl_64_39_t n_wl_65_39_t n_wl_66_39_t n_wl_67_39_t n_wl_68_39_t n_wl_69_39_t n_wl_70_39_t n_wl_71_39_t n_wl_72_39_t n_wl_73_39_t n_wl_74_39_t n_wl_75_39_t n_wl_76_39_t n_wl_77_39_t n_wl_78_39_t n_wl_79_39_t
+ n_wl_80_39_t n_wl_81_39_t n_wl_82_39_t n_wl_83_39_t n_wl_84_39_t n_wl_85_39_t n_wl_86_39_t n_wl_87_39_t n_wl_88_39_t n_wl_89_39_t n_wl_90_39_t n_wl_91_39_t n_wl_92_39_t n_wl_93_39_t n_wl_94_39_t n_wl_95_39_t
+ n_wl_96_39_t n_wl_97_39_t n_wl_98_39_t n_wl_99_39_t n_wl_100_39_t n_wl_101_39_t n_wl_102_39_t n_wl_103_39_t n_wl_104_39_t n_wl_105_39_t n_wl_106_39_t n_wl_107_39_t n_wl_108_39_t n_wl_109_39_t n_wl_110_39_t n_wl_111_39_t
+ n_wl_112_39_t n_wl_113_39_t n_wl_114_39_t n_wl_115_39_t n_wl_116_39_t n_wl_117_39_t n_wl_118_39_t n_wl_119_39_t n_wl_120_39_t n_wl_121_39_t n_wl_122_39_t n_wl_123_39_t n_wl_124_39_t n_wl_125_39_t n_wl_126_39_t n_wl_127_39_t
+ n_wl_128_39_t n_wl_129_39_t n_wl_130_39_t n_wl_131_39_t n_wl_132_39_t n_wl_133_39_t n_wl_134_39_t n_wl_135_39_t n_wl_136_39_t n_wl_137_39_t n_wl_138_39_t n_wl_139_39_t n_wl_140_39_t n_wl_141_39_t n_wl_142_39_t n_wl_143_39_t
+ n_wl_144_39_t n_wl_145_39_t n_wl_146_39_t n_wl_147_39_t n_wl_148_39_t n_wl_149_39_t n_wl_150_39_t n_wl_151_39_t n_wl_152_39_t n_wl_153_39_t n_wl_154_39_t n_wl_155_39_t n_wl_156_39_t n_wl_157_39_t n_wl_158_39_t n_wl_159_39_t
+ n_wl_160_39_t n_wl_161_39_t n_wl_162_39_t n_wl_163_39_t n_wl_164_39_t n_wl_165_39_t n_wl_166_39_t n_wl_167_39_t n_wl_168_39_t n_wl_169_39_t n_wl_170_39_t n_wl_171_39_t n_wl_172_39_t n_wl_173_39_t n_wl_174_39_t n_wl_175_39_t
+ n_wl_176_39_t n_wl_177_39_t n_wl_178_39_t n_wl_179_39_t n_wl_180_39_t n_wl_181_39_t n_wl_182_39_t n_wl_183_39_t n_wl_184_39_t n_wl_185_39_t n_wl_186_39_t n_wl_187_39_t n_wl_188_39_t n_wl_189_39_t n_wl_190_39_t n_wl_191_39_t
+ n_wl_192_39_t n_wl_193_39_t n_wl_194_39_t n_wl_195_39_t n_wl_196_39_t n_wl_197_39_t n_wl_198_39_t n_wl_199_39_t n_wl_200_39_t n_wl_201_39_t n_wl_202_39_t n_wl_203_39_t n_wl_204_39_t n_wl_205_39_t n_wl_206_39_t n_wl_207_39_t
+ n_wl_208_39_t n_wl_209_39_t n_wl_210_39_t n_wl_211_39_t n_wl_212_39_t n_wl_213_39_t n_wl_214_39_t n_wl_215_39_t n_wl_216_39_t n_wl_217_39_t n_wl_218_39_t n_wl_219_39_t n_wl_220_39_t n_wl_221_39_t n_wl_222_39_t n_wl_223_39_t
+ n_wl_224_39_t n_wl_225_39_t n_wl_226_39_t n_wl_227_39_t n_wl_228_39_t n_wl_229_39_t n_wl_230_39_t n_wl_231_39_t n_wl_232_39_t n_wl_233_39_t n_wl_234_39_t n_wl_235_39_t n_wl_236_39_t n_wl_237_39_t n_wl_238_39_t n_wl_239_39_t
+ n_wl_240_39_t n_wl_241_39_t n_wl_242_39_t n_wl_243_39_t n_wl_244_39_t n_wl_245_39_t n_wl_246_39_t n_wl_247_39_t n_wl_248_39_t n_wl_249_39_t n_wl_250_39_t n_wl_251_39_t n_wl_252_39_t n_wl_253_39_t n_wl_254_39_t n_wl_255_39_t
+ n_wl_0_40_t n_wl_1_40_t n_wl_2_40_t n_wl_3_40_t n_wl_4_40_t n_wl_5_40_t n_wl_6_40_t n_wl_7_40_t n_wl_8_40_t n_wl_9_40_t n_wl_10_40_t n_wl_11_40_t n_wl_12_40_t n_wl_13_40_t n_wl_14_40_t n_wl_15_40_t
+ n_wl_16_40_t n_wl_17_40_t n_wl_18_40_t n_wl_19_40_t n_wl_20_40_t n_wl_21_40_t n_wl_22_40_t n_wl_23_40_t n_wl_24_40_t n_wl_25_40_t n_wl_26_40_t n_wl_27_40_t n_wl_28_40_t n_wl_29_40_t n_wl_30_40_t n_wl_31_40_t
+ n_wl_32_40_t n_wl_33_40_t n_wl_34_40_t n_wl_35_40_t n_wl_36_40_t n_wl_37_40_t n_wl_38_40_t n_wl_39_40_t n_wl_40_40_t n_wl_41_40_t n_wl_42_40_t n_wl_43_40_t n_wl_44_40_t n_wl_45_40_t n_wl_46_40_t n_wl_47_40_t
+ n_wl_48_40_t n_wl_49_40_t n_wl_50_40_t n_wl_51_40_t n_wl_52_40_t n_wl_53_40_t n_wl_54_40_t n_wl_55_40_t n_wl_56_40_t n_wl_57_40_t n_wl_58_40_t n_wl_59_40_t n_wl_60_40_t n_wl_61_40_t n_wl_62_40_t n_wl_63_40_t
+ n_wl_64_40_t n_wl_65_40_t n_wl_66_40_t n_wl_67_40_t n_wl_68_40_t n_wl_69_40_t n_wl_70_40_t n_wl_71_40_t n_wl_72_40_t n_wl_73_40_t n_wl_74_40_t n_wl_75_40_t n_wl_76_40_t n_wl_77_40_t n_wl_78_40_t n_wl_79_40_t
+ n_wl_80_40_t n_wl_81_40_t n_wl_82_40_t n_wl_83_40_t n_wl_84_40_t n_wl_85_40_t n_wl_86_40_t n_wl_87_40_t n_wl_88_40_t n_wl_89_40_t n_wl_90_40_t n_wl_91_40_t n_wl_92_40_t n_wl_93_40_t n_wl_94_40_t n_wl_95_40_t
+ n_wl_96_40_t n_wl_97_40_t n_wl_98_40_t n_wl_99_40_t n_wl_100_40_t n_wl_101_40_t n_wl_102_40_t n_wl_103_40_t n_wl_104_40_t n_wl_105_40_t n_wl_106_40_t n_wl_107_40_t n_wl_108_40_t n_wl_109_40_t n_wl_110_40_t n_wl_111_40_t
+ n_wl_112_40_t n_wl_113_40_t n_wl_114_40_t n_wl_115_40_t n_wl_116_40_t n_wl_117_40_t n_wl_118_40_t n_wl_119_40_t n_wl_120_40_t n_wl_121_40_t n_wl_122_40_t n_wl_123_40_t n_wl_124_40_t n_wl_125_40_t n_wl_126_40_t n_wl_127_40_t
+ n_wl_128_40_t n_wl_129_40_t n_wl_130_40_t n_wl_131_40_t n_wl_132_40_t n_wl_133_40_t n_wl_134_40_t n_wl_135_40_t n_wl_136_40_t n_wl_137_40_t n_wl_138_40_t n_wl_139_40_t n_wl_140_40_t n_wl_141_40_t n_wl_142_40_t n_wl_143_40_t
+ n_wl_144_40_t n_wl_145_40_t n_wl_146_40_t n_wl_147_40_t n_wl_148_40_t n_wl_149_40_t n_wl_150_40_t n_wl_151_40_t n_wl_152_40_t n_wl_153_40_t n_wl_154_40_t n_wl_155_40_t n_wl_156_40_t n_wl_157_40_t n_wl_158_40_t n_wl_159_40_t
+ n_wl_160_40_t n_wl_161_40_t n_wl_162_40_t n_wl_163_40_t n_wl_164_40_t n_wl_165_40_t n_wl_166_40_t n_wl_167_40_t n_wl_168_40_t n_wl_169_40_t n_wl_170_40_t n_wl_171_40_t n_wl_172_40_t n_wl_173_40_t n_wl_174_40_t n_wl_175_40_t
+ n_wl_176_40_t n_wl_177_40_t n_wl_178_40_t n_wl_179_40_t n_wl_180_40_t n_wl_181_40_t n_wl_182_40_t n_wl_183_40_t n_wl_184_40_t n_wl_185_40_t n_wl_186_40_t n_wl_187_40_t n_wl_188_40_t n_wl_189_40_t n_wl_190_40_t n_wl_191_40_t
+ n_wl_192_40_t n_wl_193_40_t n_wl_194_40_t n_wl_195_40_t n_wl_196_40_t n_wl_197_40_t n_wl_198_40_t n_wl_199_40_t n_wl_200_40_t n_wl_201_40_t n_wl_202_40_t n_wl_203_40_t n_wl_204_40_t n_wl_205_40_t n_wl_206_40_t n_wl_207_40_t
+ n_wl_208_40_t n_wl_209_40_t n_wl_210_40_t n_wl_211_40_t n_wl_212_40_t n_wl_213_40_t n_wl_214_40_t n_wl_215_40_t n_wl_216_40_t n_wl_217_40_t n_wl_218_40_t n_wl_219_40_t n_wl_220_40_t n_wl_221_40_t n_wl_222_40_t n_wl_223_40_t
+ n_wl_224_40_t n_wl_225_40_t n_wl_226_40_t n_wl_227_40_t n_wl_228_40_t n_wl_229_40_t n_wl_230_40_t n_wl_231_40_t n_wl_232_40_t n_wl_233_40_t n_wl_234_40_t n_wl_235_40_t n_wl_236_40_t n_wl_237_40_t n_wl_238_40_t n_wl_239_40_t
+ n_wl_240_40_t n_wl_241_40_t n_wl_242_40_t n_wl_243_40_t n_wl_244_40_t n_wl_245_40_t n_wl_246_40_t n_wl_247_40_t n_wl_248_40_t n_wl_249_40_t n_wl_250_40_t n_wl_251_40_t n_wl_252_40_t n_wl_253_40_t n_wl_254_40_t n_wl_255_40_t
+ blprechn_39 wd_39 wrena_39 wrenan_39 sae_39 dout_39
+ yseln_1_39 yseln_2_39 yseln_3_39 yseln_4_39 ysel_1_39 ysel_2_39 ysel_3_39 ysel_4_39
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_40_t n_wl_33_40_t n_wl_34_40_t n_wl_35_40_t n_wl_36_40_t n_wl_37_40_t n_wl_38_40_t n_wl_39_40_t n_wl_40_40_t n_wl_41_40_t n_wl_42_40_t n_wl_43_40_t n_wl_44_40_t n_wl_45_40_t n_wl_46_40_t n_wl_47_40_t
+ n_wl_48_40_t n_wl_49_40_t n_wl_50_40_t n_wl_51_40_t n_wl_52_40_t n_wl_53_40_t n_wl_54_40_t n_wl_55_40_t n_wl_56_40_t n_wl_57_40_t n_wl_58_40_t n_wl_59_40_t n_wl_60_40_t n_wl_61_40_t n_wl_62_40_t n_wl_63_40_t
+ n_wl_64_40_t n_wl_65_40_t n_wl_66_40_t n_wl_67_40_t n_wl_68_40_t n_wl_69_40_t n_wl_70_40_t n_wl_71_40_t n_wl_72_40_t n_wl_73_40_t n_wl_74_40_t n_wl_75_40_t n_wl_76_40_t n_wl_77_40_t n_wl_78_40_t n_wl_79_40_t
+ n_wl_80_40_t n_wl_81_40_t n_wl_82_40_t n_wl_83_40_t n_wl_84_40_t n_wl_85_40_t n_wl_86_40_t n_wl_87_40_t n_wl_88_40_t n_wl_89_40_t n_wl_90_40_t n_wl_91_40_t n_wl_92_40_t n_wl_93_40_t n_wl_94_40_t n_wl_95_40_t
+ n_wl_96_40_t n_wl_97_40_t n_wl_98_40_t n_wl_99_40_t n_wl_100_40_t n_wl_101_40_t n_wl_102_40_t n_wl_103_40_t n_wl_104_40_t n_wl_105_40_t n_wl_106_40_t n_wl_107_40_t n_wl_108_40_t n_wl_109_40_t n_wl_110_40_t n_wl_111_40_t
+ n_wl_112_40_t n_wl_113_40_t n_wl_114_40_t n_wl_115_40_t n_wl_116_40_t n_wl_117_40_t n_wl_118_40_t n_wl_119_40_t n_wl_120_40_t n_wl_121_40_t n_wl_122_40_t n_wl_123_40_t n_wl_124_40_t n_wl_125_40_t n_wl_126_40_t n_wl_127_40_t
+ n_wl_128_40_t n_wl_129_40_t n_wl_130_40_t n_wl_131_40_t n_wl_132_40_t n_wl_133_40_t n_wl_134_40_t n_wl_135_40_t n_wl_136_40_t n_wl_137_40_t n_wl_138_40_t n_wl_139_40_t n_wl_140_40_t n_wl_141_40_t n_wl_142_40_t n_wl_143_40_t
+ n_wl_144_40_t n_wl_145_40_t n_wl_146_40_t n_wl_147_40_t n_wl_148_40_t n_wl_149_40_t n_wl_150_40_t n_wl_151_40_t n_wl_152_40_t n_wl_153_40_t n_wl_154_40_t n_wl_155_40_t n_wl_156_40_t n_wl_157_40_t n_wl_158_40_t n_wl_159_40_t
+ n_wl_160_40_t n_wl_161_40_t n_wl_162_40_t n_wl_163_40_t n_wl_164_40_t n_wl_165_40_t n_wl_166_40_t n_wl_167_40_t n_wl_168_40_t n_wl_169_40_t n_wl_170_40_t n_wl_171_40_t n_wl_172_40_t n_wl_173_40_t n_wl_174_40_t n_wl_175_40_t
+ n_wl_176_40_t n_wl_177_40_t n_wl_178_40_t n_wl_179_40_t n_wl_180_40_t n_wl_181_40_t n_wl_182_40_t n_wl_183_40_t n_wl_184_40_t n_wl_185_40_t n_wl_186_40_t n_wl_187_40_t n_wl_188_40_t n_wl_189_40_t n_wl_190_40_t n_wl_191_40_t
+ n_wl_192_40_t n_wl_193_40_t n_wl_194_40_t n_wl_195_40_t n_wl_196_40_t n_wl_197_40_t n_wl_198_40_t n_wl_199_40_t n_wl_200_40_t n_wl_201_40_t n_wl_202_40_t n_wl_203_40_t n_wl_204_40_t n_wl_205_40_t n_wl_206_40_t n_wl_207_40_t
+ n_wl_208_40_t n_wl_209_40_t n_wl_210_40_t n_wl_211_40_t n_wl_212_40_t n_wl_213_40_t n_wl_214_40_t n_wl_215_40_t n_wl_216_40_t n_wl_217_40_t n_wl_218_40_t n_wl_219_40_t n_wl_220_40_t n_wl_221_40_t n_wl_222_40_t n_wl_223_40_t
+ n_wl_224_40_t n_wl_225_40_t n_wl_226_40_t n_wl_227_40_t n_wl_228_40_t n_wl_229_40_t n_wl_230_40_t n_wl_231_40_t n_wl_232_40_t n_wl_233_40_t n_wl_234_40_t n_wl_235_40_t n_wl_236_40_t n_wl_237_40_t n_wl_238_40_t n_wl_239_40_t
+ n_wl_240_40_t n_wl_241_40_t n_wl_242_40_t n_wl_243_40_t n_wl_244_40_t n_wl_245_40_t n_wl_246_40_t n_wl_247_40_t n_wl_248_40_t n_wl_249_40_t n_wl_250_40_t n_wl_251_40_t n_wl_252_40_t n_wl_253_40_t n_wl_254_40_t n_wl_255_40_t
+ n_wl_0_41_t n_wl_1_41_t n_wl_2_41_t n_wl_3_41_t n_wl_4_41_t n_wl_5_41_t n_wl_6_41_t n_wl_7_41_t n_wl_8_41_t n_wl_9_41_t n_wl_10_41_t n_wl_11_41_t n_wl_12_41_t n_wl_13_41_t n_wl_14_41_t n_wl_15_41_t
+ n_wl_16_41_t n_wl_17_41_t n_wl_18_41_t n_wl_19_41_t n_wl_20_41_t n_wl_21_41_t n_wl_22_41_t n_wl_23_41_t n_wl_24_41_t n_wl_25_41_t n_wl_26_41_t n_wl_27_41_t n_wl_28_41_t n_wl_29_41_t n_wl_30_41_t n_wl_31_41_t
+ n_wl_32_41_t n_wl_33_41_t n_wl_34_41_t n_wl_35_41_t n_wl_36_41_t n_wl_37_41_t n_wl_38_41_t n_wl_39_41_t n_wl_40_41_t n_wl_41_41_t n_wl_42_41_t n_wl_43_41_t n_wl_44_41_t n_wl_45_41_t n_wl_46_41_t n_wl_47_41_t
+ n_wl_48_41_t n_wl_49_41_t n_wl_50_41_t n_wl_51_41_t n_wl_52_41_t n_wl_53_41_t n_wl_54_41_t n_wl_55_41_t n_wl_56_41_t n_wl_57_41_t n_wl_58_41_t n_wl_59_41_t n_wl_60_41_t n_wl_61_41_t n_wl_62_41_t n_wl_63_41_t
+ n_wl_64_41_t n_wl_65_41_t n_wl_66_41_t n_wl_67_41_t n_wl_68_41_t n_wl_69_41_t n_wl_70_41_t n_wl_71_41_t n_wl_72_41_t n_wl_73_41_t n_wl_74_41_t n_wl_75_41_t n_wl_76_41_t n_wl_77_41_t n_wl_78_41_t n_wl_79_41_t
+ n_wl_80_41_t n_wl_81_41_t n_wl_82_41_t n_wl_83_41_t n_wl_84_41_t n_wl_85_41_t n_wl_86_41_t n_wl_87_41_t n_wl_88_41_t n_wl_89_41_t n_wl_90_41_t n_wl_91_41_t n_wl_92_41_t n_wl_93_41_t n_wl_94_41_t n_wl_95_41_t
+ n_wl_96_41_t n_wl_97_41_t n_wl_98_41_t n_wl_99_41_t n_wl_100_41_t n_wl_101_41_t n_wl_102_41_t n_wl_103_41_t n_wl_104_41_t n_wl_105_41_t n_wl_106_41_t n_wl_107_41_t n_wl_108_41_t n_wl_109_41_t n_wl_110_41_t n_wl_111_41_t
+ n_wl_112_41_t n_wl_113_41_t n_wl_114_41_t n_wl_115_41_t n_wl_116_41_t n_wl_117_41_t n_wl_118_41_t n_wl_119_41_t n_wl_120_41_t n_wl_121_41_t n_wl_122_41_t n_wl_123_41_t n_wl_124_41_t n_wl_125_41_t n_wl_126_41_t n_wl_127_41_t
+ n_wl_128_41_t n_wl_129_41_t n_wl_130_41_t n_wl_131_41_t n_wl_132_41_t n_wl_133_41_t n_wl_134_41_t n_wl_135_41_t n_wl_136_41_t n_wl_137_41_t n_wl_138_41_t n_wl_139_41_t n_wl_140_41_t n_wl_141_41_t n_wl_142_41_t n_wl_143_41_t
+ n_wl_144_41_t n_wl_145_41_t n_wl_146_41_t n_wl_147_41_t n_wl_148_41_t n_wl_149_41_t n_wl_150_41_t n_wl_151_41_t n_wl_152_41_t n_wl_153_41_t n_wl_154_41_t n_wl_155_41_t n_wl_156_41_t n_wl_157_41_t n_wl_158_41_t n_wl_159_41_t
+ n_wl_160_41_t n_wl_161_41_t n_wl_162_41_t n_wl_163_41_t n_wl_164_41_t n_wl_165_41_t n_wl_166_41_t n_wl_167_41_t n_wl_168_41_t n_wl_169_41_t n_wl_170_41_t n_wl_171_41_t n_wl_172_41_t n_wl_173_41_t n_wl_174_41_t n_wl_175_41_t
+ n_wl_176_41_t n_wl_177_41_t n_wl_178_41_t n_wl_179_41_t n_wl_180_41_t n_wl_181_41_t n_wl_182_41_t n_wl_183_41_t n_wl_184_41_t n_wl_185_41_t n_wl_186_41_t n_wl_187_41_t n_wl_188_41_t n_wl_189_41_t n_wl_190_41_t n_wl_191_41_t
+ n_wl_192_41_t n_wl_193_41_t n_wl_194_41_t n_wl_195_41_t n_wl_196_41_t n_wl_197_41_t n_wl_198_41_t n_wl_199_41_t n_wl_200_41_t n_wl_201_41_t n_wl_202_41_t n_wl_203_41_t n_wl_204_41_t n_wl_205_41_t n_wl_206_41_t n_wl_207_41_t
+ n_wl_208_41_t n_wl_209_41_t n_wl_210_41_t n_wl_211_41_t n_wl_212_41_t n_wl_213_41_t n_wl_214_41_t n_wl_215_41_t n_wl_216_41_t n_wl_217_41_t n_wl_218_41_t n_wl_219_41_t n_wl_220_41_t n_wl_221_41_t n_wl_222_41_t n_wl_223_41_t
+ n_wl_224_41_t n_wl_225_41_t n_wl_226_41_t n_wl_227_41_t n_wl_228_41_t n_wl_229_41_t n_wl_230_41_t n_wl_231_41_t n_wl_232_41_t n_wl_233_41_t n_wl_234_41_t n_wl_235_41_t n_wl_236_41_t n_wl_237_41_t n_wl_238_41_t n_wl_239_41_t
+ n_wl_240_41_t n_wl_241_41_t n_wl_242_41_t n_wl_243_41_t n_wl_244_41_t n_wl_245_41_t n_wl_246_41_t n_wl_247_41_t n_wl_248_41_t n_wl_249_41_t n_wl_250_41_t n_wl_251_41_t n_wl_252_41_t n_wl_253_41_t n_wl_254_41_t n_wl_255_41_t
+ blprechn_40 wd_40 wrena_40 wrenan_40 sae_40 dout_40
+ yseln_1_40 yseln_2_40 yseln_3_40 yseln_4_40 ysel_1_40 ysel_2_40 ysel_3_40 ysel_4_40
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_41_t n_wl_33_41_t n_wl_34_41_t n_wl_35_41_t n_wl_36_41_t n_wl_37_41_t n_wl_38_41_t n_wl_39_41_t n_wl_40_41_t n_wl_41_41_t n_wl_42_41_t n_wl_43_41_t n_wl_44_41_t n_wl_45_41_t n_wl_46_41_t n_wl_47_41_t
+ n_wl_48_41_t n_wl_49_41_t n_wl_50_41_t n_wl_51_41_t n_wl_52_41_t n_wl_53_41_t n_wl_54_41_t n_wl_55_41_t n_wl_56_41_t n_wl_57_41_t n_wl_58_41_t n_wl_59_41_t n_wl_60_41_t n_wl_61_41_t n_wl_62_41_t n_wl_63_41_t
+ n_wl_64_41_t n_wl_65_41_t n_wl_66_41_t n_wl_67_41_t n_wl_68_41_t n_wl_69_41_t n_wl_70_41_t n_wl_71_41_t n_wl_72_41_t n_wl_73_41_t n_wl_74_41_t n_wl_75_41_t n_wl_76_41_t n_wl_77_41_t n_wl_78_41_t n_wl_79_41_t
+ n_wl_80_41_t n_wl_81_41_t n_wl_82_41_t n_wl_83_41_t n_wl_84_41_t n_wl_85_41_t n_wl_86_41_t n_wl_87_41_t n_wl_88_41_t n_wl_89_41_t n_wl_90_41_t n_wl_91_41_t n_wl_92_41_t n_wl_93_41_t n_wl_94_41_t n_wl_95_41_t
+ n_wl_96_41_t n_wl_97_41_t n_wl_98_41_t n_wl_99_41_t n_wl_100_41_t n_wl_101_41_t n_wl_102_41_t n_wl_103_41_t n_wl_104_41_t n_wl_105_41_t n_wl_106_41_t n_wl_107_41_t n_wl_108_41_t n_wl_109_41_t n_wl_110_41_t n_wl_111_41_t
+ n_wl_112_41_t n_wl_113_41_t n_wl_114_41_t n_wl_115_41_t n_wl_116_41_t n_wl_117_41_t n_wl_118_41_t n_wl_119_41_t n_wl_120_41_t n_wl_121_41_t n_wl_122_41_t n_wl_123_41_t n_wl_124_41_t n_wl_125_41_t n_wl_126_41_t n_wl_127_41_t
+ n_wl_128_41_t n_wl_129_41_t n_wl_130_41_t n_wl_131_41_t n_wl_132_41_t n_wl_133_41_t n_wl_134_41_t n_wl_135_41_t n_wl_136_41_t n_wl_137_41_t n_wl_138_41_t n_wl_139_41_t n_wl_140_41_t n_wl_141_41_t n_wl_142_41_t n_wl_143_41_t
+ n_wl_144_41_t n_wl_145_41_t n_wl_146_41_t n_wl_147_41_t n_wl_148_41_t n_wl_149_41_t n_wl_150_41_t n_wl_151_41_t n_wl_152_41_t n_wl_153_41_t n_wl_154_41_t n_wl_155_41_t n_wl_156_41_t n_wl_157_41_t n_wl_158_41_t n_wl_159_41_t
+ n_wl_160_41_t n_wl_161_41_t n_wl_162_41_t n_wl_163_41_t n_wl_164_41_t n_wl_165_41_t n_wl_166_41_t n_wl_167_41_t n_wl_168_41_t n_wl_169_41_t n_wl_170_41_t n_wl_171_41_t n_wl_172_41_t n_wl_173_41_t n_wl_174_41_t n_wl_175_41_t
+ n_wl_176_41_t n_wl_177_41_t n_wl_178_41_t n_wl_179_41_t n_wl_180_41_t n_wl_181_41_t n_wl_182_41_t n_wl_183_41_t n_wl_184_41_t n_wl_185_41_t n_wl_186_41_t n_wl_187_41_t n_wl_188_41_t n_wl_189_41_t n_wl_190_41_t n_wl_191_41_t
+ n_wl_192_41_t n_wl_193_41_t n_wl_194_41_t n_wl_195_41_t n_wl_196_41_t n_wl_197_41_t n_wl_198_41_t n_wl_199_41_t n_wl_200_41_t n_wl_201_41_t n_wl_202_41_t n_wl_203_41_t n_wl_204_41_t n_wl_205_41_t n_wl_206_41_t n_wl_207_41_t
+ n_wl_208_41_t n_wl_209_41_t n_wl_210_41_t n_wl_211_41_t n_wl_212_41_t n_wl_213_41_t n_wl_214_41_t n_wl_215_41_t n_wl_216_41_t n_wl_217_41_t n_wl_218_41_t n_wl_219_41_t n_wl_220_41_t n_wl_221_41_t n_wl_222_41_t n_wl_223_41_t
+ n_wl_224_41_t n_wl_225_41_t n_wl_226_41_t n_wl_227_41_t n_wl_228_41_t n_wl_229_41_t n_wl_230_41_t n_wl_231_41_t n_wl_232_41_t n_wl_233_41_t n_wl_234_41_t n_wl_235_41_t n_wl_236_41_t n_wl_237_41_t n_wl_238_41_t n_wl_239_41_t
+ n_wl_240_41_t n_wl_241_41_t n_wl_242_41_t n_wl_243_41_t n_wl_244_41_t n_wl_245_41_t n_wl_246_41_t n_wl_247_41_t n_wl_248_41_t n_wl_249_41_t n_wl_250_41_t n_wl_251_41_t n_wl_252_41_t n_wl_253_41_t n_wl_254_41_t n_wl_255_41_t
+ n_wl_0_42_t n_wl_1_42_t n_wl_2_42_t n_wl_3_42_t n_wl_4_42_t n_wl_5_42_t n_wl_6_42_t n_wl_7_42_t n_wl_8_42_t n_wl_9_42_t n_wl_10_42_t n_wl_11_42_t n_wl_12_42_t n_wl_13_42_t n_wl_14_42_t n_wl_15_42_t
+ n_wl_16_42_t n_wl_17_42_t n_wl_18_42_t n_wl_19_42_t n_wl_20_42_t n_wl_21_42_t n_wl_22_42_t n_wl_23_42_t n_wl_24_42_t n_wl_25_42_t n_wl_26_42_t n_wl_27_42_t n_wl_28_42_t n_wl_29_42_t n_wl_30_42_t n_wl_31_42_t
+ n_wl_32_42_t n_wl_33_42_t n_wl_34_42_t n_wl_35_42_t n_wl_36_42_t n_wl_37_42_t n_wl_38_42_t n_wl_39_42_t n_wl_40_42_t n_wl_41_42_t n_wl_42_42_t n_wl_43_42_t n_wl_44_42_t n_wl_45_42_t n_wl_46_42_t n_wl_47_42_t
+ n_wl_48_42_t n_wl_49_42_t n_wl_50_42_t n_wl_51_42_t n_wl_52_42_t n_wl_53_42_t n_wl_54_42_t n_wl_55_42_t n_wl_56_42_t n_wl_57_42_t n_wl_58_42_t n_wl_59_42_t n_wl_60_42_t n_wl_61_42_t n_wl_62_42_t n_wl_63_42_t
+ n_wl_64_42_t n_wl_65_42_t n_wl_66_42_t n_wl_67_42_t n_wl_68_42_t n_wl_69_42_t n_wl_70_42_t n_wl_71_42_t n_wl_72_42_t n_wl_73_42_t n_wl_74_42_t n_wl_75_42_t n_wl_76_42_t n_wl_77_42_t n_wl_78_42_t n_wl_79_42_t
+ n_wl_80_42_t n_wl_81_42_t n_wl_82_42_t n_wl_83_42_t n_wl_84_42_t n_wl_85_42_t n_wl_86_42_t n_wl_87_42_t n_wl_88_42_t n_wl_89_42_t n_wl_90_42_t n_wl_91_42_t n_wl_92_42_t n_wl_93_42_t n_wl_94_42_t n_wl_95_42_t
+ n_wl_96_42_t n_wl_97_42_t n_wl_98_42_t n_wl_99_42_t n_wl_100_42_t n_wl_101_42_t n_wl_102_42_t n_wl_103_42_t n_wl_104_42_t n_wl_105_42_t n_wl_106_42_t n_wl_107_42_t n_wl_108_42_t n_wl_109_42_t n_wl_110_42_t n_wl_111_42_t
+ n_wl_112_42_t n_wl_113_42_t n_wl_114_42_t n_wl_115_42_t n_wl_116_42_t n_wl_117_42_t n_wl_118_42_t n_wl_119_42_t n_wl_120_42_t n_wl_121_42_t n_wl_122_42_t n_wl_123_42_t n_wl_124_42_t n_wl_125_42_t n_wl_126_42_t n_wl_127_42_t
+ n_wl_128_42_t n_wl_129_42_t n_wl_130_42_t n_wl_131_42_t n_wl_132_42_t n_wl_133_42_t n_wl_134_42_t n_wl_135_42_t n_wl_136_42_t n_wl_137_42_t n_wl_138_42_t n_wl_139_42_t n_wl_140_42_t n_wl_141_42_t n_wl_142_42_t n_wl_143_42_t
+ n_wl_144_42_t n_wl_145_42_t n_wl_146_42_t n_wl_147_42_t n_wl_148_42_t n_wl_149_42_t n_wl_150_42_t n_wl_151_42_t n_wl_152_42_t n_wl_153_42_t n_wl_154_42_t n_wl_155_42_t n_wl_156_42_t n_wl_157_42_t n_wl_158_42_t n_wl_159_42_t
+ n_wl_160_42_t n_wl_161_42_t n_wl_162_42_t n_wl_163_42_t n_wl_164_42_t n_wl_165_42_t n_wl_166_42_t n_wl_167_42_t n_wl_168_42_t n_wl_169_42_t n_wl_170_42_t n_wl_171_42_t n_wl_172_42_t n_wl_173_42_t n_wl_174_42_t n_wl_175_42_t
+ n_wl_176_42_t n_wl_177_42_t n_wl_178_42_t n_wl_179_42_t n_wl_180_42_t n_wl_181_42_t n_wl_182_42_t n_wl_183_42_t n_wl_184_42_t n_wl_185_42_t n_wl_186_42_t n_wl_187_42_t n_wl_188_42_t n_wl_189_42_t n_wl_190_42_t n_wl_191_42_t
+ n_wl_192_42_t n_wl_193_42_t n_wl_194_42_t n_wl_195_42_t n_wl_196_42_t n_wl_197_42_t n_wl_198_42_t n_wl_199_42_t n_wl_200_42_t n_wl_201_42_t n_wl_202_42_t n_wl_203_42_t n_wl_204_42_t n_wl_205_42_t n_wl_206_42_t n_wl_207_42_t
+ n_wl_208_42_t n_wl_209_42_t n_wl_210_42_t n_wl_211_42_t n_wl_212_42_t n_wl_213_42_t n_wl_214_42_t n_wl_215_42_t n_wl_216_42_t n_wl_217_42_t n_wl_218_42_t n_wl_219_42_t n_wl_220_42_t n_wl_221_42_t n_wl_222_42_t n_wl_223_42_t
+ n_wl_224_42_t n_wl_225_42_t n_wl_226_42_t n_wl_227_42_t n_wl_228_42_t n_wl_229_42_t n_wl_230_42_t n_wl_231_42_t n_wl_232_42_t n_wl_233_42_t n_wl_234_42_t n_wl_235_42_t n_wl_236_42_t n_wl_237_42_t n_wl_238_42_t n_wl_239_42_t
+ n_wl_240_42_t n_wl_241_42_t n_wl_242_42_t n_wl_243_42_t n_wl_244_42_t n_wl_245_42_t n_wl_246_42_t n_wl_247_42_t n_wl_248_42_t n_wl_249_42_t n_wl_250_42_t n_wl_251_42_t n_wl_252_42_t n_wl_253_42_t n_wl_254_42_t n_wl_255_42_t
+ blprechn_41 wd_41 wrena_41 wrenan_41 sae_41 dout_41
+ yseln_1_41 yseln_2_41 yseln_3_41 yseln_4_41 ysel_1_41 ysel_2_41 ysel_3_41 ysel_4_41
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_42_t n_wl_33_42_t n_wl_34_42_t n_wl_35_42_t n_wl_36_42_t n_wl_37_42_t n_wl_38_42_t n_wl_39_42_t n_wl_40_42_t n_wl_41_42_t n_wl_42_42_t n_wl_43_42_t n_wl_44_42_t n_wl_45_42_t n_wl_46_42_t n_wl_47_42_t
+ n_wl_48_42_t n_wl_49_42_t n_wl_50_42_t n_wl_51_42_t n_wl_52_42_t n_wl_53_42_t n_wl_54_42_t n_wl_55_42_t n_wl_56_42_t n_wl_57_42_t n_wl_58_42_t n_wl_59_42_t n_wl_60_42_t n_wl_61_42_t n_wl_62_42_t n_wl_63_42_t
+ n_wl_64_42_t n_wl_65_42_t n_wl_66_42_t n_wl_67_42_t n_wl_68_42_t n_wl_69_42_t n_wl_70_42_t n_wl_71_42_t n_wl_72_42_t n_wl_73_42_t n_wl_74_42_t n_wl_75_42_t n_wl_76_42_t n_wl_77_42_t n_wl_78_42_t n_wl_79_42_t
+ n_wl_80_42_t n_wl_81_42_t n_wl_82_42_t n_wl_83_42_t n_wl_84_42_t n_wl_85_42_t n_wl_86_42_t n_wl_87_42_t n_wl_88_42_t n_wl_89_42_t n_wl_90_42_t n_wl_91_42_t n_wl_92_42_t n_wl_93_42_t n_wl_94_42_t n_wl_95_42_t
+ n_wl_96_42_t n_wl_97_42_t n_wl_98_42_t n_wl_99_42_t n_wl_100_42_t n_wl_101_42_t n_wl_102_42_t n_wl_103_42_t n_wl_104_42_t n_wl_105_42_t n_wl_106_42_t n_wl_107_42_t n_wl_108_42_t n_wl_109_42_t n_wl_110_42_t n_wl_111_42_t
+ n_wl_112_42_t n_wl_113_42_t n_wl_114_42_t n_wl_115_42_t n_wl_116_42_t n_wl_117_42_t n_wl_118_42_t n_wl_119_42_t n_wl_120_42_t n_wl_121_42_t n_wl_122_42_t n_wl_123_42_t n_wl_124_42_t n_wl_125_42_t n_wl_126_42_t n_wl_127_42_t
+ n_wl_128_42_t n_wl_129_42_t n_wl_130_42_t n_wl_131_42_t n_wl_132_42_t n_wl_133_42_t n_wl_134_42_t n_wl_135_42_t n_wl_136_42_t n_wl_137_42_t n_wl_138_42_t n_wl_139_42_t n_wl_140_42_t n_wl_141_42_t n_wl_142_42_t n_wl_143_42_t
+ n_wl_144_42_t n_wl_145_42_t n_wl_146_42_t n_wl_147_42_t n_wl_148_42_t n_wl_149_42_t n_wl_150_42_t n_wl_151_42_t n_wl_152_42_t n_wl_153_42_t n_wl_154_42_t n_wl_155_42_t n_wl_156_42_t n_wl_157_42_t n_wl_158_42_t n_wl_159_42_t
+ n_wl_160_42_t n_wl_161_42_t n_wl_162_42_t n_wl_163_42_t n_wl_164_42_t n_wl_165_42_t n_wl_166_42_t n_wl_167_42_t n_wl_168_42_t n_wl_169_42_t n_wl_170_42_t n_wl_171_42_t n_wl_172_42_t n_wl_173_42_t n_wl_174_42_t n_wl_175_42_t
+ n_wl_176_42_t n_wl_177_42_t n_wl_178_42_t n_wl_179_42_t n_wl_180_42_t n_wl_181_42_t n_wl_182_42_t n_wl_183_42_t n_wl_184_42_t n_wl_185_42_t n_wl_186_42_t n_wl_187_42_t n_wl_188_42_t n_wl_189_42_t n_wl_190_42_t n_wl_191_42_t
+ n_wl_192_42_t n_wl_193_42_t n_wl_194_42_t n_wl_195_42_t n_wl_196_42_t n_wl_197_42_t n_wl_198_42_t n_wl_199_42_t n_wl_200_42_t n_wl_201_42_t n_wl_202_42_t n_wl_203_42_t n_wl_204_42_t n_wl_205_42_t n_wl_206_42_t n_wl_207_42_t
+ n_wl_208_42_t n_wl_209_42_t n_wl_210_42_t n_wl_211_42_t n_wl_212_42_t n_wl_213_42_t n_wl_214_42_t n_wl_215_42_t n_wl_216_42_t n_wl_217_42_t n_wl_218_42_t n_wl_219_42_t n_wl_220_42_t n_wl_221_42_t n_wl_222_42_t n_wl_223_42_t
+ n_wl_224_42_t n_wl_225_42_t n_wl_226_42_t n_wl_227_42_t n_wl_228_42_t n_wl_229_42_t n_wl_230_42_t n_wl_231_42_t n_wl_232_42_t n_wl_233_42_t n_wl_234_42_t n_wl_235_42_t n_wl_236_42_t n_wl_237_42_t n_wl_238_42_t n_wl_239_42_t
+ n_wl_240_42_t n_wl_241_42_t n_wl_242_42_t n_wl_243_42_t n_wl_244_42_t n_wl_245_42_t n_wl_246_42_t n_wl_247_42_t n_wl_248_42_t n_wl_249_42_t n_wl_250_42_t n_wl_251_42_t n_wl_252_42_t n_wl_253_42_t n_wl_254_42_t n_wl_255_42_t
+ n_wl_0_43_t n_wl_1_43_t n_wl_2_43_t n_wl_3_43_t n_wl_4_43_t n_wl_5_43_t n_wl_6_43_t n_wl_7_43_t n_wl_8_43_t n_wl_9_43_t n_wl_10_43_t n_wl_11_43_t n_wl_12_43_t n_wl_13_43_t n_wl_14_43_t n_wl_15_43_t
+ n_wl_16_43_t n_wl_17_43_t n_wl_18_43_t n_wl_19_43_t n_wl_20_43_t n_wl_21_43_t n_wl_22_43_t n_wl_23_43_t n_wl_24_43_t n_wl_25_43_t n_wl_26_43_t n_wl_27_43_t n_wl_28_43_t n_wl_29_43_t n_wl_30_43_t n_wl_31_43_t
+ n_wl_32_43_t n_wl_33_43_t n_wl_34_43_t n_wl_35_43_t n_wl_36_43_t n_wl_37_43_t n_wl_38_43_t n_wl_39_43_t n_wl_40_43_t n_wl_41_43_t n_wl_42_43_t n_wl_43_43_t n_wl_44_43_t n_wl_45_43_t n_wl_46_43_t n_wl_47_43_t
+ n_wl_48_43_t n_wl_49_43_t n_wl_50_43_t n_wl_51_43_t n_wl_52_43_t n_wl_53_43_t n_wl_54_43_t n_wl_55_43_t n_wl_56_43_t n_wl_57_43_t n_wl_58_43_t n_wl_59_43_t n_wl_60_43_t n_wl_61_43_t n_wl_62_43_t n_wl_63_43_t
+ n_wl_64_43_t n_wl_65_43_t n_wl_66_43_t n_wl_67_43_t n_wl_68_43_t n_wl_69_43_t n_wl_70_43_t n_wl_71_43_t n_wl_72_43_t n_wl_73_43_t n_wl_74_43_t n_wl_75_43_t n_wl_76_43_t n_wl_77_43_t n_wl_78_43_t n_wl_79_43_t
+ n_wl_80_43_t n_wl_81_43_t n_wl_82_43_t n_wl_83_43_t n_wl_84_43_t n_wl_85_43_t n_wl_86_43_t n_wl_87_43_t n_wl_88_43_t n_wl_89_43_t n_wl_90_43_t n_wl_91_43_t n_wl_92_43_t n_wl_93_43_t n_wl_94_43_t n_wl_95_43_t
+ n_wl_96_43_t n_wl_97_43_t n_wl_98_43_t n_wl_99_43_t n_wl_100_43_t n_wl_101_43_t n_wl_102_43_t n_wl_103_43_t n_wl_104_43_t n_wl_105_43_t n_wl_106_43_t n_wl_107_43_t n_wl_108_43_t n_wl_109_43_t n_wl_110_43_t n_wl_111_43_t
+ n_wl_112_43_t n_wl_113_43_t n_wl_114_43_t n_wl_115_43_t n_wl_116_43_t n_wl_117_43_t n_wl_118_43_t n_wl_119_43_t n_wl_120_43_t n_wl_121_43_t n_wl_122_43_t n_wl_123_43_t n_wl_124_43_t n_wl_125_43_t n_wl_126_43_t n_wl_127_43_t
+ n_wl_128_43_t n_wl_129_43_t n_wl_130_43_t n_wl_131_43_t n_wl_132_43_t n_wl_133_43_t n_wl_134_43_t n_wl_135_43_t n_wl_136_43_t n_wl_137_43_t n_wl_138_43_t n_wl_139_43_t n_wl_140_43_t n_wl_141_43_t n_wl_142_43_t n_wl_143_43_t
+ n_wl_144_43_t n_wl_145_43_t n_wl_146_43_t n_wl_147_43_t n_wl_148_43_t n_wl_149_43_t n_wl_150_43_t n_wl_151_43_t n_wl_152_43_t n_wl_153_43_t n_wl_154_43_t n_wl_155_43_t n_wl_156_43_t n_wl_157_43_t n_wl_158_43_t n_wl_159_43_t
+ n_wl_160_43_t n_wl_161_43_t n_wl_162_43_t n_wl_163_43_t n_wl_164_43_t n_wl_165_43_t n_wl_166_43_t n_wl_167_43_t n_wl_168_43_t n_wl_169_43_t n_wl_170_43_t n_wl_171_43_t n_wl_172_43_t n_wl_173_43_t n_wl_174_43_t n_wl_175_43_t
+ n_wl_176_43_t n_wl_177_43_t n_wl_178_43_t n_wl_179_43_t n_wl_180_43_t n_wl_181_43_t n_wl_182_43_t n_wl_183_43_t n_wl_184_43_t n_wl_185_43_t n_wl_186_43_t n_wl_187_43_t n_wl_188_43_t n_wl_189_43_t n_wl_190_43_t n_wl_191_43_t
+ n_wl_192_43_t n_wl_193_43_t n_wl_194_43_t n_wl_195_43_t n_wl_196_43_t n_wl_197_43_t n_wl_198_43_t n_wl_199_43_t n_wl_200_43_t n_wl_201_43_t n_wl_202_43_t n_wl_203_43_t n_wl_204_43_t n_wl_205_43_t n_wl_206_43_t n_wl_207_43_t
+ n_wl_208_43_t n_wl_209_43_t n_wl_210_43_t n_wl_211_43_t n_wl_212_43_t n_wl_213_43_t n_wl_214_43_t n_wl_215_43_t n_wl_216_43_t n_wl_217_43_t n_wl_218_43_t n_wl_219_43_t n_wl_220_43_t n_wl_221_43_t n_wl_222_43_t n_wl_223_43_t
+ n_wl_224_43_t n_wl_225_43_t n_wl_226_43_t n_wl_227_43_t n_wl_228_43_t n_wl_229_43_t n_wl_230_43_t n_wl_231_43_t n_wl_232_43_t n_wl_233_43_t n_wl_234_43_t n_wl_235_43_t n_wl_236_43_t n_wl_237_43_t n_wl_238_43_t n_wl_239_43_t
+ n_wl_240_43_t n_wl_241_43_t n_wl_242_43_t n_wl_243_43_t n_wl_244_43_t n_wl_245_43_t n_wl_246_43_t n_wl_247_43_t n_wl_248_43_t n_wl_249_43_t n_wl_250_43_t n_wl_251_43_t n_wl_252_43_t n_wl_253_43_t n_wl_254_43_t n_wl_255_43_t
+ blprechn_42 wd_42 wrena_42 wrenan_42 sae_42 dout_42
+ yseln_1_42 yseln_2_42 yseln_3_42 yseln_4_42 ysel_1_42 ysel_2_42 ysel_3_42 ysel_4_42
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_43_t n_wl_33_43_t n_wl_34_43_t n_wl_35_43_t n_wl_36_43_t n_wl_37_43_t n_wl_38_43_t n_wl_39_43_t n_wl_40_43_t n_wl_41_43_t n_wl_42_43_t n_wl_43_43_t n_wl_44_43_t n_wl_45_43_t n_wl_46_43_t n_wl_47_43_t
+ n_wl_48_43_t n_wl_49_43_t n_wl_50_43_t n_wl_51_43_t n_wl_52_43_t n_wl_53_43_t n_wl_54_43_t n_wl_55_43_t n_wl_56_43_t n_wl_57_43_t n_wl_58_43_t n_wl_59_43_t n_wl_60_43_t n_wl_61_43_t n_wl_62_43_t n_wl_63_43_t
+ n_wl_64_43_t n_wl_65_43_t n_wl_66_43_t n_wl_67_43_t n_wl_68_43_t n_wl_69_43_t n_wl_70_43_t n_wl_71_43_t n_wl_72_43_t n_wl_73_43_t n_wl_74_43_t n_wl_75_43_t n_wl_76_43_t n_wl_77_43_t n_wl_78_43_t n_wl_79_43_t
+ n_wl_80_43_t n_wl_81_43_t n_wl_82_43_t n_wl_83_43_t n_wl_84_43_t n_wl_85_43_t n_wl_86_43_t n_wl_87_43_t n_wl_88_43_t n_wl_89_43_t n_wl_90_43_t n_wl_91_43_t n_wl_92_43_t n_wl_93_43_t n_wl_94_43_t n_wl_95_43_t
+ n_wl_96_43_t n_wl_97_43_t n_wl_98_43_t n_wl_99_43_t n_wl_100_43_t n_wl_101_43_t n_wl_102_43_t n_wl_103_43_t n_wl_104_43_t n_wl_105_43_t n_wl_106_43_t n_wl_107_43_t n_wl_108_43_t n_wl_109_43_t n_wl_110_43_t n_wl_111_43_t
+ n_wl_112_43_t n_wl_113_43_t n_wl_114_43_t n_wl_115_43_t n_wl_116_43_t n_wl_117_43_t n_wl_118_43_t n_wl_119_43_t n_wl_120_43_t n_wl_121_43_t n_wl_122_43_t n_wl_123_43_t n_wl_124_43_t n_wl_125_43_t n_wl_126_43_t n_wl_127_43_t
+ n_wl_128_43_t n_wl_129_43_t n_wl_130_43_t n_wl_131_43_t n_wl_132_43_t n_wl_133_43_t n_wl_134_43_t n_wl_135_43_t n_wl_136_43_t n_wl_137_43_t n_wl_138_43_t n_wl_139_43_t n_wl_140_43_t n_wl_141_43_t n_wl_142_43_t n_wl_143_43_t
+ n_wl_144_43_t n_wl_145_43_t n_wl_146_43_t n_wl_147_43_t n_wl_148_43_t n_wl_149_43_t n_wl_150_43_t n_wl_151_43_t n_wl_152_43_t n_wl_153_43_t n_wl_154_43_t n_wl_155_43_t n_wl_156_43_t n_wl_157_43_t n_wl_158_43_t n_wl_159_43_t
+ n_wl_160_43_t n_wl_161_43_t n_wl_162_43_t n_wl_163_43_t n_wl_164_43_t n_wl_165_43_t n_wl_166_43_t n_wl_167_43_t n_wl_168_43_t n_wl_169_43_t n_wl_170_43_t n_wl_171_43_t n_wl_172_43_t n_wl_173_43_t n_wl_174_43_t n_wl_175_43_t
+ n_wl_176_43_t n_wl_177_43_t n_wl_178_43_t n_wl_179_43_t n_wl_180_43_t n_wl_181_43_t n_wl_182_43_t n_wl_183_43_t n_wl_184_43_t n_wl_185_43_t n_wl_186_43_t n_wl_187_43_t n_wl_188_43_t n_wl_189_43_t n_wl_190_43_t n_wl_191_43_t
+ n_wl_192_43_t n_wl_193_43_t n_wl_194_43_t n_wl_195_43_t n_wl_196_43_t n_wl_197_43_t n_wl_198_43_t n_wl_199_43_t n_wl_200_43_t n_wl_201_43_t n_wl_202_43_t n_wl_203_43_t n_wl_204_43_t n_wl_205_43_t n_wl_206_43_t n_wl_207_43_t
+ n_wl_208_43_t n_wl_209_43_t n_wl_210_43_t n_wl_211_43_t n_wl_212_43_t n_wl_213_43_t n_wl_214_43_t n_wl_215_43_t n_wl_216_43_t n_wl_217_43_t n_wl_218_43_t n_wl_219_43_t n_wl_220_43_t n_wl_221_43_t n_wl_222_43_t n_wl_223_43_t
+ n_wl_224_43_t n_wl_225_43_t n_wl_226_43_t n_wl_227_43_t n_wl_228_43_t n_wl_229_43_t n_wl_230_43_t n_wl_231_43_t n_wl_232_43_t n_wl_233_43_t n_wl_234_43_t n_wl_235_43_t n_wl_236_43_t n_wl_237_43_t n_wl_238_43_t n_wl_239_43_t
+ n_wl_240_43_t n_wl_241_43_t n_wl_242_43_t n_wl_243_43_t n_wl_244_43_t n_wl_245_43_t n_wl_246_43_t n_wl_247_43_t n_wl_248_43_t n_wl_249_43_t n_wl_250_43_t n_wl_251_43_t n_wl_252_43_t n_wl_253_43_t n_wl_254_43_t n_wl_255_43_t
+ n_wl_0_44_t n_wl_1_44_t n_wl_2_44_t n_wl_3_44_t n_wl_4_44_t n_wl_5_44_t n_wl_6_44_t n_wl_7_44_t n_wl_8_44_t n_wl_9_44_t n_wl_10_44_t n_wl_11_44_t n_wl_12_44_t n_wl_13_44_t n_wl_14_44_t n_wl_15_44_t
+ n_wl_16_44_t n_wl_17_44_t n_wl_18_44_t n_wl_19_44_t n_wl_20_44_t n_wl_21_44_t n_wl_22_44_t n_wl_23_44_t n_wl_24_44_t n_wl_25_44_t n_wl_26_44_t n_wl_27_44_t n_wl_28_44_t n_wl_29_44_t n_wl_30_44_t n_wl_31_44_t
+ n_wl_32_44_t n_wl_33_44_t n_wl_34_44_t n_wl_35_44_t n_wl_36_44_t n_wl_37_44_t n_wl_38_44_t n_wl_39_44_t n_wl_40_44_t n_wl_41_44_t n_wl_42_44_t n_wl_43_44_t n_wl_44_44_t n_wl_45_44_t n_wl_46_44_t n_wl_47_44_t
+ n_wl_48_44_t n_wl_49_44_t n_wl_50_44_t n_wl_51_44_t n_wl_52_44_t n_wl_53_44_t n_wl_54_44_t n_wl_55_44_t n_wl_56_44_t n_wl_57_44_t n_wl_58_44_t n_wl_59_44_t n_wl_60_44_t n_wl_61_44_t n_wl_62_44_t n_wl_63_44_t
+ n_wl_64_44_t n_wl_65_44_t n_wl_66_44_t n_wl_67_44_t n_wl_68_44_t n_wl_69_44_t n_wl_70_44_t n_wl_71_44_t n_wl_72_44_t n_wl_73_44_t n_wl_74_44_t n_wl_75_44_t n_wl_76_44_t n_wl_77_44_t n_wl_78_44_t n_wl_79_44_t
+ n_wl_80_44_t n_wl_81_44_t n_wl_82_44_t n_wl_83_44_t n_wl_84_44_t n_wl_85_44_t n_wl_86_44_t n_wl_87_44_t n_wl_88_44_t n_wl_89_44_t n_wl_90_44_t n_wl_91_44_t n_wl_92_44_t n_wl_93_44_t n_wl_94_44_t n_wl_95_44_t
+ n_wl_96_44_t n_wl_97_44_t n_wl_98_44_t n_wl_99_44_t n_wl_100_44_t n_wl_101_44_t n_wl_102_44_t n_wl_103_44_t n_wl_104_44_t n_wl_105_44_t n_wl_106_44_t n_wl_107_44_t n_wl_108_44_t n_wl_109_44_t n_wl_110_44_t n_wl_111_44_t
+ n_wl_112_44_t n_wl_113_44_t n_wl_114_44_t n_wl_115_44_t n_wl_116_44_t n_wl_117_44_t n_wl_118_44_t n_wl_119_44_t n_wl_120_44_t n_wl_121_44_t n_wl_122_44_t n_wl_123_44_t n_wl_124_44_t n_wl_125_44_t n_wl_126_44_t n_wl_127_44_t
+ n_wl_128_44_t n_wl_129_44_t n_wl_130_44_t n_wl_131_44_t n_wl_132_44_t n_wl_133_44_t n_wl_134_44_t n_wl_135_44_t n_wl_136_44_t n_wl_137_44_t n_wl_138_44_t n_wl_139_44_t n_wl_140_44_t n_wl_141_44_t n_wl_142_44_t n_wl_143_44_t
+ n_wl_144_44_t n_wl_145_44_t n_wl_146_44_t n_wl_147_44_t n_wl_148_44_t n_wl_149_44_t n_wl_150_44_t n_wl_151_44_t n_wl_152_44_t n_wl_153_44_t n_wl_154_44_t n_wl_155_44_t n_wl_156_44_t n_wl_157_44_t n_wl_158_44_t n_wl_159_44_t
+ n_wl_160_44_t n_wl_161_44_t n_wl_162_44_t n_wl_163_44_t n_wl_164_44_t n_wl_165_44_t n_wl_166_44_t n_wl_167_44_t n_wl_168_44_t n_wl_169_44_t n_wl_170_44_t n_wl_171_44_t n_wl_172_44_t n_wl_173_44_t n_wl_174_44_t n_wl_175_44_t
+ n_wl_176_44_t n_wl_177_44_t n_wl_178_44_t n_wl_179_44_t n_wl_180_44_t n_wl_181_44_t n_wl_182_44_t n_wl_183_44_t n_wl_184_44_t n_wl_185_44_t n_wl_186_44_t n_wl_187_44_t n_wl_188_44_t n_wl_189_44_t n_wl_190_44_t n_wl_191_44_t
+ n_wl_192_44_t n_wl_193_44_t n_wl_194_44_t n_wl_195_44_t n_wl_196_44_t n_wl_197_44_t n_wl_198_44_t n_wl_199_44_t n_wl_200_44_t n_wl_201_44_t n_wl_202_44_t n_wl_203_44_t n_wl_204_44_t n_wl_205_44_t n_wl_206_44_t n_wl_207_44_t
+ n_wl_208_44_t n_wl_209_44_t n_wl_210_44_t n_wl_211_44_t n_wl_212_44_t n_wl_213_44_t n_wl_214_44_t n_wl_215_44_t n_wl_216_44_t n_wl_217_44_t n_wl_218_44_t n_wl_219_44_t n_wl_220_44_t n_wl_221_44_t n_wl_222_44_t n_wl_223_44_t
+ n_wl_224_44_t n_wl_225_44_t n_wl_226_44_t n_wl_227_44_t n_wl_228_44_t n_wl_229_44_t n_wl_230_44_t n_wl_231_44_t n_wl_232_44_t n_wl_233_44_t n_wl_234_44_t n_wl_235_44_t n_wl_236_44_t n_wl_237_44_t n_wl_238_44_t n_wl_239_44_t
+ n_wl_240_44_t n_wl_241_44_t n_wl_242_44_t n_wl_243_44_t n_wl_244_44_t n_wl_245_44_t n_wl_246_44_t n_wl_247_44_t n_wl_248_44_t n_wl_249_44_t n_wl_250_44_t n_wl_251_44_t n_wl_252_44_t n_wl_253_44_t n_wl_254_44_t n_wl_255_44_t
+ blprechn_43 wd_43 wrena_43 wrenan_43 sae_43 dout_43
+ yseln_1_43 yseln_2_43 yseln_3_43 yseln_4_43 ysel_1_43 ysel_2_43 ysel_3_43 ysel_4_43
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_44_t n_wl_33_44_t n_wl_34_44_t n_wl_35_44_t n_wl_36_44_t n_wl_37_44_t n_wl_38_44_t n_wl_39_44_t n_wl_40_44_t n_wl_41_44_t n_wl_42_44_t n_wl_43_44_t n_wl_44_44_t n_wl_45_44_t n_wl_46_44_t n_wl_47_44_t
+ n_wl_48_44_t n_wl_49_44_t n_wl_50_44_t n_wl_51_44_t n_wl_52_44_t n_wl_53_44_t n_wl_54_44_t n_wl_55_44_t n_wl_56_44_t n_wl_57_44_t n_wl_58_44_t n_wl_59_44_t n_wl_60_44_t n_wl_61_44_t n_wl_62_44_t n_wl_63_44_t
+ n_wl_64_44_t n_wl_65_44_t n_wl_66_44_t n_wl_67_44_t n_wl_68_44_t n_wl_69_44_t n_wl_70_44_t n_wl_71_44_t n_wl_72_44_t n_wl_73_44_t n_wl_74_44_t n_wl_75_44_t n_wl_76_44_t n_wl_77_44_t n_wl_78_44_t n_wl_79_44_t
+ n_wl_80_44_t n_wl_81_44_t n_wl_82_44_t n_wl_83_44_t n_wl_84_44_t n_wl_85_44_t n_wl_86_44_t n_wl_87_44_t n_wl_88_44_t n_wl_89_44_t n_wl_90_44_t n_wl_91_44_t n_wl_92_44_t n_wl_93_44_t n_wl_94_44_t n_wl_95_44_t
+ n_wl_96_44_t n_wl_97_44_t n_wl_98_44_t n_wl_99_44_t n_wl_100_44_t n_wl_101_44_t n_wl_102_44_t n_wl_103_44_t n_wl_104_44_t n_wl_105_44_t n_wl_106_44_t n_wl_107_44_t n_wl_108_44_t n_wl_109_44_t n_wl_110_44_t n_wl_111_44_t
+ n_wl_112_44_t n_wl_113_44_t n_wl_114_44_t n_wl_115_44_t n_wl_116_44_t n_wl_117_44_t n_wl_118_44_t n_wl_119_44_t n_wl_120_44_t n_wl_121_44_t n_wl_122_44_t n_wl_123_44_t n_wl_124_44_t n_wl_125_44_t n_wl_126_44_t n_wl_127_44_t
+ n_wl_128_44_t n_wl_129_44_t n_wl_130_44_t n_wl_131_44_t n_wl_132_44_t n_wl_133_44_t n_wl_134_44_t n_wl_135_44_t n_wl_136_44_t n_wl_137_44_t n_wl_138_44_t n_wl_139_44_t n_wl_140_44_t n_wl_141_44_t n_wl_142_44_t n_wl_143_44_t
+ n_wl_144_44_t n_wl_145_44_t n_wl_146_44_t n_wl_147_44_t n_wl_148_44_t n_wl_149_44_t n_wl_150_44_t n_wl_151_44_t n_wl_152_44_t n_wl_153_44_t n_wl_154_44_t n_wl_155_44_t n_wl_156_44_t n_wl_157_44_t n_wl_158_44_t n_wl_159_44_t
+ n_wl_160_44_t n_wl_161_44_t n_wl_162_44_t n_wl_163_44_t n_wl_164_44_t n_wl_165_44_t n_wl_166_44_t n_wl_167_44_t n_wl_168_44_t n_wl_169_44_t n_wl_170_44_t n_wl_171_44_t n_wl_172_44_t n_wl_173_44_t n_wl_174_44_t n_wl_175_44_t
+ n_wl_176_44_t n_wl_177_44_t n_wl_178_44_t n_wl_179_44_t n_wl_180_44_t n_wl_181_44_t n_wl_182_44_t n_wl_183_44_t n_wl_184_44_t n_wl_185_44_t n_wl_186_44_t n_wl_187_44_t n_wl_188_44_t n_wl_189_44_t n_wl_190_44_t n_wl_191_44_t
+ n_wl_192_44_t n_wl_193_44_t n_wl_194_44_t n_wl_195_44_t n_wl_196_44_t n_wl_197_44_t n_wl_198_44_t n_wl_199_44_t n_wl_200_44_t n_wl_201_44_t n_wl_202_44_t n_wl_203_44_t n_wl_204_44_t n_wl_205_44_t n_wl_206_44_t n_wl_207_44_t
+ n_wl_208_44_t n_wl_209_44_t n_wl_210_44_t n_wl_211_44_t n_wl_212_44_t n_wl_213_44_t n_wl_214_44_t n_wl_215_44_t n_wl_216_44_t n_wl_217_44_t n_wl_218_44_t n_wl_219_44_t n_wl_220_44_t n_wl_221_44_t n_wl_222_44_t n_wl_223_44_t
+ n_wl_224_44_t n_wl_225_44_t n_wl_226_44_t n_wl_227_44_t n_wl_228_44_t n_wl_229_44_t n_wl_230_44_t n_wl_231_44_t n_wl_232_44_t n_wl_233_44_t n_wl_234_44_t n_wl_235_44_t n_wl_236_44_t n_wl_237_44_t n_wl_238_44_t n_wl_239_44_t
+ n_wl_240_44_t n_wl_241_44_t n_wl_242_44_t n_wl_243_44_t n_wl_244_44_t n_wl_245_44_t n_wl_246_44_t n_wl_247_44_t n_wl_248_44_t n_wl_249_44_t n_wl_250_44_t n_wl_251_44_t n_wl_252_44_t n_wl_253_44_t n_wl_254_44_t n_wl_255_44_t
+ n_wl_0_45_t n_wl_1_45_t n_wl_2_45_t n_wl_3_45_t n_wl_4_45_t n_wl_5_45_t n_wl_6_45_t n_wl_7_45_t n_wl_8_45_t n_wl_9_45_t n_wl_10_45_t n_wl_11_45_t n_wl_12_45_t n_wl_13_45_t n_wl_14_45_t n_wl_15_45_t
+ n_wl_16_45_t n_wl_17_45_t n_wl_18_45_t n_wl_19_45_t n_wl_20_45_t n_wl_21_45_t n_wl_22_45_t n_wl_23_45_t n_wl_24_45_t n_wl_25_45_t n_wl_26_45_t n_wl_27_45_t n_wl_28_45_t n_wl_29_45_t n_wl_30_45_t n_wl_31_45_t
+ n_wl_32_45_t n_wl_33_45_t n_wl_34_45_t n_wl_35_45_t n_wl_36_45_t n_wl_37_45_t n_wl_38_45_t n_wl_39_45_t n_wl_40_45_t n_wl_41_45_t n_wl_42_45_t n_wl_43_45_t n_wl_44_45_t n_wl_45_45_t n_wl_46_45_t n_wl_47_45_t
+ n_wl_48_45_t n_wl_49_45_t n_wl_50_45_t n_wl_51_45_t n_wl_52_45_t n_wl_53_45_t n_wl_54_45_t n_wl_55_45_t n_wl_56_45_t n_wl_57_45_t n_wl_58_45_t n_wl_59_45_t n_wl_60_45_t n_wl_61_45_t n_wl_62_45_t n_wl_63_45_t
+ n_wl_64_45_t n_wl_65_45_t n_wl_66_45_t n_wl_67_45_t n_wl_68_45_t n_wl_69_45_t n_wl_70_45_t n_wl_71_45_t n_wl_72_45_t n_wl_73_45_t n_wl_74_45_t n_wl_75_45_t n_wl_76_45_t n_wl_77_45_t n_wl_78_45_t n_wl_79_45_t
+ n_wl_80_45_t n_wl_81_45_t n_wl_82_45_t n_wl_83_45_t n_wl_84_45_t n_wl_85_45_t n_wl_86_45_t n_wl_87_45_t n_wl_88_45_t n_wl_89_45_t n_wl_90_45_t n_wl_91_45_t n_wl_92_45_t n_wl_93_45_t n_wl_94_45_t n_wl_95_45_t
+ n_wl_96_45_t n_wl_97_45_t n_wl_98_45_t n_wl_99_45_t n_wl_100_45_t n_wl_101_45_t n_wl_102_45_t n_wl_103_45_t n_wl_104_45_t n_wl_105_45_t n_wl_106_45_t n_wl_107_45_t n_wl_108_45_t n_wl_109_45_t n_wl_110_45_t n_wl_111_45_t
+ n_wl_112_45_t n_wl_113_45_t n_wl_114_45_t n_wl_115_45_t n_wl_116_45_t n_wl_117_45_t n_wl_118_45_t n_wl_119_45_t n_wl_120_45_t n_wl_121_45_t n_wl_122_45_t n_wl_123_45_t n_wl_124_45_t n_wl_125_45_t n_wl_126_45_t n_wl_127_45_t
+ n_wl_128_45_t n_wl_129_45_t n_wl_130_45_t n_wl_131_45_t n_wl_132_45_t n_wl_133_45_t n_wl_134_45_t n_wl_135_45_t n_wl_136_45_t n_wl_137_45_t n_wl_138_45_t n_wl_139_45_t n_wl_140_45_t n_wl_141_45_t n_wl_142_45_t n_wl_143_45_t
+ n_wl_144_45_t n_wl_145_45_t n_wl_146_45_t n_wl_147_45_t n_wl_148_45_t n_wl_149_45_t n_wl_150_45_t n_wl_151_45_t n_wl_152_45_t n_wl_153_45_t n_wl_154_45_t n_wl_155_45_t n_wl_156_45_t n_wl_157_45_t n_wl_158_45_t n_wl_159_45_t
+ n_wl_160_45_t n_wl_161_45_t n_wl_162_45_t n_wl_163_45_t n_wl_164_45_t n_wl_165_45_t n_wl_166_45_t n_wl_167_45_t n_wl_168_45_t n_wl_169_45_t n_wl_170_45_t n_wl_171_45_t n_wl_172_45_t n_wl_173_45_t n_wl_174_45_t n_wl_175_45_t
+ n_wl_176_45_t n_wl_177_45_t n_wl_178_45_t n_wl_179_45_t n_wl_180_45_t n_wl_181_45_t n_wl_182_45_t n_wl_183_45_t n_wl_184_45_t n_wl_185_45_t n_wl_186_45_t n_wl_187_45_t n_wl_188_45_t n_wl_189_45_t n_wl_190_45_t n_wl_191_45_t
+ n_wl_192_45_t n_wl_193_45_t n_wl_194_45_t n_wl_195_45_t n_wl_196_45_t n_wl_197_45_t n_wl_198_45_t n_wl_199_45_t n_wl_200_45_t n_wl_201_45_t n_wl_202_45_t n_wl_203_45_t n_wl_204_45_t n_wl_205_45_t n_wl_206_45_t n_wl_207_45_t
+ n_wl_208_45_t n_wl_209_45_t n_wl_210_45_t n_wl_211_45_t n_wl_212_45_t n_wl_213_45_t n_wl_214_45_t n_wl_215_45_t n_wl_216_45_t n_wl_217_45_t n_wl_218_45_t n_wl_219_45_t n_wl_220_45_t n_wl_221_45_t n_wl_222_45_t n_wl_223_45_t
+ n_wl_224_45_t n_wl_225_45_t n_wl_226_45_t n_wl_227_45_t n_wl_228_45_t n_wl_229_45_t n_wl_230_45_t n_wl_231_45_t n_wl_232_45_t n_wl_233_45_t n_wl_234_45_t n_wl_235_45_t n_wl_236_45_t n_wl_237_45_t n_wl_238_45_t n_wl_239_45_t
+ n_wl_240_45_t n_wl_241_45_t n_wl_242_45_t n_wl_243_45_t n_wl_244_45_t n_wl_245_45_t n_wl_246_45_t n_wl_247_45_t n_wl_248_45_t n_wl_249_45_t n_wl_250_45_t n_wl_251_45_t n_wl_252_45_t n_wl_253_45_t n_wl_254_45_t n_wl_255_45_t
+ blprechn_44 wd_44 wrena_44 wrenan_44 sae_44 dout_44
+ yseln_1_44 yseln_2_44 yseln_3_44 yseln_4_44 ysel_1_44 ysel_2_44 ysel_3_44 ysel_4_44
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_45_t n_wl_33_45_t n_wl_34_45_t n_wl_35_45_t n_wl_36_45_t n_wl_37_45_t n_wl_38_45_t n_wl_39_45_t n_wl_40_45_t n_wl_41_45_t n_wl_42_45_t n_wl_43_45_t n_wl_44_45_t n_wl_45_45_t n_wl_46_45_t n_wl_47_45_t
+ n_wl_48_45_t n_wl_49_45_t n_wl_50_45_t n_wl_51_45_t n_wl_52_45_t n_wl_53_45_t n_wl_54_45_t n_wl_55_45_t n_wl_56_45_t n_wl_57_45_t n_wl_58_45_t n_wl_59_45_t n_wl_60_45_t n_wl_61_45_t n_wl_62_45_t n_wl_63_45_t
+ n_wl_64_45_t n_wl_65_45_t n_wl_66_45_t n_wl_67_45_t n_wl_68_45_t n_wl_69_45_t n_wl_70_45_t n_wl_71_45_t n_wl_72_45_t n_wl_73_45_t n_wl_74_45_t n_wl_75_45_t n_wl_76_45_t n_wl_77_45_t n_wl_78_45_t n_wl_79_45_t
+ n_wl_80_45_t n_wl_81_45_t n_wl_82_45_t n_wl_83_45_t n_wl_84_45_t n_wl_85_45_t n_wl_86_45_t n_wl_87_45_t n_wl_88_45_t n_wl_89_45_t n_wl_90_45_t n_wl_91_45_t n_wl_92_45_t n_wl_93_45_t n_wl_94_45_t n_wl_95_45_t
+ n_wl_96_45_t n_wl_97_45_t n_wl_98_45_t n_wl_99_45_t n_wl_100_45_t n_wl_101_45_t n_wl_102_45_t n_wl_103_45_t n_wl_104_45_t n_wl_105_45_t n_wl_106_45_t n_wl_107_45_t n_wl_108_45_t n_wl_109_45_t n_wl_110_45_t n_wl_111_45_t
+ n_wl_112_45_t n_wl_113_45_t n_wl_114_45_t n_wl_115_45_t n_wl_116_45_t n_wl_117_45_t n_wl_118_45_t n_wl_119_45_t n_wl_120_45_t n_wl_121_45_t n_wl_122_45_t n_wl_123_45_t n_wl_124_45_t n_wl_125_45_t n_wl_126_45_t n_wl_127_45_t
+ n_wl_128_45_t n_wl_129_45_t n_wl_130_45_t n_wl_131_45_t n_wl_132_45_t n_wl_133_45_t n_wl_134_45_t n_wl_135_45_t n_wl_136_45_t n_wl_137_45_t n_wl_138_45_t n_wl_139_45_t n_wl_140_45_t n_wl_141_45_t n_wl_142_45_t n_wl_143_45_t
+ n_wl_144_45_t n_wl_145_45_t n_wl_146_45_t n_wl_147_45_t n_wl_148_45_t n_wl_149_45_t n_wl_150_45_t n_wl_151_45_t n_wl_152_45_t n_wl_153_45_t n_wl_154_45_t n_wl_155_45_t n_wl_156_45_t n_wl_157_45_t n_wl_158_45_t n_wl_159_45_t
+ n_wl_160_45_t n_wl_161_45_t n_wl_162_45_t n_wl_163_45_t n_wl_164_45_t n_wl_165_45_t n_wl_166_45_t n_wl_167_45_t n_wl_168_45_t n_wl_169_45_t n_wl_170_45_t n_wl_171_45_t n_wl_172_45_t n_wl_173_45_t n_wl_174_45_t n_wl_175_45_t
+ n_wl_176_45_t n_wl_177_45_t n_wl_178_45_t n_wl_179_45_t n_wl_180_45_t n_wl_181_45_t n_wl_182_45_t n_wl_183_45_t n_wl_184_45_t n_wl_185_45_t n_wl_186_45_t n_wl_187_45_t n_wl_188_45_t n_wl_189_45_t n_wl_190_45_t n_wl_191_45_t
+ n_wl_192_45_t n_wl_193_45_t n_wl_194_45_t n_wl_195_45_t n_wl_196_45_t n_wl_197_45_t n_wl_198_45_t n_wl_199_45_t n_wl_200_45_t n_wl_201_45_t n_wl_202_45_t n_wl_203_45_t n_wl_204_45_t n_wl_205_45_t n_wl_206_45_t n_wl_207_45_t
+ n_wl_208_45_t n_wl_209_45_t n_wl_210_45_t n_wl_211_45_t n_wl_212_45_t n_wl_213_45_t n_wl_214_45_t n_wl_215_45_t n_wl_216_45_t n_wl_217_45_t n_wl_218_45_t n_wl_219_45_t n_wl_220_45_t n_wl_221_45_t n_wl_222_45_t n_wl_223_45_t
+ n_wl_224_45_t n_wl_225_45_t n_wl_226_45_t n_wl_227_45_t n_wl_228_45_t n_wl_229_45_t n_wl_230_45_t n_wl_231_45_t n_wl_232_45_t n_wl_233_45_t n_wl_234_45_t n_wl_235_45_t n_wl_236_45_t n_wl_237_45_t n_wl_238_45_t n_wl_239_45_t
+ n_wl_240_45_t n_wl_241_45_t n_wl_242_45_t n_wl_243_45_t n_wl_244_45_t n_wl_245_45_t n_wl_246_45_t n_wl_247_45_t n_wl_248_45_t n_wl_249_45_t n_wl_250_45_t n_wl_251_45_t n_wl_252_45_t n_wl_253_45_t n_wl_254_45_t n_wl_255_45_t
+ n_wl_0_46_t n_wl_1_46_t n_wl_2_46_t n_wl_3_46_t n_wl_4_46_t n_wl_5_46_t n_wl_6_46_t n_wl_7_46_t n_wl_8_46_t n_wl_9_46_t n_wl_10_46_t n_wl_11_46_t n_wl_12_46_t n_wl_13_46_t n_wl_14_46_t n_wl_15_46_t
+ n_wl_16_46_t n_wl_17_46_t n_wl_18_46_t n_wl_19_46_t n_wl_20_46_t n_wl_21_46_t n_wl_22_46_t n_wl_23_46_t n_wl_24_46_t n_wl_25_46_t n_wl_26_46_t n_wl_27_46_t n_wl_28_46_t n_wl_29_46_t n_wl_30_46_t n_wl_31_46_t
+ n_wl_32_46_t n_wl_33_46_t n_wl_34_46_t n_wl_35_46_t n_wl_36_46_t n_wl_37_46_t n_wl_38_46_t n_wl_39_46_t n_wl_40_46_t n_wl_41_46_t n_wl_42_46_t n_wl_43_46_t n_wl_44_46_t n_wl_45_46_t n_wl_46_46_t n_wl_47_46_t
+ n_wl_48_46_t n_wl_49_46_t n_wl_50_46_t n_wl_51_46_t n_wl_52_46_t n_wl_53_46_t n_wl_54_46_t n_wl_55_46_t n_wl_56_46_t n_wl_57_46_t n_wl_58_46_t n_wl_59_46_t n_wl_60_46_t n_wl_61_46_t n_wl_62_46_t n_wl_63_46_t
+ n_wl_64_46_t n_wl_65_46_t n_wl_66_46_t n_wl_67_46_t n_wl_68_46_t n_wl_69_46_t n_wl_70_46_t n_wl_71_46_t n_wl_72_46_t n_wl_73_46_t n_wl_74_46_t n_wl_75_46_t n_wl_76_46_t n_wl_77_46_t n_wl_78_46_t n_wl_79_46_t
+ n_wl_80_46_t n_wl_81_46_t n_wl_82_46_t n_wl_83_46_t n_wl_84_46_t n_wl_85_46_t n_wl_86_46_t n_wl_87_46_t n_wl_88_46_t n_wl_89_46_t n_wl_90_46_t n_wl_91_46_t n_wl_92_46_t n_wl_93_46_t n_wl_94_46_t n_wl_95_46_t
+ n_wl_96_46_t n_wl_97_46_t n_wl_98_46_t n_wl_99_46_t n_wl_100_46_t n_wl_101_46_t n_wl_102_46_t n_wl_103_46_t n_wl_104_46_t n_wl_105_46_t n_wl_106_46_t n_wl_107_46_t n_wl_108_46_t n_wl_109_46_t n_wl_110_46_t n_wl_111_46_t
+ n_wl_112_46_t n_wl_113_46_t n_wl_114_46_t n_wl_115_46_t n_wl_116_46_t n_wl_117_46_t n_wl_118_46_t n_wl_119_46_t n_wl_120_46_t n_wl_121_46_t n_wl_122_46_t n_wl_123_46_t n_wl_124_46_t n_wl_125_46_t n_wl_126_46_t n_wl_127_46_t
+ n_wl_128_46_t n_wl_129_46_t n_wl_130_46_t n_wl_131_46_t n_wl_132_46_t n_wl_133_46_t n_wl_134_46_t n_wl_135_46_t n_wl_136_46_t n_wl_137_46_t n_wl_138_46_t n_wl_139_46_t n_wl_140_46_t n_wl_141_46_t n_wl_142_46_t n_wl_143_46_t
+ n_wl_144_46_t n_wl_145_46_t n_wl_146_46_t n_wl_147_46_t n_wl_148_46_t n_wl_149_46_t n_wl_150_46_t n_wl_151_46_t n_wl_152_46_t n_wl_153_46_t n_wl_154_46_t n_wl_155_46_t n_wl_156_46_t n_wl_157_46_t n_wl_158_46_t n_wl_159_46_t
+ n_wl_160_46_t n_wl_161_46_t n_wl_162_46_t n_wl_163_46_t n_wl_164_46_t n_wl_165_46_t n_wl_166_46_t n_wl_167_46_t n_wl_168_46_t n_wl_169_46_t n_wl_170_46_t n_wl_171_46_t n_wl_172_46_t n_wl_173_46_t n_wl_174_46_t n_wl_175_46_t
+ n_wl_176_46_t n_wl_177_46_t n_wl_178_46_t n_wl_179_46_t n_wl_180_46_t n_wl_181_46_t n_wl_182_46_t n_wl_183_46_t n_wl_184_46_t n_wl_185_46_t n_wl_186_46_t n_wl_187_46_t n_wl_188_46_t n_wl_189_46_t n_wl_190_46_t n_wl_191_46_t
+ n_wl_192_46_t n_wl_193_46_t n_wl_194_46_t n_wl_195_46_t n_wl_196_46_t n_wl_197_46_t n_wl_198_46_t n_wl_199_46_t n_wl_200_46_t n_wl_201_46_t n_wl_202_46_t n_wl_203_46_t n_wl_204_46_t n_wl_205_46_t n_wl_206_46_t n_wl_207_46_t
+ n_wl_208_46_t n_wl_209_46_t n_wl_210_46_t n_wl_211_46_t n_wl_212_46_t n_wl_213_46_t n_wl_214_46_t n_wl_215_46_t n_wl_216_46_t n_wl_217_46_t n_wl_218_46_t n_wl_219_46_t n_wl_220_46_t n_wl_221_46_t n_wl_222_46_t n_wl_223_46_t
+ n_wl_224_46_t n_wl_225_46_t n_wl_226_46_t n_wl_227_46_t n_wl_228_46_t n_wl_229_46_t n_wl_230_46_t n_wl_231_46_t n_wl_232_46_t n_wl_233_46_t n_wl_234_46_t n_wl_235_46_t n_wl_236_46_t n_wl_237_46_t n_wl_238_46_t n_wl_239_46_t
+ n_wl_240_46_t n_wl_241_46_t n_wl_242_46_t n_wl_243_46_t n_wl_244_46_t n_wl_245_46_t n_wl_246_46_t n_wl_247_46_t n_wl_248_46_t n_wl_249_46_t n_wl_250_46_t n_wl_251_46_t n_wl_252_46_t n_wl_253_46_t n_wl_254_46_t n_wl_255_46_t
+ blprechn_45 wd_45 wrena_45 wrenan_45 sae_45 dout_45
+ yseln_1_45 yseln_2_45 yseln_3_45 yseln_4_45 ysel_1_45 ysel_2_45 ysel_3_45 ysel_4_45
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_46_t n_wl_33_46_t n_wl_34_46_t n_wl_35_46_t n_wl_36_46_t n_wl_37_46_t n_wl_38_46_t n_wl_39_46_t n_wl_40_46_t n_wl_41_46_t n_wl_42_46_t n_wl_43_46_t n_wl_44_46_t n_wl_45_46_t n_wl_46_46_t n_wl_47_46_t
+ n_wl_48_46_t n_wl_49_46_t n_wl_50_46_t n_wl_51_46_t n_wl_52_46_t n_wl_53_46_t n_wl_54_46_t n_wl_55_46_t n_wl_56_46_t n_wl_57_46_t n_wl_58_46_t n_wl_59_46_t n_wl_60_46_t n_wl_61_46_t n_wl_62_46_t n_wl_63_46_t
+ n_wl_64_46_t n_wl_65_46_t n_wl_66_46_t n_wl_67_46_t n_wl_68_46_t n_wl_69_46_t n_wl_70_46_t n_wl_71_46_t n_wl_72_46_t n_wl_73_46_t n_wl_74_46_t n_wl_75_46_t n_wl_76_46_t n_wl_77_46_t n_wl_78_46_t n_wl_79_46_t
+ n_wl_80_46_t n_wl_81_46_t n_wl_82_46_t n_wl_83_46_t n_wl_84_46_t n_wl_85_46_t n_wl_86_46_t n_wl_87_46_t n_wl_88_46_t n_wl_89_46_t n_wl_90_46_t n_wl_91_46_t n_wl_92_46_t n_wl_93_46_t n_wl_94_46_t n_wl_95_46_t
+ n_wl_96_46_t n_wl_97_46_t n_wl_98_46_t n_wl_99_46_t n_wl_100_46_t n_wl_101_46_t n_wl_102_46_t n_wl_103_46_t n_wl_104_46_t n_wl_105_46_t n_wl_106_46_t n_wl_107_46_t n_wl_108_46_t n_wl_109_46_t n_wl_110_46_t n_wl_111_46_t
+ n_wl_112_46_t n_wl_113_46_t n_wl_114_46_t n_wl_115_46_t n_wl_116_46_t n_wl_117_46_t n_wl_118_46_t n_wl_119_46_t n_wl_120_46_t n_wl_121_46_t n_wl_122_46_t n_wl_123_46_t n_wl_124_46_t n_wl_125_46_t n_wl_126_46_t n_wl_127_46_t
+ n_wl_128_46_t n_wl_129_46_t n_wl_130_46_t n_wl_131_46_t n_wl_132_46_t n_wl_133_46_t n_wl_134_46_t n_wl_135_46_t n_wl_136_46_t n_wl_137_46_t n_wl_138_46_t n_wl_139_46_t n_wl_140_46_t n_wl_141_46_t n_wl_142_46_t n_wl_143_46_t
+ n_wl_144_46_t n_wl_145_46_t n_wl_146_46_t n_wl_147_46_t n_wl_148_46_t n_wl_149_46_t n_wl_150_46_t n_wl_151_46_t n_wl_152_46_t n_wl_153_46_t n_wl_154_46_t n_wl_155_46_t n_wl_156_46_t n_wl_157_46_t n_wl_158_46_t n_wl_159_46_t
+ n_wl_160_46_t n_wl_161_46_t n_wl_162_46_t n_wl_163_46_t n_wl_164_46_t n_wl_165_46_t n_wl_166_46_t n_wl_167_46_t n_wl_168_46_t n_wl_169_46_t n_wl_170_46_t n_wl_171_46_t n_wl_172_46_t n_wl_173_46_t n_wl_174_46_t n_wl_175_46_t
+ n_wl_176_46_t n_wl_177_46_t n_wl_178_46_t n_wl_179_46_t n_wl_180_46_t n_wl_181_46_t n_wl_182_46_t n_wl_183_46_t n_wl_184_46_t n_wl_185_46_t n_wl_186_46_t n_wl_187_46_t n_wl_188_46_t n_wl_189_46_t n_wl_190_46_t n_wl_191_46_t
+ n_wl_192_46_t n_wl_193_46_t n_wl_194_46_t n_wl_195_46_t n_wl_196_46_t n_wl_197_46_t n_wl_198_46_t n_wl_199_46_t n_wl_200_46_t n_wl_201_46_t n_wl_202_46_t n_wl_203_46_t n_wl_204_46_t n_wl_205_46_t n_wl_206_46_t n_wl_207_46_t
+ n_wl_208_46_t n_wl_209_46_t n_wl_210_46_t n_wl_211_46_t n_wl_212_46_t n_wl_213_46_t n_wl_214_46_t n_wl_215_46_t n_wl_216_46_t n_wl_217_46_t n_wl_218_46_t n_wl_219_46_t n_wl_220_46_t n_wl_221_46_t n_wl_222_46_t n_wl_223_46_t
+ n_wl_224_46_t n_wl_225_46_t n_wl_226_46_t n_wl_227_46_t n_wl_228_46_t n_wl_229_46_t n_wl_230_46_t n_wl_231_46_t n_wl_232_46_t n_wl_233_46_t n_wl_234_46_t n_wl_235_46_t n_wl_236_46_t n_wl_237_46_t n_wl_238_46_t n_wl_239_46_t
+ n_wl_240_46_t n_wl_241_46_t n_wl_242_46_t n_wl_243_46_t n_wl_244_46_t n_wl_245_46_t n_wl_246_46_t n_wl_247_46_t n_wl_248_46_t n_wl_249_46_t n_wl_250_46_t n_wl_251_46_t n_wl_252_46_t n_wl_253_46_t n_wl_254_46_t n_wl_255_46_t
+ n_wl_0_47_t n_wl_1_47_t n_wl_2_47_t n_wl_3_47_t n_wl_4_47_t n_wl_5_47_t n_wl_6_47_t n_wl_7_47_t n_wl_8_47_t n_wl_9_47_t n_wl_10_47_t n_wl_11_47_t n_wl_12_47_t n_wl_13_47_t n_wl_14_47_t n_wl_15_47_t
+ n_wl_16_47_t n_wl_17_47_t n_wl_18_47_t n_wl_19_47_t n_wl_20_47_t n_wl_21_47_t n_wl_22_47_t n_wl_23_47_t n_wl_24_47_t n_wl_25_47_t n_wl_26_47_t n_wl_27_47_t n_wl_28_47_t n_wl_29_47_t n_wl_30_47_t n_wl_31_47_t
+ n_wl_32_47_t n_wl_33_47_t n_wl_34_47_t n_wl_35_47_t n_wl_36_47_t n_wl_37_47_t n_wl_38_47_t n_wl_39_47_t n_wl_40_47_t n_wl_41_47_t n_wl_42_47_t n_wl_43_47_t n_wl_44_47_t n_wl_45_47_t n_wl_46_47_t n_wl_47_47_t
+ n_wl_48_47_t n_wl_49_47_t n_wl_50_47_t n_wl_51_47_t n_wl_52_47_t n_wl_53_47_t n_wl_54_47_t n_wl_55_47_t n_wl_56_47_t n_wl_57_47_t n_wl_58_47_t n_wl_59_47_t n_wl_60_47_t n_wl_61_47_t n_wl_62_47_t n_wl_63_47_t
+ n_wl_64_47_t n_wl_65_47_t n_wl_66_47_t n_wl_67_47_t n_wl_68_47_t n_wl_69_47_t n_wl_70_47_t n_wl_71_47_t n_wl_72_47_t n_wl_73_47_t n_wl_74_47_t n_wl_75_47_t n_wl_76_47_t n_wl_77_47_t n_wl_78_47_t n_wl_79_47_t
+ n_wl_80_47_t n_wl_81_47_t n_wl_82_47_t n_wl_83_47_t n_wl_84_47_t n_wl_85_47_t n_wl_86_47_t n_wl_87_47_t n_wl_88_47_t n_wl_89_47_t n_wl_90_47_t n_wl_91_47_t n_wl_92_47_t n_wl_93_47_t n_wl_94_47_t n_wl_95_47_t
+ n_wl_96_47_t n_wl_97_47_t n_wl_98_47_t n_wl_99_47_t n_wl_100_47_t n_wl_101_47_t n_wl_102_47_t n_wl_103_47_t n_wl_104_47_t n_wl_105_47_t n_wl_106_47_t n_wl_107_47_t n_wl_108_47_t n_wl_109_47_t n_wl_110_47_t n_wl_111_47_t
+ n_wl_112_47_t n_wl_113_47_t n_wl_114_47_t n_wl_115_47_t n_wl_116_47_t n_wl_117_47_t n_wl_118_47_t n_wl_119_47_t n_wl_120_47_t n_wl_121_47_t n_wl_122_47_t n_wl_123_47_t n_wl_124_47_t n_wl_125_47_t n_wl_126_47_t n_wl_127_47_t
+ n_wl_128_47_t n_wl_129_47_t n_wl_130_47_t n_wl_131_47_t n_wl_132_47_t n_wl_133_47_t n_wl_134_47_t n_wl_135_47_t n_wl_136_47_t n_wl_137_47_t n_wl_138_47_t n_wl_139_47_t n_wl_140_47_t n_wl_141_47_t n_wl_142_47_t n_wl_143_47_t
+ n_wl_144_47_t n_wl_145_47_t n_wl_146_47_t n_wl_147_47_t n_wl_148_47_t n_wl_149_47_t n_wl_150_47_t n_wl_151_47_t n_wl_152_47_t n_wl_153_47_t n_wl_154_47_t n_wl_155_47_t n_wl_156_47_t n_wl_157_47_t n_wl_158_47_t n_wl_159_47_t
+ n_wl_160_47_t n_wl_161_47_t n_wl_162_47_t n_wl_163_47_t n_wl_164_47_t n_wl_165_47_t n_wl_166_47_t n_wl_167_47_t n_wl_168_47_t n_wl_169_47_t n_wl_170_47_t n_wl_171_47_t n_wl_172_47_t n_wl_173_47_t n_wl_174_47_t n_wl_175_47_t
+ n_wl_176_47_t n_wl_177_47_t n_wl_178_47_t n_wl_179_47_t n_wl_180_47_t n_wl_181_47_t n_wl_182_47_t n_wl_183_47_t n_wl_184_47_t n_wl_185_47_t n_wl_186_47_t n_wl_187_47_t n_wl_188_47_t n_wl_189_47_t n_wl_190_47_t n_wl_191_47_t
+ n_wl_192_47_t n_wl_193_47_t n_wl_194_47_t n_wl_195_47_t n_wl_196_47_t n_wl_197_47_t n_wl_198_47_t n_wl_199_47_t n_wl_200_47_t n_wl_201_47_t n_wl_202_47_t n_wl_203_47_t n_wl_204_47_t n_wl_205_47_t n_wl_206_47_t n_wl_207_47_t
+ n_wl_208_47_t n_wl_209_47_t n_wl_210_47_t n_wl_211_47_t n_wl_212_47_t n_wl_213_47_t n_wl_214_47_t n_wl_215_47_t n_wl_216_47_t n_wl_217_47_t n_wl_218_47_t n_wl_219_47_t n_wl_220_47_t n_wl_221_47_t n_wl_222_47_t n_wl_223_47_t
+ n_wl_224_47_t n_wl_225_47_t n_wl_226_47_t n_wl_227_47_t n_wl_228_47_t n_wl_229_47_t n_wl_230_47_t n_wl_231_47_t n_wl_232_47_t n_wl_233_47_t n_wl_234_47_t n_wl_235_47_t n_wl_236_47_t n_wl_237_47_t n_wl_238_47_t n_wl_239_47_t
+ n_wl_240_47_t n_wl_241_47_t n_wl_242_47_t n_wl_243_47_t n_wl_244_47_t n_wl_245_47_t n_wl_246_47_t n_wl_247_47_t n_wl_248_47_t n_wl_249_47_t n_wl_250_47_t n_wl_251_47_t n_wl_252_47_t n_wl_253_47_t n_wl_254_47_t n_wl_255_47_t
+ blprechn_46 wd_46 wrena_46 wrenan_46 sae_46 dout_46
+ yseln_1_46 yseln_2_46 yseln_3_46 yseln_4_46 ysel_1_46 ysel_2_46 ysel_3_46 ysel_4_46
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_47_t n_wl_33_47_t n_wl_34_47_t n_wl_35_47_t n_wl_36_47_t n_wl_37_47_t n_wl_38_47_t n_wl_39_47_t n_wl_40_47_t n_wl_41_47_t n_wl_42_47_t n_wl_43_47_t n_wl_44_47_t n_wl_45_47_t n_wl_46_47_t n_wl_47_47_t
+ n_wl_48_47_t n_wl_49_47_t n_wl_50_47_t n_wl_51_47_t n_wl_52_47_t n_wl_53_47_t n_wl_54_47_t n_wl_55_47_t n_wl_56_47_t n_wl_57_47_t n_wl_58_47_t n_wl_59_47_t n_wl_60_47_t n_wl_61_47_t n_wl_62_47_t n_wl_63_47_t
+ n_wl_64_47_t n_wl_65_47_t n_wl_66_47_t n_wl_67_47_t n_wl_68_47_t n_wl_69_47_t n_wl_70_47_t n_wl_71_47_t n_wl_72_47_t n_wl_73_47_t n_wl_74_47_t n_wl_75_47_t n_wl_76_47_t n_wl_77_47_t n_wl_78_47_t n_wl_79_47_t
+ n_wl_80_47_t n_wl_81_47_t n_wl_82_47_t n_wl_83_47_t n_wl_84_47_t n_wl_85_47_t n_wl_86_47_t n_wl_87_47_t n_wl_88_47_t n_wl_89_47_t n_wl_90_47_t n_wl_91_47_t n_wl_92_47_t n_wl_93_47_t n_wl_94_47_t n_wl_95_47_t
+ n_wl_96_47_t n_wl_97_47_t n_wl_98_47_t n_wl_99_47_t n_wl_100_47_t n_wl_101_47_t n_wl_102_47_t n_wl_103_47_t n_wl_104_47_t n_wl_105_47_t n_wl_106_47_t n_wl_107_47_t n_wl_108_47_t n_wl_109_47_t n_wl_110_47_t n_wl_111_47_t
+ n_wl_112_47_t n_wl_113_47_t n_wl_114_47_t n_wl_115_47_t n_wl_116_47_t n_wl_117_47_t n_wl_118_47_t n_wl_119_47_t n_wl_120_47_t n_wl_121_47_t n_wl_122_47_t n_wl_123_47_t n_wl_124_47_t n_wl_125_47_t n_wl_126_47_t n_wl_127_47_t
+ n_wl_128_47_t n_wl_129_47_t n_wl_130_47_t n_wl_131_47_t n_wl_132_47_t n_wl_133_47_t n_wl_134_47_t n_wl_135_47_t n_wl_136_47_t n_wl_137_47_t n_wl_138_47_t n_wl_139_47_t n_wl_140_47_t n_wl_141_47_t n_wl_142_47_t n_wl_143_47_t
+ n_wl_144_47_t n_wl_145_47_t n_wl_146_47_t n_wl_147_47_t n_wl_148_47_t n_wl_149_47_t n_wl_150_47_t n_wl_151_47_t n_wl_152_47_t n_wl_153_47_t n_wl_154_47_t n_wl_155_47_t n_wl_156_47_t n_wl_157_47_t n_wl_158_47_t n_wl_159_47_t
+ n_wl_160_47_t n_wl_161_47_t n_wl_162_47_t n_wl_163_47_t n_wl_164_47_t n_wl_165_47_t n_wl_166_47_t n_wl_167_47_t n_wl_168_47_t n_wl_169_47_t n_wl_170_47_t n_wl_171_47_t n_wl_172_47_t n_wl_173_47_t n_wl_174_47_t n_wl_175_47_t
+ n_wl_176_47_t n_wl_177_47_t n_wl_178_47_t n_wl_179_47_t n_wl_180_47_t n_wl_181_47_t n_wl_182_47_t n_wl_183_47_t n_wl_184_47_t n_wl_185_47_t n_wl_186_47_t n_wl_187_47_t n_wl_188_47_t n_wl_189_47_t n_wl_190_47_t n_wl_191_47_t
+ n_wl_192_47_t n_wl_193_47_t n_wl_194_47_t n_wl_195_47_t n_wl_196_47_t n_wl_197_47_t n_wl_198_47_t n_wl_199_47_t n_wl_200_47_t n_wl_201_47_t n_wl_202_47_t n_wl_203_47_t n_wl_204_47_t n_wl_205_47_t n_wl_206_47_t n_wl_207_47_t
+ n_wl_208_47_t n_wl_209_47_t n_wl_210_47_t n_wl_211_47_t n_wl_212_47_t n_wl_213_47_t n_wl_214_47_t n_wl_215_47_t n_wl_216_47_t n_wl_217_47_t n_wl_218_47_t n_wl_219_47_t n_wl_220_47_t n_wl_221_47_t n_wl_222_47_t n_wl_223_47_t
+ n_wl_224_47_t n_wl_225_47_t n_wl_226_47_t n_wl_227_47_t n_wl_228_47_t n_wl_229_47_t n_wl_230_47_t n_wl_231_47_t n_wl_232_47_t n_wl_233_47_t n_wl_234_47_t n_wl_235_47_t n_wl_236_47_t n_wl_237_47_t n_wl_238_47_t n_wl_239_47_t
+ n_wl_240_47_t n_wl_241_47_t n_wl_242_47_t n_wl_243_47_t n_wl_244_47_t n_wl_245_47_t n_wl_246_47_t n_wl_247_47_t n_wl_248_47_t n_wl_249_47_t n_wl_250_47_t n_wl_251_47_t n_wl_252_47_t n_wl_253_47_t n_wl_254_47_t n_wl_255_47_t
+ n_wl_0_48_t n_wl_1_48_t n_wl_2_48_t n_wl_3_48_t n_wl_4_48_t n_wl_5_48_t n_wl_6_48_t n_wl_7_48_t n_wl_8_48_t n_wl_9_48_t n_wl_10_48_t n_wl_11_48_t n_wl_12_48_t n_wl_13_48_t n_wl_14_48_t n_wl_15_48_t
+ n_wl_16_48_t n_wl_17_48_t n_wl_18_48_t n_wl_19_48_t n_wl_20_48_t n_wl_21_48_t n_wl_22_48_t n_wl_23_48_t n_wl_24_48_t n_wl_25_48_t n_wl_26_48_t n_wl_27_48_t n_wl_28_48_t n_wl_29_48_t n_wl_30_48_t n_wl_31_48_t
+ n_wl_32_48_t n_wl_33_48_t n_wl_34_48_t n_wl_35_48_t n_wl_36_48_t n_wl_37_48_t n_wl_38_48_t n_wl_39_48_t n_wl_40_48_t n_wl_41_48_t n_wl_42_48_t n_wl_43_48_t n_wl_44_48_t n_wl_45_48_t n_wl_46_48_t n_wl_47_48_t
+ n_wl_48_48_t n_wl_49_48_t n_wl_50_48_t n_wl_51_48_t n_wl_52_48_t n_wl_53_48_t n_wl_54_48_t n_wl_55_48_t n_wl_56_48_t n_wl_57_48_t n_wl_58_48_t n_wl_59_48_t n_wl_60_48_t n_wl_61_48_t n_wl_62_48_t n_wl_63_48_t
+ n_wl_64_48_t n_wl_65_48_t n_wl_66_48_t n_wl_67_48_t n_wl_68_48_t n_wl_69_48_t n_wl_70_48_t n_wl_71_48_t n_wl_72_48_t n_wl_73_48_t n_wl_74_48_t n_wl_75_48_t n_wl_76_48_t n_wl_77_48_t n_wl_78_48_t n_wl_79_48_t
+ n_wl_80_48_t n_wl_81_48_t n_wl_82_48_t n_wl_83_48_t n_wl_84_48_t n_wl_85_48_t n_wl_86_48_t n_wl_87_48_t n_wl_88_48_t n_wl_89_48_t n_wl_90_48_t n_wl_91_48_t n_wl_92_48_t n_wl_93_48_t n_wl_94_48_t n_wl_95_48_t
+ n_wl_96_48_t n_wl_97_48_t n_wl_98_48_t n_wl_99_48_t n_wl_100_48_t n_wl_101_48_t n_wl_102_48_t n_wl_103_48_t n_wl_104_48_t n_wl_105_48_t n_wl_106_48_t n_wl_107_48_t n_wl_108_48_t n_wl_109_48_t n_wl_110_48_t n_wl_111_48_t
+ n_wl_112_48_t n_wl_113_48_t n_wl_114_48_t n_wl_115_48_t n_wl_116_48_t n_wl_117_48_t n_wl_118_48_t n_wl_119_48_t n_wl_120_48_t n_wl_121_48_t n_wl_122_48_t n_wl_123_48_t n_wl_124_48_t n_wl_125_48_t n_wl_126_48_t n_wl_127_48_t
+ n_wl_128_48_t n_wl_129_48_t n_wl_130_48_t n_wl_131_48_t n_wl_132_48_t n_wl_133_48_t n_wl_134_48_t n_wl_135_48_t n_wl_136_48_t n_wl_137_48_t n_wl_138_48_t n_wl_139_48_t n_wl_140_48_t n_wl_141_48_t n_wl_142_48_t n_wl_143_48_t
+ n_wl_144_48_t n_wl_145_48_t n_wl_146_48_t n_wl_147_48_t n_wl_148_48_t n_wl_149_48_t n_wl_150_48_t n_wl_151_48_t n_wl_152_48_t n_wl_153_48_t n_wl_154_48_t n_wl_155_48_t n_wl_156_48_t n_wl_157_48_t n_wl_158_48_t n_wl_159_48_t
+ n_wl_160_48_t n_wl_161_48_t n_wl_162_48_t n_wl_163_48_t n_wl_164_48_t n_wl_165_48_t n_wl_166_48_t n_wl_167_48_t n_wl_168_48_t n_wl_169_48_t n_wl_170_48_t n_wl_171_48_t n_wl_172_48_t n_wl_173_48_t n_wl_174_48_t n_wl_175_48_t
+ n_wl_176_48_t n_wl_177_48_t n_wl_178_48_t n_wl_179_48_t n_wl_180_48_t n_wl_181_48_t n_wl_182_48_t n_wl_183_48_t n_wl_184_48_t n_wl_185_48_t n_wl_186_48_t n_wl_187_48_t n_wl_188_48_t n_wl_189_48_t n_wl_190_48_t n_wl_191_48_t
+ n_wl_192_48_t n_wl_193_48_t n_wl_194_48_t n_wl_195_48_t n_wl_196_48_t n_wl_197_48_t n_wl_198_48_t n_wl_199_48_t n_wl_200_48_t n_wl_201_48_t n_wl_202_48_t n_wl_203_48_t n_wl_204_48_t n_wl_205_48_t n_wl_206_48_t n_wl_207_48_t
+ n_wl_208_48_t n_wl_209_48_t n_wl_210_48_t n_wl_211_48_t n_wl_212_48_t n_wl_213_48_t n_wl_214_48_t n_wl_215_48_t n_wl_216_48_t n_wl_217_48_t n_wl_218_48_t n_wl_219_48_t n_wl_220_48_t n_wl_221_48_t n_wl_222_48_t n_wl_223_48_t
+ n_wl_224_48_t n_wl_225_48_t n_wl_226_48_t n_wl_227_48_t n_wl_228_48_t n_wl_229_48_t n_wl_230_48_t n_wl_231_48_t n_wl_232_48_t n_wl_233_48_t n_wl_234_48_t n_wl_235_48_t n_wl_236_48_t n_wl_237_48_t n_wl_238_48_t n_wl_239_48_t
+ n_wl_240_48_t n_wl_241_48_t n_wl_242_48_t n_wl_243_48_t n_wl_244_48_t n_wl_245_48_t n_wl_246_48_t n_wl_247_48_t n_wl_248_48_t n_wl_249_48_t n_wl_250_48_t n_wl_251_48_t n_wl_252_48_t n_wl_253_48_t n_wl_254_48_t n_wl_255_48_t
+ blprechn_47 wd_47 wrena_47 wrenan_47 sae_47 dout_47
+ yseln_1_47 yseln_2_47 yseln_3_47 yseln_4_47 ysel_1_47 ysel_2_47 ysel_3_47 ysel_4_47
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_48_t n_wl_33_48_t n_wl_34_48_t n_wl_35_48_t n_wl_36_48_t n_wl_37_48_t n_wl_38_48_t n_wl_39_48_t n_wl_40_48_t n_wl_41_48_t n_wl_42_48_t n_wl_43_48_t n_wl_44_48_t n_wl_45_48_t n_wl_46_48_t n_wl_47_48_t
+ n_wl_48_48_t n_wl_49_48_t n_wl_50_48_t n_wl_51_48_t n_wl_52_48_t n_wl_53_48_t n_wl_54_48_t n_wl_55_48_t n_wl_56_48_t n_wl_57_48_t n_wl_58_48_t n_wl_59_48_t n_wl_60_48_t n_wl_61_48_t n_wl_62_48_t n_wl_63_48_t
+ n_wl_64_48_t n_wl_65_48_t n_wl_66_48_t n_wl_67_48_t n_wl_68_48_t n_wl_69_48_t n_wl_70_48_t n_wl_71_48_t n_wl_72_48_t n_wl_73_48_t n_wl_74_48_t n_wl_75_48_t n_wl_76_48_t n_wl_77_48_t n_wl_78_48_t n_wl_79_48_t
+ n_wl_80_48_t n_wl_81_48_t n_wl_82_48_t n_wl_83_48_t n_wl_84_48_t n_wl_85_48_t n_wl_86_48_t n_wl_87_48_t n_wl_88_48_t n_wl_89_48_t n_wl_90_48_t n_wl_91_48_t n_wl_92_48_t n_wl_93_48_t n_wl_94_48_t n_wl_95_48_t
+ n_wl_96_48_t n_wl_97_48_t n_wl_98_48_t n_wl_99_48_t n_wl_100_48_t n_wl_101_48_t n_wl_102_48_t n_wl_103_48_t n_wl_104_48_t n_wl_105_48_t n_wl_106_48_t n_wl_107_48_t n_wl_108_48_t n_wl_109_48_t n_wl_110_48_t n_wl_111_48_t
+ n_wl_112_48_t n_wl_113_48_t n_wl_114_48_t n_wl_115_48_t n_wl_116_48_t n_wl_117_48_t n_wl_118_48_t n_wl_119_48_t n_wl_120_48_t n_wl_121_48_t n_wl_122_48_t n_wl_123_48_t n_wl_124_48_t n_wl_125_48_t n_wl_126_48_t n_wl_127_48_t
+ n_wl_128_48_t n_wl_129_48_t n_wl_130_48_t n_wl_131_48_t n_wl_132_48_t n_wl_133_48_t n_wl_134_48_t n_wl_135_48_t n_wl_136_48_t n_wl_137_48_t n_wl_138_48_t n_wl_139_48_t n_wl_140_48_t n_wl_141_48_t n_wl_142_48_t n_wl_143_48_t
+ n_wl_144_48_t n_wl_145_48_t n_wl_146_48_t n_wl_147_48_t n_wl_148_48_t n_wl_149_48_t n_wl_150_48_t n_wl_151_48_t n_wl_152_48_t n_wl_153_48_t n_wl_154_48_t n_wl_155_48_t n_wl_156_48_t n_wl_157_48_t n_wl_158_48_t n_wl_159_48_t
+ n_wl_160_48_t n_wl_161_48_t n_wl_162_48_t n_wl_163_48_t n_wl_164_48_t n_wl_165_48_t n_wl_166_48_t n_wl_167_48_t n_wl_168_48_t n_wl_169_48_t n_wl_170_48_t n_wl_171_48_t n_wl_172_48_t n_wl_173_48_t n_wl_174_48_t n_wl_175_48_t
+ n_wl_176_48_t n_wl_177_48_t n_wl_178_48_t n_wl_179_48_t n_wl_180_48_t n_wl_181_48_t n_wl_182_48_t n_wl_183_48_t n_wl_184_48_t n_wl_185_48_t n_wl_186_48_t n_wl_187_48_t n_wl_188_48_t n_wl_189_48_t n_wl_190_48_t n_wl_191_48_t
+ n_wl_192_48_t n_wl_193_48_t n_wl_194_48_t n_wl_195_48_t n_wl_196_48_t n_wl_197_48_t n_wl_198_48_t n_wl_199_48_t n_wl_200_48_t n_wl_201_48_t n_wl_202_48_t n_wl_203_48_t n_wl_204_48_t n_wl_205_48_t n_wl_206_48_t n_wl_207_48_t
+ n_wl_208_48_t n_wl_209_48_t n_wl_210_48_t n_wl_211_48_t n_wl_212_48_t n_wl_213_48_t n_wl_214_48_t n_wl_215_48_t n_wl_216_48_t n_wl_217_48_t n_wl_218_48_t n_wl_219_48_t n_wl_220_48_t n_wl_221_48_t n_wl_222_48_t n_wl_223_48_t
+ n_wl_224_48_t n_wl_225_48_t n_wl_226_48_t n_wl_227_48_t n_wl_228_48_t n_wl_229_48_t n_wl_230_48_t n_wl_231_48_t n_wl_232_48_t n_wl_233_48_t n_wl_234_48_t n_wl_235_48_t n_wl_236_48_t n_wl_237_48_t n_wl_238_48_t n_wl_239_48_t
+ n_wl_240_48_t n_wl_241_48_t n_wl_242_48_t n_wl_243_48_t n_wl_244_48_t n_wl_245_48_t n_wl_246_48_t n_wl_247_48_t n_wl_248_48_t n_wl_249_48_t n_wl_250_48_t n_wl_251_48_t n_wl_252_48_t n_wl_253_48_t n_wl_254_48_t n_wl_255_48_t
+ n_wl_0_49_t n_wl_1_49_t n_wl_2_49_t n_wl_3_49_t n_wl_4_49_t n_wl_5_49_t n_wl_6_49_t n_wl_7_49_t n_wl_8_49_t n_wl_9_49_t n_wl_10_49_t n_wl_11_49_t n_wl_12_49_t n_wl_13_49_t n_wl_14_49_t n_wl_15_49_t
+ n_wl_16_49_t n_wl_17_49_t n_wl_18_49_t n_wl_19_49_t n_wl_20_49_t n_wl_21_49_t n_wl_22_49_t n_wl_23_49_t n_wl_24_49_t n_wl_25_49_t n_wl_26_49_t n_wl_27_49_t n_wl_28_49_t n_wl_29_49_t n_wl_30_49_t n_wl_31_49_t
+ n_wl_32_49_t n_wl_33_49_t n_wl_34_49_t n_wl_35_49_t n_wl_36_49_t n_wl_37_49_t n_wl_38_49_t n_wl_39_49_t n_wl_40_49_t n_wl_41_49_t n_wl_42_49_t n_wl_43_49_t n_wl_44_49_t n_wl_45_49_t n_wl_46_49_t n_wl_47_49_t
+ n_wl_48_49_t n_wl_49_49_t n_wl_50_49_t n_wl_51_49_t n_wl_52_49_t n_wl_53_49_t n_wl_54_49_t n_wl_55_49_t n_wl_56_49_t n_wl_57_49_t n_wl_58_49_t n_wl_59_49_t n_wl_60_49_t n_wl_61_49_t n_wl_62_49_t n_wl_63_49_t
+ n_wl_64_49_t n_wl_65_49_t n_wl_66_49_t n_wl_67_49_t n_wl_68_49_t n_wl_69_49_t n_wl_70_49_t n_wl_71_49_t n_wl_72_49_t n_wl_73_49_t n_wl_74_49_t n_wl_75_49_t n_wl_76_49_t n_wl_77_49_t n_wl_78_49_t n_wl_79_49_t
+ n_wl_80_49_t n_wl_81_49_t n_wl_82_49_t n_wl_83_49_t n_wl_84_49_t n_wl_85_49_t n_wl_86_49_t n_wl_87_49_t n_wl_88_49_t n_wl_89_49_t n_wl_90_49_t n_wl_91_49_t n_wl_92_49_t n_wl_93_49_t n_wl_94_49_t n_wl_95_49_t
+ n_wl_96_49_t n_wl_97_49_t n_wl_98_49_t n_wl_99_49_t n_wl_100_49_t n_wl_101_49_t n_wl_102_49_t n_wl_103_49_t n_wl_104_49_t n_wl_105_49_t n_wl_106_49_t n_wl_107_49_t n_wl_108_49_t n_wl_109_49_t n_wl_110_49_t n_wl_111_49_t
+ n_wl_112_49_t n_wl_113_49_t n_wl_114_49_t n_wl_115_49_t n_wl_116_49_t n_wl_117_49_t n_wl_118_49_t n_wl_119_49_t n_wl_120_49_t n_wl_121_49_t n_wl_122_49_t n_wl_123_49_t n_wl_124_49_t n_wl_125_49_t n_wl_126_49_t n_wl_127_49_t
+ n_wl_128_49_t n_wl_129_49_t n_wl_130_49_t n_wl_131_49_t n_wl_132_49_t n_wl_133_49_t n_wl_134_49_t n_wl_135_49_t n_wl_136_49_t n_wl_137_49_t n_wl_138_49_t n_wl_139_49_t n_wl_140_49_t n_wl_141_49_t n_wl_142_49_t n_wl_143_49_t
+ n_wl_144_49_t n_wl_145_49_t n_wl_146_49_t n_wl_147_49_t n_wl_148_49_t n_wl_149_49_t n_wl_150_49_t n_wl_151_49_t n_wl_152_49_t n_wl_153_49_t n_wl_154_49_t n_wl_155_49_t n_wl_156_49_t n_wl_157_49_t n_wl_158_49_t n_wl_159_49_t
+ n_wl_160_49_t n_wl_161_49_t n_wl_162_49_t n_wl_163_49_t n_wl_164_49_t n_wl_165_49_t n_wl_166_49_t n_wl_167_49_t n_wl_168_49_t n_wl_169_49_t n_wl_170_49_t n_wl_171_49_t n_wl_172_49_t n_wl_173_49_t n_wl_174_49_t n_wl_175_49_t
+ n_wl_176_49_t n_wl_177_49_t n_wl_178_49_t n_wl_179_49_t n_wl_180_49_t n_wl_181_49_t n_wl_182_49_t n_wl_183_49_t n_wl_184_49_t n_wl_185_49_t n_wl_186_49_t n_wl_187_49_t n_wl_188_49_t n_wl_189_49_t n_wl_190_49_t n_wl_191_49_t
+ n_wl_192_49_t n_wl_193_49_t n_wl_194_49_t n_wl_195_49_t n_wl_196_49_t n_wl_197_49_t n_wl_198_49_t n_wl_199_49_t n_wl_200_49_t n_wl_201_49_t n_wl_202_49_t n_wl_203_49_t n_wl_204_49_t n_wl_205_49_t n_wl_206_49_t n_wl_207_49_t
+ n_wl_208_49_t n_wl_209_49_t n_wl_210_49_t n_wl_211_49_t n_wl_212_49_t n_wl_213_49_t n_wl_214_49_t n_wl_215_49_t n_wl_216_49_t n_wl_217_49_t n_wl_218_49_t n_wl_219_49_t n_wl_220_49_t n_wl_221_49_t n_wl_222_49_t n_wl_223_49_t
+ n_wl_224_49_t n_wl_225_49_t n_wl_226_49_t n_wl_227_49_t n_wl_228_49_t n_wl_229_49_t n_wl_230_49_t n_wl_231_49_t n_wl_232_49_t n_wl_233_49_t n_wl_234_49_t n_wl_235_49_t n_wl_236_49_t n_wl_237_49_t n_wl_238_49_t n_wl_239_49_t
+ n_wl_240_49_t n_wl_241_49_t n_wl_242_49_t n_wl_243_49_t n_wl_244_49_t n_wl_245_49_t n_wl_246_49_t n_wl_247_49_t n_wl_248_49_t n_wl_249_49_t n_wl_250_49_t n_wl_251_49_t n_wl_252_49_t n_wl_253_49_t n_wl_254_49_t n_wl_255_49_t
+ blprechn_48 wd_48 wrena_48 wrenan_48 sae_48 dout_48
+ yseln_1_48 yseln_2_48 yseln_3_48 yseln_4_48 ysel_1_48 ysel_2_48 ysel_3_48 ysel_4_48
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_49_t n_wl_33_49_t n_wl_34_49_t n_wl_35_49_t n_wl_36_49_t n_wl_37_49_t n_wl_38_49_t n_wl_39_49_t n_wl_40_49_t n_wl_41_49_t n_wl_42_49_t n_wl_43_49_t n_wl_44_49_t n_wl_45_49_t n_wl_46_49_t n_wl_47_49_t
+ n_wl_48_49_t n_wl_49_49_t n_wl_50_49_t n_wl_51_49_t n_wl_52_49_t n_wl_53_49_t n_wl_54_49_t n_wl_55_49_t n_wl_56_49_t n_wl_57_49_t n_wl_58_49_t n_wl_59_49_t n_wl_60_49_t n_wl_61_49_t n_wl_62_49_t n_wl_63_49_t
+ n_wl_64_49_t n_wl_65_49_t n_wl_66_49_t n_wl_67_49_t n_wl_68_49_t n_wl_69_49_t n_wl_70_49_t n_wl_71_49_t n_wl_72_49_t n_wl_73_49_t n_wl_74_49_t n_wl_75_49_t n_wl_76_49_t n_wl_77_49_t n_wl_78_49_t n_wl_79_49_t
+ n_wl_80_49_t n_wl_81_49_t n_wl_82_49_t n_wl_83_49_t n_wl_84_49_t n_wl_85_49_t n_wl_86_49_t n_wl_87_49_t n_wl_88_49_t n_wl_89_49_t n_wl_90_49_t n_wl_91_49_t n_wl_92_49_t n_wl_93_49_t n_wl_94_49_t n_wl_95_49_t
+ n_wl_96_49_t n_wl_97_49_t n_wl_98_49_t n_wl_99_49_t n_wl_100_49_t n_wl_101_49_t n_wl_102_49_t n_wl_103_49_t n_wl_104_49_t n_wl_105_49_t n_wl_106_49_t n_wl_107_49_t n_wl_108_49_t n_wl_109_49_t n_wl_110_49_t n_wl_111_49_t
+ n_wl_112_49_t n_wl_113_49_t n_wl_114_49_t n_wl_115_49_t n_wl_116_49_t n_wl_117_49_t n_wl_118_49_t n_wl_119_49_t n_wl_120_49_t n_wl_121_49_t n_wl_122_49_t n_wl_123_49_t n_wl_124_49_t n_wl_125_49_t n_wl_126_49_t n_wl_127_49_t
+ n_wl_128_49_t n_wl_129_49_t n_wl_130_49_t n_wl_131_49_t n_wl_132_49_t n_wl_133_49_t n_wl_134_49_t n_wl_135_49_t n_wl_136_49_t n_wl_137_49_t n_wl_138_49_t n_wl_139_49_t n_wl_140_49_t n_wl_141_49_t n_wl_142_49_t n_wl_143_49_t
+ n_wl_144_49_t n_wl_145_49_t n_wl_146_49_t n_wl_147_49_t n_wl_148_49_t n_wl_149_49_t n_wl_150_49_t n_wl_151_49_t n_wl_152_49_t n_wl_153_49_t n_wl_154_49_t n_wl_155_49_t n_wl_156_49_t n_wl_157_49_t n_wl_158_49_t n_wl_159_49_t
+ n_wl_160_49_t n_wl_161_49_t n_wl_162_49_t n_wl_163_49_t n_wl_164_49_t n_wl_165_49_t n_wl_166_49_t n_wl_167_49_t n_wl_168_49_t n_wl_169_49_t n_wl_170_49_t n_wl_171_49_t n_wl_172_49_t n_wl_173_49_t n_wl_174_49_t n_wl_175_49_t
+ n_wl_176_49_t n_wl_177_49_t n_wl_178_49_t n_wl_179_49_t n_wl_180_49_t n_wl_181_49_t n_wl_182_49_t n_wl_183_49_t n_wl_184_49_t n_wl_185_49_t n_wl_186_49_t n_wl_187_49_t n_wl_188_49_t n_wl_189_49_t n_wl_190_49_t n_wl_191_49_t
+ n_wl_192_49_t n_wl_193_49_t n_wl_194_49_t n_wl_195_49_t n_wl_196_49_t n_wl_197_49_t n_wl_198_49_t n_wl_199_49_t n_wl_200_49_t n_wl_201_49_t n_wl_202_49_t n_wl_203_49_t n_wl_204_49_t n_wl_205_49_t n_wl_206_49_t n_wl_207_49_t
+ n_wl_208_49_t n_wl_209_49_t n_wl_210_49_t n_wl_211_49_t n_wl_212_49_t n_wl_213_49_t n_wl_214_49_t n_wl_215_49_t n_wl_216_49_t n_wl_217_49_t n_wl_218_49_t n_wl_219_49_t n_wl_220_49_t n_wl_221_49_t n_wl_222_49_t n_wl_223_49_t
+ n_wl_224_49_t n_wl_225_49_t n_wl_226_49_t n_wl_227_49_t n_wl_228_49_t n_wl_229_49_t n_wl_230_49_t n_wl_231_49_t n_wl_232_49_t n_wl_233_49_t n_wl_234_49_t n_wl_235_49_t n_wl_236_49_t n_wl_237_49_t n_wl_238_49_t n_wl_239_49_t
+ n_wl_240_49_t n_wl_241_49_t n_wl_242_49_t n_wl_243_49_t n_wl_244_49_t n_wl_245_49_t n_wl_246_49_t n_wl_247_49_t n_wl_248_49_t n_wl_249_49_t n_wl_250_49_t n_wl_251_49_t n_wl_252_49_t n_wl_253_49_t n_wl_254_49_t n_wl_255_49_t
+ n_wl_0_50_t n_wl_1_50_t n_wl_2_50_t n_wl_3_50_t n_wl_4_50_t n_wl_5_50_t n_wl_6_50_t n_wl_7_50_t n_wl_8_50_t n_wl_9_50_t n_wl_10_50_t n_wl_11_50_t n_wl_12_50_t n_wl_13_50_t n_wl_14_50_t n_wl_15_50_t
+ n_wl_16_50_t n_wl_17_50_t n_wl_18_50_t n_wl_19_50_t n_wl_20_50_t n_wl_21_50_t n_wl_22_50_t n_wl_23_50_t n_wl_24_50_t n_wl_25_50_t n_wl_26_50_t n_wl_27_50_t n_wl_28_50_t n_wl_29_50_t n_wl_30_50_t n_wl_31_50_t
+ n_wl_32_50_t n_wl_33_50_t n_wl_34_50_t n_wl_35_50_t n_wl_36_50_t n_wl_37_50_t n_wl_38_50_t n_wl_39_50_t n_wl_40_50_t n_wl_41_50_t n_wl_42_50_t n_wl_43_50_t n_wl_44_50_t n_wl_45_50_t n_wl_46_50_t n_wl_47_50_t
+ n_wl_48_50_t n_wl_49_50_t n_wl_50_50_t n_wl_51_50_t n_wl_52_50_t n_wl_53_50_t n_wl_54_50_t n_wl_55_50_t n_wl_56_50_t n_wl_57_50_t n_wl_58_50_t n_wl_59_50_t n_wl_60_50_t n_wl_61_50_t n_wl_62_50_t n_wl_63_50_t
+ n_wl_64_50_t n_wl_65_50_t n_wl_66_50_t n_wl_67_50_t n_wl_68_50_t n_wl_69_50_t n_wl_70_50_t n_wl_71_50_t n_wl_72_50_t n_wl_73_50_t n_wl_74_50_t n_wl_75_50_t n_wl_76_50_t n_wl_77_50_t n_wl_78_50_t n_wl_79_50_t
+ n_wl_80_50_t n_wl_81_50_t n_wl_82_50_t n_wl_83_50_t n_wl_84_50_t n_wl_85_50_t n_wl_86_50_t n_wl_87_50_t n_wl_88_50_t n_wl_89_50_t n_wl_90_50_t n_wl_91_50_t n_wl_92_50_t n_wl_93_50_t n_wl_94_50_t n_wl_95_50_t
+ n_wl_96_50_t n_wl_97_50_t n_wl_98_50_t n_wl_99_50_t n_wl_100_50_t n_wl_101_50_t n_wl_102_50_t n_wl_103_50_t n_wl_104_50_t n_wl_105_50_t n_wl_106_50_t n_wl_107_50_t n_wl_108_50_t n_wl_109_50_t n_wl_110_50_t n_wl_111_50_t
+ n_wl_112_50_t n_wl_113_50_t n_wl_114_50_t n_wl_115_50_t n_wl_116_50_t n_wl_117_50_t n_wl_118_50_t n_wl_119_50_t n_wl_120_50_t n_wl_121_50_t n_wl_122_50_t n_wl_123_50_t n_wl_124_50_t n_wl_125_50_t n_wl_126_50_t n_wl_127_50_t
+ n_wl_128_50_t n_wl_129_50_t n_wl_130_50_t n_wl_131_50_t n_wl_132_50_t n_wl_133_50_t n_wl_134_50_t n_wl_135_50_t n_wl_136_50_t n_wl_137_50_t n_wl_138_50_t n_wl_139_50_t n_wl_140_50_t n_wl_141_50_t n_wl_142_50_t n_wl_143_50_t
+ n_wl_144_50_t n_wl_145_50_t n_wl_146_50_t n_wl_147_50_t n_wl_148_50_t n_wl_149_50_t n_wl_150_50_t n_wl_151_50_t n_wl_152_50_t n_wl_153_50_t n_wl_154_50_t n_wl_155_50_t n_wl_156_50_t n_wl_157_50_t n_wl_158_50_t n_wl_159_50_t
+ n_wl_160_50_t n_wl_161_50_t n_wl_162_50_t n_wl_163_50_t n_wl_164_50_t n_wl_165_50_t n_wl_166_50_t n_wl_167_50_t n_wl_168_50_t n_wl_169_50_t n_wl_170_50_t n_wl_171_50_t n_wl_172_50_t n_wl_173_50_t n_wl_174_50_t n_wl_175_50_t
+ n_wl_176_50_t n_wl_177_50_t n_wl_178_50_t n_wl_179_50_t n_wl_180_50_t n_wl_181_50_t n_wl_182_50_t n_wl_183_50_t n_wl_184_50_t n_wl_185_50_t n_wl_186_50_t n_wl_187_50_t n_wl_188_50_t n_wl_189_50_t n_wl_190_50_t n_wl_191_50_t
+ n_wl_192_50_t n_wl_193_50_t n_wl_194_50_t n_wl_195_50_t n_wl_196_50_t n_wl_197_50_t n_wl_198_50_t n_wl_199_50_t n_wl_200_50_t n_wl_201_50_t n_wl_202_50_t n_wl_203_50_t n_wl_204_50_t n_wl_205_50_t n_wl_206_50_t n_wl_207_50_t
+ n_wl_208_50_t n_wl_209_50_t n_wl_210_50_t n_wl_211_50_t n_wl_212_50_t n_wl_213_50_t n_wl_214_50_t n_wl_215_50_t n_wl_216_50_t n_wl_217_50_t n_wl_218_50_t n_wl_219_50_t n_wl_220_50_t n_wl_221_50_t n_wl_222_50_t n_wl_223_50_t
+ n_wl_224_50_t n_wl_225_50_t n_wl_226_50_t n_wl_227_50_t n_wl_228_50_t n_wl_229_50_t n_wl_230_50_t n_wl_231_50_t n_wl_232_50_t n_wl_233_50_t n_wl_234_50_t n_wl_235_50_t n_wl_236_50_t n_wl_237_50_t n_wl_238_50_t n_wl_239_50_t
+ n_wl_240_50_t n_wl_241_50_t n_wl_242_50_t n_wl_243_50_t n_wl_244_50_t n_wl_245_50_t n_wl_246_50_t n_wl_247_50_t n_wl_248_50_t n_wl_249_50_t n_wl_250_50_t n_wl_251_50_t n_wl_252_50_t n_wl_253_50_t n_wl_254_50_t n_wl_255_50_t
+ blprechn_49 wd_49 wrena_49 wrenan_49 sae_49 dout_49
+ yseln_1_49 yseln_2_49 yseln_3_49 yseln_4_49 ysel_1_49 ysel_2_49 ysel_3_49 ysel_4_49
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_50_t n_wl_33_50_t n_wl_34_50_t n_wl_35_50_t n_wl_36_50_t n_wl_37_50_t n_wl_38_50_t n_wl_39_50_t n_wl_40_50_t n_wl_41_50_t n_wl_42_50_t n_wl_43_50_t n_wl_44_50_t n_wl_45_50_t n_wl_46_50_t n_wl_47_50_t
+ n_wl_48_50_t n_wl_49_50_t n_wl_50_50_t n_wl_51_50_t n_wl_52_50_t n_wl_53_50_t n_wl_54_50_t n_wl_55_50_t n_wl_56_50_t n_wl_57_50_t n_wl_58_50_t n_wl_59_50_t n_wl_60_50_t n_wl_61_50_t n_wl_62_50_t n_wl_63_50_t
+ n_wl_64_50_t n_wl_65_50_t n_wl_66_50_t n_wl_67_50_t n_wl_68_50_t n_wl_69_50_t n_wl_70_50_t n_wl_71_50_t n_wl_72_50_t n_wl_73_50_t n_wl_74_50_t n_wl_75_50_t n_wl_76_50_t n_wl_77_50_t n_wl_78_50_t n_wl_79_50_t
+ n_wl_80_50_t n_wl_81_50_t n_wl_82_50_t n_wl_83_50_t n_wl_84_50_t n_wl_85_50_t n_wl_86_50_t n_wl_87_50_t n_wl_88_50_t n_wl_89_50_t n_wl_90_50_t n_wl_91_50_t n_wl_92_50_t n_wl_93_50_t n_wl_94_50_t n_wl_95_50_t
+ n_wl_96_50_t n_wl_97_50_t n_wl_98_50_t n_wl_99_50_t n_wl_100_50_t n_wl_101_50_t n_wl_102_50_t n_wl_103_50_t n_wl_104_50_t n_wl_105_50_t n_wl_106_50_t n_wl_107_50_t n_wl_108_50_t n_wl_109_50_t n_wl_110_50_t n_wl_111_50_t
+ n_wl_112_50_t n_wl_113_50_t n_wl_114_50_t n_wl_115_50_t n_wl_116_50_t n_wl_117_50_t n_wl_118_50_t n_wl_119_50_t n_wl_120_50_t n_wl_121_50_t n_wl_122_50_t n_wl_123_50_t n_wl_124_50_t n_wl_125_50_t n_wl_126_50_t n_wl_127_50_t
+ n_wl_128_50_t n_wl_129_50_t n_wl_130_50_t n_wl_131_50_t n_wl_132_50_t n_wl_133_50_t n_wl_134_50_t n_wl_135_50_t n_wl_136_50_t n_wl_137_50_t n_wl_138_50_t n_wl_139_50_t n_wl_140_50_t n_wl_141_50_t n_wl_142_50_t n_wl_143_50_t
+ n_wl_144_50_t n_wl_145_50_t n_wl_146_50_t n_wl_147_50_t n_wl_148_50_t n_wl_149_50_t n_wl_150_50_t n_wl_151_50_t n_wl_152_50_t n_wl_153_50_t n_wl_154_50_t n_wl_155_50_t n_wl_156_50_t n_wl_157_50_t n_wl_158_50_t n_wl_159_50_t
+ n_wl_160_50_t n_wl_161_50_t n_wl_162_50_t n_wl_163_50_t n_wl_164_50_t n_wl_165_50_t n_wl_166_50_t n_wl_167_50_t n_wl_168_50_t n_wl_169_50_t n_wl_170_50_t n_wl_171_50_t n_wl_172_50_t n_wl_173_50_t n_wl_174_50_t n_wl_175_50_t
+ n_wl_176_50_t n_wl_177_50_t n_wl_178_50_t n_wl_179_50_t n_wl_180_50_t n_wl_181_50_t n_wl_182_50_t n_wl_183_50_t n_wl_184_50_t n_wl_185_50_t n_wl_186_50_t n_wl_187_50_t n_wl_188_50_t n_wl_189_50_t n_wl_190_50_t n_wl_191_50_t
+ n_wl_192_50_t n_wl_193_50_t n_wl_194_50_t n_wl_195_50_t n_wl_196_50_t n_wl_197_50_t n_wl_198_50_t n_wl_199_50_t n_wl_200_50_t n_wl_201_50_t n_wl_202_50_t n_wl_203_50_t n_wl_204_50_t n_wl_205_50_t n_wl_206_50_t n_wl_207_50_t
+ n_wl_208_50_t n_wl_209_50_t n_wl_210_50_t n_wl_211_50_t n_wl_212_50_t n_wl_213_50_t n_wl_214_50_t n_wl_215_50_t n_wl_216_50_t n_wl_217_50_t n_wl_218_50_t n_wl_219_50_t n_wl_220_50_t n_wl_221_50_t n_wl_222_50_t n_wl_223_50_t
+ n_wl_224_50_t n_wl_225_50_t n_wl_226_50_t n_wl_227_50_t n_wl_228_50_t n_wl_229_50_t n_wl_230_50_t n_wl_231_50_t n_wl_232_50_t n_wl_233_50_t n_wl_234_50_t n_wl_235_50_t n_wl_236_50_t n_wl_237_50_t n_wl_238_50_t n_wl_239_50_t
+ n_wl_240_50_t n_wl_241_50_t n_wl_242_50_t n_wl_243_50_t n_wl_244_50_t n_wl_245_50_t n_wl_246_50_t n_wl_247_50_t n_wl_248_50_t n_wl_249_50_t n_wl_250_50_t n_wl_251_50_t n_wl_252_50_t n_wl_253_50_t n_wl_254_50_t n_wl_255_50_t
+ n_wl_0_51_t n_wl_1_51_t n_wl_2_51_t n_wl_3_51_t n_wl_4_51_t n_wl_5_51_t n_wl_6_51_t n_wl_7_51_t n_wl_8_51_t n_wl_9_51_t n_wl_10_51_t n_wl_11_51_t n_wl_12_51_t n_wl_13_51_t n_wl_14_51_t n_wl_15_51_t
+ n_wl_16_51_t n_wl_17_51_t n_wl_18_51_t n_wl_19_51_t n_wl_20_51_t n_wl_21_51_t n_wl_22_51_t n_wl_23_51_t n_wl_24_51_t n_wl_25_51_t n_wl_26_51_t n_wl_27_51_t n_wl_28_51_t n_wl_29_51_t n_wl_30_51_t n_wl_31_51_t
+ n_wl_32_51_t n_wl_33_51_t n_wl_34_51_t n_wl_35_51_t n_wl_36_51_t n_wl_37_51_t n_wl_38_51_t n_wl_39_51_t n_wl_40_51_t n_wl_41_51_t n_wl_42_51_t n_wl_43_51_t n_wl_44_51_t n_wl_45_51_t n_wl_46_51_t n_wl_47_51_t
+ n_wl_48_51_t n_wl_49_51_t n_wl_50_51_t n_wl_51_51_t n_wl_52_51_t n_wl_53_51_t n_wl_54_51_t n_wl_55_51_t n_wl_56_51_t n_wl_57_51_t n_wl_58_51_t n_wl_59_51_t n_wl_60_51_t n_wl_61_51_t n_wl_62_51_t n_wl_63_51_t
+ n_wl_64_51_t n_wl_65_51_t n_wl_66_51_t n_wl_67_51_t n_wl_68_51_t n_wl_69_51_t n_wl_70_51_t n_wl_71_51_t n_wl_72_51_t n_wl_73_51_t n_wl_74_51_t n_wl_75_51_t n_wl_76_51_t n_wl_77_51_t n_wl_78_51_t n_wl_79_51_t
+ n_wl_80_51_t n_wl_81_51_t n_wl_82_51_t n_wl_83_51_t n_wl_84_51_t n_wl_85_51_t n_wl_86_51_t n_wl_87_51_t n_wl_88_51_t n_wl_89_51_t n_wl_90_51_t n_wl_91_51_t n_wl_92_51_t n_wl_93_51_t n_wl_94_51_t n_wl_95_51_t
+ n_wl_96_51_t n_wl_97_51_t n_wl_98_51_t n_wl_99_51_t n_wl_100_51_t n_wl_101_51_t n_wl_102_51_t n_wl_103_51_t n_wl_104_51_t n_wl_105_51_t n_wl_106_51_t n_wl_107_51_t n_wl_108_51_t n_wl_109_51_t n_wl_110_51_t n_wl_111_51_t
+ n_wl_112_51_t n_wl_113_51_t n_wl_114_51_t n_wl_115_51_t n_wl_116_51_t n_wl_117_51_t n_wl_118_51_t n_wl_119_51_t n_wl_120_51_t n_wl_121_51_t n_wl_122_51_t n_wl_123_51_t n_wl_124_51_t n_wl_125_51_t n_wl_126_51_t n_wl_127_51_t
+ n_wl_128_51_t n_wl_129_51_t n_wl_130_51_t n_wl_131_51_t n_wl_132_51_t n_wl_133_51_t n_wl_134_51_t n_wl_135_51_t n_wl_136_51_t n_wl_137_51_t n_wl_138_51_t n_wl_139_51_t n_wl_140_51_t n_wl_141_51_t n_wl_142_51_t n_wl_143_51_t
+ n_wl_144_51_t n_wl_145_51_t n_wl_146_51_t n_wl_147_51_t n_wl_148_51_t n_wl_149_51_t n_wl_150_51_t n_wl_151_51_t n_wl_152_51_t n_wl_153_51_t n_wl_154_51_t n_wl_155_51_t n_wl_156_51_t n_wl_157_51_t n_wl_158_51_t n_wl_159_51_t
+ n_wl_160_51_t n_wl_161_51_t n_wl_162_51_t n_wl_163_51_t n_wl_164_51_t n_wl_165_51_t n_wl_166_51_t n_wl_167_51_t n_wl_168_51_t n_wl_169_51_t n_wl_170_51_t n_wl_171_51_t n_wl_172_51_t n_wl_173_51_t n_wl_174_51_t n_wl_175_51_t
+ n_wl_176_51_t n_wl_177_51_t n_wl_178_51_t n_wl_179_51_t n_wl_180_51_t n_wl_181_51_t n_wl_182_51_t n_wl_183_51_t n_wl_184_51_t n_wl_185_51_t n_wl_186_51_t n_wl_187_51_t n_wl_188_51_t n_wl_189_51_t n_wl_190_51_t n_wl_191_51_t
+ n_wl_192_51_t n_wl_193_51_t n_wl_194_51_t n_wl_195_51_t n_wl_196_51_t n_wl_197_51_t n_wl_198_51_t n_wl_199_51_t n_wl_200_51_t n_wl_201_51_t n_wl_202_51_t n_wl_203_51_t n_wl_204_51_t n_wl_205_51_t n_wl_206_51_t n_wl_207_51_t
+ n_wl_208_51_t n_wl_209_51_t n_wl_210_51_t n_wl_211_51_t n_wl_212_51_t n_wl_213_51_t n_wl_214_51_t n_wl_215_51_t n_wl_216_51_t n_wl_217_51_t n_wl_218_51_t n_wl_219_51_t n_wl_220_51_t n_wl_221_51_t n_wl_222_51_t n_wl_223_51_t
+ n_wl_224_51_t n_wl_225_51_t n_wl_226_51_t n_wl_227_51_t n_wl_228_51_t n_wl_229_51_t n_wl_230_51_t n_wl_231_51_t n_wl_232_51_t n_wl_233_51_t n_wl_234_51_t n_wl_235_51_t n_wl_236_51_t n_wl_237_51_t n_wl_238_51_t n_wl_239_51_t
+ n_wl_240_51_t n_wl_241_51_t n_wl_242_51_t n_wl_243_51_t n_wl_244_51_t n_wl_245_51_t n_wl_246_51_t n_wl_247_51_t n_wl_248_51_t n_wl_249_51_t n_wl_250_51_t n_wl_251_51_t n_wl_252_51_t n_wl_253_51_t n_wl_254_51_t n_wl_255_51_t
+ blprechn_50 wd_50 wrena_50 wrenan_50 sae_50 dout_50
+ yseln_1_50 yseln_2_50 yseln_3_50 yseln_4_50 ysel_1_50 ysel_2_50 ysel_3_50 ysel_4_50
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_51_t n_wl_33_51_t n_wl_34_51_t n_wl_35_51_t n_wl_36_51_t n_wl_37_51_t n_wl_38_51_t n_wl_39_51_t n_wl_40_51_t n_wl_41_51_t n_wl_42_51_t n_wl_43_51_t n_wl_44_51_t n_wl_45_51_t n_wl_46_51_t n_wl_47_51_t
+ n_wl_48_51_t n_wl_49_51_t n_wl_50_51_t n_wl_51_51_t n_wl_52_51_t n_wl_53_51_t n_wl_54_51_t n_wl_55_51_t n_wl_56_51_t n_wl_57_51_t n_wl_58_51_t n_wl_59_51_t n_wl_60_51_t n_wl_61_51_t n_wl_62_51_t n_wl_63_51_t
+ n_wl_64_51_t n_wl_65_51_t n_wl_66_51_t n_wl_67_51_t n_wl_68_51_t n_wl_69_51_t n_wl_70_51_t n_wl_71_51_t n_wl_72_51_t n_wl_73_51_t n_wl_74_51_t n_wl_75_51_t n_wl_76_51_t n_wl_77_51_t n_wl_78_51_t n_wl_79_51_t
+ n_wl_80_51_t n_wl_81_51_t n_wl_82_51_t n_wl_83_51_t n_wl_84_51_t n_wl_85_51_t n_wl_86_51_t n_wl_87_51_t n_wl_88_51_t n_wl_89_51_t n_wl_90_51_t n_wl_91_51_t n_wl_92_51_t n_wl_93_51_t n_wl_94_51_t n_wl_95_51_t
+ n_wl_96_51_t n_wl_97_51_t n_wl_98_51_t n_wl_99_51_t n_wl_100_51_t n_wl_101_51_t n_wl_102_51_t n_wl_103_51_t n_wl_104_51_t n_wl_105_51_t n_wl_106_51_t n_wl_107_51_t n_wl_108_51_t n_wl_109_51_t n_wl_110_51_t n_wl_111_51_t
+ n_wl_112_51_t n_wl_113_51_t n_wl_114_51_t n_wl_115_51_t n_wl_116_51_t n_wl_117_51_t n_wl_118_51_t n_wl_119_51_t n_wl_120_51_t n_wl_121_51_t n_wl_122_51_t n_wl_123_51_t n_wl_124_51_t n_wl_125_51_t n_wl_126_51_t n_wl_127_51_t
+ n_wl_128_51_t n_wl_129_51_t n_wl_130_51_t n_wl_131_51_t n_wl_132_51_t n_wl_133_51_t n_wl_134_51_t n_wl_135_51_t n_wl_136_51_t n_wl_137_51_t n_wl_138_51_t n_wl_139_51_t n_wl_140_51_t n_wl_141_51_t n_wl_142_51_t n_wl_143_51_t
+ n_wl_144_51_t n_wl_145_51_t n_wl_146_51_t n_wl_147_51_t n_wl_148_51_t n_wl_149_51_t n_wl_150_51_t n_wl_151_51_t n_wl_152_51_t n_wl_153_51_t n_wl_154_51_t n_wl_155_51_t n_wl_156_51_t n_wl_157_51_t n_wl_158_51_t n_wl_159_51_t
+ n_wl_160_51_t n_wl_161_51_t n_wl_162_51_t n_wl_163_51_t n_wl_164_51_t n_wl_165_51_t n_wl_166_51_t n_wl_167_51_t n_wl_168_51_t n_wl_169_51_t n_wl_170_51_t n_wl_171_51_t n_wl_172_51_t n_wl_173_51_t n_wl_174_51_t n_wl_175_51_t
+ n_wl_176_51_t n_wl_177_51_t n_wl_178_51_t n_wl_179_51_t n_wl_180_51_t n_wl_181_51_t n_wl_182_51_t n_wl_183_51_t n_wl_184_51_t n_wl_185_51_t n_wl_186_51_t n_wl_187_51_t n_wl_188_51_t n_wl_189_51_t n_wl_190_51_t n_wl_191_51_t
+ n_wl_192_51_t n_wl_193_51_t n_wl_194_51_t n_wl_195_51_t n_wl_196_51_t n_wl_197_51_t n_wl_198_51_t n_wl_199_51_t n_wl_200_51_t n_wl_201_51_t n_wl_202_51_t n_wl_203_51_t n_wl_204_51_t n_wl_205_51_t n_wl_206_51_t n_wl_207_51_t
+ n_wl_208_51_t n_wl_209_51_t n_wl_210_51_t n_wl_211_51_t n_wl_212_51_t n_wl_213_51_t n_wl_214_51_t n_wl_215_51_t n_wl_216_51_t n_wl_217_51_t n_wl_218_51_t n_wl_219_51_t n_wl_220_51_t n_wl_221_51_t n_wl_222_51_t n_wl_223_51_t
+ n_wl_224_51_t n_wl_225_51_t n_wl_226_51_t n_wl_227_51_t n_wl_228_51_t n_wl_229_51_t n_wl_230_51_t n_wl_231_51_t n_wl_232_51_t n_wl_233_51_t n_wl_234_51_t n_wl_235_51_t n_wl_236_51_t n_wl_237_51_t n_wl_238_51_t n_wl_239_51_t
+ n_wl_240_51_t n_wl_241_51_t n_wl_242_51_t n_wl_243_51_t n_wl_244_51_t n_wl_245_51_t n_wl_246_51_t n_wl_247_51_t n_wl_248_51_t n_wl_249_51_t n_wl_250_51_t n_wl_251_51_t n_wl_252_51_t n_wl_253_51_t n_wl_254_51_t n_wl_255_51_t
+ n_wl_0_52_t n_wl_1_52_t n_wl_2_52_t n_wl_3_52_t n_wl_4_52_t n_wl_5_52_t n_wl_6_52_t n_wl_7_52_t n_wl_8_52_t n_wl_9_52_t n_wl_10_52_t n_wl_11_52_t n_wl_12_52_t n_wl_13_52_t n_wl_14_52_t n_wl_15_52_t
+ n_wl_16_52_t n_wl_17_52_t n_wl_18_52_t n_wl_19_52_t n_wl_20_52_t n_wl_21_52_t n_wl_22_52_t n_wl_23_52_t n_wl_24_52_t n_wl_25_52_t n_wl_26_52_t n_wl_27_52_t n_wl_28_52_t n_wl_29_52_t n_wl_30_52_t n_wl_31_52_t
+ n_wl_32_52_t n_wl_33_52_t n_wl_34_52_t n_wl_35_52_t n_wl_36_52_t n_wl_37_52_t n_wl_38_52_t n_wl_39_52_t n_wl_40_52_t n_wl_41_52_t n_wl_42_52_t n_wl_43_52_t n_wl_44_52_t n_wl_45_52_t n_wl_46_52_t n_wl_47_52_t
+ n_wl_48_52_t n_wl_49_52_t n_wl_50_52_t n_wl_51_52_t n_wl_52_52_t n_wl_53_52_t n_wl_54_52_t n_wl_55_52_t n_wl_56_52_t n_wl_57_52_t n_wl_58_52_t n_wl_59_52_t n_wl_60_52_t n_wl_61_52_t n_wl_62_52_t n_wl_63_52_t
+ n_wl_64_52_t n_wl_65_52_t n_wl_66_52_t n_wl_67_52_t n_wl_68_52_t n_wl_69_52_t n_wl_70_52_t n_wl_71_52_t n_wl_72_52_t n_wl_73_52_t n_wl_74_52_t n_wl_75_52_t n_wl_76_52_t n_wl_77_52_t n_wl_78_52_t n_wl_79_52_t
+ n_wl_80_52_t n_wl_81_52_t n_wl_82_52_t n_wl_83_52_t n_wl_84_52_t n_wl_85_52_t n_wl_86_52_t n_wl_87_52_t n_wl_88_52_t n_wl_89_52_t n_wl_90_52_t n_wl_91_52_t n_wl_92_52_t n_wl_93_52_t n_wl_94_52_t n_wl_95_52_t
+ n_wl_96_52_t n_wl_97_52_t n_wl_98_52_t n_wl_99_52_t n_wl_100_52_t n_wl_101_52_t n_wl_102_52_t n_wl_103_52_t n_wl_104_52_t n_wl_105_52_t n_wl_106_52_t n_wl_107_52_t n_wl_108_52_t n_wl_109_52_t n_wl_110_52_t n_wl_111_52_t
+ n_wl_112_52_t n_wl_113_52_t n_wl_114_52_t n_wl_115_52_t n_wl_116_52_t n_wl_117_52_t n_wl_118_52_t n_wl_119_52_t n_wl_120_52_t n_wl_121_52_t n_wl_122_52_t n_wl_123_52_t n_wl_124_52_t n_wl_125_52_t n_wl_126_52_t n_wl_127_52_t
+ n_wl_128_52_t n_wl_129_52_t n_wl_130_52_t n_wl_131_52_t n_wl_132_52_t n_wl_133_52_t n_wl_134_52_t n_wl_135_52_t n_wl_136_52_t n_wl_137_52_t n_wl_138_52_t n_wl_139_52_t n_wl_140_52_t n_wl_141_52_t n_wl_142_52_t n_wl_143_52_t
+ n_wl_144_52_t n_wl_145_52_t n_wl_146_52_t n_wl_147_52_t n_wl_148_52_t n_wl_149_52_t n_wl_150_52_t n_wl_151_52_t n_wl_152_52_t n_wl_153_52_t n_wl_154_52_t n_wl_155_52_t n_wl_156_52_t n_wl_157_52_t n_wl_158_52_t n_wl_159_52_t
+ n_wl_160_52_t n_wl_161_52_t n_wl_162_52_t n_wl_163_52_t n_wl_164_52_t n_wl_165_52_t n_wl_166_52_t n_wl_167_52_t n_wl_168_52_t n_wl_169_52_t n_wl_170_52_t n_wl_171_52_t n_wl_172_52_t n_wl_173_52_t n_wl_174_52_t n_wl_175_52_t
+ n_wl_176_52_t n_wl_177_52_t n_wl_178_52_t n_wl_179_52_t n_wl_180_52_t n_wl_181_52_t n_wl_182_52_t n_wl_183_52_t n_wl_184_52_t n_wl_185_52_t n_wl_186_52_t n_wl_187_52_t n_wl_188_52_t n_wl_189_52_t n_wl_190_52_t n_wl_191_52_t
+ n_wl_192_52_t n_wl_193_52_t n_wl_194_52_t n_wl_195_52_t n_wl_196_52_t n_wl_197_52_t n_wl_198_52_t n_wl_199_52_t n_wl_200_52_t n_wl_201_52_t n_wl_202_52_t n_wl_203_52_t n_wl_204_52_t n_wl_205_52_t n_wl_206_52_t n_wl_207_52_t
+ n_wl_208_52_t n_wl_209_52_t n_wl_210_52_t n_wl_211_52_t n_wl_212_52_t n_wl_213_52_t n_wl_214_52_t n_wl_215_52_t n_wl_216_52_t n_wl_217_52_t n_wl_218_52_t n_wl_219_52_t n_wl_220_52_t n_wl_221_52_t n_wl_222_52_t n_wl_223_52_t
+ n_wl_224_52_t n_wl_225_52_t n_wl_226_52_t n_wl_227_52_t n_wl_228_52_t n_wl_229_52_t n_wl_230_52_t n_wl_231_52_t n_wl_232_52_t n_wl_233_52_t n_wl_234_52_t n_wl_235_52_t n_wl_236_52_t n_wl_237_52_t n_wl_238_52_t n_wl_239_52_t
+ n_wl_240_52_t n_wl_241_52_t n_wl_242_52_t n_wl_243_52_t n_wl_244_52_t n_wl_245_52_t n_wl_246_52_t n_wl_247_52_t n_wl_248_52_t n_wl_249_52_t n_wl_250_52_t n_wl_251_52_t n_wl_252_52_t n_wl_253_52_t n_wl_254_52_t n_wl_255_52_t
+ blprechn_51 wd_51 wrena_51 wrenan_51 sae_51 dout_51
+ yseln_1_51 yseln_2_51 yseln_3_51 yseln_4_51 ysel_1_51 ysel_2_51 ysel_3_51 ysel_4_51
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_52_t n_wl_33_52_t n_wl_34_52_t n_wl_35_52_t n_wl_36_52_t n_wl_37_52_t n_wl_38_52_t n_wl_39_52_t n_wl_40_52_t n_wl_41_52_t n_wl_42_52_t n_wl_43_52_t n_wl_44_52_t n_wl_45_52_t n_wl_46_52_t n_wl_47_52_t
+ n_wl_48_52_t n_wl_49_52_t n_wl_50_52_t n_wl_51_52_t n_wl_52_52_t n_wl_53_52_t n_wl_54_52_t n_wl_55_52_t n_wl_56_52_t n_wl_57_52_t n_wl_58_52_t n_wl_59_52_t n_wl_60_52_t n_wl_61_52_t n_wl_62_52_t n_wl_63_52_t
+ n_wl_64_52_t n_wl_65_52_t n_wl_66_52_t n_wl_67_52_t n_wl_68_52_t n_wl_69_52_t n_wl_70_52_t n_wl_71_52_t n_wl_72_52_t n_wl_73_52_t n_wl_74_52_t n_wl_75_52_t n_wl_76_52_t n_wl_77_52_t n_wl_78_52_t n_wl_79_52_t
+ n_wl_80_52_t n_wl_81_52_t n_wl_82_52_t n_wl_83_52_t n_wl_84_52_t n_wl_85_52_t n_wl_86_52_t n_wl_87_52_t n_wl_88_52_t n_wl_89_52_t n_wl_90_52_t n_wl_91_52_t n_wl_92_52_t n_wl_93_52_t n_wl_94_52_t n_wl_95_52_t
+ n_wl_96_52_t n_wl_97_52_t n_wl_98_52_t n_wl_99_52_t n_wl_100_52_t n_wl_101_52_t n_wl_102_52_t n_wl_103_52_t n_wl_104_52_t n_wl_105_52_t n_wl_106_52_t n_wl_107_52_t n_wl_108_52_t n_wl_109_52_t n_wl_110_52_t n_wl_111_52_t
+ n_wl_112_52_t n_wl_113_52_t n_wl_114_52_t n_wl_115_52_t n_wl_116_52_t n_wl_117_52_t n_wl_118_52_t n_wl_119_52_t n_wl_120_52_t n_wl_121_52_t n_wl_122_52_t n_wl_123_52_t n_wl_124_52_t n_wl_125_52_t n_wl_126_52_t n_wl_127_52_t
+ n_wl_128_52_t n_wl_129_52_t n_wl_130_52_t n_wl_131_52_t n_wl_132_52_t n_wl_133_52_t n_wl_134_52_t n_wl_135_52_t n_wl_136_52_t n_wl_137_52_t n_wl_138_52_t n_wl_139_52_t n_wl_140_52_t n_wl_141_52_t n_wl_142_52_t n_wl_143_52_t
+ n_wl_144_52_t n_wl_145_52_t n_wl_146_52_t n_wl_147_52_t n_wl_148_52_t n_wl_149_52_t n_wl_150_52_t n_wl_151_52_t n_wl_152_52_t n_wl_153_52_t n_wl_154_52_t n_wl_155_52_t n_wl_156_52_t n_wl_157_52_t n_wl_158_52_t n_wl_159_52_t
+ n_wl_160_52_t n_wl_161_52_t n_wl_162_52_t n_wl_163_52_t n_wl_164_52_t n_wl_165_52_t n_wl_166_52_t n_wl_167_52_t n_wl_168_52_t n_wl_169_52_t n_wl_170_52_t n_wl_171_52_t n_wl_172_52_t n_wl_173_52_t n_wl_174_52_t n_wl_175_52_t
+ n_wl_176_52_t n_wl_177_52_t n_wl_178_52_t n_wl_179_52_t n_wl_180_52_t n_wl_181_52_t n_wl_182_52_t n_wl_183_52_t n_wl_184_52_t n_wl_185_52_t n_wl_186_52_t n_wl_187_52_t n_wl_188_52_t n_wl_189_52_t n_wl_190_52_t n_wl_191_52_t
+ n_wl_192_52_t n_wl_193_52_t n_wl_194_52_t n_wl_195_52_t n_wl_196_52_t n_wl_197_52_t n_wl_198_52_t n_wl_199_52_t n_wl_200_52_t n_wl_201_52_t n_wl_202_52_t n_wl_203_52_t n_wl_204_52_t n_wl_205_52_t n_wl_206_52_t n_wl_207_52_t
+ n_wl_208_52_t n_wl_209_52_t n_wl_210_52_t n_wl_211_52_t n_wl_212_52_t n_wl_213_52_t n_wl_214_52_t n_wl_215_52_t n_wl_216_52_t n_wl_217_52_t n_wl_218_52_t n_wl_219_52_t n_wl_220_52_t n_wl_221_52_t n_wl_222_52_t n_wl_223_52_t
+ n_wl_224_52_t n_wl_225_52_t n_wl_226_52_t n_wl_227_52_t n_wl_228_52_t n_wl_229_52_t n_wl_230_52_t n_wl_231_52_t n_wl_232_52_t n_wl_233_52_t n_wl_234_52_t n_wl_235_52_t n_wl_236_52_t n_wl_237_52_t n_wl_238_52_t n_wl_239_52_t
+ n_wl_240_52_t n_wl_241_52_t n_wl_242_52_t n_wl_243_52_t n_wl_244_52_t n_wl_245_52_t n_wl_246_52_t n_wl_247_52_t n_wl_248_52_t n_wl_249_52_t n_wl_250_52_t n_wl_251_52_t n_wl_252_52_t n_wl_253_52_t n_wl_254_52_t n_wl_255_52_t
+ n_wl_0_53_t n_wl_1_53_t n_wl_2_53_t n_wl_3_53_t n_wl_4_53_t n_wl_5_53_t n_wl_6_53_t n_wl_7_53_t n_wl_8_53_t n_wl_9_53_t n_wl_10_53_t n_wl_11_53_t n_wl_12_53_t n_wl_13_53_t n_wl_14_53_t n_wl_15_53_t
+ n_wl_16_53_t n_wl_17_53_t n_wl_18_53_t n_wl_19_53_t n_wl_20_53_t n_wl_21_53_t n_wl_22_53_t n_wl_23_53_t n_wl_24_53_t n_wl_25_53_t n_wl_26_53_t n_wl_27_53_t n_wl_28_53_t n_wl_29_53_t n_wl_30_53_t n_wl_31_53_t
+ n_wl_32_53_t n_wl_33_53_t n_wl_34_53_t n_wl_35_53_t n_wl_36_53_t n_wl_37_53_t n_wl_38_53_t n_wl_39_53_t n_wl_40_53_t n_wl_41_53_t n_wl_42_53_t n_wl_43_53_t n_wl_44_53_t n_wl_45_53_t n_wl_46_53_t n_wl_47_53_t
+ n_wl_48_53_t n_wl_49_53_t n_wl_50_53_t n_wl_51_53_t n_wl_52_53_t n_wl_53_53_t n_wl_54_53_t n_wl_55_53_t n_wl_56_53_t n_wl_57_53_t n_wl_58_53_t n_wl_59_53_t n_wl_60_53_t n_wl_61_53_t n_wl_62_53_t n_wl_63_53_t
+ n_wl_64_53_t n_wl_65_53_t n_wl_66_53_t n_wl_67_53_t n_wl_68_53_t n_wl_69_53_t n_wl_70_53_t n_wl_71_53_t n_wl_72_53_t n_wl_73_53_t n_wl_74_53_t n_wl_75_53_t n_wl_76_53_t n_wl_77_53_t n_wl_78_53_t n_wl_79_53_t
+ n_wl_80_53_t n_wl_81_53_t n_wl_82_53_t n_wl_83_53_t n_wl_84_53_t n_wl_85_53_t n_wl_86_53_t n_wl_87_53_t n_wl_88_53_t n_wl_89_53_t n_wl_90_53_t n_wl_91_53_t n_wl_92_53_t n_wl_93_53_t n_wl_94_53_t n_wl_95_53_t
+ n_wl_96_53_t n_wl_97_53_t n_wl_98_53_t n_wl_99_53_t n_wl_100_53_t n_wl_101_53_t n_wl_102_53_t n_wl_103_53_t n_wl_104_53_t n_wl_105_53_t n_wl_106_53_t n_wl_107_53_t n_wl_108_53_t n_wl_109_53_t n_wl_110_53_t n_wl_111_53_t
+ n_wl_112_53_t n_wl_113_53_t n_wl_114_53_t n_wl_115_53_t n_wl_116_53_t n_wl_117_53_t n_wl_118_53_t n_wl_119_53_t n_wl_120_53_t n_wl_121_53_t n_wl_122_53_t n_wl_123_53_t n_wl_124_53_t n_wl_125_53_t n_wl_126_53_t n_wl_127_53_t
+ n_wl_128_53_t n_wl_129_53_t n_wl_130_53_t n_wl_131_53_t n_wl_132_53_t n_wl_133_53_t n_wl_134_53_t n_wl_135_53_t n_wl_136_53_t n_wl_137_53_t n_wl_138_53_t n_wl_139_53_t n_wl_140_53_t n_wl_141_53_t n_wl_142_53_t n_wl_143_53_t
+ n_wl_144_53_t n_wl_145_53_t n_wl_146_53_t n_wl_147_53_t n_wl_148_53_t n_wl_149_53_t n_wl_150_53_t n_wl_151_53_t n_wl_152_53_t n_wl_153_53_t n_wl_154_53_t n_wl_155_53_t n_wl_156_53_t n_wl_157_53_t n_wl_158_53_t n_wl_159_53_t
+ n_wl_160_53_t n_wl_161_53_t n_wl_162_53_t n_wl_163_53_t n_wl_164_53_t n_wl_165_53_t n_wl_166_53_t n_wl_167_53_t n_wl_168_53_t n_wl_169_53_t n_wl_170_53_t n_wl_171_53_t n_wl_172_53_t n_wl_173_53_t n_wl_174_53_t n_wl_175_53_t
+ n_wl_176_53_t n_wl_177_53_t n_wl_178_53_t n_wl_179_53_t n_wl_180_53_t n_wl_181_53_t n_wl_182_53_t n_wl_183_53_t n_wl_184_53_t n_wl_185_53_t n_wl_186_53_t n_wl_187_53_t n_wl_188_53_t n_wl_189_53_t n_wl_190_53_t n_wl_191_53_t
+ n_wl_192_53_t n_wl_193_53_t n_wl_194_53_t n_wl_195_53_t n_wl_196_53_t n_wl_197_53_t n_wl_198_53_t n_wl_199_53_t n_wl_200_53_t n_wl_201_53_t n_wl_202_53_t n_wl_203_53_t n_wl_204_53_t n_wl_205_53_t n_wl_206_53_t n_wl_207_53_t
+ n_wl_208_53_t n_wl_209_53_t n_wl_210_53_t n_wl_211_53_t n_wl_212_53_t n_wl_213_53_t n_wl_214_53_t n_wl_215_53_t n_wl_216_53_t n_wl_217_53_t n_wl_218_53_t n_wl_219_53_t n_wl_220_53_t n_wl_221_53_t n_wl_222_53_t n_wl_223_53_t
+ n_wl_224_53_t n_wl_225_53_t n_wl_226_53_t n_wl_227_53_t n_wl_228_53_t n_wl_229_53_t n_wl_230_53_t n_wl_231_53_t n_wl_232_53_t n_wl_233_53_t n_wl_234_53_t n_wl_235_53_t n_wl_236_53_t n_wl_237_53_t n_wl_238_53_t n_wl_239_53_t
+ n_wl_240_53_t n_wl_241_53_t n_wl_242_53_t n_wl_243_53_t n_wl_244_53_t n_wl_245_53_t n_wl_246_53_t n_wl_247_53_t n_wl_248_53_t n_wl_249_53_t n_wl_250_53_t n_wl_251_53_t n_wl_252_53_t n_wl_253_53_t n_wl_254_53_t n_wl_255_53_t
+ blprechn_52 wd_52 wrena_52 wrenan_52 sae_52 dout_52
+ yseln_1_52 yseln_2_52 yseln_3_52 yseln_4_52 ysel_1_52 ysel_2_52 ysel_3_52 ysel_4_52
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_53_t n_wl_33_53_t n_wl_34_53_t n_wl_35_53_t n_wl_36_53_t n_wl_37_53_t n_wl_38_53_t n_wl_39_53_t n_wl_40_53_t n_wl_41_53_t n_wl_42_53_t n_wl_43_53_t n_wl_44_53_t n_wl_45_53_t n_wl_46_53_t n_wl_47_53_t
+ n_wl_48_53_t n_wl_49_53_t n_wl_50_53_t n_wl_51_53_t n_wl_52_53_t n_wl_53_53_t n_wl_54_53_t n_wl_55_53_t n_wl_56_53_t n_wl_57_53_t n_wl_58_53_t n_wl_59_53_t n_wl_60_53_t n_wl_61_53_t n_wl_62_53_t n_wl_63_53_t
+ n_wl_64_53_t n_wl_65_53_t n_wl_66_53_t n_wl_67_53_t n_wl_68_53_t n_wl_69_53_t n_wl_70_53_t n_wl_71_53_t n_wl_72_53_t n_wl_73_53_t n_wl_74_53_t n_wl_75_53_t n_wl_76_53_t n_wl_77_53_t n_wl_78_53_t n_wl_79_53_t
+ n_wl_80_53_t n_wl_81_53_t n_wl_82_53_t n_wl_83_53_t n_wl_84_53_t n_wl_85_53_t n_wl_86_53_t n_wl_87_53_t n_wl_88_53_t n_wl_89_53_t n_wl_90_53_t n_wl_91_53_t n_wl_92_53_t n_wl_93_53_t n_wl_94_53_t n_wl_95_53_t
+ n_wl_96_53_t n_wl_97_53_t n_wl_98_53_t n_wl_99_53_t n_wl_100_53_t n_wl_101_53_t n_wl_102_53_t n_wl_103_53_t n_wl_104_53_t n_wl_105_53_t n_wl_106_53_t n_wl_107_53_t n_wl_108_53_t n_wl_109_53_t n_wl_110_53_t n_wl_111_53_t
+ n_wl_112_53_t n_wl_113_53_t n_wl_114_53_t n_wl_115_53_t n_wl_116_53_t n_wl_117_53_t n_wl_118_53_t n_wl_119_53_t n_wl_120_53_t n_wl_121_53_t n_wl_122_53_t n_wl_123_53_t n_wl_124_53_t n_wl_125_53_t n_wl_126_53_t n_wl_127_53_t
+ n_wl_128_53_t n_wl_129_53_t n_wl_130_53_t n_wl_131_53_t n_wl_132_53_t n_wl_133_53_t n_wl_134_53_t n_wl_135_53_t n_wl_136_53_t n_wl_137_53_t n_wl_138_53_t n_wl_139_53_t n_wl_140_53_t n_wl_141_53_t n_wl_142_53_t n_wl_143_53_t
+ n_wl_144_53_t n_wl_145_53_t n_wl_146_53_t n_wl_147_53_t n_wl_148_53_t n_wl_149_53_t n_wl_150_53_t n_wl_151_53_t n_wl_152_53_t n_wl_153_53_t n_wl_154_53_t n_wl_155_53_t n_wl_156_53_t n_wl_157_53_t n_wl_158_53_t n_wl_159_53_t
+ n_wl_160_53_t n_wl_161_53_t n_wl_162_53_t n_wl_163_53_t n_wl_164_53_t n_wl_165_53_t n_wl_166_53_t n_wl_167_53_t n_wl_168_53_t n_wl_169_53_t n_wl_170_53_t n_wl_171_53_t n_wl_172_53_t n_wl_173_53_t n_wl_174_53_t n_wl_175_53_t
+ n_wl_176_53_t n_wl_177_53_t n_wl_178_53_t n_wl_179_53_t n_wl_180_53_t n_wl_181_53_t n_wl_182_53_t n_wl_183_53_t n_wl_184_53_t n_wl_185_53_t n_wl_186_53_t n_wl_187_53_t n_wl_188_53_t n_wl_189_53_t n_wl_190_53_t n_wl_191_53_t
+ n_wl_192_53_t n_wl_193_53_t n_wl_194_53_t n_wl_195_53_t n_wl_196_53_t n_wl_197_53_t n_wl_198_53_t n_wl_199_53_t n_wl_200_53_t n_wl_201_53_t n_wl_202_53_t n_wl_203_53_t n_wl_204_53_t n_wl_205_53_t n_wl_206_53_t n_wl_207_53_t
+ n_wl_208_53_t n_wl_209_53_t n_wl_210_53_t n_wl_211_53_t n_wl_212_53_t n_wl_213_53_t n_wl_214_53_t n_wl_215_53_t n_wl_216_53_t n_wl_217_53_t n_wl_218_53_t n_wl_219_53_t n_wl_220_53_t n_wl_221_53_t n_wl_222_53_t n_wl_223_53_t
+ n_wl_224_53_t n_wl_225_53_t n_wl_226_53_t n_wl_227_53_t n_wl_228_53_t n_wl_229_53_t n_wl_230_53_t n_wl_231_53_t n_wl_232_53_t n_wl_233_53_t n_wl_234_53_t n_wl_235_53_t n_wl_236_53_t n_wl_237_53_t n_wl_238_53_t n_wl_239_53_t
+ n_wl_240_53_t n_wl_241_53_t n_wl_242_53_t n_wl_243_53_t n_wl_244_53_t n_wl_245_53_t n_wl_246_53_t n_wl_247_53_t n_wl_248_53_t n_wl_249_53_t n_wl_250_53_t n_wl_251_53_t n_wl_252_53_t n_wl_253_53_t n_wl_254_53_t n_wl_255_53_t
+ n_wl_0_54_t n_wl_1_54_t n_wl_2_54_t n_wl_3_54_t n_wl_4_54_t n_wl_5_54_t n_wl_6_54_t n_wl_7_54_t n_wl_8_54_t n_wl_9_54_t n_wl_10_54_t n_wl_11_54_t n_wl_12_54_t n_wl_13_54_t n_wl_14_54_t n_wl_15_54_t
+ n_wl_16_54_t n_wl_17_54_t n_wl_18_54_t n_wl_19_54_t n_wl_20_54_t n_wl_21_54_t n_wl_22_54_t n_wl_23_54_t n_wl_24_54_t n_wl_25_54_t n_wl_26_54_t n_wl_27_54_t n_wl_28_54_t n_wl_29_54_t n_wl_30_54_t n_wl_31_54_t
+ n_wl_32_54_t n_wl_33_54_t n_wl_34_54_t n_wl_35_54_t n_wl_36_54_t n_wl_37_54_t n_wl_38_54_t n_wl_39_54_t n_wl_40_54_t n_wl_41_54_t n_wl_42_54_t n_wl_43_54_t n_wl_44_54_t n_wl_45_54_t n_wl_46_54_t n_wl_47_54_t
+ n_wl_48_54_t n_wl_49_54_t n_wl_50_54_t n_wl_51_54_t n_wl_52_54_t n_wl_53_54_t n_wl_54_54_t n_wl_55_54_t n_wl_56_54_t n_wl_57_54_t n_wl_58_54_t n_wl_59_54_t n_wl_60_54_t n_wl_61_54_t n_wl_62_54_t n_wl_63_54_t
+ n_wl_64_54_t n_wl_65_54_t n_wl_66_54_t n_wl_67_54_t n_wl_68_54_t n_wl_69_54_t n_wl_70_54_t n_wl_71_54_t n_wl_72_54_t n_wl_73_54_t n_wl_74_54_t n_wl_75_54_t n_wl_76_54_t n_wl_77_54_t n_wl_78_54_t n_wl_79_54_t
+ n_wl_80_54_t n_wl_81_54_t n_wl_82_54_t n_wl_83_54_t n_wl_84_54_t n_wl_85_54_t n_wl_86_54_t n_wl_87_54_t n_wl_88_54_t n_wl_89_54_t n_wl_90_54_t n_wl_91_54_t n_wl_92_54_t n_wl_93_54_t n_wl_94_54_t n_wl_95_54_t
+ n_wl_96_54_t n_wl_97_54_t n_wl_98_54_t n_wl_99_54_t n_wl_100_54_t n_wl_101_54_t n_wl_102_54_t n_wl_103_54_t n_wl_104_54_t n_wl_105_54_t n_wl_106_54_t n_wl_107_54_t n_wl_108_54_t n_wl_109_54_t n_wl_110_54_t n_wl_111_54_t
+ n_wl_112_54_t n_wl_113_54_t n_wl_114_54_t n_wl_115_54_t n_wl_116_54_t n_wl_117_54_t n_wl_118_54_t n_wl_119_54_t n_wl_120_54_t n_wl_121_54_t n_wl_122_54_t n_wl_123_54_t n_wl_124_54_t n_wl_125_54_t n_wl_126_54_t n_wl_127_54_t
+ n_wl_128_54_t n_wl_129_54_t n_wl_130_54_t n_wl_131_54_t n_wl_132_54_t n_wl_133_54_t n_wl_134_54_t n_wl_135_54_t n_wl_136_54_t n_wl_137_54_t n_wl_138_54_t n_wl_139_54_t n_wl_140_54_t n_wl_141_54_t n_wl_142_54_t n_wl_143_54_t
+ n_wl_144_54_t n_wl_145_54_t n_wl_146_54_t n_wl_147_54_t n_wl_148_54_t n_wl_149_54_t n_wl_150_54_t n_wl_151_54_t n_wl_152_54_t n_wl_153_54_t n_wl_154_54_t n_wl_155_54_t n_wl_156_54_t n_wl_157_54_t n_wl_158_54_t n_wl_159_54_t
+ n_wl_160_54_t n_wl_161_54_t n_wl_162_54_t n_wl_163_54_t n_wl_164_54_t n_wl_165_54_t n_wl_166_54_t n_wl_167_54_t n_wl_168_54_t n_wl_169_54_t n_wl_170_54_t n_wl_171_54_t n_wl_172_54_t n_wl_173_54_t n_wl_174_54_t n_wl_175_54_t
+ n_wl_176_54_t n_wl_177_54_t n_wl_178_54_t n_wl_179_54_t n_wl_180_54_t n_wl_181_54_t n_wl_182_54_t n_wl_183_54_t n_wl_184_54_t n_wl_185_54_t n_wl_186_54_t n_wl_187_54_t n_wl_188_54_t n_wl_189_54_t n_wl_190_54_t n_wl_191_54_t
+ n_wl_192_54_t n_wl_193_54_t n_wl_194_54_t n_wl_195_54_t n_wl_196_54_t n_wl_197_54_t n_wl_198_54_t n_wl_199_54_t n_wl_200_54_t n_wl_201_54_t n_wl_202_54_t n_wl_203_54_t n_wl_204_54_t n_wl_205_54_t n_wl_206_54_t n_wl_207_54_t
+ n_wl_208_54_t n_wl_209_54_t n_wl_210_54_t n_wl_211_54_t n_wl_212_54_t n_wl_213_54_t n_wl_214_54_t n_wl_215_54_t n_wl_216_54_t n_wl_217_54_t n_wl_218_54_t n_wl_219_54_t n_wl_220_54_t n_wl_221_54_t n_wl_222_54_t n_wl_223_54_t
+ n_wl_224_54_t n_wl_225_54_t n_wl_226_54_t n_wl_227_54_t n_wl_228_54_t n_wl_229_54_t n_wl_230_54_t n_wl_231_54_t n_wl_232_54_t n_wl_233_54_t n_wl_234_54_t n_wl_235_54_t n_wl_236_54_t n_wl_237_54_t n_wl_238_54_t n_wl_239_54_t
+ n_wl_240_54_t n_wl_241_54_t n_wl_242_54_t n_wl_243_54_t n_wl_244_54_t n_wl_245_54_t n_wl_246_54_t n_wl_247_54_t n_wl_248_54_t n_wl_249_54_t n_wl_250_54_t n_wl_251_54_t n_wl_252_54_t n_wl_253_54_t n_wl_254_54_t n_wl_255_54_t
+ blprechn_53 wd_53 wrena_53 wrenan_53 sae_53 dout_53
+ yseln_1_53 yseln_2_53 yseln_3_53 yseln_4_53 ysel_1_53 ysel_2_53 ysel_3_53 ysel_4_53
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_54_t n_wl_33_54_t n_wl_34_54_t n_wl_35_54_t n_wl_36_54_t n_wl_37_54_t n_wl_38_54_t n_wl_39_54_t n_wl_40_54_t n_wl_41_54_t n_wl_42_54_t n_wl_43_54_t n_wl_44_54_t n_wl_45_54_t n_wl_46_54_t n_wl_47_54_t
+ n_wl_48_54_t n_wl_49_54_t n_wl_50_54_t n_wl_51_54_t n_wl_52_54_t n_wl_53_54_t n_wl_54_54_t n_wl_55_54_t n_wl_56_54_t n_wl_57_54_t n_wl_58_54_t n_wl_59_54_t n_wl_60_54_t n_wl_61_54_t n_wl_62_54_t n_wl_63_54_t
+ n_wl_64_54_t n_wl_65_54_t n_wl_66_54_t n_wl_67_54_t n_wl_68_54_t n_wl_69_54_t n_wl_70_54_t n_wl_71_54_t n_wl_72_54_t n_wl_73_54_t n_wl_74_54_t n_wl_75_54_t n_wl_76_54_t n_wl_77_54_t n_wl_78_54_t n_wl_79_54_t
+ n_wl_80_54_t n_wl_81_54_t n_wl_82_54_t n_wl_83_54_t n_wl_84_54_t n_wl_85_54_t n_wl_86_54_t n_wl_87_54_t n_wl_88_54_t n_wl_89_54_t n_wl_90_54_t n_wl_91_54_t n_wl_92_54_t n_wl_93_54_t n_wl_94_54_t n_wl_95_54_t
+ n_wl_96_54_t n_wl_97_54_t n_wl_98_54_t n_wl_99_54_t n_wl_100_54_t n_wl_101_54_t n_wl_102_54_t n_wl_103_54_t n_wl_104_54_t n_wl_105_54_t n_wl_106_54_t n_wl_107_54_t n_wl_108_54_t n_wl_109_54_t n_wl_110_54_t n_wl_111_54_t
+ n_wl_112_54_t n_wl_113_54_t n_wl_114_54_t n_wl_115_54_t n_wl_116_54_t n_wl_117_54_t n_wl_118_54_t n_wl_119_54_t n_wl_120_54_t n_wl_121_54_t n_wl_122_54_t n_wl_123_54_t n_wl_124_54_t n_wl_125_54_t n_wl_126_54_t n_wl_127_54_t
+ n_wl_128_54_t n_wl_129_54_t n_wl_130_54_t n_wl_131_54_t n_wl_132_54_t n_wl_133_54_t n_wl_134_54_t n_wl_135_54_t n_wl_136_54_t n_wl_137_54_t n_wl_138_54_t n_wl_139_54_t n_wl_140_54_t n_wl_141_54_t n_wl_142_54_t n_wl_143_54_t
+ n_wl_144_54_t n_wl_145_54_t n_wl_146_54_t n_wl_147_54_t n_wl_148_54_t n_wl_149_54_t n_wl_150_54_t n_wl_151_54_t n_wl_152_54_t n_wl_153_54_t n_wl_154_54_t n_wl_155_54_t n_wl_156_54_t n_wl_157_54_t n_wl_158_54_t n_wl_159_54_t
+ n_wl_160_54_t n_wl_161_54_t n_wl_162_54_t n_wl_163_54_t n_wl_164_54_t n_wl_165_54_t n_wl_166_54_t n_wl_167_54_t n_wl_168_54_t n_wl_169_54_t n_wl_170_54_t n_wl_171_54_t n_wl_172_54_t n_wl_173_54_t n_wl_174_54_t n_wl_175_54_t
+ n_wl_176_54_t n_wl_177_54_t n_wl_178_54_t n_wl_179_54_t n_wl_180_54_t n_wl_181_54_t n_wl_182_54_t n_wl_183_54_t n_wl_184_54_t n_wl_185_54_t n_wl_186_54_t n_wl_187_54_t n_wl_188_54_t n_wl_189_54_t n_wl_190_54_t n_wl_191_54_t
+ n_wl_192_54_t n_wl_193_54_t n_wl_194_54_t n_wl_195_54_t n_wl_196_54_t n_wl_197_54_t n_wl_198_54_t n_wl_199_54_t n_wl_200_54_t n_wl_201_54_t n_wl_202_54_t n_wl_203_54_t n_wl_204_54_t n_wl_205_54_t n_wl_206_54_t n_wl_207_54_t
+ n_wl_208_54_t n_wl_209_54_t n_wl_210_54_t n_wl_211_54_t n_wl_212_54_t n_wl_213_54_t n_wl_214_54_t n_wl_215_54_t n_wl_216_54_t n_wl_217_54_t n_wl_218_54_t n_wl_219_54_t n_wl_220_54_t n_wl_221_54_t n_wl_222_54_t n_wl_223_54_t
+ n_wl_224_54_t n_wl_225_54_t n_wl_226_54_t n_wl_227_54_t n_wl_228_54_t n_wl_229_54_t n_wl_230_54_t n_wl_231_54_t n_wl_232_54_t n_wl_233_54_t n_wl_234_54_t n_wl_235_54_t n_wl_236_54_t n_wl_237_54_t n_wl_238_54_t n_wl_239_54_t
+ n_wl_240_54_t n_wl_241_54_t n_wl_242_54_t n_wl_243_54_t n_wl_244_54_t n_wl_245_54_t n_wl_246_54_t n_wl_247_54_t n_wl_248_54_t n_wl_249_54_t n_wl_250_54_t n_wl_251_54_t n_wl_252_54_t n_wl_253_54_t n_wl_254_54_t n_wl_255_54_t
+ n_wl_0_55_t n_wl_1_55_t n_wl_2_55_t n_wl_3_55_t n_wl_4_55_t n_wl_5_55_t n_wl_6_55_t n_wl_7_55_t n_wl_8_55_t n_wl_9_55_t n_wl_10_55_t n_wl_11_55_t n_wl_12_55_t n_wl_13_55_t n_wl_14_55_t n_wl_15_55_t
+ n_wl_16_55_t n_wl_17_55_t n_wl_18_55_t n_wl_19_55_t n_wl_20_55_t n_wl_21_55_t n_wl_22_55_t n_wl_23_55_t n_wl_24_55_t n_wl_25_55_t n_wl_26_55_t n_wl_27_55_t n_wl_28_55_t n_wl_29_55_t n_wl_30_55_t n_wl_31_55_t
+ n_wl_32_55_t n_wl_33_55_t n_wl_34_55_t n_wl_35_55_t n_wl_36_55_t n_wl_37_55_t n_wl_38_55_t n_wl_39_55_t n_wl_40_55_t n_wl_41_55_t n_wl_42_55_t n_wl_43_55_t n_wl_44_55_t n_wl_45_55_t n_wl_46_55_t n_wl_47_55_t
+ n_wl_48_55_t n_wl_49_55_t n_wl_50_55_t n_wl_51_55_t n_wl_52_55_t n_wl_53_55_t n_wl_54_55_t n_wl_55_55_t n_wl_56_55_t n_wl_57_55_t n_wl_58_55_t n_wl_59_55_t n_wl_60_55_t n_wl_61_55_t n_wl_62_55_t n_wl_63_55_t
+ n_wl_64_55_t n_wl_65_55_t n_wl_66_55_t n_wl_67_55_t n_wl_68_55_t n_wl_69_55_t n_wl_70_55_t n_wl_71_55_t n_wl_72_55_t n_wl_73_55_t n_wl_74_55_t n_wl_75_55_t n_wl_76_55_t n_wl_77_55_t n_wl_78_55_t n_wl_79_55_t
+ n_wl_80_55_t n_wl_81_55_t n_wl_82_55_t n_wl_83_55_t n_wl_84_55_t n_wl_85_55_t n_wl_86_55_t n_wl_87_55_t n_wl_88_55_t n_wl_89_55_t n_wl_90_55_t n_wl_91_55_t n_wl_92_55_t n_wl_93_55_t n_wl_94_55_t n_wl_95_55_t
+ n_wl_96_55_t n_wl_97_55_t n_wl_98_55_t n_wl_99_55_t n_wl_100_55_t n_wl_101_55_t n_wl_102_55_t n_wl_103_55_t n_wl_104_55_t n_wl_105_55_t n_wl_106_55_t n_wl_107_55_t n_wl_108_55_t n_wl_109_55_t n_wl_110_55_t n_wl_111_55_t
+ n_wl_112_55_t n_wl_113_55_t n_wl_114_55_t n_wl_115_55_t n_wl_116_55_t n_wl_117_55_t n_wl_118_55_t n_wl_119_55_t n_wl_120_55_t n_wl_121_55_t n_wl_122_55_t n_wl_123_55_t n_wl_124_55_t n_wl_125_55_t n_wl_126_55_t n_wl_127_55_t
+ n_wl_128_55_t n_wl_129_55_t n_wl_130_55_t n_wl_131_55_t n_wl_132_55_t n_wl_133_55_t n_wl_134_55_t n_wl_135_55_t n_wl_136_55_t n_wl_137_55_t n_wl_138_55_t n_wl_139_55_t n_wl_140_55_t n_wl_141_55_t n_wl_142_55_t n_wl_143_55_t
+ n_wl_144_55_t n_wl_145_55_t n_wl_146_55_t n_wl_147_55_t n_wl_148_55_t n_wl_149_55_t n_wl_150_55_t n_wl_151_55_t n_wl_152_55_t n_wl_153_55_t n_wl_154_55_t n_wl_155_55_t n_wl_156_55_t n_wl_157_55_t n_wl_158_55_t n_wl_159_55_t
+ n_wl_160_55_t n_wl_161_55_t n_wl_162_55_t n_wl_163_55_t n_wl_164_55_t n_wl_165_55_t n_wl_166_55_t n_wl_167_55_t n_wl_168_55_t n_wl_169_55_t n_wl_170_55_t n_wl_171_55_t n_wl_172_55_t n_wl_173_55_t n_wl_174_55_t n_wl_175_55_t
+ n_wl_176_55_t n_wl_177_55_t n_wl_178_55_t n_wl_179_55_t n_wl_180_55_t n_wl_181_55_t n_wl_182_55_t n_wl_183_55_t n_wl_184_55_t n_wl_185_55_t n_wl_186_55_t n_wl_187_55_t n_wl_188_55_t n_wl_189_55_t n_wl_190_55_t n_wl_191_55_t
+ n_wl_192_55_t n_wl_193_55_t n_wl_194_55_t n_wl_195_55_t n_wl_196_55_t n_wl_197_55_t n_wl_198_55_t n_wl_199_55_t n_wl_200_55_t n_wl_201_55_t n_wl_202_55_t n_wl_203_55_t n_wl_204_55_t n_wl_205_55_t n_wl_206_55_t n_wl_207_55_t
+ n_wl_208_55_t n_wl_209_55_t n_wl_210_55_t n_wl_211_55_t n_wl_212_55_t n_wl_213_55_t n_wl_214_55_t n_wl_215_55_t n_wl_216_55_t n_wl_217_55_t n_wl_218_55_t n_wl_219_55_t n_wl_220_55_t n_wl_221_55_t n_wl_222_55_t n_wl_223_55_t
+ n_wl_224_55_t n_wl_225_55_t n_wl_226_55_t n_wl_227_55_t n_wl_228_55_t n_wl_229_55_t n_wl_230_55_t n_wl_231_55_t n_wl_232_55_t n_wl_233_55_t n_wl_234_55_t n_wl_235_55_t n_wl_236_55_t n_wl_237_55_t n_wl_238_55_t n_wl_239_55_t
+ n_wl_240_55_t n_wl_241_55_t n_wl_242_55_t n_wl_243_55_t n_wl_244_55_t n_wl_245_55_t n_wl_246_55_t n_wl_247_55_t n_wl_248_55_t n_wl_249_55_t n_wl_250_55_t n_wl_251_55_t n_wl_252_55_t n_wl_253_55_t n_wl_254_55_t n_wl_255_55_t
+ blprechn_54 wd_54 wrena_54 wrenan_54 sae_54 dout_54
+ yseln_1_54 yseln_2_54 yseln_3_54 yseln_4_54 ysel_1_54 ysel_2_54 ysel_3_54 ysel_4_54
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_55_t n_wl_33_55_t n_wl_34_55_t n_wl_35_55_t n_wl_36_55_t n_wl_37_55_t n_wl_38_55_t n_wl_39_55_t n_wl_40_55_t n_wl_41_55_t n_wl_42_55_t n_wl_43_55_t n_wl_44_55_t n_wl_45_55_t n_wl_46_55_t n_wl_47_55_t
+ n_wl_48_55_t n_wl_49_55_t n_wl_50_55_t n_wl_51_55_t n_wl_52_55_t n_wl_53_55_t n_wl_54_55_t n_wl_55_55_t n_wl_56_55_t n_wl_57_55_t n_wl_58_55_t n_wl_59_55_t n_wl_60_55_t n_wl_61_55_t n_wl_62_55_t n_wl_63_55_t
+ n_wl_64_55_t n_wl_65_55_t n_wl_66_55_t n_wl_67_55_t n_wl_68_55_t n_wl_69_55_t n_wl_70_55_t n_wl_71_55_t n_wl_72_55_t n_wl_73_55_t n_wl_74_55_t n_wl_75_55_t n_wl_76_55_t n_wl_77_55_t n_wl_78_55_t n_wl_79_55_t
+ n_wl_80_55_t n_wl_81_55_t n_wl_82_55_t n_wl_83_55_t n_wl_84_55_t n_wl_85_55_t n_wl_86_55_t n_wl_87_55_t n_wl_88_55_t n_wl_89_55_t n_wl_90_55_t n_wl_91_55_t n_wl_92_55_t n_wl_93_55_t n_wl_94_55_t n_wl_95_55_t
+ n_wl_96_55_t n_wl_97_55_t n_wl_98_55_t n_wl_99_55_t n_wl_100_55_t n_wl_101_55_t n_wl_102_55_t n_wl_103_55_t n_wl_104_55_t n_wl_105_55_t n_wl_106_55_t n_wl_107_55_t n_wl_108_55_t n_wl_109_55_t n_wl_110_55_t n_wl_111_55_t
+ n_wl_112_55_t n_wl_113_55_t n_wl_114_55_t n_wl_115_55_t n_wl_116_55_t n_wl_117_55_t n_wl_118_55_t n_wl_119_55_t n_wl_120_55_t n_wl_121_55_t n_wl_122_55_t n_wl_123_55_t n_wl_124_55_t n_wl_125_55_t n_wl_126_55_t n_wl_127_55_t
+ n_wl_128_55_t n_wl_129_55_t n_wl_130_55_t n_wl_131_55_t n_wl_132_55_t n_wl_133_55_t n_wl_134_55_t n_wl_135_55_t n_wl_136_55_t n_wl_137_55_t n_wl_138_55_t n_wl_139_55_t n_wl_140_55_t n_wl_141_55_t n_wl_142_55_t n_wl_143_55_t
+ n_wl_144_55_t n_wl_145_55_t n_wl_146_55_t n_wl_147_55_t n_wl_148_55_t n_wl_149_55_t n_wl_150_55_t n_wl_151_55_t n_wl_152_55_t n_wl_153_55_t n_wl_154_55_t n_wl_155_55_t n_wl_156_55_t n_wl_157_55_t n_wl_158_55_t n_wl_159_55_t
+ n_wl_160_55_t n_wl_161_55_t n_wl_162_55_t n_wl_163_55_t n_wl_164_55_t n_wl_165_55_t n_wl_166_55_t n_wl_167_55_t n_wl_168_55_t n_wl_169_55_t n_wl_170_55_t n_wl_171_55_t n_wl_172_55_t n_wl_173_55_t n_wl_174_55_t n_wl_175_55_t
+ n_wl_176_55_t n_wl_177_55_t n_wl_178_55_t n_wl_179_55_t n_wl_180_55_t n_wl_181_55_t n_wl_182_55_t n_wl_183_55_t n_wl_184_55_t n_wl_185_55_t n_wl_186_55_t n_wl_187_55_t n_wl_188_55_t n_wl_189_55_t n_wl_190_55_t n_wl_191_55_t
+ n_wl_192_55_t n_wl_193_55_t n_wl_194_55_t n_wl_195_55_t n_wl_196_55_t n_wl_197_55_t n_wl_198_55_t n_wl_199_55_t n_wl_200_55_t n_wl_201_55_t n_wl_202_55_t n_wl_203_55_t n_wl_204_55_t n_wl_205_55_t n_wl_206_55_t n_wl_207_55_t
+ n_wl_208_55_t n_wl_209_55_t n_wl_210_55_t n_wl_211_55_t n_wl_212_55_t n_wl_213_55_t n_wl_214_55_t n_wl_215_55_t n_wl_216_55_t n_wl_217_55_t n_wl_218_55_t n_wl_219_55_t n_wl_220_55_t n_wl_221_55_t n_wl_222_55_t n_wl_223_55_t
+ n_wl_224_55_t n_wl_225_55_t n_wl_226_55_t n_wl_227_55_t n_wl_228_55_t n_wl_229_55_t n_wl_230_55_t n_wl_231_55_t n_wl_232_55_t n_wl_233_55_t n_wl_234_55_t n_wl_235_55_t n_wl_236_55_t n_wl_237_55_t n_wl_238_55_t n_wl_239_55_t
+ n_wl_240_55_t n_wl_241_55_t n_wl_242_55_t n_wl_243_55_t n_wl_244_55_t n_wl_245_55_t n_wl_246_55_t n_wl_247_55_t n_wl_248_55_t n_wl_249_55_t n_wl_250_55_t n_wl_251_55_t n_wl_252_55_t n_wl_253_55_t n_wl_254_55_t n_wl_255_55_t
+ n_wl_0_56_t n_wl_1_56_t n_wl_2_56_t n_wl_3_56_t n_wl_4_56_t n_wl_5_56_t n_wl_6_56_t n_wl_7_56_t n_wl_8_56_t n_wl_9_56_t n_wl_10_56_t n_wl_11_56_t n_wl_12_56_t n_wl_13_56_t n_wl_14_56_t n_wl_15_56_t
+ n_wl_16_56_t n_wl_17_56_t n_wl_18_56_t n_wl_19_56_t n_wl_20_56_t n_wl_21_56_t n_wl_22_56_t n_wl_23_56_t n_wl_24_56_t n_wl_25_56_t n_wl_26_56_t n_wl_27_56_t n_wl_28_56_t n_wl_29_56_t n_wl_30_56_t n_wl_31_56_t
+ n_wl_32_56_t n_wl_33_56_t n_wl_34_56_t n_wl_35_56_t n_wl_36_56_t n_wl_37_56_t n_wl_38_56_t n_wl_39_56_t n_wl_40_56_t n_wl_41_56_t n_wl_42_56_t n_wl_43_56_t n_wl_44_56_t n_wl_45_56_t n_wl_46_56_t n_wl_47_56_t
+ n_wl_48_56_t n_wl_49_56_t n_wl_50_56_t n_wl_51_56_t n_wl_52_56_t n_wl_53_56_t n_wl_54_56_t n_wl_55_56_t n_wl_56_56_t n_wl_57_56_t n_wl_58_56_t n_wl_59_56_t n_wl_60_56_t n_wl_61_56_t n_wl_62_56_t n_wl_63_56_t
+ n_wl_64_56_t n_wl_65_56_t n_wl_66_56_t n_wl_67_56_t n_wl_68_56_t n_wl_69_56_t n_wl_70_56_t n_wl_71_56_t n_wl_72_56_t n_wl_73_56_t n_wl_74_56_t n_wl_75_56_t n_wl_76_56_t n_wl_77_56_t n_wl_78_56_t n_wl_79_56_t
+ n_wl_80_56_t n_wl_81_56_t n_wl_82_56_t n_wl_83_56_t n_wl_84_56_t n_wl_85_56_t n_wl_86_56_t n_wl_87_56_t n_wl_88_56_t n_wl_89_56_t n_wl_90_56_t n_wl_91_56_t n_wl_92_56_t n_wl_93_56_t n_wl_94_56_t n_wl_95_56_t
+ n_wl_96_56_t n_wl_97_56_t n_wl_98_56_t n_wl_99_56_t n_wl_100_56_t n_wl_101_56_t n_wl_102_56_t n_wl_103_56_t n_wl_104_56_t n_wl_105_56_t n_wl_106_56_t n_wl_107_56_t n_wl_108_56_t n_wl_109_56_t n_wl_110_56_t n_wl_111_56_t
+ n_wl_112_56_t n_wl_113_56_t n_wl_114_56_t n_wl_115_56_t n_wl_116_56_t n_wl_117_56_t n_wl_118_56_t n_wl_119_56_t n_wl_120_56_t n_wl_121_56_t n_wl_122_56_t n_wl_123_56_t n_wl_124_56_t n_wl_125_56_t n_wl_126_56_t n_wl_127_56_t
+ n_wl_128_56_t n_wl_129_56_t n_wl_130_56_t n_wl_131_56_t n_wl_132_56_t n_wl_133_56_t n_wl_134_56_t n_wl_135_56_t n_wl_136_56_t n_wl_137_56_t n_wl_138_56_t n_wl_139_56_t n_wl_140_56_t n_wl_141_56_t n_wl_142_56_t n_wl_143_56_t
+ n_wl_144_56_t n_wl_145_56_t n_wl_146_56_t n_wl_147_56_t n_wl_148_56_t n_wl_149_56_t n_wl_150_56_t n_wl_151_56_t n_wl_152_56_t n_wl_153_56_t n_wl_154_56_t n_wl_155_56_t n_wl_156_56_t n_wl_157_56_t n_wl_158_56_t n_wl_159_56_t
+ n_wl_160_56_t n_wl_161_56_t n_wl_162_56_t n_wl_163_56_t n_wl_164_56_t n_wl_165_56_t n_wl_166_56_t n_wl_167_56_t n_wl_168_56_t n_wl_169_56_t n_wl_170_56_t n_wl_171_56_t n_wl_172_56_t n_wl_173_56_t n_wl_174_56_t n_wl_175_56_t
+ n_wl_176_56_t n_wl_177_56_t n_wl_178_56_t n_wl_179_56_t n_wl_180_56_t n_wl_181_56_t n_wl_182_56_t n_wl_183_56_t n_wl_184_56_t n_wl_185_56_t n_wl_186_56_t n_wl_187_56_t n_wl_188_56_t n_wl_189_56_t n_wl_190_56_t n_wl_191_56_t
+ n_wl_192_56_t n_wl_193_56_t n_wl_194_56_t n_wl_195_56_t n_wl_196_56_t n_wl_197_56_t n_wl_198_56_t n_wl_199_56_t n_wl_200_56_t n_wl_201_56_t n_wl_202_56_t n_wl_203_56_t n_wl_204_56_t n_wl_205_56_t n_wl_206_56_t n_wl_207_56_t
+ n_wl_208_56_t n_wl_209_56_t n_wl_210_56_t n_wl_211_56_t n_wl_212_56_t n_wl_213_56_t n_wl_214_56_t n_wl_215_56_t n_wl_216_56_t n_wl_217_56_t n_wl_218_56_t n_wl_219_56_t n_wl_220_56_t n_wl_221_56_t n_wl_222_56_t n_wl_223_56_t
+ n_wl_224_56_t n_wl_225_56_t n_wl_226_56_t n_wl_227_56_t n_wl_228_56_t n_wl_229_56_t n_wl_230_56_t n_wl_231_56_t n_wl_232_56_t n_wl_233_56_t n_wl_234_56_t n_wl_235_56_t n_wl_236_56_t n_wl_237_56_t n_wl_238_56_t n_wl_239_56_t
+ n_wl_240_56_t n_wl_241_56_t n_wl_242_56_t n_wl_243_56_t n_wl_244_56_t n_wl_245_56_t n_wl_246_56_t n_wl_247_56_t n_wl_248_56_t n_wl_249_56_t n_wl_250_56_t n_wl_251_56_t n_wl_252_56_t n_wl_253_56_t n_wl_254_56_t n_wl_255_56_t
+ blprechn_55 wd_55 wrena_55 wrenan_55 sae_55 dout_55
+ yseln_1_55 yseln_2_55 yseln_3_55 yseln_4_55 ysel_1_55 ysel_2_55 ysel_3_55 ysel_4_55
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_56_t n_wl_33_56_t n_wl_34_56_t n_wl_35_56_t n_wl_36_56_t n_wl_37_56_t n_wl_38_56_t n_wl_39_56_t n_wl_40_56_t n_wl_41_56_t n_wl_42_56_t n_wl_43_56_t n_wl_44_56_t n_wl_45_56_t n_wl_46_56_t n_wl_47_56_t
+ n_wl_48_56_t n_wl_49_56_t n_wl_50_56_t n_wl_51_56_t n_wl_52_56_t n_wl_53_56_t n_wl_54_56_t n_wl_55_56_t n_wl_56_56_t n_wl_57_56_t n_wl_58_56_t n_wl_59_56_t n_wl_60_56_t n_wl_61_56_t n_wl_62_56_t n_wl_63_56_t
+ n_wl_64_56_t n_wl_65_56_t n_wl_66_56_t n_wl_67_56_t n_wl_68_56_t n_wl_69_56_t n_wl_70_56_t n_wl_71_56_t n_wl_72_56_t n_wl_73_56_t n_wl_74_56_t n_wl_75_56_t n_wl_76_56_t n_wl_77_56_t n_wl_78_56_t n_wl_79_56_t
+ n_wl_80_56_t n_wl_81_56_t n_wl_82_56_t n_wl_83_56_t n_wl_84_56_t n_wl_85_56_t n_wl_86_56_t n_wl_87_56_t n_wl_88_56_t n_wl_89_56_t n_wl_90_56_t n_wl_91_56_t n_wl_92_56_t n_wl_93_56_t n_wl_94_56_t n_wl_95_56_t
+ n_wl_96_56_t n_wl_97_56_t n_wl_98_56_t n_wl_99_56_t n_wl_100_56_t n_wl_101_56_t n_wl_102_56_t n_wl_103_56_t n_wl_104_56_t n_wl_105_56_t n_wl_106_56_t n_wl_107_56_t n_wl_108_56_t n_wl_109_56_t n_wl_110_56_t n_wl_111_56_t
+ n_wl_112_56_t n_wl_113_56_t n_wl_114_56_t n_wl_115_56_t n_wl_116_56_t n_wl_117_56_t n_wl_118_56_t n_wl_119_56_t n_wl_120_56_t n_wl_121_56_t n_wl_122_56_t n_wl_123_56_t n_wl_124_56_t n_wl_125_56_t n_wl_126_56_t n_wl_127_56_t
+ n_wl_128_56_t n_wl_129_56_t n_wl_130_56_t n_wl_131_56_t n_wl_132_56_t n_wl_133_56_t n_wl_134_56_t n_wl_135_56_t n_wl_136_56_t n_wl_137_56_t n_wl_138_56_t n_wl_139_56_t n_wl_140_56_t n_wl_141_56_t n_wl_142_56_t n_wl_143_56_t
+ n_wl_144_56_t n_wl_145_56_t n_wl_146_56_t n_wl_147_56_t n_wl_148_56_t n_wl_149_56_t n_wl_150_56_t n_wl_151_56_t n_wl_152_56_t n_wl_153_56_t n_wl_154_56_t n_wl_155_56_t n_wl_156_56_t n_wl_157_56_t n_wl_158_56_t n_wl_159_56_t
+ n_wl_160_56_t n_wl_161_56_t n_wl_162_56_t n_wl_163_56_t n_wl_164_56_t n_wl_165_56_t n_wl_166_56_t n_wl_167_56_t n_wl_168_56_t n_wl_169_56_t n_wl_170_56_t n_wl_171_56_t n_wl_172_56_t n_wl_173_56_t n_wl_174_56_t n_wl_175_56_t
+ n_wl_176_56_t n_wl_177_56_t n_wl_178_56_t n_wl_179_56_t n_wl_180_56_t n_wl_181_56_t n_wl_182_56_t n_wl_183_56_t n_wl_184_56_t n_wl_185_56_t n_wl_186_56_t n_wl_187_56_t n_wl_188_56_t n_wl_189_56_t n_wl_190_56_t n_wl_191_56_t
+ n_wl_192_56_t n_wl_193_56_t n_wl_194_56_t n_wl_195_56_t n_wl_196_56_t n_wl_197_56_t n_wl_198_56_t n_wl_199_56_t n_wl_200_56_t n_wl_201_56_t n_wl_202_56_t n_wl_203_56_t n_wl_204_56_t n_wl_205_56_t n_wl_206_56_t n_wl_207_56_t
+ n_wl_208_56_t n_wl_209_56_t n_wl_210_56_t n_wl_211_56_t n_wl_212_56_t n_wl_213_56_t n_wl_214_56_t n_wl_215_56_t n_wl_216_56_t n_wl_217_56_t n_wl_218_56_t n_wl_219_56_t n_wl_220_56_t n_wl_221_56_t n_wl_222_56_t n_wl_223_56_t
+ n_wl_224_56_t n_wl_225_56_t n_wl_226_56_t n_wl_227_56_t n_wl_228_56_t n_wl_229_56_t n_wl_230_56_t n_wl_231_56_t n_wl_232_56_t n_wl_233_56_t n_wl_234_56_t n_wl_235_56_t n_wl_236_56_t n_wl_237_56_t n_wl_238_56_t n_wl_239_56_t
+ n_wl_240_56_t n_wl_241_56_t n_wl_242_56_t n_wl_243_56_t n_wl_244_56_t n_wl_245_56_t n_wl_246_56_t n_wl_247_56_t n_wl_248_56_t n_wl_249_56_t n_wl_250_56_t n_wl_251_56_t n_wl_252_56_t n_wl_253_56_t n_wl_254_56_t n_wl_255_56_t
+ n_wl_0_57_t n_wl_1_57_t n_wl_2_57_t n_wl_3_57_t n_wl_4_57_t n_wl_5_57_t n_wl_6_57_t n_wl_7_57_t n_wl_8_57_t n_wl_9_57_t n_wl_10_57_t n_wl_11_57_t n_wl_12_57_t n_wl_13_57_t n_wl_14_57_t n_wl_15_57_t
+ n_wl_16_57_t n_wl_17_57_t n_wl_18_57_t n_wl_19_57_t n_wl_20_57_t n_wl_21_57_t n_wl_22_57_t n_wl_23_57_t n_wl_24_57_t n_wl_25_57_t n_wl_26_57_t n_wl_27_57_t n_wl_28_57_t n_wl_29_57_t n_wl_30_57_t n_wl_31_57_t
+ n_wl_32_57_t n_wl_33_57_t n_wl_34_57_t n_wl_35_57_t n_wl_36_57_t n_wl_37_57_t n_wl_38_57_t n_wl_39_57_t n_wl_40_57_t n_wl_41_57_t n_wl_42_57_t n_wl_43_57_t n_wl_44_57_t n_wl_45_57_t n_wl_46_57_t n_wl_47_57_t
+ n_wl_48_57_t n_wl_49_57_t n_wl_50_57_t n_wl_51_57_t n_wl_52_57_t n_wl_53_57_t n_wl_54_57_t n_wl_55_57_t n_wl_56_57_t n_wl_57_57_t n_wl_58_57_t n_wl_59_57_t n_wl_60_57_t n_wl_61_57_t n_wl_62_57_t n_wl_63_57_t
+ n_wl_64_57_t n_wl_65_57_t n_wl_66_57_t n_wl_67_57_t n_wl_68_57_t n_wl_69_57_t n_wl_70_57_t n_wl_71_57_t n_wl_72_57_t n_wl_73_57_t n_wl_74_57_t n_wl_75_57_t n_wl_76_57_t n_wl_77_57_t n_wl_78_57_t n_wl_79_57_t
+ n_wl_80_57_t n_wl_81_57_t n_wl_82_57_t n_wl_83_57_t n_wl_84_57_t n_wl_85_57_t n_wl_86_57_t n_wl_87_57_t n_wl_88_57_t n_wl_89_57_t n_wl_90_57_t n_wl_91_57_t n_wl_92_57_t n_wl_93_57_t n_wl_94_57_t n_wl_95_57_t
+ n_wl_96_57_t n_wl_97_57_t n_wl_98_57_t n_wl_99_57_t n_wl_100_57_t n_wl_101_57_t n_wl_102_57_t n_wl_103_57_t n_wl_104_57_t n_wl_105_57_t n_wl_106_57_t n_wl_107_57_t n_wl_108_57_t n_wl_109_57_t n_wl_110_57_t n_wl_111_57_t
+ n_wl_112_57_t n_wl_113_57_t n_wl_114_57_t n_wl_115_57_t n_wl_116_57_t n_wl_117_57_t n_wl_118_57_t n_wl_119_57_t n_wl_120_57_t n_wl_121_57_t n_wl_122_57_t n_wl_123_57_t n_wl_124_57_t n_wl_125_57_t n_wl_126_57_t n_wl_127_57_t
+ n_wl_128_57_t n_wl_129_57_t n_wl_130_57_t n_wl_131_57_t n_wl_132_57_t n_wl_133_57_t n_wl_134_57_t n_wl_135_57_t n_wl_136_57_t n_wl_137_57_t n_wl_138_57_t n_wl_139_57_t n_wl_140_57_t n_wl_141_57_t n_wl_142_57_t n_wl_143_57_t
+ n_wl_144_57_t n_wl_145_57_t n_wl_146_57_t n_wl_147_57_t n_wl_148_57_t n_wl_149_57_t n_wl_150_57_t n_wl_151_57_t n_wl_152_57_t n_wl_153_57_t n_wl_154_57_t n_wl_155_57_t n_wl_156_57_t n_wl_157_57_t n_wl_158_57_t n_wl_159_57_t
+ n_wl_160_57_t n_wl_161_57_t n_wl_162_57_t n_wl_163_57_t n_wl_164_57_t n_wl_165_57_t n_wl_166_57_t n_wl_167_57_t n_wl_168_57_t n_wl_169_57_t n_wl_170_57_t n_wl_171_57_t n_wl_172_57_t n_wl_173_57_t n_wl_174_57_t n_wl_175_57_t
+ n_wl_176_57_t n_wl_177_57_t n_wl_178_57_t n_wl_179_57_t n_wl_180_57_t n_wl_181_57_t n_wl_182_57_t n_wl_183_57_t n_wl_184_57_t n_wl_185_57_t n_wl_186_57_t n_wl_187_57_t n_wl_188_57_t n_wl_189_57_t n_wl_190_57_t n_wl_191_57_t
+ n_wl_192_57_t n_wl_193_57_t n_wl_194_57_t n_wl_195_57_t n_wl_196_57_t n_wl_197_57_t n_wl_198_57_t n_wl_199_57_t n_wl_200_57_t n_wl_201_57_t n_wl_202_57_t n_wl_203_57_t n_wl_204_57_t n_wl_205_57_t n_wl_206_57_t n_wl_207_57_t
+ n_wl_208_57_t n_wl_209_57_t n_wl_210_57_t n_wl_211_57_t n_wl_212_57_t n_wl_213_57_t n_wl_214_57_t n_wl_215_57_t n_wl_216_57_t n_wl_217_57_t n_wl_218_57_t n_wl_219_57_t n_wl_220_57_t n_wl_221_57_t n_wl_222_57_t n_wl_223_57_t
+ n_wl_224_57_t n_wl_225_57_t n_wl_226_57_t n_wl_227_57_t n_wl_228_57_t n_wl_229_57_t n_wl_230_57_t n_wl_231_57_t n_wl_232_57_t n_wl_233_57_t n_wl_234_57_t n_wl_235_57_t n_wl_236_57_t n_wl_237_57_t n_wl_238_57_t n_wl_239_57_t
+ n_wl_240_57_t n_wl_241_57_t n_wl_242_57_t n_wl_243_57_t n_wl_244_57_t n_wl_245_57_t n_wl_246_57_t n_wl_247_57_t n_wl_248_57_t n_wl_249_57_t n_wl_250_57_t n_wl_251_57_t n_wl_252_57_t n_wl_253_57_t n_wl_254_57_t n_wl_255_57_t
+ blprechn_56 wd_56 wrena_56 wrenan_56 sae_56 dout_56
+ yseln_1_56 yseln_2_56 yseln_3_56 yseln_4_56 ysel_1_56 ysel_2_56 ysel_3_56 ysel_4_56
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_57_t n_wl_33_57_t n_wl_34_57_t n_wl_35_57_t n_wl_36_57_t n_wl_37_57_t n_wl_38_57_t n_wl_39_57_t n_wl_40_57_t n_wl_41_57_t n_wl_42_57_t n_wl_43_57_t n_wl_44_57_t n_wl_45_57_t n_wl_46_57_t n_wl_47_57_t
+ n_wl_48_57_t n_wl_49_57_t n_wl_50_57_t n_wl_51_57_t n_wl_52_57_t n_wl_53_57_t n_wl_54_57_t n_wl_55_57_t n_wl_56_57_t n_wl_57_57_t n_wl_58_57_t n_wl_59_57_t n_wl_60_57_t n_wl_61_57_t n_wl_62_57_t n_wl_63_57_t
+ n_wl_64_57_t n_wl_65_57_t n_wl_66_57_t n_wl_67_57_t n_wl_68_57_t n_wl_69_57_t n_wl_70_57_t n_wl_71_57_t n_wl_72_57_t n_wl_73_57_t n_wl_74_57_t n_wl_75_57_t n_wl_76_57_t n_wl_77_57_t n_wl_78_57_t n_wl_79_57_t
+ n_wl_80_57_t n_wl_81_57_t n_wl_82_57_t n_wl_83_57_t n_wl_84_57_t n_wl_85_57_t n_wl_86_57_t n_wl_87_57_t n_wl_88_57_t n_wl_89_57_t n_wl_90_57_t n_wl_91_57_t n_wl_92_57_t n_wl_93_57_t n_wl_94_57_t n_wl_95_57_t
+ n_wl_96_57_t n_wl_97_57_t n_wl_98_57_t n_wl_99_57_t n_wl_100_57_t n_wl_101_57_t n_wl_102_57_t n_wl_103_57_t n_wl_104_57_t n_wl_105_57_t n_wl_106_57_t n_wl_107_57_t n_wl_108_57_t n_wl_109_57_t n_wl_110_57_t n_wl_111_57_t
+ n_wl_112_57_t n_wl_113_57_t n_wl_114_57_t n_wl_115_57_t n_wl_116_57_t n_wl_117_57_t n_wl_118_57_t n_wl_119_57_t n_wl_120_57_t n_wl_121_57_t n_wl_122_57_t n_wl_123_57_t n_wl_124_57_t n_wl_125_57_t n_wl_126_57_t n_wl_127_57_t
+ n_wl_128_57_t n_wl_129_57_t n_wl_130_57_t n_wl_131_57_t n_wl_132_57_t n_wl_133_57_t n_wl_134_57_t n_wl_135_57_t n_wl_136_57_t n_wl_137_57_t n_wl_138_57_t n_wl_139_57_t n_wl_140_57_t n_wl_141_57_t n_wl_142_57_t n_wl_143_57_t
+ n_wl_144_57_t n_wl_145_57_t n_wl_146_57_t n_wl_147_57_t n_wl_148_57_t n_wl_149_57_t n_wl_150_57_t n_wl_151_57_t n_wl_152_57_t n_wl_153_57_t n_wl_154_57_t n_wl_155_57_t n_wl_156_57_t n_wl_157_57_t n_wl_158_57_t n_wl_159_57_t
+ n_wl_160_57_t n_wl_161_57_t n_wl_162_57_t n_wl_163_57_t n_wl_164_57_t n_wl_165_57_t n_wl_166_57_t n_wl_167_57_t n_wl_168_57_t n_wl_169_57_t n_wl_170_57_t n_wl_171_57_t n_wl_172_57_t n_wl_173_57_t n_wl_174_57_t n_wl_175_57_t
+ n_wl_176_57_t n_wl_177_57_t n_wl_178_57_t n_wl_179_57_t n_wl_180_57_t n_wl_181_57_t n_wl_182_57_t n_wl_183_57_t n_wl_184_57_t n_wl_185_57_t n_wl_186_57_t n_wl_187_57_t n_wl_188_57_t n_wl_189_57_t n_wl_190_57_t n_wl_191_57_t
+ n_wl_192_57_t n_wl_193_57_t n_wl_194_57_t n_wl_195_57_t n_wl_196_57_t n_wl_197_57_t n_wl_198_57_t n_wl_199_57_t n_wl_200_57_t n_wl_201_57_t n_wl_202_57_t n_wl_203_57_t n_wl_204_57_t n_wl_205_57_t n_wl_206_57_t n_wl_207_57_t
+ n_wl_208_57_t n_wl_209_57_t n_wl_210_57_t n_wl_211_57_t n_wl_212_57_t n_wl_213_57_t n_wl_214_57_t n_wl_215_57_t n_wl_216_57_t n_wl_217_57_t n_wl_218_57_t n_wl_219_57_t n_wl_220_57_t n_wl_221_57_t n_wl_222_57_t n_wl_223_57_t
+ n_wl_224_57_t n_wl_225_57_t n_wl_226_57_t n_wl_227_57_t n_wl_228_57_t n_wl_229_57_t n_wl_230_57_t n_wl_231_57_t n_wl_232_57_t n_wl_233_57_t n_wl_234_57_t n_wl_235_57_t n_wl_236_57_t n_wl_237_57_t n_wl_238_57_t n_wl_239_57_t
+ n_wl_240_57_t n_wl_241_57_t n_wl_242_57_t n_wl_243_57_t n_wl_244_57_t n_wl_245_57_t n_wl_246_57_t n_wl_247_57_t n_wl_248_57_t n_wl_249_57_t n_wl_250_57_t n_wl_251_57_t n_wl_252_57_t n_wl_253_57_t n_wl_254_57_t n_wl_255_57_t
+ n_wl_0_58_t n_wl_1_58_t n_wl_2_58_t n_wl_3_58_t n_wl_4_58_t n_wl_5_58_t n_wl_6_58_t n_wl_7_58_t n_wl_8_58_t n_wl_9_58_t n_wl_10_58_t n_wl_11_58_t n_wl_12_58_t n_wl_13_58_t n_wl_14_58_t n_wl_15_58_t
+ n_wl_16_58_t n_wl_17_58_t n_wl_18_58_t n_wl_19_58_t n_wl_20_58_t n_wl_21_58_t n_wl_22_58_t n_wl_23_58_t n_wl_24_58_t n_wl_25_58_t n_wl_26_58_t n_wl_27_58_t n_wl_28_58_t n_wl_29_58_t n_wl_30_58_t n_wl_31_58_t
+ n_wl_32_58_t n_wl_33_58_t n_wl_34_58_t n_wl_35_58_t n_wl_36_58_t n_wl_37_58_t n_wl_38_58_t n_wl_39_58_t n_wl_40_58_t n_wl_41_58_t n_wl_42_58_t n_wl_43_58_t n_wl_44_58_t n_wl_45_58_t n_wl_46_58_t n_wl_47_58_t
+ n_wl_48_58_t n_wl_49_58_t n_wl_50_58_t n_wl_51_58_t n_wl_52_58_t n_wl_53_58_t n_wl_54_58_t n_wl_55_58_t n_wl_56_58_t n_wl_57_58_t n_wl_58_58_t n_wl_59_58_t n_wl_60_58_t n_wl_61_58_t n_wl_62_58_t n_wl_63_58_t
+ n_wl_64_58_t n_wl_65_58_t n_wl_66_58_t n_wl_67_58_t n_wl_68_58_t n_wl_69_58_t n_wl_70_58_t n_wl_71_58_t n_wl_72_58_t n_wl_73_58_t n_wl_74_58_t n_wl_75_58_t n_wl_76_58_t n_wl_77_58_t n_wl_78_58_t n_wl_79_58_t
+ n_wl_80_58_t n_wl_81_58_t n_wl_82_58_t n_wl_83_58_t n_wl_84_58_t n_wl_85_58_t n_wl_86_58_t n_wl_87_58_t n_wl_88_58_t n_wl_89_58_t n_wl_90_58_t n_wl_91_58_t n_wl_92_58_t n_wl_93_58_t n_wl_94_58_t n_wl_95_58_t
+ n_wl_96_58_t n_wl_97_58_t n_wl_98_58_t n_wl_99_58_t n_wl_100_58_t n_wl_101_58_t n_wl_102_58_t n_wl_103_58_t n_wl_104_58_t n_wl_105_58_t n_wl_106_58_t n_wl_107_58_t n_wl_108_58_t n_wl_109_58_t n_wl_110_58_t n_wl_111_58_t
+ n_wl_112_58_t n_wl_113_58_t n_wl_114_58_t n_wl_115_58_t n_wl_116_58_t n_wl_117_58_t n_wl_118_58_t n_wl_119_58_t n_wl_120_58_t n_wl_121_58_t n_wl_122_58_t n_wl_123_58_t n_wl_124_58_t n_wl_125_58_t n_wl_126_58_t n_wl_127_58_t
+ n_wl_128_58_t n_wl_129_58_t n_wl_130_58_t n_wl_131_58_t n_wl_132_58_t n_wl_133_58_t n_wl_134_58_t n_wl_135_58_t n_wl_136_58_t n_wl_137_58_t n_wl_138_58_t n_wl_139_58_t n_wl_140_58_t n_wl_141_58_t n_wl_142_58_t n_wl_143_58_t
+ n_wl_144_58_t n_wl_145_58_t n_wl_146_58_t n_wl_147_58_t n_wl_148_58_t n_wl_149_58_t n_wl_150_58_t n_wl_151_58_t n_wl_152_58_t n_wl_153_58_t n_wl_154_58_t n_wl_155_58_t n_wl_156_58_t n_wl_157_58_t n_wl_158_58_t n_wl_159_58_t
+ n_wl_160_58_t n_wl_161_58_t n_wl_162_58_t n_wl_163_58_t n_wl_164_58_t n_wl_165_58_t n_wl_166_58_t n_wl_167_58_t n_wl_168_58_t n_wl_169_58_t n_wl_170_58_t n_wl_171_58_t n_wl_172_58_t n_wl_173_58_t n_wl_174_58_t n_wl_175_58_t
+ n_wl_176_58_t n_wl_177_58_t n_wl_178_58_t n_wl_179_58_t n_wl_180_58_t n_wl_181_58_t n_wl_182_58_t n_wl_183_58_t n_wl_184_58_t n_wl_185_58_t n_wl_186_58_t n_wl_187_58_t n_wl_188_58_t n_wl_189_58_t n_wl_190_58_t n_wl_191_58_t
+ n_wl_192_58_t n_wl_193_58_t n_wl_194_58_t n_wl_195_58_t n_wl_196_58_t n_wl_197_58_t n_wl_198_58_t n_wl_199_58_t n_wl_200_58_t n_wl_201_58_t n_wl_202_58_t n_wl_203_58_t n_wl_204_58_t n_wl_205_58_t n_wl_206_58_t n_wl_207_58_t
+ n_wl_208_58_t n_wl_209_58_t n_wl_210_58_t n_wl_211_58_t n_wl_212_58_t n_wl_213_58_t n_wl_214_58_t n_wl_215_58_t n_wl_216_58_t n_wl_217_58_t n_wl_218_58_t n_wl_219_58_t n_wl_220_58_t n_wl_221_58_t n_wl_222_58_t n_wl_223_58_t
+ n_wl_224_58_t n_wl_225_58_t n_wl_226_58_t n_wl_227_58_t n_wl_228_58_t n_wl_229_58_t n_wl_230_58_t n_wl_231_58_t n_wl_232_58_t n_wl_233_58_t n_wl_234_58_t n_wl_235_58_t n_wl_236_58_t n_wl_237_58_t n_wl_238_58_t n_wl_239_58_t
+ n_wl_240_58_t n_wl_241_58_t n_wl_242_58_t n_wl_243_58_t n_wl_244_58_t n_wl_245_58_t n_wl_246_58_t n_wl_247_58_t n_wl_248_58_t n_wl_249_58_t n_wl_250_58_t n_wl_251_58_t n_wl_252_58_t n_wl_253_58_t n_wl_254_58_t n_wl_255_58_t
+ blprechn_57 wd_57 wrena_57 wrenan_57 sae_57 dout_57
+ yseln_1_57 yseln_2_57 yseln_3_57 yseln_4_57 ysel_1_57 ysel_2_57 ysel_3_57 ysel_4_57
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_58_t n_wl_33_58_t n_wl_34_58_t n_wl_35_58_t n_wl_36_58_t n_wl_37_58_t n_wl_38_58_t n_wl_39_58_t n_wl_40_58_t n_wl_41_58_t n_wl_42_58_t n_wl_43_58_t n_wl_44_58_t n_wl_45_58_t n_wl_46_58_t n_wl_47_58_t
+ n_wl_48_58_t n_wl_49_58_t n_wl_50_58_t n_wl_51_58_t n_wl_52_58_t n_wl_53_58_t n_wl_54_58_t n_wl_55_58_t n_wl_56_58_t n_wl_57_58_t n_wl_58_58_t n_wl_59_58_t n_wl_60_58_t n_wl_61_58_t n_wl_62_58_t n_wl_63_58_t
+ n_wl_64_58_t n_wl_65_58_t n_wl_66_58_t n_wl_67_58_t n_wl_68_58_t n_wl_69_58_t n_wl_70_58_t n_wl_71_58_t n_wl_72_58_t n_wl_73_58_t n_wl_74_58_t n_wl_75_58_t n_wl_76_58_t n_wl_77_58_t n_wl_78_58_t n_wl_79_58_t
+ n_wl_80_58_t n_wl_81_58_t n_wl_82_58_t n_wl_83_58_t n_wl_84_58_t n_wl_85_58_t n_wl_86_58_t n_wl_87_58_t n_wl_88_58_t n_wl_89_58_t n_wl_90_58_t n_wl_91_58_t n_wl_92_58_t n_wl_93_58_t n_wl_94_58_t n_wl_95_58_t
+ n_wl_96_58_t n_wl_97_58_t n_wl_98_58_t n_wl_99_58_t n_wl_100_58_t n_wl_101_58_t n_wl_102_58_t n_wl_103_58_t n_wl_104_58_t n_wl_105_58_t n_wl_106_58_t n_wl_107_58_t n_wl_108_58_t n_wl_109_58_t n_wl_110_58_t n_wl_111_58_t
+ n_wl_112_58_t n_wl_113_58_t n_wl_114_58_t n_wl_115_58_t n_wl_116_58_t n_wl_117_58_t n_wl_118_58_t n_wl_119_58_t n_wl_120_58_t n_wl_121_58_t n_wl_122_58_t n_wl_123_58_t n_wl_124_58_t n_wl_125_58_t n_wl_126_58_t n_wl_127_58_t
+ n_wl_128_58_t n_wl_129_58_t n_wl_130_58_t n_wl_131_58_t n_wl_132_58_t n_wl_133_58_t n_wl_134_58_t n_wl_135_58_t n_wl_136_58_t n_wl_137_58_t n_wl_138_58_t n_wl_139_58_t n_wl_140_58_t n_wl_141_58_t n_wl_142_58_t n_wl_143_58_t
+ n_wl_144_58_t n_wl_145_58_t n_wl_146_58_t n_wl_147_58_t n_wl_148_58_t n_wl_149_58_t n_wl_150_58_t n_wl_151_58_t n_wl_152_58_t n_wl_153_58_t n_wl_154_58_t n_wl_155_58_t n_wl_156_58_t n_wl_157_58_t n_wl_158_58_t n_wl_159_58_t
+ n_wl_160_58_t n_wl_161_58_t n_wl_162_58_t n_wl_163_58_t n_wl_164_58_t n_wl_165_58_t n_wl_166_58_t n_wl_167_58_t n_wl_168_58_t n_wl_169_58_t n_wl_170_58_t n_wl_171_58_t n_wl_172_58_t n_wl_173_58_t n_wl_174_58_t n_wl_175_58_t
+ n_wl_176_58_t n_wl_177_58_t n_wl_178_58_t n_wl_179_58_t n_wl_180_58_t n_wl_181_58_t n_wl_182_58_t n_wl_183_58_t n_wl_184_58_t n_wl_185_58_t n_wl_186_58_t n_wl_187_58_t n_wl_188_58_t n_wl_189_58_t n_wl_190_58_t n_wl_191_58_t
+ n_wl_192_58_t n_wl_193_58_t n_wl_194_58_t n_wl_195_58_t n_wl_196_58_t n_wl_197_58_t n_wl_198_58_t n_wl_199_58_t n_wl_200_58_t n_wl_201_58_t n_wl_202_58_t n_wl_203_58_t n_wl_204_58_t n_wl_205_58_t n_wl_206_58_t n_wl_207_58_t
+ n_wl_208_58_t n_wl_209_58_t n_wl_210_58_t n_wl_211_58_t n_wl_212_58_t n_wl_213_58_t n_wl_214_58_t n_wl_215_58_t n_wl_216_58_t n_wl_217_58_t n_wl_218_58_t n_wl_219_58_t n_wl_220_58_t n_wl_221_58_t n_wl_222_58_t n_wl_223_58_t
+ n_wl_224_58_t n_wl_225_58_t n_wl_226_58_t n_wl_227_58_t n_wl_228_58_t n_wl_229_58_t n_wl_230_58_t n_wl_231_58_t n_wl_232_58_t n_wl_233_58_t n_wl_234_58_t n_wl_235_58_t n_wl_236_58_t n_wl_237_58_t n_wl_238_58_t n_wl_239_58_t
+ n_wl_240_58_t n_wl_241_58_t n_wl_242_58_t n_wl_243_58_t n_wl_244_58_t n_wl_245_58_t n_wl_246_58_t n_wl_247_58_t n_wl_248_58_t n_wl_249_58_t n_wl_250_58_t n_wl_251_58_t n_wl_252_58_t n_wl_253_58_t n_wl_254_58_t n_wl_255_58_t
+ n_wl_0_59_t n_wl_1_59_t n_wl_2_59_t n_wl_3_59_t n_wl_4_59_t n_wl_5_59_t n_wl_6_59_t n_wl_7_59_t n_wl_8_59_t n_wl_9_59_t n_wl_10_59_t n_wl_11_59_t n_wl_12_59_t n_wl_13_59_t n_wl_14_59_t n_wl_15_59_t
+ n_wl_16_59_t n_wl_17_59_t n_wl_18_59_t n_wl_19_59_t n_wl_20_59_t n_wl_21_59_t n_wl_22_59_t n_wl_23_59_t n_wl_24_59_t n_wl_25_59_t n_wl_26_59_t n_wl_27_59_t n_wl_28_59_t n_wl_29_59_t n_wl_30_59_t n_wl_31_59_t
+ n_wl_32_59_t n_wl_33_59_t n_wl_34_59_t n_wl_35_59_t n_wl_36_59_t n_wl_37_59_t n_wl_38_59_t n_wl_39_59_t n_wl_40_59_t n_wl_41_59_t n_wl_42_59_t n_wl_43_59_t n_wl_44_59_t n_wl_45_59_t n_wl_46_59_t n_wl_47_59_t
+ n_wl_48_59_t n_wl_49_59_t n_wl_50_59_t n_wl_51_59_t n_wl_52_59_t n_wl_53_59_t n_wl_54_59_t n_wl_55_59_t n_wl_56_59_t n_wl_57_59_t n_wl_58_59_t n_wl_59_59_t n_wl_60_59_t n_wl_61_59_t n_wl_62_59_t n_wl_63_59_t
+ n_wl_64_59_t n_wl_65_59_t n_wl_66_59_t n_wl_67_59_t n_wl_68_59_t n_wl_69_59_t n_wl_70_59_t n_wl_71_59_t n_wl_72_59_t n_wl_73_59_t n_wl_74_59_t n_wl_75_59_t n_wl_76_59_t n_wl_77_59_t n_wl_78_59_t n_wl_79_59_t
+ n_wl_80_59_t n_wl_81_59_t n_wl_82_59_t n_wl_83_59_t n_wl_84_59_t n_wl_85_59_t n_wl_86_59_t n_wl_87_59_t n_wl_88_59_t n_wl_89_59_t n_wl_90_59_t n_wl_91_59_t n_wl_92_59_t n_wl_93_59_t n_wl_94_59_t n_wl_95_59_t
+ n_wl_96_59_t n_wl_97_59_t n_wl_98_59_t n_wl_99_59_t n_wl_100_59_t n_wl_101_59_t n_wl_102_59_t n_wl_103_59_t n_wl_104_59_t n_wl_105_59_t n_wl_106_59_t n_wl_107_59_t n_wl_108_59_t n_wl_109_59_t n_wl_110_59_t n_wl_111_59_t
+ n_wl_112_59_t n_wl_113_59_t n_wl_114_59_t n_wl_115_59_t n_wl_116_59_t n_wl_117_59_t n_wl_118_59_t n_wl_119_59_t n_wl_120_59_t n_wl_121_59_t n_wl_122_59_t n_wl_123_59_t n_wl_124_59_t n_wl_125_59_t n_wl_126_59_t n_wl_127_59_t
+ n_wl_128_59_t n_wl_129_59_t n_wl_130_59_t n_wl_131_59_t n_wl_132_59_t n_wl_133_59_t n_wl_134_59_t n_wl_135_59_t n_wl_136_59_t n_wl_137_59_t n_wl_138_59_t n_wl_139_59_t n_wl_140_59_t n_wl_141_59_t n_wl_142_59_t n_wl_143_59_t
+ n_wl_144_59_t n_wl_145_59_t n_wl_146_59_t n_wl_147_59_t n_wl_148_59_t n_wl_149_59_t n_wl_150_59_t n_wl_151_59_t n_wl_152_59_t n_wl_153_59_t n_wl_154_59_t n_wl_155_59_t n_wl_156_59_t n_wl_157_59_t n_wl_158_59_t n_wl_159_59_t
+ n_wl_160_59_t n_wl_161_59_t n_wl_162_59_t n_wl_163_59_t n_wl_164_59_t n_wl_165_59_t n_wl_166_59_t n_wl_167_59_t n_wl_168_59_t n_wl_169_59_t n_wl_170_59_t n_wl_171_59_t n_wl_172_59_t n_wl_173_59_t n_wl_174_59_t n_wl_175_59_t
+ n_wl_176_59_t n_wl_177_59_t n_wl_178_59_t n_wl_179_59_t n_wl_180_59_t n_wl_181_59_t n_wl_182_59_t n_wl_183_59_t n_wl_184_59_t n_wl_185_59_t n_wl_186_59_t n_wl_187_59_t n_wl_188_59_t n_wl_189_59_t n_wl_190_59_t n_wl_191_59_t
+ n_wl_192_59_t n_wl_193_59_t n_wl_194_59_t n_wl_195_59_t n_wl_196_59_t n_wl_197_59_t n_wl_198_59_t n_wl_199_59_t n_wl_200_59_t n_wl_201_59_t n_wl_202_59_t n_wl_203_59_t n_wl_204_59_t n_wl_205_59_t n_wl_206_59_t n_wl_207_59_t
+ n_wl_208_59_t n_wl_209_59_t n_wl_210_59_t n_wl_211_59_t n_wl_212_59_t n_wl_213_59_t n_wl_214_59_t n_wl_215_59_t n_wl_216_59_t n_wl_217_59_t n_wl_218_59_t n_wl_219_59_t n_wl_220_59_t n_wl_221_59_t n_wl_222_59_t n_wl_223_59_t
+ n_wl_224_59_t n_wl_225_59_t n_wl_226_59_t n_wl_227_59_t n_wl_228_59_t n_wl_229_59_t n_wl_230_59_t n_wl_231_59_t n_wl_232_59_t n_wl_233_59_t n_wl_234_59_t n_wl_235_59_t n_wl_236_59_t n_wl_237_59_t n_wl_238_59_t n_wl_239_59_t
+ n_wl_240_59_t n_wl_241_59_t n_wl_242_59_t n_wl_243_59_t n_wl_244_59_t n_wl_245_59_t n_wl_246_59_t n_wl_247_59_t n_wl_248_59_t n_wl_249_59_t n_wl_250_59_t n_wl_251_59_t n_wl_252_59_t n_wl_253_59_t n_wl_254_59_t n_wl_255_59_t
+ blprechn_58 wd_58 wrena_58 wrenan_58 sae_58 dout_58
+ yseln_1_58 yseln_2_58 yseln_3_58 yseln_4_58 ysel_1_58 ysel_2_58 ysel_3_58 ysel_4_58
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_59_t n_wl_33_59_t n_wl_34_59_t n_wl_35_59_t n_wl_36_59_t n_wl_37_59_t n_wl_38_59_t n_wl_39_59_t n_wl_40_59_t n_wl_41_59_t n_wl_42_59_t n_wl_43_59_t n_wl_44_59_t n_wl_45_59_t n_wl_46_59_t n_wl_47_59_t
+ n_wl_48_59_t n_wl_49_59_t n_wl_50_59_t n_wl_51_59_t n_wl_52_59_t n_wl_53_59_t n_wl_54_59_t n_wl_55_59_t n_wl_56_59_t n_wl_57_59_t n_wl_58_59_t n_wl_59_59_t n_wl_60_59_t n_wl_61_59_t n_wl_62_59_t n_wl_63_59_t
+ n_wl_64_59_t n_wl_65_59_t n_wl_66_59_t n_wl_67_59_t n_wl_68_59_t n_wl_69_59_t n_wl_70_59_t n_wl_71_59_t n_wl_72_59_t n_wl_73_59_t n_wl_74_59_t n_wl_75_59_t n_wl_76_59_t n_wl_77_59_t n_wl_78_59_t n_wl_79_59_t
+ n_wl_80_59_t n_wl_81_59_t n_wl_82_59_t n_wl_83_59_t n_wl_84_59_t n_wl_85_59_t n_wl_86_59_t n_wl_87_59_t n_wl_88_59_t n_wl_89_59_t n_wl_90_59_t n_wl_91_59_t n_wl_92_59_t n_wl_93_59_t n_wl_94_59_t n_wl_95_59_t
+ n_wl_96_59_t n_wl_97_59_t n_wl_98_59_t n_wl_99_59_t n_wl_100_59_t n_wl_101_59_t n_wl_102_59_t n_wl_103_59_t n_wl_104_59_t n_wl_105_59_t n_wl_106_59_t n_wl_107_59_t n_wl_108_59_t n_wl_109_59_t n_wl_110_59_t n_wl_111_59_t
+ n_wl_112_59_t n_wl_113_59_t n_wl_114_59_t n_wl_115_59_t n_wl_116_59_t n_wl_117_59_t n_wl_118_59_t n_wl_119_59_t n_wl_120_59_t n_wl_121_59_t n_wl_122_59_t n_wl_123_59_t n_wl_124_59_t n_wl_125_59_t n_wl_126_59_t n_wl_127_59_t
+ n_wl_128_59_t n_wl_129_59_t n_wl_130_59_t n_wl_131_59_t n_wl_132_59_t n_wl_133_59_t n_wl_134_59_t n_wl_135_59_t n_wl_136_59_t n_wl_137_59_t n_wl_138_59_t n_wl_139_59_t n_wl_140_59_t n_wl_141_59_t n_wl_142_59_t n_wl_143_59_t
+ n_wl_144_59_t n_wl_145_59_t n_wl_146_59_t n_wl_147_59_t n_wl_148_59_t n_wl_149_59_t n_wl_150_59_t n_wl_151_59_t n_wl_152_59_t n_wl_153_59_t n_wl_154_59_t n_wl_155_59_t n_wl_156_59_t n_wl_157_59_t n_wl_158_59_t n_wl_159_59_t
+ n_wl_160_59_t n_wl_161_59_t n_wl_162_59_t n_wl_163_59_t n_wl_164_59_t n_wl_165_59_t n_wl_166_59_t n_wl_167_59_t n_wl_168_59_t n_wl_169_59_t n_wl_170_59_t n_wl_171_59_t n_wl_172_59_t n_wl_173_59_t n_wl_174_59_t n_wl_175_59_t
+ n_wl_176_59_t n_wl_177_59_t n_wl_178_59_t n_wl_179_59_t n_wl_180_59_t n_wl_181_59_t n_wl_182_59_t n_wl_183_59_t n_wl_184_59_t n_wl_185_59_t n_wl_186_59_t n_wl_187_59_t n_wl_188_59_t n_wl_189_59_t n_wl_190_59_t n_wl_191_59_t
+ n_wl_192_59_t n_wl_193_59_t n_wl_194_59_t n_wl_195_59_t n_wl_196_59_t n_wl_197_59_t n_wl_198_59_t n_wl_199_59_t n_wl_200_59_t n_wl_201_59_t n_wl_202_59_t n_wl_203_59_t n_wl_204_59_t n_wl_205_59_t n_wl_206_59_t n_wl_207_59_t
+ n_wl_208_59_t n_wl_209_59_t n_wl_210_59_t n_wl_211_59_t n_wl_212_59_t n_wl_213_59_t n_wl_214_59_t n_wl_215_59_t n_wl_216_59_t n_wl_217_59_t n_wl_218_59_t n_wl_219_59_t n_wl_220_59_t n_wl_221_59_t n_wl_222_59_t n_wl_223_59_t
+ n_wl_224_59_t n_wl_225_59_t n_wl_226_59_t n_wl_227_59_t n_wl_228_59_t n_wl_229_59_t n_wl_230_59_t n_wl_231_59_t n_wl_232_59_t n_wl_233_59_t n_wl_234_59_t n_wl_235_59_t n_wl_236_59_t n_wl_237_59_t n_wl_238_59_t n_wl_239_59_t
+ n_wl_240_59_t n_wl_241_59_t n_wl_242_59_t n_wl_243_59_t n_wl_244_59_t n_wl_245_59_t n_wl_246_59_t n_wl_247_59_t n_wl_248_59_t n_wl_249_59_t n_wl_250_59_t n_wl_251_59_t n_wl_252_59_t n_wl_253_59_t n_wl_254_59_t n_wl_255_59_t
+ n_wl_0_60_t n_wl_1_60_t n_wl_2_60_t n_wl_3_60_t n_wl_4_60_t n_wl_5_60_t n_wl_6_60_t n_wl_7_60_t n_wl_8_60_t n_wl_9_60_t n_wl_10_60_t n_wl_11_60_t n_wl_12_60_t n_wl_13_60_t n_wl_14_60_t n_wl_15_60_t
+ n_wl_16_60_t n_wl_17_60_t n_wl_18_60_t n_wl_19_60_t n_wl_20_60_t n_wl_21_60_t n_wl_22_60_t n_wl_23_60_t n_wl_24_60_t n_wl_25_60_t n_wl_26_60_t n_wl_27_60_t n_wl_28_60_t n_wl_29_60_t n_wl_30_60_t n_wl_31_60_t
+ n_wl_32_60_t n_wl_33_60_t n_wl_34_60_t n_wl_35_60_t n_wl_36_60_t n_wl_37_60_t n_wl_38_60_t n_wl_39_60_t n_wl_40_60_t n_wl_41_60_t n_wl_42_60_t n_wl_43_60_t n_wl_44_60_t n_wl_45_60_t n_wl_46_60_t n_wl_47_60_t
+ n_wl_48_60_t n_wl_49_60_t n_wl_50_60_t n_wl_51_60_t n_wl_52_60_t n_wl_53_60_t n_wl_54_60_t n_wl_55_60_t n_wl_56_60_t n_wl_57_60_t n_wl_58_60_t n_wl_59_60_t n_wl_60_60_t n_wl_61_60_t n_wl_62_60_t n_wl_63_60_t
+ n_wl_64_60_t n_wl_65_60_t n_wl_66_60_t n_wl_67_60_t n_wl_68_60_t n_wl_69_60_t n_wl_70_60_t n_wl_71_60_t n_wl_72_60_t n_wl_73_60_t n_wl_74_60_t n_wl_75_60_t n_wl_76_60_t n_wl_77_60_t n_wl_78_60_t n_wl_79_60_t
+ n_wl_80_60_t n_wl_81_60_t n_wl_82_60_t n_wl_83_60_t n_wl_84_60_t n_wl_85_60_t n_wl_86_60_t n_wl_87_60_t n_wl_88_60_t n_wl_89_60_t n_wl_90_60_t n_wl_91_60_t n_wl_92_60_t n_wl_93_60_t n_wl_94_60_t n_wl_95_60_t
+ n_wl_96_60_t n_wl_97_60_t n_wl_98_60_t n_wl_99_60_t n_wl_100_60_t n_wl_101_60_t n_wl_102_60_t n_wl_103_60_t n_wl_104_60_t n_wl_105_60_t n_wl_106_60_t n_wl_107_60_t n_wl_108_60_t n_wl_109_60_t n_wl_110_60_t n_wl_111_60_t
+ n_wl_112_60_t n_wl_113_60_t n_wl_114_60_t n_wl_115_60_t n_wl_116_60_t n_wl_117_60_t n_wl_118_60_t n_wl_119_60_t n_wl_120_60_t n_wl_121_60_t n_wl_122_60_t n_wl_123_60_t n_wl_124_60_t n_wl_125_60_t n_wl_126_60_t n_wl_127_60_t
+ n_wl_128_60_t n_wl_129_60_t n_wl_130_60_t n_wl_131_60_t n_wl_132_60_t n_wl_133_60_t n_wl_134_60_t n_wl_135_60_t n_wl_136_60_t n_wl_137_60_t n_wl_138_60_t n_wl_139_60_t n_wl_140_60_t n_wl_141_60_t n_wl_142_60_t n_wl_143_60_t
+ n_wl_144_60_t n_wl_145_60_t n_wl_146_60_t n_wl_147_60_t n_wl_148_60_t n_wl_149_60_t n_wl_150_60_t n_wl_151_60_t n_wl_152_60_t n_wl_153_60_t n_wl_154_60_t n_wl_155_60_t n_wl_156_60_t n_wl_157_60_t n_wl_158_60_t n_wl_159_60_t
+ n_wl_160_60_t n_wl_161_60_t n_wl_162_60_t n_wl_163_60_t n_wl_164_60_t n_wl_165_60_t n_wl_166_60_t n_wl_167_60_t n_wl_168_60_t n_wl_169_60_t n_wl_170_60_t n_wl_171_60_t n_wl_172_60_t n_wl_173_60_t n_wl_174_60_t n_wl_175_60_t
+ n_wl_176_60_t n_wl_177_60_t n_wl_178_60_t n_wl_179_60_t n_wl_180_60_t n_wl_181_60_t n_wl_182_60_t n_wl_183_60_t n_wl_184_60_t n_wl_185_60_t n_wl_186_60_t n_wl_187_60_t n_wl_188_60_t n_wl_189_60_t n_wl_190_60_t n_wl_191_60_t
+ n_wl_192_60_t n_wl_193_60_t n_wl_194_60_t n_wl_195_60_t n_wl_196_60_t n_wl_197_60_t n_wl_198_60_t n_wl_199_60_t n_wl_200_60_t n_wl_201_60_t n_wl_202_60_t n_wl_203_60_t n_wl_204_60_t n_wl_205_60_t n_wl_206_60_t n_wl_207_60_t
+ n_wl_208_60_t n_wl_209_60_t n_wl_210_60_t n_wl_211_60_t n_wl_212_60_t n_wl_213_60_t n_wl_214_60_t n_wl_215_60_t n_wl_216_60_t n_wl_217_60_t n_wl_218_60_t n_wl_219_60_t n_wl_220_60_t n_wl_221_60_t n_wl_222_60_t n_wl_223_60_t
+ n_wl_224_60_t n_wl_225_60_t n_wl_226_60_t n_wl_227_60_t n_wl_228_60_t n_wl_229_60_t n_wl_230_60_t n_wl_231_60_t n_wl_232_60_t n_wl_233_60_t n_wl_234_60_t n_wl_235_60_t n_wl_236_60_t n_wl_237_60_t n_wl_238_60_t n_wl_239_60_t
+ n_wl_240_60_t n_wl_241_60_t n_wl_242_60_t n_wl_243_60_t n_wl_244_60_t n_wl_245_60_t n_wl_246_60_t n_wl_247_60_t n_wl_248_60_t n_wl_249_60_t n_wl_250_60_t n_wl_251_60_t n_wl_252_60_t n_wl_253_60_t n_wl_254_60_t n_wl_255_60_t
+ blprechn_59 wd_59 wrena_59 wrenan_59 sae_59 dout_59
+ yseln_1_59 yseln_2_59 yseln_3_59 yseln_4_59 ysel_1_59 ysel_2_59 ysel_3_59 ysel_4_59
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_60_t n_wl_33_60_t n_wl_34_60_t n_wl_35_60_t n_wl_36_60_t n_wl_37_60_t n_wl_38_60_t n_wl_39_60_t n_wl_40_60_t n_wl_41_60_t n_wl_42_60_t n_wl_43_60_t n_wl_44_60_t n_wl_45_60_t n_wl_46_60_t n_wl_47_60_t
+ n_wl_48_60_t n_wl_49_60_t n_wl_50_60_t n_wl_51_60_t n_wl_52_60_t n_wl_53_60_t n_wl_54_60_t n_wl_55_60_t n_wl_56_60_t n_wl_57_60_t n_wl_58_60_t n_wl_59_60_t n_wl_60_60_t n_wl_61_60_t n_wl_62_60_t n_wl_63_60_t
+ n_wl_64_60_t n_wl_65_60_t n_wl_66_60_t n_wl_67_60_t n_wl_68_60_t n_wl_69_60_t n_wl_70_60_t n_wl_71_60_t n_wl_72_60_t n_wl_73_60_t n_wl_74_60_t n_wl_75_60_t n_wl_76_60_t n_wl_77_60_t n_wl_78_60_t n_wl_79_60_t
+ n_wl_80_60_t n_wl_81_60_t n_wl_82_60_t n_wl_83_60_t n_wl_84_60_t n_wl_85_60_t n_wl_86_60_t n_wl_87_60_t n_wl_88_60_t n_wl_89_60_t n_wl_90_60_t n_wl_91_60_t n_wl_92_60_t n_wl_93_60_t n_wl_94_60_t n_wl_95_60_t
+ n_wl_96_60_t n_wl_97_60_t n_wl_98_60_t n_wl_99_60_t n_wl_100_60_t n_wl_101_60_t n_wl_102_60_t n_wl_103_60_t n_wl_104_60_t n_wl_105_60_t n_wl_106_60_t n_wl_107_60_t n_wl_108_60_t n_wl_109_60_t n_wl_110_60_t n_wl_111_60_t
+ n_wl_112_60_t n_wl_113_60_t n_wl_114_60_t n_wl_115_60_t n_wl_116_60_t n_wl_117_60_t n_wl_118_60_t n_wl_119_60_t n_wl_120_60_t n_wl_121_60_t n_wl_122_60_t n_wl_123_60_t n_wl_124_60_t n_wl_125_60_t n_wl_126_60_t n_wl_127_60_t
+ n_wl_128_60_t n_wl_129_60_t n_wl_130_60_t n_wl_131_60_t n_wl_132_60_t n_wl_133_60_t n_wl_134_60_t n_wl_135_60_t n_wl_136_60_t n_wl_137_60_t n_wl_138_60_t n_wl_139_60_t n_wl_140_60_t n_wl_141_60_t n_wl_142_60_t n_wl_143_60_t
+ n_wl_144_60_t n_wl_145_60_t n_wl_146_60_t n_wl_147_60_t n_wl_148_60_t n_wl_149_60_t n_wl_150_60_t n_wl_151_60_t n_wl_152_60_t n_wl_153_60_t n_wl_154_60_t n_wl_155_60_t n_wl_156_60_t n_wl_157_60_t n_wl_158_60_t n_wl_159_60_t
+ n_wl_160_60_t n_wl_161_60_t n_wl_162_60_t n_wl_163_60_t n_wl_164_60_t n_wl_165_60_t n_wl_166_60_t n_wl_167_60_t n_wl_168_60_t n_wl_169_60_t n_wl_170_60_t n_wl_171_60_t n_wl_172_60_t n_wl_173_60_t n_wl_174_60_t n_wl_175_60_t
+ n_wl_176_60_t n_wl_177_60_t n_wl_178_60_t n_wl_179_60_t n_wl_180_60_t n_wl_181_60_t n_wl_182_60_t n_wl_183_60_t n_wl_184_60_t n_wl_185_60_t n_wl_186_60_t n_wl_187_60_t n_wl_188_60_t n_wl_189_60_t n_wl_190_60_t n_wl_191_60_t
+ n_wl_192_60_t n_wl_193_60_t n_wl_194_60_t n_wl_195_60_t n_wl_196_60_t n_wl_197_60_t n_wl_198_60_t n_wl_199_60_t n_wl_200_60_t n_wl_201_60_t n_wl_202_60_t n_wl_203_60_t n_wl_204_60_t n_wl_205_60_t n_wl_206_60_t n_wl_207_60_t
+ n_wl_208_60_t n_wl_209_60_t n_wl_210_60_t n_wl_211_60_t n_wl_212_60_t n_wl_213_60_t n_wl_214_60_t n_wl_215_60_t n_wl_216_60_t n_wl_217_60_t n_wl_218_60_t n_wl_219_60_t n_wl_220_60_t n_wl_221_60_t n_wl_222_60_t n_wl_223_60_t
+ n_wl_224_60_t n_wl_225_60_t n_wl_226_60_t n_wl_227_60_t n_wl_228_60_t n_wl_229_60_t n_wl_230_60_t n_wl_231_60_t n_wl_232_60_t n_wl_233_60_t n_wl_234_60_t n_wl_235_60_t n_wl_236_60_t n_wl_237_60_t n_wl_238_60_t n_wl_239_60_t
+ n_wl_240_60_t n_wl_241_60_t n_wl_242_60_t n_wl_243_60_t n_wl_244_60_t n_wl_245_60_t n_wl_246_60_t n_wl_247_60_t n_wl_248_60_t n_wl_249_60_t n_wl_250_60_t n_wl_251_60_t n_wl_252_60_t n_wl_253_60_t n_wl_254_60_t n_wl_255_60_t
+ n_wl_0_61_t n_wl_1_61_t n_wl_2_61_t n_wl_3_61_t n_wl_4_61_t n_wl_5_61_t n_wl_6_61_t n_wl_7_61_t n_wl_8_61_t n_wl_9_61_t n_wl_10_61_t n_wl_11_61_t n_wl_12_61_t n_wl_13_61_t n_wl_14_61_t n_wl_15_61_t
+ n_wl_16_61_t n_wl_17_61_t n_wl_18_61_t n_wl_19_61_t n_wl_20_61_t n_wl_21_61_t n_wl_22_61_t n_wl_23_61_t n_wl_24_61_t n_wl_25_61_t n_wl_26_61_t n_wl_27_61_t n_wl_28_61_t n_wl_29_61_t n_wl_30_61_t n_wl_31_61_t
+ n_wl_32_61_t n_wl_33_61_t n_wl_34_61_t n_wl_35_61_t n_wl_36_61_t n_wl_37_61_t n_wl_38_61_t n_wl_39_61_t n_wl_40_61_t n_wl_41_61_t n_wl_42_61_t n_wl_43_61_t n_wl_44_61_t n_wl_45_61_t n_wl_46_61_t n_wl_47_61_t
+ n_wl_48_61_t n_wl_49_61_t n_wl_50_61_t n_wl_51_61_t n_wl_52_61_t n_wl_53_61_t n_wl_54_61_t n_wl_55_61_t n_wl_56_61_t n_wl_57_61_t n_wl_58_61_t n_wl_59_61_t n_wl_60_61_t n_wl_61_61_t n_wl_62_61_t n_wl_63_61_t
+ n_wl_64_61_t n_wl_65_61_t n_wl_66_61_t n_wl_67_61_t n_wl_68_61_t n_wl_69_61_t n_wl_70_61_t n_wl_71_61_t n_wl_72_61_t n_wl_73_61_t n_wl_74_61_t n_wl_75_61_t n_wl_76_61_t n_wl_77_61_t n_wl_78_61_t n_wl_79_61_t
+ n_wl_80_61_t n_wl_81_61_t n_wl_82_61_t n_wl_83_61_t n_wl_84_61_t n_wl_85_61_t n_wl_86_61_t n_wl_87_61_t n_wl_88_61_t n_wl_89_61_t n_wl_90_61_t n_wl_91_61_t n_wl_92_61_t n_wl_93_61_t n_wl_94_61_t n_wl_95_61_t
+ n_wl_96_61_t n_wl_97_61_t n_wl_98_61_t n_wl_99_61_t n_wl_100_61_t n_wl_101_61_t n_wl_102_61_t n_wl_103_61_t n_wl_104_61_t n_wl_105_61_t n_wl_106_61_t n_wl_107_61_t n_wl_108_61_t n_wl_109_61_t n_wl_110_61_t n_wl_111_61_t
+ n_wl_112_61_t n_wl_113_61_t n_wl_114_61_t n_wl_115_61_t n_wl_116_61_t n_wl_117_61_t n_wl_118_61_t n_wl_119_61_t n_wl_120_61_t n_wl_121_61_t n_wl_122_61_t n_wl_123_61_t n_wl_124_61_t n_wl_125_61_t n_wl_126_61_t n_wl_127_61_t
+ n_wl_128_61_t n_wl_129_61_t n_wl_130_61_t n_wl_131_61_t n_wl_132_61_t n_wl_133_61_t n_wl_134_61_t n_wl_135_61_t n_wl_136_61_t n_wl_137_61_t n_wl_138_61_t n_wl_139_61_t n_wl_140_61_t n_wl_141_61_t n_wl_142_61_t n_wl_143_61_t
+ n_wl_144_61_t n_wl_145_61_t n_wl_146_61_t n_wl_147_61_t n_wl_148_61_t n_wl_149_61_t n_wl_150_61_t n_wl_151_61_t n_wl_152_61_t n_wl_153_61_t n_wl_154_61_t n_wl_155_61_t n_wl_156_61_t n_wl_157_61_t n_wl_158_61_t n_wl_159_61_t
+ n_wl_160_61_t n_wl_161_61_t n_wl_162_61_t n_wl_163_61_t n_wl_164_61_t n_wl_165_61_t n_wl_166_61_t n_wl_167_61_t n_wl_168_61_t n_wl_169_61_t n_wl_170_61_t n_wl_171_61_t n_wl_172_61_t n_wl_173_61_t n_wl_174_61_t n_wl_175_61_t
+ n_wl_176_61_t n_wl_177_61_t n_wl_178_61_t n_wl_179_61_t n_wl_180_61_t n_wl_181_61_t n_wl_182_61_t n_wl_183_61_t n_wl_184_61_t n_wl_185_61_t n_wl_186_61_t n_wl_187_61_t n_wl_188_61_t n_wl_189_61_t n_wl_190_61_t n_wl_191_61_t
+ n_wl_192_61_t n_wl_193_61_t n_wl_194_61_t n_wl_195_61_t n_wl_196_61_t n_wl_197_61_t n_wl_198_61_t n_wl_199_61_t n_wl_200_61_t n_wl_201_61_t n_wl_202_61_t n_wl_203_61_t n_wl_204_61_t n_wl_205_61_t n_wl_206_61_t n_wl_207_61_t
+ n_wl_208_61_t n_wl_209_61_t n_wl_210_61_t n_wl_211_61_t n_wl_212_61_t n_wl_213_61_t n_wl_214_61_t n_wl_215_61_t n_wl_216_61_t n_wl_217_61_t n_wl_218_61_t n_wl_219_61_t n_wl_220_61_t n_wl_221_61_t n_wl_222_61_t n_wl_223_61_t
+ n_wl_224_61_t n_wl_225_61_t n_wl_226_61_t n_wl_227_61_t n_wl_228_61_t n_wl_229_61_t n_wl_230_61_t n_wl_231_61_t n_wl_232_61_t n_wl_233_61_t n_wl_234_61_t n_wl_235_61_t n_wl_236_61_t n_wl_237_61_t n_wl_238_61_t n_wl_239_61_t
+ n_wl_240_61_t n_wl_241_61_t n_wl_242_61_t n_wl_243_61_t n_wl_244_61_t n_wl_245_61_t n_wl_246_61_t n_wl_247_61_t n_wl_248_61_t n_wl_249_61_t n_wl_250_61_t n_wl_251_61_t n_wl_252_61_t n_wl_253_61_t n_wl_254_61_t n_wl_255_61_t
+ blprechn_60 wd_60 wrena_60 wrenan_60 sae_60 dout_60
+ yseln_1_60 yseln_2_60 yseln_3_60 yseln_4_60 ysel_1_60 ysel_2_60 ysel_3_60 ysel_4_60
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_61_t n_wl_33_61_t n_wl_34_61_t n_wl_35_61_t n_wl_36_61_t n_wl_37_61_t n_wl_38_61_t n_wl_39_61_t n_wl_40_61_t n_wl_41_61_t n_wl_42_61_t n_wl_43_61_t n_wl_44_61_t n_wl_45_61_t n_wl_46_61_t n_wl_47_61_t
+ n_wl_48_61_t n_wl_49_61_t n_wl_50_61_t n_wl_51_61_t n_wl_52_61_t n_wl_53_61_t n_wl_54_61_t n_wl_55_61_t n_wl_56_61_t n_wl_57_61_t n_wl_58_61_t n_wl_59_61_t n_wl_60_61_t n_wl_61_61_t n_wl_62_61_t n_wl_63_61_t
+ n_wl_64_61_t n_wl_65_61_t n_wl_66_61_t n_wl_67_61_t n_wl_68_61_t n_wl_69_61_t n_wl_70_61_t n_wl_71_61_t n_wl_72_61_t n_wl_73_61_t n_wl_74_61_t n_wl_75_61_t n_wl_76_61_t n_wl_77_61_t n_wl_78_61_t n_wl_79_61_t
+ n_wl_80_61_t n_wl_81_61_t n_wl_82_61_t n_wl_83_61_t n_wl_84_61_t n_wl_85_61_t n_wl_86_61_t n_wl_87_61_t n_wl_88_61_t n_wl_89_61_t n_wl_90_61_t n_wl_91_61_t n_wl_92_61_t n_wl_93_61_t n_wl_94_61_t n_wl_95_61_t
+ n_wl_96_61_t n_wl_97_61_t n_wl_98_61_t n_wl_99_61_t n_wl_100_61_t n_wl_101_61_t n_wl_102_61_t n_wl_103_61_t n_wl_104_61_t n_wl_105_61_t n_wl_106_61_t n_wl_107_61_t n_wl_108_61_t n_wl_109_61_t n_wl_110_61_t n_wl_111_61_t
+ n_wl_112_61_t n_wl_113_61_t n_wl_114_61_t n_wl_115_61_t n_wl_116_61_t n_wl_117_61_t n_wl_118_61_t n_wl_119_61_t n_wl_120_61_t n_wl_121_61_t n_wl_122_61_t n_wl_123_61_t n_wl_124_61_t n_wl_125_61_t n_wl_126_61_t n_wl_127_61_t
+ n_wl_128_61_t n_wl_129_61_t n_wl_130_61_t n_wl_131_61_t n_wl_132_61_t n_wl_133_61_t n_wl_134_61_t n_wl_135_61_t n_wl_136_61_t n_wl_137_61_t n_wl_138_61_t n_wl_139_61_t n_wl_140_61_t n_wl_141_61_t n_wl_142_61_t n_wl_143_61_t
+ n_wl_144_61_t n_wl_145_61_t n_wl_146_61_t n_wl_147_61_t n_wl_148_61_t n_wl_149_61_t n_wl_150_61_t n_wl_151_61_t n_wl_152_61_t n_wl_153_61_t n_wl_154_61_t n_wl_155_61_t n_wl_156_61_t n_wl_157_61_t n_wl_158_61_t n_wl_159_61_t
+ n_wl_160_61_t n_wl_161_61_t n_wl_162_61_t n_wl_163_61_t n_wl_164_61_t n_wl_165_61_t n_wl_166_61_t n_wl_167_61_t n_wl_168_61_t n_wl_169_61_t n_wl_170_61_t n_wl_171_61_t n_wl_172_61_t n_wl_173_61_t n_wl_174_61_t n_wl_175_61_t
+ n_wl_176_61_t n_wl_177_61_t n_wl_178_61_t n_wl_179_61_t n_wl_180_61_t n_wl_181_61_t n_wl_182_61_t n_wl_183_61_t n_wl_184_61_t n_wl_185_61_t n_wl_186_61_t n_wl_187_61_t n_wl_188_61_t n_wl_189_61_t n_wl_190_61_t n_wl_191_61_t
+ n_wl_192_61_t n_wl_193_61_t n_wl_194_61_t n_wl_195_61_t n_wl_196_61_t n_wl_197_61_t n_wl_198_61_t n_wl_199_61_t n_wl_200_61_t n_wl_201_61_t n_wl_202_61_t n_wl_203_61_t n_wl_204_61_t n_wl_205_61_t n_wl_206_61_t n_wl_207_61_t
+ n_wl_208_61_t n_wl_209_61_t n_wl_210_61_t n_wl_211_61_t n_wl_212_61_t n_wl_213_61_t n_wl_214_61_t n_wl_215_61_t n_wl_216_61_t n_wl_217_61_t n_wl_218_61_t n_wl_219_61_t n_wl_220_61_t n_wl_221_61_t n_wl_222_61_t n_wl_223_61_t
+ n_wl_224_61_t n_wl_225_61_t n_wl_226_61_t n_wl_227_61_t n_wl_228_61_t n_wl_229_61_t n_wl_230_61_t n_wl_231_61_t n_wl_232_61_t n_wl_233_61_t n_wl_234_61_t n_wl_235_61_t n_wl_236_61_t n_wl_237_61_t n_wl_238_61_t n_wl_239_61_t
+ n_wl_240_61_t n_wl_241_61_t n_wl_242_61_t n_wl_243_61_t n_wl_244_61_t n_wl_245_61_t n_wl_246_61_t n_wl_247_61_t n_wl_248_61_t n_wl_249_61_t n_wl_250_61_t n_wl_251_61_t n_wl_252_61_t n_wl_253_61_t n_wl_254_61_t n_wl_255_61_t
+ n_wl_0_62_t n_wl_1_62_t n_wl_2_62_t n_wl_3_62_t n_wl_4_62_t n_wl_5_62_t n_wl_6_62_t n_wl_7_62_t n_wl_8_62_t n_wl_9_62_t n_wl_10_62_t n_wl_11_62_t n_wl_12_62_t n_wl_13_62_t n_wl_14_62_t n_wl_15_62_t
+ n_wl_16_62_t n_wl_17_62_t n_wl_18_62_t n_wl_19_62_t n_wl_20_62_t n_wl_21_62_t n_wl_22_62_t n_wl_23_62_t n_wl_24_62_t n_wl_25_62_t n_wl_26_62_t n_wl_27_62_t n_wl_28_62_t n_wl_29_62_t n_wl_30_62_t n_wl_31_62_t
+ n_wl_32_62_t n_wl_33_62_t n_wl_34_62_t n_wl_35_62_t n_wl_36_62_t n_wl_37_62_t n_wl_38_62_t n_wl_39_62_t n_wl_40_62_t n_wl_41_62_t n_wl_42_62_t n_wl_43_62_t n_wl_44_62_t n_wl_45_62_t n_wl_46_62_t n_wl_47_62_t
+ n_wl_48_62_t n_wl_49_62_t n_wl_50_62_t n_wl_51_62_t n_wl_52_62_t n_wl_53_62_t n_wl_54_62_t n_wl_55_62_t n_wl_56_62_t n_wl_57_62_t n_wl_58_62_t n_wl_59_62_t n_wl_60_62_t n_wl_61_62_t n_wl_62_62_t n_wl_63_62_t
+ n_wl_64_62_t n_wl_65_62_t n_wl_66_62_t n_wl_67_62_t n_wl_68_62_t n_wl_69_62_t n_wl_70_62_t n_wl_71_62_t n_wl_72_62_t n_wl_73_62_t n_wl_74_62_t n_wl_75_62_t n_wl_76_62_t n_wl_77_62_t n_wl_78_62_t n_wl_79_62_t
+ n_wl_80_62_t n_wl_81_62_t n_wl_82_62_t n_wl_83_62_t n_wl_84_62_t n_wl_85_62_t n_wl_86_62_t n_wl_87_62_t n_wl_88_62_t n_wl_89_62_t n_wl_90_62_t n_wl_91_62_t n_wl_92_62_t n_wl_93_62_t n_wl_94_62_t n_wl_95_62_t
+ n_wl_96_62_t n_wl_97_62_t n_wl_98_62_t n_wl_99_62_t n_wl_100_62_t n_wl_101_62_t n_wl_102_62_t n_wl_103_62_t n_wl_104_62_t n_wl_105_62_t n_wl_106_62_t n_wl_107_62_t n_wl_108_62_t n_wl_109_62_t n_wl_110_62_t n_wl_111_62_t
+ n_wl_112_62_t n_wl_113_62_t n_wl_114_62_t n_wl_115_62_t n_wl_116_62_t n_wl_117_62_t n_wl_118_62_t n_wl_119_62_t n_wl_120_62_t n_wl_121_62_t n_wl_122_62_t n_wl_123_62_t n_wl_124_62_t n_wl_125_62_t n_wl_126_62_t n_wl_127_62_t
+ n_wl_128_62_t n_wl_129_62_t n_wl_130_62_t n_wl_131_62_t n_wl_132_62_t n_wl_133_62_t n_wl_134_62_t n_wl_135_62_t n_wl_136_62_t n_wl_137_62_t n_wl_138_62_t n_wl_139_62_t n_wl_140_62_t n_wl_141_62_t n_wl_142_62_t n_wl_143_62_t
+ n_wl_144_62_t n_wl_145_62_t n_wl_146_62_t n_wl_147_62_t n_wl_148_62_t n_wl_149_62_t n_wl_150_62_t n_wl_151_62_t n_wl_152_62_t n_wl_153_62_t n_wl_154_62_t n_wl_155_62_t n_wl_156_62_t n_wl_157_62_t n_wl_158_62_t n_wl_159_62_t
+ n_wl_160_62_t n_wl_161_62_t n_wl_162_62_t n_wl_163_62_t n_wl_164_62_t n_wl_165_62_t n_wl_166_62_t n_wl_167_62_t n_wl_168_62_t n_wl_169_62_t n_wl_170_62_t n_wl_171_62_t n_wl_172_62_t n_wl_173_62_t n_wl_174_62_t n_wl_175_62_t
+ n_wl_176_62_t n_wl_177_62_t n_wl_178_62_t n_wl_179_62_t n_wl_180_62_t n_wl_181_62_t n_wl_182_62_t n_wl_183_62_t n_wl_184_62_t n_wl_185_62_t n_wl_186_62_t n_wl_187_62_t n_wl_188_62_t n_wl_189_62_t n_wl_190_62_t n_wl_191_62_t
+ n_wl_192_62_t n_wl_193_62_t n_wl_194_62_t n_wl_195_62_t n_wl_196_62_t n_wl_197_62_t n_wl_198_62_t n_wl_199_62_t n_wl_200_62_t n_wl_201_62_t n_wl_202_62_t n_wl_203_62_t n_wl_204_62_t n_wl_205_62_t n_wl_206_62_t n_wl_207_62_t
+ n_wl_208_62_t n_wl_209_62_t n_wl_210_62_t n_wl_211_62_t n_wl_212_62_t n_wl_213_62_t n_wl_214_62_t n_wl_215_62_t n_wl_216_62_t n_wl_217_62_t n_wl_218_62_t n_wl_219_62_t n_wl_220_62_t n_wl_221_62_t n_wl_222_62_t n_wl_223_62_t
+ n_wl_224_62_t n_wl_225_62_t n_wl_226_62_t n_wl_227_62_t n_wl_228_62_t n_wl_229_62_t n_wl_230_62_t n_wl_231_62_t n_wl_232_62_t n_wl_233_62_t n_wl_234_62_t n_wl_235_62_t n_wl_236_62_t n_wl_237_62_t n_wl_238_62_t n_wl_239_62_t
+ n_wl_240_62_t n_wl_241_62_t n_wl_242_62_t n_wl_243_62_t n_wl_244_62_t n_wl_245_62_t n_wl_246_62_t n_wl_247_62_t n_wl_248_62_t n_wl_249_62_t n_wl_250_62_t n_wl_251_62_t n_wl_252_62_t n_wl_253_62_t n_wl_254_62_t n_wl_255_62_t
+ blprechn_61 wd_61 wrena_61 wrenan_61 sae_61 dout_61
+ yseln_1_61 yseln_2_61 yseln_3_61 yseln_4_61 ysel_1_61 ysel_2_61 ysel_3_61 ysel_4_61
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_62_t n_wl_33_62_t n_wl_34_62_t n_wl_35_62_t n_wl_36_62_t n_wl_37_62_t n_wl_38_62_t n_wl_39_62_t n_wl_40_62_t n_wl_41_62_t n_wl_42_62_t n_wl_43_62_t n_wl_44_62_t n_wl_45_62_t n_wl_46_62_t n_wl_47_62_t
+ n_wl_48_62_t n_wl_49_62_t n_wl_50_62_t n_wl_51_62_t n_wl_52_62_t n_wl_53_62_t n_wl_54_62_t n_wl_55_62_t n_wl_56_62_t n_wl_57_62_t n_wl_58_62_t n_wl_59_62_t n_wl_60_62_t n_wl_61_62_t n_wl_62_62_t n_wl_63_62_t
+ n_wl_64_62_t n_wl_65_62_t n_wl_66_62_t n_wl_67_62_t n_wl_68_62_t n_wl_69_62_t n_wl_70_62_t n_wl_71_62_t n_wl_72_62_t n_wl_73_62_t n_wl_74_62_t n_wl_75_62_t n_wl_76_62_t n_wl_77_62_t n_wl_78_62_t n_wl_79_62_t
+ n_wl_80_62_t n_wl_81_62_t n_wl_82_62_t n_wl_83_62_t n_wl_84_62_t n_wl_85_62_t n_wl_86_62_t n_wl_87_62_t n_wl_88_62_t n_wl_89_62_t n_wl_90_62_t n_wl_91_62_t n_wl_92_62_t n_wl_93_62_t n_wl_94_62_t n_wl_95_62_t
+ n_wl_96_62_t n_wl_97_62_t n_wl_98_62_t n_wl_99_62_t n_wl_100_62_t n_wl_101_62_t n_wl_102_62_t n_wl_103_62_t n_wl_104_62_t n_wl_105_62_t n_wl_106_62_t n_wl_107_62_t n_wl_108_62_t n_wl_109_62_t n_wl_110_62_t n_wl_111_62_t
+ n_wl_112_62_t n_wl_113_62_t n_wl_114_62_t n_wl_115_62_t n_wl_116_62_t n_wl_117_62_t n_wl_118_62_t n_wl_119_62_t n_wl_120_62_t n_wl_121_62_t n_wl_122_62_t n_wl_123_62_t n_wl_124_62_t n_wl_125_62_t n_wl_126_62_t n_wl_127_62_t
+ n_wl_128_62_t n_wl_129_62_t n_wl_130_62_t n_wl_131_62_t n_wl_132_62_t n_wl_133_62_t n_wl_134_62_t n_wl_135_62_t n_wl_136_62_t n_wl_137_62_t n_wl_138_62_t n_wl_139_62_t n_wl_140_62_t n_wl_141_62_t n_wl_142_62_t n_wl_143_62_t
+ n_wl_144_62_t n_wl_145_62_t n_wl_146_62_t n_wl_147_62_t n_wl_148_62_t n_wl_149_62_t n_wl_150_62_t n_wl_151_62_t n_wl_152_62_t n_wl_153_62_t n_wl_154_62_t n_wl_155_62_t n_wl_156_62_t n_wl_157_62_t n_wl_158_62_t n_wl_159_62_t
+ n_wl_160_62_t n_wl_161_62_t n_wl_162_62_t n_wl_163_62_t n_wl_164_62_t n_wl_165_62_t n_wl_166_62_t n_wl_167_62_t n_wl_168_62_t n_wl_169_62_t n_wl_170_62_t n_wl_171_62_t n_wl_172_62_t n_wl_173_62_t n_wl_174_62_t n_wl_175_62_t
+ n_wl_176_62_t n_wl_177_62_t n_wl_178_62_t n_wl_179_62_t n_wl_180_62_t n_wl_181_62_t n_wl_182_62_t n_wl_183_62_t n_wl_184_62_t n_wl_185_62_t n_wl_186_62_t n_wl_187_62_t n_wl_188_62_t n_wl_189_62_t n_wl_190_62_t n_wl_191_62_t
+ n_wl_192_62_t n_wl_193_62_t n_wl_194_62_t n_wl_195_62_t n_wl_196_62_t n_wl_197_62_t n_wl_198_62_t n_wl_199_62_t n_wl_200_62_t n_wl_201_62_t n_wl_202_62_t n_wl_203_62_t n_wl_204_62_t n_wl_205_62_t n_wl_206_62_t n_wl_207_62_t
+ n_wl_208_62_t n_wl_209_62_t n_wl_210_62_t n_wl_211_62_t n_wl_212_62_t n_wl_213_62_t n_wl_214_62_t n_wl_215_62_t n_wl_216_62_t n_wl_217_62_t n_wl_218_62_t n_wl_219_62_t n_wl_220_62_t n_wl_221_62_t n_wl_222_62_t n_wl_223_62_t
+ n_wl_224_62_t n_wl_225_62_t n_wl_226_62_t n_wl_227_62_t n_wl_228_62_t n_wl_229_62_t n_wl_230_62_t n_wl_231_62_t n_wl_232_62_t n_wl_233_62_t n_wl_234_62_t n_wl_235_62_t n_wl_236_62_t n_wl_237_62_t n_wl_238_62_t n_wl_239_62_t
+ n_wl_240_62_t n_wl_241_62_t n_wl_242_62_t n_wl_243_62_t n_wl_244_62_t n_wl_245_62_t n_wl_246_62_t n_wl_247_62_t n_wl_248_62_t n_wl_249_62_t n_wl_250_62_t n_wl_251_62_t n_wl_252_62_t n_wl_253_62_t n_wl_254_62_t n_wl_255_62_t
+ n_wl_0_63_t n_wl_1_63_t n_wl_2_63_t n_wl_3_63_t n_wl_4_63_t n_wl_5_63_t n_wl_6_63_t n_wl_7_63_t n_wl_8_63_t n_wl_9_63_t n_wl_10_63_t n_wl_11_63_t n_wl_12_63_t n_wl_13_63_t n_wl_14_63_t n_wl_15_63_t
+ n_wl_16_63_t n_wl_17_63_t n_wl_18_63_t n_wl_19_63_t n_wl_20_63_t n_wl_21_63_t n_wl_22_63_t n_wl_23_63_t n_wl_24_63_t n_wl_25_63_t n_wl_26_63_t n_wl_27_63_t n_wl_28_63_t n_wl_29_63_t n_wl_30_63_t n_wl_31_63_t
+ n_wl_32_63_t n_wl_33_63_t n_wl_34_63_t n_wl_35_63_t n_wl_36_63_t n_wl_37_63_t n_wl_38_63_t n_wl_39_63_t n_wl_40_63_t n_wl_41_63_t n_wl_42_63_t n_wl_43_63_t n_wl_44_63_t n_wl_45_63_t n_wl_46_63_t n_wl_47_63_t
+ n_wl_48_63_t n_wl_49_63_t n_wl_50_63_t n_wl_51_63_t n_wl_52_63_t n_wl_53_63_t n_wl_54_63_t n_wl_55_63_t n_wl_56_63_t n_wl_57_63_t n_wl_58_63_t n_wl_59_63_t n_wl_60_63_t n_wl_61_63_t n_wl_62_63_t n_wl_63_63_t
+ n_wl_64_63_t n_wl_65_63_t n_wl_66_63_t n_wl_67_63_t n_wl_68_63_t n_wl_69_63_t n_wl_70_63_t n_wl_71_63_t n_wl_72_63_t n_wl_73_63_t n_wl_74_63_t n_wl_75_63_t n_wl_76_63_t n_wl_77_63_t n_wl_78_63_t n_wl_79_63_t
+ n_wl_80_63_t n_wl_81_63_t n_wl_82_63_t n_wl_83_63_t n_wl_84_63_t n_wl_85_63_t n_wl_86_63_t n_wl_87_63_t n_wl_88_63_t n_wl_89_63_t n_wl_90_63_t n_wl_91_63_t n_wl_92_63_t n_wl_93_63_t n_wl_94_63_t n_wl_95_63_t
+ n_wl_96_63_t n_wl_97_63_t n_wl_98_63_t n_wl_99_63_t n_wl_100_63_t n_wl_101_63_t n_wl_102_63_t n_wl_103_63_t n_wl_104_63_t n_wl_105_63_t n_wl_106_63_t n_wl_107_63_t n_wl_108_63_t n_wl_109_63_t n_wl_110_63_t n_wl_111_63_t
+ n_wl_112_63_t n_wl_113_63_t n_wl_114_63_t n_wl_115_63_t n_wl_116_63_t n_wl_117_63_t n_wl_118_63_t n_wl_119_63_t n_wl_120_63_t n_wl_121_63_t n_wl_122_63_t n_wl_123_63_t n_wl_124_63_t n_wl_125_63_t n_wl_126_63_t n_wl_127_63_t
+ n_wl_128_63_t n_wl_129_63_t n_wl_130_63_t n_wl_131_63_t n_wl_132_63_t n_wl_133_63_t n_wl_134_63_t n_wl_135_63_t n_wl_136_63_t n_wl_137_63_t n_wl_138_63_t n_wl_139_63_t n_wl_140_63_t n_wl_141_63_t n_wl_142_63_t n_wl_143_63_t
+ n_wl_144_63_t n_wl_145_63_t n_wl_146_63_t n_wl_147_63_t n_wl_148_63_t n_wl_149_63_t n_wl_150_63_t n_wl_151_63_t n_wl_152_63_t n_wl_153_63_t n_wl_154_63_t n_wl_155_63_t n_wl_156_63_t n_wl_157_63_t n_wl_158_63_t n_wl_159_63_t
+ n_wl_160_63_t n_wl_161_63_t n_wl_162_63_t n_wl_163_63_t n_wl_164_63_t n_wl_165_63_t n_wl_166_63_t n_wl_167_63_t n_wl_168_63_t n_wl_169_63_t n_wl_170_63_t n_wl_171_63_t n_wl_172_63_t n_wl_173_63_t n_wl_174_63_t n_wl_175_63_t
+ n_wl_176_63_t n_wl_177_63_t n_wl_178_63_t n_wl_179_63_t n_wl_180_63_t n_wl_181_63_t n_wl_182_63_t n_wl_183_63_t n_wl_184_63_t n_wl_185_63_t n_wl_186_63_t n_wl_187_63_t n_wl_188_63_t n_wl_189_63_t n_wl_190_63_t n_wl_191_63_t
+ n_wl_192_63_t n_wl_193_63_t n_wl_194_63_t n_wl_195_63_t n_wl_196_63_t n_wl_197_63_t n_wl_198_63_t n_wl_199_63_t n_wl_200_63_t n_wl_201_63_t n_wl_202_63_t n_wl_203_63_t n_wl_204_63_t n_wl_205_63_t n_wl_206_63_t n_wl_207_63_t
+ n_wl_208_63_t n_wl_209_63_t n_wl_210_63_t n_wl_211_63_t n_wl_212_63_t n_wl_213_63_t n_wl_214_63_t n_wl_215_63_t n_wl_216_63_t n_wl_217_63_t n_wl_218_63_t n_wl_219_63_t n_wl_220_63_t n_wl_221_63_t n_wl_222_63_t n_wl_223_63_t
+ n_wl_224_63_t n_wl_225_63_t n_wl_226_63_t n_wl_227_63_t n_wl_228_63_t n_wl_229_63_t n_wl_230_63_t n_wl_231_63_t n_wl_232_63_t n_wl_233_63_t n_wl_234_63_t n_wl_235_63_t n_wl_236_63_t n_wl_237_63_t n_wl_238_63_t n_wl_239_63_t
+ n_wl_240_63_t n_wl_241_63_t n_wl_242_63_t n_wl_243_63_t n_wl_244_63_t n_wl_245_63_t n_wl_246_63_t n_wl_247_63_t n_wl_248_63_t n_wl_249_63_t n_wl_250_63_t n_wl_251_63_t n_wl_252_63_t n_wl_253_63_t n_wl_254_63_t n_wl_255_63_t
+ blprechn_62 wd_62 wrena_62 wrenan_62 sae_62 dout_62
+ yseln_1_62 yseln_2_62 yseln_3_62 yseln_4_62 ysel_1_62 ysel_2_62 ysel_3_62 ysel_4_62
+ vdd vss
+ col_grp_256x4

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
+ n_wl_32_63_t n_wl_33_63_t n_wl_34_63_t n_wl_35_63_t n_wl_36_63_t n_wl_37_63_t n_wl_38_63_t n_wl_39_63_t n_wl_40_63_t n_wl_41_63_t n_wl_42_63_t n_wl_43_63_t n_wl_44_63_t n_wl_45_63_t n_wl_46_63_t n_wl_47_63_t
+ n_wl_48_63_t n_wl_49_63_t n_wl_50_63_t n_wl_51_63_t n_wl_52_63_t n_wl_53_63_t n_wl_54_63_t n_wl_55_63_t n_wl_56_63_t n_wl_57_63_t n_wl_58_63_t n_wl_59_63_t n_wl_60_63_t n_wl_61_63_t n_wl_62_63_t n_wl_63_63_t
+ n_wl_64_63_t n_wl_65_63_t n_wl_66_63_t n_wl_67_63_t n_wl_68_63_t n_wl_69_63_t n_wl_70_63_t n_wl_71_63_t n_wl_72_63_t n_wl_73_63_t n_wl_74_63_t n_wl_75_63_t n_wl_76_63_t n_wl_77_63_t n_wl_78_63_t n_wl_79_63_t
+ n_wl_80_63_t n_wl_81_63_t n_wl_82_63_t n_wl_83_63_t n_wl_84_63_t n_wl_85_63_t n_wl_86_63_t n_wl_87_63_t n_wl_88_63_t n_wl_89_63_t n_wl_90_63_t n_wl_91_63_t n_wl_92_63_t n_wl_93_63_t n_wl_94_63_t n_wl_95_63_t
+ n_wl_96_63_t n_wl_97_63_t n_wl_98_63_t n_wl_99_63_t n_wl_100_63_t n_wl_101_63_t n_wl_102_63_t n_wl_103_63_t n_wl_104_63_t n_wl_105_63_t n_wl_106_63_t n_wl_107_63_t n_wl_108_63_t n_wl_109_63_t n_wl_110_63_t n_wl_111_63_t
+ n_wl_112_63_t n_wl_113_63_t n_wl_114_63_t n_wl_115_63_t n_wl_116_63_t n_wl_117_63_t n_wl_118_63_t n_wl_119_63_t n_wl_120_63_t n_wl_121_63_t n_wl_122_63_t n_wl_123_63_t n_wl_124_63_t n_wl_125_63_t n_wl_126_63_t n_wl_127_63_t
+ n_wl_128_63_t n_wl_129_63_t n_wl_130_63_t n_wl_131_63_t n_wl_132_63_t n_wl_133_63_t n_wl_134_63_t n_wl_135_63_t n_wl_136_63_t n_wl_137_63_t n_wl_138_63_t n_wl_139_63_t n_wl_140_63_t n_wl_141_63_t n_wl_142_63_t n_wl_143_63_t
+ n_wl_144_63_t n_wl_145_63_t n_wl_146_63_t n_wl_147_63_t n_wl_148_63_t n_wl_149_63_t n_wl_150_63_t n_wl_151_63_t n_wl_152_63_t n_wl_153_63_t n_wl_154_63_t n_wl_155_63_t n_wl_156_63_t n_wl_157_63_t n_wl_158_63_t n_wl_159_63_t
+ n_wl_160_63_t n_wl_161_63_t n_wl_162_63_t n_wl_163_63_t n_wl_164_63_t n_wl_165_63_t n_wl_166_63_t n_wl_167_63_t n_wl_168_63_t n_wl_169_63_t n_wl_170_63_t n_wl_171_63_t n_wl_172_63_t n_wl_173_63_t n_wl_174_63_t n_wl_175_63_t
+ n_wl_176_63_t n_wl_177_63_t n_wl_178_63_t n_wl_179_63_t n_wl_180_63_t n_wl_181_63_t n_wl_182_63_t n_wl_183_63_t n_wl_184_63_t n_wl_185_63_t n_wl_186_63_t n_wl_187_63_t n_wl_188_63_t n_wl_189_63_t n_wl_190_63_t n_wl_191_63_t
+ n_wl_192_63_t n_wl_193_63_t n_wl_194_63_t n_wl_195_63_t n_wl_196_63_t n_wl_197_63_t n_wl_198_63_t n_wl_199_63_t n_wl_200_63_t n_wl_201_63_t n_wl_202_63_t n_wl_203_63_t n_wl_204_63_t n_wl_205_63_t n_wl_206_63_t n_wl_207_63_t
+ n_wl_208_63_t n_wl_209_63_t n_wl_210_63_t n_wl_211_63_t n_wl_212_63_t n_wl_213_63_t n_wl_214_63_t n_wl_215_63_t n_wl_216_63_t n_wl_217_63_t n_wl_218_63_t n_wl_219_63_t n_wl_220_63_t n_wl_221_63_t n_wl_222_63_t n_wl_223_63_t
+ n_wl_224_63_t n_wl_225_63_t n_wl_226_63_t n_wl_227_63_t n_wl_228_63_t n_wl_229_63_t n_wl_230_63_t n_wl_231_63_t n_wl_232_63_t n_wl_233_63_t n_wl_234_63_t n_wl_235_63_t n_wl_236_63_t n_wl_237_63_t n_wl_238_63_t n_wl_239_63_t
+ n_wl_240_63_t n_wl_241_63_t n_wl_242_63_t n_wl_243_63_t n_wl_244_63_t n_wl_245_63_t n_wl_246_63_t n_wl_247_63_t n_wl_248_63_t n_wl_249_63_t n_wl_250_63_t n_wl_251_63_t n_wl_252_63_t n_wl_253_63_t n_wl_254_63_t n_wl_255_63_t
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
+ blprechn_63 wd_63 wrena_63 wrenan_63 sae_63 dout_63
+ yseln_1_63 yseln_2_63 yseln_3_63 yseln_4_63 ysel_1_63 ysel_2_63 ysel_3_63 ysel_4_63
+ vdd vss
+ col_grp_256x4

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
vwl_31 wl_31 0 vdd
vwl_32 wl_32 0 vdd
vwl_33 wl_33 0 vdd
vwl_34 wl_34 0 vdd
vwl_35 wl_35 0 vdd
vwl_36 wl_36 0 vdd
vwl_37 wl_37 0 vdd
vwl_38 wl_38 0 vdd
vwl_39 wl_39 0 vdd
vwl_40 wl_40 0 vdd
vwl_41 wl_41 0 vdd
vwl_42 wl_42 0 vdd
vwl_43 wl_43 0 vdd
vwl_44 wl_44 0 vdd
vwl_45 wl_45 0 vdd
vwl_46 wl_46 0 vdd
vwl_47 wl_47 0 vdd
vwl_48 wl_48 0 vdd
vwl_49 wl_49 0 vdd
vwl_50 wl_50 0 vdd
vwl_51 wl_51 0 vdd
vwl_52 wl_52 0 vdd
vwl_53 wl_53 0 vdd
vwl_54 wl_54 0 vdd
vwl_55 wl_55 0 vdd
vwl_56 wl_56 0 vdd
vwl_57 wl_57 0 vdd
vwl_58 wl_58 0 vdd
vwl_59 wl_59 0 vdd
vwl_60 wl_60 0 vdd
vwl_61 wl_61 0 vdd
vwl_62 wl_62 0 vdd
vwl_63 wl_63 0 vdd
vwl_64 wl_64 0 vdd
vwl_65 wl_65 0 vdd
vwl_66 wl_66 0 vdd
vwl_67 wl_67 0 vdd
vwl_68 wl_68 0 vdd
vwl_69 wl_69 0 vdd
vwl_70 wl_70 0 vdd
vwl_71 wl_71 0 vdd
vwl_72 wl_72 0 vdd
vwl_73 wl_73 0 vdd
vwl_74 wl_74 0 vdd
vwl_75 wl_75 0 vdd
vwl_76 wl_76 0 vdd
vwl_77 wl_77 0 vdd
vwl_78 wl_78 0 vdd
vwl_79 wl_79 0 vdd
vwl_80 wl_80 0 vdd
vwl_81 wl_81 0 vdd
vwl_82 wl_82 0 vdd
vwl_83 wl_83 0 vdd
vwl_84 wl_84 0 vdd
vwl_85 wl_85 0 vdd
vwl_86 wl_86 0 vdd
vwl_87 wl_87 0 vdd
vwl_88 wl_88 0 vdd
vwl_89 wl_89 0 vdd
vwl_90 wl_90 0 vdd
vwl_91 wl_91 0 vdd
vwl_92 wl_92 0 vdd
vwl_93 wl_93 0 vdd
vwl_94 wl_94 0 vdd
vwl_95 wl_95 0 vdd
vwl_96 wl_96 0 vdd
vwl_97 wl_97 0 vdd
vwl_98 wl_98 0 vdd
vwl_99 wl_99 0 vdd
vwl_100 wl_100 0 vdd
vwl_101 wl_101 0 vdd
vwl_102 wl_102 0 vdd
vwl_103 wl_103 0 vdd
vwl_104 wl_104 0 vdd
vwl_105 wl_105 0 vdd
vwl_106 wl_106 0 vdd
vwl_107 wl_107 0 vdd
vwl_108 wl_108 0 vdd
vwl_109 wl_109 0 vdd
vwl_110 wl_110 0 vdd
vwl_111 wl_111 0 vdd
vwl_112 wl_112 0 vdd
vwl_113 wl_113 0 vdd
vwl_114 wl_114 0 vdd
vwl_115 wl_115 0 vdd
vwl_116 wl_116 0 vdd
vwl_117 wl_117 0 vdd
vwl_118 wl_118 0 vdd
vwl_119 wl_119 0 vdd
vwl_120 wl_120 0 vdd
vwl_121 wl_121 0 vdd
vwl_122 wl_122 0 vdd
vwl_123 wl_123 0 vdd
vwl_124 wl_124 0 vdd
vwl_125 wl_125 0 vdd
vwl_126 wl_126 0 vdd
vwl_127 wl_127 0 vdd
vwl_128 wl_128 0 vdd
vwl_129 wl_129 0 vdd
vwl_130 wl_130 0 vdd
vwl_131 wl_131 0 vdd
vwl_132 wl_132 0 vdd
vwl_133 wl_133 0 vdd
vwl_134 wl_134 0 vdd
vwl_135 wl_135 0 vdd
vwl_136 wl_136 0 vdd
vwl_137 wl_137 0 vdd
vwl_138 wl_138 0 vdd
vwl_139 wl_139 0 vdd
vwl_140 wl_140 0 vdd
vwl_141 wl_141 0 vdd
vwl_142 wl_142 0 vdd
vwl_143 wl_143 0 vdd
vwl_144 wl_144 0 vdd
vwl_145 wl_145 0 vdd
vwl_146 wl_146 0 vdd
vwl_147 wl_147 0 vdd
vwl_148 wl_148 0 vdd
vwl_149 wl_149 0 vdd
vwl_150 wl_150 0 vdd
vwl_151 wl_151 0 vdd
vwl_152 wl_152 0 vdd
vwl_153 wl_153 0 vdd
vwl_154 wl_154 0 vdd
vwl_155 wl_155 0 vdd
vwl_156 wl_156 0 vdd
vwl_157 wl_157 0 vdd
vwl_158 wl_158 0 vdd
vwl_159 wl_159 0 vdd
vwl_160 wl_160 0 vdd
vwl_161 wl_161 0 vdd
vwl_162 wl_162 0 vdd
vwl_163 wl_163 0 vdd
vwl_164 wl_164 0 vdd
vwl_165 wl_165 0 vdd
vwl_166 wl_166 0 vdd
vwl_167 wl_167 0 vdd
vwl_168 wl_168 0 vdd
vwl_169 wl_169 0 vdd
vwl_170 wl_170 0 vdd
vwl_171 wl_171 0 vdd
vwl_172 wl_172 0 vdd
vwl_173 wl_173 0 vdd
vwl_174 wl_174 0 vdd
vwl_175 wl_175 0 vdd
vwl_176 wl_176 0 vdd
vwl_177 wl_177 0 vdd
vwl_178 wl_178 0 vdd
vwl_179 wl_179 0 vdd
vwl_180 wl_180 0 vdd
vwl_181 wl_181 0 vdd
vwl_182 wl_182 0 vdd
vwl_183 wl_183 0 vdd
vwl_184 wl_184 0 vdd
vwl_185 wl_185 0 vdd
vwl_186 wl_186 0 vdd
vwl_187 wl_187 0 vdd
vwl_188 wl_188 0 vdd
vwl_189 wl_189 0 vdd
vwl_190 wl_190 0 vdd
vwl_191 wl_191 0 vdd
vwl_192 wl_192 0 vdd
vwl_193 wl_193 0 vdd
vwl_194 wl_194 0 vdd
vwl_195 wl_195 0 vdd
vwl_196 wl_196 0 vdd
vwl_197 wl_197 0 vdd
vwl_198 wl_198 0 vdd
vwl_199 wl_199 0 vdd
vwl_200 wl_200 0 vdd
vwl_201 wl_201 0 vdd
vwl_202 wl_202 0 vdd
vwl_203 wl_203 0 vdd
vwl_204 wl_204 0 vdd
vwl_205 wl_205 0 vdd
vwl_206 wl_206 0 vdd
vwl_207 wl_207 0 vdd
vwl_208 wl_208 0 vdd
vwl_209 wl_209 0 vdd
vwl_210 wl_210 0 vdd
vwl_211 wl_211 0 vdd
vwl_212 wl_212 0 vdd
vwl_213 wl_213 0 vdd
vwl_214 wl_214 0 vdd
vwl_215 wl_215 0 vdd
vwl_216 wl_216 0 vdd
vwl_217 wl_217 0 vdd
vwl_218 wl_218 0 vdd
vwl_219 wl_219 0 vdd
vwl_220 wl_220 0 vdd
vwl_221 wl_221 0 vdd
vwl_222 wl_222 0 vdd
vwl_223 wl_223 0 vdd
vwl_224 wl_224 0 vdd
vwl_225 wl_225 0 vdd
vwl_226 wl_226 0 vdd
vwl_227 wl_227 0 vdd
vwl_228 wl_228 0 vdd
vwl_229 wl_229 0 vdd
vwl_230 wl_230 0 vdd
vwl_231 wl_231 0 vdd
vwl_232 wl_232 0 vdd
vwl_233 wl_233 0 vdd
vwl_234 wl_234 0 vdd
vwl_235 wl_235 0 vdd
vwl_236 wl_236 0 vdd
vwl_237 wl_237 0 vdd
vwl_238 wl_238 0 vdd
vwl_239 wl_239 0 vdd
vwl_240 wl_240 0 vdd
vwl_241 wl_241 0 vdd
vwl_242 wl_242 0 vdd
vwl_243 wl_243 0 vdd
vwl_244 wl_244 0 vdd
vwl_245 wl_245 0 vdd
vwl_246 wl_246 0 vdd
vwl_247 wl_247 0 vdd
vwl_248 wl_248 0 vdd
vwl_249 wl_249 0 vdd
vwl_250 wl_250 0 vdd
vwl_251 wl_251 0 vdd
vwl_252 wl_252 0 vdd
vwl_253 wl_253 0 vdd
vwl_254 wl_254 0 vdd
vwl_255 wl_255 0 PULSE vdd 0 14.5n 0.02n 0.02n 'twl+tsw' tp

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
.measure tran twrite1 trig V(wl_255) val='0.5*vdd' fall=1 targ V(x_col_grp_0.x_col_r_2.x_mem_cell_127.ln_5:13) val='0.9*vdd' td=14.55n rise=1
.measure tran twrite2 trig V(wl_255) val='0.5*vdd' fall=1 targ V(x_col_grp_0.x_col_r_2.x_mem_cell_127.ln_6:12) val='0.1*vdd' td=14.55n fall=1
.measure tran tdiff trig V(wl_255) val='0.5*vdd' fall=2 targ V(x_col_grp_0.san,x_col_grp_0.sa) val=0.2 val=0.2 td=18n rise=1
.measure tran tsa1 trig V(sae) val='0.5*vdd' rise=2 targ V(dout_3) val='0.9*vdd' td=18n rise=1
.measure tran chk_q find V(x_col_grp_0.x_col_r_2.x_mem_cell_127.ln_5:13) at=15.4n
.measure tran chk_qb find V(x_col_grp_0.x_col_r_2.x_mem_cell_127.ln_6:12) at=15.4n
.measure tran chk_dout3_pre find V(dout_3) at=18.39n
.measure tran chk_dout3_post find V(dout_3) at=18.95n
.measure tran chk_dout0_post find V(dout_0) at=18.95n

.end