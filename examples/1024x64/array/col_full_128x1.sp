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

.subckt col_full_128x1
+ bl_l bl_r blb_l blb_r
+ wl_0 wl_1 wl_2 wl_3 wl_4 wl_5 wl_6 wl_7 wl_8 wl_9 wl_10 wl_11 wl_12 wl_13 wl_14 wl_15
+ wl_16 wl_17 wl_18 wl_19 wl_20 wl_21 wl_22 wl_23 wl_24 wl_25 wl_26 wl_27 wl_28 wl_29 wl_30 wl_31
+ wl_32 wl_33 wl_34 wl_35 wl_36 wl_37 wl_38 wl_39 wl_40 wl_41 wl_42 wl_43 wl_44 wl_45 wl_46 wl_47
+ wl_48 wl_49 wl_50 wl_51 wl_52 wl_53 wl_54 wl_55 wl_56 wl_57 wl_58 wl_59 wl_60 wl_61 wl_62 wl_63
+ wl_64 wl_65 wl_66 wl_67 wl_68 wl_69 wl_70 wl_71 wl_72 wl_73 wl_74 wl_75 wl_76 wl_77 wl_78 wl_79
+ wl_80 wl_81 wl_82 wl_83 wl_84 wl_85 wl_86 wl_87 wl_88 wl_89 wl_90 wl_91 wl_92 wl_93 wl_94 wl_95
+ wl_96 wl_97 wl_98 wl_99 wl_100 wl_101 wl_102 wl_103 wl_104 wl_105 wl_106 wl_107 wl_108 wl_109 wl_110 wl_111
+ wl_112 wl_113 wl_114 wl_115 wl_116 wl_117 wl_118 wl_119 wl_120 wl_121 wl_122 wl_123 wl_124 wl_125 wl_126 wl_127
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
rbl_63_64  n_bl_63  n_bl_64  Rbl
rblb_63_64 n_blb_63 n_blb_64 Rbl

* row = 64
x_mem_cell_64 wl_64 n_blb_64 n_bl_64 vdd vss gt3_6t_sram122
rbl_64_65  n_bl_64  n_bl_65  Rbl
rblb_64_65 n_blb_64 n_blb_65 Rbl

* row = 65
x_mem_cell_65 wl_65 n_blb_65 n_bl_65 vdd vss gt3_6t_sram122
rbl_65_66  n_bl_65  n_bl_66  Rbl
rblb_65_66 n_blb_65 n_blb_66 Rbl

* row = 66
x_mem_cell_66 wl_66 n_blb_66 n_bl_66 vdd vss gt3_6t_sram122
rbl_66_67  n_bl_66  n_bl_67  Rbl
rblb_66_67 n_blb_66 n_blb_67 Rbl

* row = 67
x_mem_cell_67 wl_67 n_blb_67 n_bl_67 vdd vss gt3_6t_sram122
rbl_67_68  n_bl_67  n_bl_68  Rbl
rblb_67_68 n_blb_67 n_blb_68 Rbl

* row = 68
x_mem_cell_68 wl_68 n_blb_68 n_bl_68 vdd vss gt3_6t_sram122
rbl_68_69  n_bl_68  n_bl_69  Rbl
rblb_68_69 n_blb_68 n_blb_69 Rbl

* row = 69
x_mem_cell_69 wl_69 n_blb_69 n_bl_69 vdd vss gt3_6t_sram122
rbl_69_70  n_bl_69  n_bl_70  Rbl
rblb_69_70 n_blb_69 n_blb_70 Rbl

* row = 70
x_mem_cell_70 wl_70 n_blb_70 n_bl_70 vdd vss gt3_6t_sram122
rbl_70_71  n_bl_70  n_bl_71  Rbl
rblb_70_71 n_blb_70 n_blb_71 Rbl

* row = 71
x_mem_cell_71 wl_71 n_blb_71 n_bl_71 vdd vss gt3_6t_sram122
rbl_71_72  n_bl_71  n_bl_72  Rbl
rblb_71_72 n_blb_71 n_blb_72 Rbl

* row = 72
x_mem_cell_72 wl_72 n_blb_72 n_bl_72 vdd vss gt3_6t_sram122
rbl_72_73  n_bl_72  n_bl_73  Rbl
rblb_72_73 n_blb_72 n_blb_73 Rbl

* row = 73
x_mem_cell_73 wl_73 n_blb_73 n_bl_73 vdd vss gt3_6t_sram122
rbl_73_74  n_bl_73  n_bl_74  Rbl
rblb_73_74 n_blb_73 n_blb_74 Rbl

* row = 74
x_mem_cell_74 wl_74 n_blb_74 n_bl_74 vdd vss gt3_6t_sram122
rbl_74_75  n_bl_74  n_bl_75  Rbl
rblb_74_75 n_blb_74 n_blb_75 Rbl

* row = 75
x_mem_cell_75 wl_75 n_blb_75 n_bl_75 vdd vss gt3_6t_sram122
rbl_75_76  n_bl_75  n_bl_76  Rbl
rblb_75_76 n_blb_75 n_blb_76 Rbl

* row = 76
x_mem_cell_76 wl_76 n_blb_76 n_bl_76 vdd vss gt3_6t_sram122
rbl_76_77  n_bl_76  n_bl_77  Rbl
rblb_76_77 n_blb_76 n_blb_77 Rbl

* row = 77
x_mem_cell_77 wl_77 n_blb_77 n_bl_77 vdd vss gt3_6t_sram122
rbl_77_78  n_bl_77  n_bl_78  Rbl
rblb_77_78 n_blb_77 n_blb_78 Rbl

* row = 78
x_mem_cell_78 wl_78 n_blb_78 n_bl_78 vdd vss gt3_6t_sram122
rbl_78_79  n_bl_78  n_bl_79  Rbl
rblb_78_79 n_blb_78 n_blb_79 Rbl

* row = 79
x_mem_cell_79 wl_79 n_blb_79 n_bl_79 vdd vss gt3_6t_sram122
rbl_79_80  n_bl_79  n_bl_80  Rbl
rblb_79_80 n_blb_79 n_blb_80 Rbl

* row = 80
x_mem_cell_80 wl_80 n_blb_80 n_bl_80 vdd vss gt3_6t_sram122
rbl_80_81  n_bl_80  n_bl_81  Rbl
rblb_80_81 n_blb_80 n_blb_81 Rbl

* row = 81
x_mem_cell_81 wl_81 n_blb_81 n_bl_81 vdd vss gt3_6t_sram122
rbl_81_82  n_bl_81  n_bl_82  Rbl
rblb_81_82 n_blb_81 n_blb_82 Rbl

* row = 82
x_mem_cell_82 wl_82 n_blb_82 n_bl_82 vdd vss gt3_6t_sram122
rbl_82_83  n_bl_82  n_bl_83  Rbl
rblb_82_83 n_blb_82 n_blb_83 Rbl

* row = 83
x_mem_cell_83 wl_83 n_blb_83 n_bl_83 vdd vss gt3_6t_sram122
rbl_83_84  n_bl_83  n_bl_84  Rbl
rblb_83_84 n_blb_83 n_blb_84 Rbl

* row = 84
x_mem_cell_84 wl_84 n_blb_84 n_bl_84 vdd vss gt3_6t_sram122
rbl_84_85  n_bl_84  n_bl_85  Rbl
rblb_84_85 n_blb_84 n_blb_85 Rbl

* row = 85
x_mem_cell_85 wl_85 n_blb_85 n_bl_85 vdd vss gt3_6t_sram122
rbl_85_86  n_bl_85  n_bl_86  Rbl
rblb_85_86 n_blb_85 n_blb_86 Rbl

* row = 86
x_mem_cell_86 wl_86 n_blb_86 n_bl_86 vdd vss gt3_6t_sram122
rbl_86_87  n_bl_86  n_bl_87  Rbl
rblb_86_87 n_blb_86 n_blb_87 Rbl

* row = 87
x_mem_cell_87 wl_87 n_blb_87 n_bl_87 vdd vss gt3_6t_sram122
rbl_87_88  n_bl_87  n_bl_88  Rbl
rblb_87_88 n_blb_87 n_blb_88 Rbl

* row = 88
x_mem_cell_88 wl_88 n_blb_88 n_bl_88 vdd vss gt3_6t_sram122
rbl_88_89  n_bl_88  n_bl_89  Rbl
rblb_88_89 n_blb_88 n_blb_89 Rbl

* row = 89
x_mem_cell_89 wl_89 n_blb_89 n_bl_89 vdd vss gt3_6t_sram122
rbl_89_90  n_bl_89  n_bl_90  Rbl
rblb_89_90 n_blb_89 n_blb_90 Rbl

* row = 90
x_mem_cell_90 wl_90 n_blb_90 n_bl_90 vdd vss gt3_6t_sram122
rbl_90_91  n_bl_90  n_bl_91  Rbl
rblb_90_91 n_blb_90 n_blb_91 Rbl

* row = 91
x_mem_cell_91 wl_91 n_blb_91 n_bl_91 vdd vss gt3_6t_sram122
rbl_91_92  n_bl_91  n_bl_92  Rbl
rblb_91_92 n_blb_91 n_blb_92 Rbl

* row = 92
x_mem_cell_92 wl_92 n_blb_92 n_bl_92 vdd vss gt3_6t_sram122
rbl_92_93  n_bl_92  n_bl_93  Rbl
rblb_92_93 n_blb_92 n_blb_93 Rbl

* row = 93
x_mem_cell_93 wl_93 n_blb_93 n_bl_93 vdd vss gt3_6t_sram122
rbl_93_94  n_bl_93  n_bl_94  Rbl
rblb_93_94 n_blb_93 n_blb_94 Rbl

* row = 94
x_mem_cell_94 wl_94 n_blb_94 n_bl_94 vdd vss gt3_6t_sram122
rbl_94_95  n_bl_94  n_bl_95  Rbl
rblb_94_95 n_blb_94 n_blb_95 Rbl

* row = 95
x_mem_cell_95 wl_95 n_blb_95 n_bl_95 vdd vss gt3_6t_sram122
rbl_95_96  n_bl_95  n_bl_96  Rbl
rblb_95_96 n_blb_95 n_blb_96 Rbl

* row = 96
x_mem_cell_96 wl_96 n_blb_96 n_bl_96 vdd vss gt3_6t_sram122
rbl_96_97  n_bl_96  n_bl_97  Rbl
rblb_96_97 n_blb_96 n_blb_97 Rbl

* row = 97
x_mem_cell_97 wl_97 n_blb_97 n_bl_97 vdd vss gt3_6t_sram122
rbl_97_98  n_bl_97  n_bl_98  Rbl
rblb_97_98 n_blb_97 n_blb_98 Rbl

* row = 98
x_mem_cell_98 wl_98 n_blb_98 n_bl_98 vdd vss gt3_6t_sram122
rbl_98_99  n_bl_98  n_bl_99  Rbl
rblb_98_99 n_blb_98 n_blb_99 Rbl

* row = 99
x_mem_cell_99 wl_99 n_blb_99 n_bl_99 vdd vss gt3_6t_sram122
rbl_99_100  n_bl_99  n_bl_100  Rbl
rblb_99_100 n_blb_99 n_blb_100 Rbl

* row = 100
x_mem_cell_100 wl_100 n_blb_100 n_bl_100 vdd vss gt3_6t_sram122
rbl_100_101  n_bl_100  n_bl_101  Rbl
rblb_100_101 n_blb_100 n_blb_101 Rbl

* row = 101
x_mem_cell_101 wl_101 n_blb_101 n_bl_101 vdd vss gt3_6t_sram122
rbl_101_102  n_bl_101  n_bl_102  Rbl
rblb_101_102 n_blb_101 n_blb_102 Rbl

* row = 102
x_mem_cell_102 wl_102 n_blb_102 n_bl_102 vdd vss gt3_6t_sram122
rbl_102_103  n_bl_102  n_bl_103  Rbl
rblb_102_103 n_blb_102 n_blb_103 Rbl

* row = 103
x_mem_cell_103 wl_103 n_blb_103 n_bl_103 vdd vss gt3_6t_sram122
rbl_103_104  n_bl_103  n_bl_104  Rbl
rblb_103_104 n_blb_103 n_blb_104 Rbl

* row = 104
x_mem_cell_104 wl_104 n_blb_104 n_bl_104 vdd vss gt3_6t_sram122
rbl_104_105  n_bl_104  n_bl_105  Rbl
rblb_104_105 n_blb_104 n_blb_105 Rbl

* row = 105
x_mem_cell_105 wl_105 n_blb_105 n_bl_105 vdd vss gt3_6t_sram122
rbl_105_106  n_bl_105  n_bl_106  Rbl
rblb_105_106 n_blb_105 n_blb_106 Rbl

* row = 106
x_mem_cell_106 wl_106 n_blb_106 n_bl_106 vdd vss gt3_6t_sram122
rbl_106_107  n_bl_106  n_bl_107  Rbl
rblb_106_107 n_blb_106 n_blb_107 Rbl

* row = 107
x_mem_cell_107 wl_107 n_blb_107 n_bl_107 vdd vss gt3_6t_sram122
rbl_107_108  n_bl_107  n_bl_108  Rbl
rblb_107_108 n_blb_107 n_blb_108 Rbl

* row = 108
x_mem_cell_108 wl_108 n_blb_108 n_bl_108 vdd vss gt3_6t_sram122
rbl_108_109  n_bl_108  n_bl_109  Rbl
rblb_108_109 n_blb_108 n_blb_109 Rbl

* row = 109
x_mem_cell_109 wl_109 n_blb_109 n_bl_109 vdd vss gt3_6t_sram122
rbl_109_110  n_bl_109  n_bl_110  Rbl
rblb_109_110 n_blb_109 n_blb_110 Rbl

* row = 110
x_mem_cell_110 wl_110 n_blb_110 n_bl_110 vdd vss gt3_6t_sram122
rbl_110_111  n_bl_110  n_bl_111  Rbl
rblb_110_111 n_blb_110 n_blb_111 Rbl

* row = 111
x_mem_cell_111 wl_111 n_blb_111 n_bl_111 vdd vss gt3_6t_sram122
rbl_111_112  n_bl_111  n_bl_112  Rbl
rblb_111_112 n_blb_111 n_blb_112 Rbl

* row = 112
x_mem_cell_112 wl_112 n_blb_112 n_bl_112 vdd vss gt3_6t_sram122
rbl_112_113  n_bl_112  n_bl_113  Rbl
rblb_112_113 n_blb_112 n_blb_113 Rbl

* row = 113
x_mem_cell_113 wl_113 n_blb_113 n_bl_113 vdd vss gt3_6t_sram122
rbl_113_114  n_bl_113  n_bl_114  Rbl
rblb_113_114 n_blb_113 n_blb_114 Rbl

* row = 114
x_mem_cell_114 wl_114 n_blb_114 n_bl_114 vdd vss gt3_6t_sram122
rbl_114_115  n_bl_114  n_bl_115  Rbl
rblb_114_115 n_blb_114 n_blb_115 Rbl

* row = 115
x_mem_cell_115 wl_115 n_blb_115 n_bl_115 vdd vss gt3_6t_sram122
rbl_115_116  n_bl_115  n_bl_116  Rbl
rblb_115_116 n_blb_115 n_blb_116 Rbl

* row = 116
x_mem_cell_116 wl_116 n_blb_116 n_bl_116 vdd vss gt3_6t_sram122
rbl_116_117  n_bl_116  n_bl_117  Rbl
rblb_116_117 n_blb_116 n_blb_117 Rbl

* row = 117
x_mem_cell_117 wl_117 n_blb_117 n_bl_117 vdd vss gt3_6t_sram122
rbl_117_118  n_bl_117  n_bl_118  Rbl
rblb_117_118 n_blb_117 n_blb_118 Rbl

* row = 118
x_mem_cell_118 wl_118 n_blb_118 n_bl_118 vdd vss gt3_6t_sram122
rbl_118_119  n_bl_118  n_bl_119  Rbl
rblb_118_119 n_blb_118 n_blb_119 Rbl

* row = 119
x_mem_cell_119 wl_119 n_blb_119 n_bl_119 vdd vss gt3_6t_sram122
rbl_119_120  n_bl_119  n_bl_120  Rbl
rblb_119_120 n_blb_119 n_blb_120 Rbl

* row = 120
x_mem_cell_120 wl_120 n_blb_120 n_bl_120 vdd vss gt3_6t_sram122
rbl_120_121  n_bl_120  n_bl_121  Rbl
rblb_120_121 n_blb_120 n_blb_121 Rbl

* row = 121
x_mem_cell_121 wl_121 n_blb_121 n_bl_121 vdd vss gt3_6t_sram122
rbl_121_122  n_bl_121  n_bl_122  Rbl
rblb_121_122 n_blb_121 n_blb_122 Rbl

* row = 122
x_mem_cell_122 wl_122 n_blb_122 n_bl_122 vdd vss gt3_6t_sram122
rbl_122_123  n_bl_122  n_bl_123  Rbl
rblb_122_123 n_blb_122 n_blb_123 Rbl

* row = 123
x_mem_cell_123 wl_123 n_blb_123 n_bl_123 vdd vss gt3_6t_sram122
rbl_123_124  n_bl_123  n_bl_124  Rbl
rblb_123_124 n_blb_123 n_blb_124 Rbl

* row = 124
x_mem_cell_124 wl_124 n_blb_124 n_bl_124 vdd vss gt3_6t_sram122
rbl_124_125  n_bl_124  n_bl_125  Rbl
rblb_124_125 n_blb_124 n_blb_125 Rbl

* row = 125
x_mem_cell_125 wl_125 n_blb_125 n_bl_125 vdd vss gt3_6t_sram122
rbl_125_126  n_bl_125  n_bl_126  Rbl
rblb_125_126 n_blb_125 n_blb_126 Rbl

* row = 126
x_mem_cell_126 wl_126 n_blb_126 n_bl_126 vdd vss gt3_6t_sram122
rbl_126_127  n_bl_126  n_bl_127  Rbl
rblb_126_127 n_blb_126 n_blb_127 Rbl

* row = 127
x_mem_cell_127 wl_127 n_blb_127 n_bl_127 vdd vss gt3_6t_sram122

rbl_127_r  bl_r  n_bl_127  Rbl/2
rblb_127_r blb_r n_blb_127 Rbl/2


.ends