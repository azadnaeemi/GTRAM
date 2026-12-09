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
*
*|DSPF 1.3
*|DESIGN sram_senseamp_v2
*|DATE "Tue Sep 24 00:14:23 2024"
*|VENDOR "Synopsys"
*|PROGRAM "StarRC"
*|VERSION "V-2023.12-SP5"
*|DIVIDER /
*|DELIMITER :
**FORMAT NETNAME
*

** COMMENTS

** OPERATING_TEMPERATURE 25
** GLOBAL_TEMPERATURE 25
** TCAD_GRD_FILE GT3.nxtgrd
**   TCAD_TIME_STAMP Mon Jul 15 13:42:00 2024
**   GRDGENXO_VERSION V-2023.12-SP2
**   TCADGRD_VERSION 89


**  *RESISTOR_CURRENT_DIRECTION

**  *0 HORIZONTAL
**  *1 VERTICAL
**  *2 45 DEGREE

.SUBCKT sram_senseamp_v2 san sa prechn sae saon sao vss vdd

*|GROUND_NET 0

*LAYER_MAP

*0 SUBSTRATE
*1 SUBSTRATENWELL    ITF=SUBSTRATE
*2 SUBSTRATEPWELL    ITF=SUBSTRATE
*3 SUBSTRATEVNW    ITF=SUBSTRATE
*4 SUBSTRATEVPW    ITF=SUBSTRATE
*5 ACTNNS    ITF=ACT
*6 ACTPNS    ITF=ACT
*7 GATEPOLY    ITF=GATE
*8 NGATE1    ITF=GATE
*9 PGATE1    ITF=GATE
*10 gN_GATE_cont    ITF=GATE
*11 gP_GATE_cont    ITF=GATE
*12 SDCON    ITF=SDCON
*13 M0    ITF=M0
*14 M0_pin    ITF=M0
*15 M1    ITF=M1
*16 M1_pin    ITF=M1
*17 M2    ITF=M2
*18 M2_pin    ITF=M2
*19 M3    ITF=M3
*20 M3_pin    ITF=M3
*21 M4    ITF=M4
*22 M5    ITF=M5
*23 M6    ITF=M6
*24 M7    ITF=M7
*25 M8    ITF=M8
*26 M9    ITF=M9
*27 M10    ITF=M10
*28 M11    ITF=M11
*29 M12    ITF=M12
*30 M13    ITF=M13
*31 RDL    ITF=RDL
*32 BPR    ITF=BPR
*33 BPR_pin    ITF=BPR
*34 VBPR    ITF=VBPR
*35 VG    ITF=VG
*36 VSD    ITF=VSD
*37 V0    ITF=V0
*38 V1    ITF=V1
*39 V2    ITF=V2
*40 V3    ITF=V3
*41 V4    ITF=V4
*42 V5    ITF=V5
*43 V6    ITF=V6
*44 V7    ITF=V7
*45 V8    ITF=V8
*46 V9    ITF=V9
*47 V10    ITF=V10
*48 V11    ITF=V11
*49 V12    ITF=V12
*50 VRDL    ITF=VRDL
*51 gP_GATE_cont:gN_GATE_cont:GATEPOLY    ITF=GATE


*|NET vss 0.000651728PF
*|I (vss:F19 MM13@2 GATE I 8.4e-19 0.3360 0.1980) // $llx=0.3360 $lly=0.1980 $urx=0.3360 $ury=0.1980 $lvl=8
*|I (vss:F52 MM13 GATE I 1.38e-18 0.3360 0.0720) // $llx=0.3360 $lly=0.0720 $urx=0.3360 $ury=0.0720 $lvl=8
*|I (vss:F37 MM12@2 GATE I 8.4e-19 0.0420 0.1980) // $llx=0.0420 $lly=0.1980 $urx=0.0420 $ury=0.1980 $lvl=8
*|I (vss:F40 MM12 GATE I 1.38e-18 0.0420 0.0720) // $llx=0.0420 $lly=0.0720 $urx=0.0420 $ury=0.0720 $lvl=8
*|P (vss_2 B 0 0.1705 0.2880) // $llx=0.1705 $lly=0.2880 $urx=0.1705 $ury=0.2880 $lvl=33
*|P (vss B 0 0.1545 0.2720) // $llx=0.1545 $lly=0.2720 $urx=0.1545 $ury=0.2720 $lvl=33
*|P (vss_3 B 0 0.1800 0.0000) // $llx=0.1800 $lly=0.0000 $urx=0.1800 $ury=0.0000 $lvl=33
*|P (vss_1 B 0 0.1640 -0.0160) // $llx=0.1640 $lly=-0.0160 $urx=0.1640 $ury=-0.0160 $lvl=33
*|I (vss:F18 MM13@2 SRC B 0 0.3435 0.1980) // $llx=0.3435 $lly=0.1980 $urx=0.3435 $ury=0.1980 $lvl=5
*|I (vss:F51 MM13 SRC B 0 0.3435 0.0720) // $llx=0.3435 $lly=0.0720 $urx=0.3435 $ury=0.0720 $lvl=5
*|I (vss:F83 MM10@4 SRC B 0 0.2025 0.1980) // $llx=0.2025 $lly=0.1980 $urx=0.2025 $ury=0.1980 $lvl=5
*|I (vss:F87 MM10@2 SRC B 0 0.1755 0.1980) // $llx=0.1755 $lly=0.1980 $urx=0.1755 $ury=0.1980 $lvl=5
*|I (vss:F86 MM10 SRC B 0 0.2025 0.0720) // $llx=0.2025 $lly=0.0720 $urx=0.2025 $ury=0.0720 $lvl=5
*|I (vss:F21 MM10@3 SRC B 0 0.1755 0.0720) // $llx=0.1755 $lly=0.0720 $urx=0.1755 $ury=0.0720 $lvl=5
*|I (vss:F38 MM12@2 SRC B 0 0.0345 0.1980) // $llx=0.0345 $lly=0.1980 $urx=0.0345 $ury=0.1980 $lvl=5
*|I (vss:F41 MM12 SRC B 0 0.0345 0.0720) // $llx=0.0345 $lly=0.0720 $urx=0.0345 $ury=0.0720 $lvl=5
Rxvss_1 vss_1 vss:F101 0.001
Rxvss_3 vss_3 vss:F103 0.001
Rxvss vss vss:F11 0.001
Rxvss_2 vss_2 vss:F102 0.001
Cg7_1 vss:504 0 1.62141e-18
Cg7_2 vss:493 0 9.48601e-18
Cg7_3 vss:491 0 4.23737e-18
Cg7_4 vss:470 0 1.21256e-18
Cg7_5 vss:446 0 2.69689e-18
Cg7_6 vss:100 0 1.81027e-16
Cg7_7 vss:111 0 2.20057e-16
Cg7_8 vss:78 0 1.71008e-18
Cg7_9 vss:46 0 1.23823e-19
Cg7_10 vss:64 0 1.72696e-18
Cg7_11 vss:60 0 2.46262e-19
Cg7_12 vss:45 0 2.38877e-19
Cg7_13 vss:61 0 2.18213e-19
Cg7_14 vss:404 0 4.70884e-19
Cg7_15 vss:410 0 1.2189e-18
Cg7_16 vss:398 0 2.19095e-19
Cg7_17 vss:242 0 4.64253e-19
Cg7_18 vss:248 0 1.19505e-18
Cg7_19 vss:236 0 1.89217e-19
R7_1 vss:507 vss:509 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.3570 $lly=0.1840 $urx=0.3705 $ury=0.2120 $dir=0
R7_2 vss:507 vss:506 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.3464 $lly=0.1980 $urx=0.3674 $ury=0.2285 $dir=1
R7_3 vss:507 vss:504 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.3464 $lly=0.1700 $urx=0.3674 $ury=0.1980 $dir=1
R7_4 vss:507 vss:F18 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.3435 $lly=0.1840 $urx=0.3570 $ury=0.2120 $dir=0
R7_5 vss:509 vss:510 93.3333 $l=0.0280 $w=0.0030 $lvl=5 $llx=0.3675 $lly=0.1980 $urx=0.3705 $ury=0.2260 $dir=1
R7_6 vss:509 vss:508 93.3333 $l=0.0280 $w=0.0030 $lvl=5 $llx=0.3675 $lly=0.1700 $urx=0.3705 $ury=0.1980 $dir=1
R7_7 vss:506 vss:510 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3570 $lly=0.2120 $urx=0.3705 $ury=0.2260 $dir=0
R7_8 vss:506 vss:F18 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3435 $lly=0.2120 $urx=0.3570 $ury=0.2260 $dir=0
R7_9 vss:504 vss:508 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3570 $lly=0.1700 $urx=0.3705 $ury=0.1840 $dir=0
R7_10 vss:504 vss:173 41.6667 $l=0.0500 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.1200 $urx=0.3645 $ury=0.1700 $dir=1
R7_11 vss:504 vss:F18 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3435 $lly=0.1700 $urx=0.3570 $ury=0.1840 $dir=0
R7_12 vss:494 vss:496 2.91304 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.3570 $lly=0.0490 $urx=0.3705 $ury=0.0950 $dir=0
R7_13 vss:494 vss:493 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.3464 $lly=0.0720 $urx=0.3674 $ury=0.1180 $dir=1
R7_14 vss:494 vss:491 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.3464 $lly=0.0260 $urx=0.3674 $ury=0.0720 $dir=1
R7_15 vss:494 vss:F51 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.3435 $lly=0.0490 $urx=0.3570 $ury=0.0950 $dir=0
R7_16 vss:496 vss:497 153.333 $l=0.0460 $w=0.0030 $lvl=5 $llx=0.3675 $lly=0.0720 $urx=0.3705 $ury=0.1180 $dir=1
R7_17 vss:496 vss:495 153.333 $l=0.0460 $w=0.0030 $lvl=5 $llx=0.3675 $lly=0.0260 $urx=0.3705 $ury=0.0720 $dir=1
R7_18 vss:493 vss:173 1.66667 $l=0.0020 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.1180 $urx=0.3645 $ury=0.1200 $dir=1
R7_19 vss:493 vss:F51 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3435 $lly=0.0950 $urx=0.3570 $ury=0.1180 $dir=0
R7_20 vss:493 vss:497 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3570 $lly=0.0950 $urx=0.3705 $ury=0.1180 $dir=0
R7_21 vss:491 vss:495 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3570 $lly=0.0260 $urx=0.3705 $ury=0.0490 $dir=0
R7_22 vss:491 vss:F51 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3435 $lly=0.0260 $urx=0.3570 $ury=0.0490 $dir=0
R7_23 vss:491 vss:120 12.9167 $l=0.0155 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.0105 $urx=0.3645 $ury=0.0260 $dir=1
R7_24 vss:173 vss:172 36.86 $a=0.00015600 $lvl=36 $llx=0.3505 $lly=0.1140 $urx=0.3635 $ury=0.1260
R7_25 vss:482 vss:483 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.1980 $urx=0.1994 $ury=0.2285 $dir=1
R7_26 vss:482 vss:F83 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1890 $lly=0.2120 $urx=0.2025 $ury=0.2260 $dir=0
R7_27 vss:482 vss:F87 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1755 $lly=0.2120 $urx=0.1890 $ury=0.2260 $dir=0
R7_28 vss:483 vss:480 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.1700 $urx=0.1994 $ury=0.1980 $dir=1
R7_29 vss:483 vss:F83 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.1890 $lly=0.1840 $urx=0.2025 $ury=0.2120 $dir=0
R7_30 vss:483 vss:F87 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.1755 $lly=0.1840 $urx=0.1890 $ury=0.2120 $dir=0
R7_31 vss:480 vss:F87 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1755 $lly=0.1700 $urx=0.1890 $ury=0.1840 $dir=0
R7_32 vss:480 vss:F83 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1890 $lly=0.1700 $urx=0.2025 $ury=0.1840 $dir=0
R7_33 vss:480 vss:470 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.1180 $urx=0.1965 $ury=0.1700 $dir=1
R7_34 vss:470 vss:F86 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1890 $lly=0.0950 $urx=0.2025 $ury=0.1180 $dir=0
R7_35 vss:470 vss:471 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.0720 $urx=0.1994 $ury=0.1180 $dir=1
R7_36 vss:470 vss:F21 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1755 $lly=0.0950 $urx=0.1890 $ury=0.1180 $dir=0
R7_37 vss:471 vss:468 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.0260 $urx=0.1994 $ury=0.0720 $dir=1
R7_38 vss:471 vss:F86 2.91304 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.1890 $lly=0.0490 $urx=0.2025 $ury=0.0950 $dir=0
R7_39 vss:471 vss:F21 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.1755 $lly=0.0490 $urx=0.1890 $ury=0.0950 $dir=0
R7_40 vss:468 vss:F86 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1890 $lly=0.0260 $urx=0.2025 $ury=0.0490 $dir=0
R7_41 vss:468 vss:F21 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1755 $lly=0.0260 $urx=0.1890 $ury=0.0490 $dir=0
R7_42 vss:468 vss:116 12.9167 $l=0.0155 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.0105 $urx=0.1965 $ury=0.0260 $dir=1
R7_43 vss:459 vss:460 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.1980 $urx=0.0314 $ury=0.2285 $dir=1
R7_44 vss:459 vss:455 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0075 $lly=0.2120 $urx=0.0210 $ury=0.2260 $dir=0
R7_45 vss:459 vss:F38 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0210 $lly=0.2120 $urx=0.0345 $ury=0.2260 $dir=0
R7_46 vss:460 vss:457 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.1700 $urx=0.0314 $ury=0.1980 $dir=1
R7_47 vss:460 vss:454 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.0075 $lly=0.1840 $urx=0.0210 $ury=0.2120 $dir=0
R7_48 vss:460 vss:F38 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.0210 $lly=0.1840 $urx=0.0345 $ury=0.2120 $dir=0
R7_49 vss:457 vss:153 41.6667 $l=0.0500 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1200 $urx=0.0285 $ury=0.1700 $dir=1
R7_50 vss:457 vss:F38 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0210 $lly=0.1700 $urx=0.0345 $ury=0.1840 $dir=0
R7_51 vss:457 vss:453 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0075 $lly=0.1700 $urx=0.0210 $ury=0.1840 $dir=0
R7_52 vss:454 vss:455 93.3333 $l=0.0280 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.1980 $urx=0.0105 $ury=0.2260 $dir=1
R7_53 vss:454 vss:453 93.3333 $l=0.0280 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.1700 $urx=0.0105 $ury=0.1980 $dir=1
R7_54 vss:446 vss:442 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0075 $lly=0.0950 $urx=0.0210 $ury=0.1180 $dir=0
R7_55 vss:446 vss:447 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0720 $urx=0.0314 $ury=0.1180 $dir=1
R7_56 vss:446 vss:F41 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0210 $lly=0.0950 $urx=0.0345 $ury=0.1180 $dir=0
R7_57 vss:446 vss:153 1.66667 $l=0.0020 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1180 $urx=0.0285 $ury=0.1200 $dir=1
R7_58 vss:447 vss:444 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0260 $urx=0.0314 $ury=0.0720 $dir=1
R7_59 vss:447 vss:441 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.0075 $lly=0.0490 $urx=0.0210 $ury=0.0950 $dir=0
R7_60 vss:447 vss:F41 2.91304 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.0210 $lly=0.0490 $urx=0.0345 $ury=0.0950 $dir=0
R7_61 vss:444 vss:F41 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0210 $lly=0.0260 $urx=0.0345 $ury=0.0490 $dir=0
R7_62 vss:444 vss:110 12.9167 $l=0.0155 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.0105 $urx=0.0285 $ury=0.0260 $dir=1
R7_63 vss:444 vss:440 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0075 $lly=0.0260 $urx=0.0210 $ury=0.0490 $dir=0
R7_64 vss:441 vss:442 153.333 $l=0.0460 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0720 $urx=0.0105 $ury=0.1180 $dir=1
R7_65 vss:441 vss:440 153.333 $l=0.0460 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0260 $urx=0.0105 $ury=0.0720 $dir=1
R7_66 vss:153 vss:152 36.86 $a=0.00015600 $lvl=36 $llx=0.0145 $lly=0.1140 $urx=0.0275 $ury=0.1260
R7_67 vss:407 vss:406 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.6640 $lly=0.1700 $urx=25.3360 $ury=0.2260
R7_68 vss:407 vss:F19 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.3285 $lly=0.1980 $urx=0.3435 $ury=0.2260 $dir=1
R7_69 vss:407 vss:412 26.4348 $l=0.0570 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.2260 $urx=0.3435 $ury=0.2830 $dir=1
R7_70 vss:F19 vss:406 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.3285 $lly=0.1700 $urx=0.3435 $ury=0.1980 $dir=1
R7_71 vss:F52 vss:400 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.3285 $lly=0.0260 $urx=0.3435 $ury=0.0720 $dir=1
R7_72 vss:F52 vss:401 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.3285 $lly=0.0720 $urx=0.3435 $ury=0.1180 $dir=1
R7_73 vss:400 vss:401 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.6640 $lly=0.0260 $urx=25.3360 $ury=0.1180
R7_74 vss:400 vss:527 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.0050 $urx=0.3435 $ury=0.0260 $dir=1
R7_75 vss:245 vss:244 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.1700 $urx=25.0420 $ury=0.2260
R7_76 vss:245 vss:F37 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.1980 $urx=0.0495 $ury=0.2260 $dir=1
R7_77 vss:245 vss:250 26.4348 $l=0.0570 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2260 $urx=0.0495 $ury=0.2830 $dir=1
R7_78 vss:F37 vss:244 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.1700 $urx=0.0495 $ury=0.1980 $dir=1
R7_79 vss:F40 vss:238 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0260 $urx=0.0495 $ury=0.0720 $dir=1
R7_80 vss:F40 vss:239 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.1180 $dir=1
R7_81 vss:238 vss:239 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.0260 $urx=25.0420 $ury=0.1180
R7_82 vss:238 vss:524 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0260 $dir=1
R7_83 vss:F102 vss:521 5.04354 $l=0.2075 $w=0.0320 $lvl=32 $llx=0.1705 $lly=0.2720 $urx=0.3780 $ury=0.3040 $dir=0
R7_84 vss:F102 vss:107 0.001 $l=0 $w=10.0000 $lvl=32
R7_85 vss:F102 vss:F11 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1545 $lly=0.2720 $urx=0.1705 $ury=0.3040 $dir=0
R7_86 vss:521 vss:410 0.01 $l=0.0423 $w=100.0000 $lvl=0
R7_87 vss:100 vss:F11 3.75531 $l=0.1545 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.2720 $urx=0.1545 $ury=0.3040 $dir=0
R7_88 vss:F11 vss:104 0.001 $l=0 $w=10.0000 $lvl=32
R7_89 vss:F103 vss:109 0.001 $l=0 $w=10.0000 $lvl=32
R7_90 vss:F103 vss:F101 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1640 $lly=-0.0160 $urx=0.1800 $ury=0.0160 $dir=0
R7_91 vss:F103 vss:117 0.218756 $l=0.0090 $w=0.0320 $lvl=32 $llx=0.1800 $lly=-0.0160 $urx=0.1890 $ury=0.0160 $dir=0
R7_92 vss:F101 vss:111 3.47579 $l=0.1430 $w=0.0320 $lvl=32 $llx=0.0210 $lly=-0.0160 $urx=0.1640 $ury=0.0160 $dir=0
R7_93 vss:F101 vss:106 0.001 $l=0 $w=10.0000 $lvl=32
R7_94 vss:111 vss:110 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.0050 $urx=0.0285 $ury=0.0160
R7_95 vss:206 vss:207 54.9899 $a=0.00016800 $lvl=37 $llx=0.3500 $lly=0.1380 $urx=0.3640 $ury=0.1500
R7_96 vss:206 vss:204 10.5 $l=0.0240 $w=0.0140 $lvl=15 $llx=0.3500 $lly=0.1200 $urx=0.3640 $ury=0.1440 $dir=1
R7_97 vss:206 vss:519 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.3500 $lly=0.1440 $urx=0.3640 $ury=0.1540 $dir=1
R7_98 vss:207 vss:517 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3570 $lly=0.1380 $urx=0.3695 $ury=0.1500 $dir=0
R7_99 vss:207 vss:148 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.3360 $lly=0.1380 $urx=0.3570 $ury=0.1500 $dir=0
R7_100 vss:204 vss:78 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.3500 $lly=0.1100 $urx=0.3640 $ury=0.1200 $dir=1
R7_101 vss:204 vss:172 54.9899 $a=0.00016800 $lvl=37 $llx=0.3500 $lly=0.1140 $urx=0.3640 $ury=0.1260
R7_102 vss:178 vss:179 54.9899 $a=0.00016800 $lvl=37 $llx=0.0140 $lly=0.1380 $urx=0.0280 $ury=0.1500
R7_103 vss:178 vss:176 10.5 $l=0.0240 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.1200 $urx=0.0280 $ury=0.1440 $dir=1
R7_104 vss:178 vss:518 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.1440 $urx=0.0280 $ury=0.1540 $dir=1
R7_105 vss:179 vss:46 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.1380 $urx=0.0210 $ury=0.1500 $dir=0
R7_106 vss:179 vss:124 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.1380 $urx=0.0420 $ury=0.1500 $dir=0
R7_107 vss:176 vss:64 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.1100 $urx=0.0280 $ury=0.1200 $dir=1
R7_108 vss:176 vss:152 54.9899 $a=0.00016800 $lvl=37 $llx=0.0140 $lly=0.1140 $urx=0.0280 $ury=0.1260
R7_109 vss:172 vss:60 20.8287 $l=0.0335 $w=0.0120 $lvl=13 $llx=0.3235 $lly=0.1140 $urx=0.3570 $ury=0.1260 $dir=0
R7_110 vss:172 vss:516 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3570 $lly=0.1140 $urx=0.3695 $ury=0.1260 $dir=0
R7_111 vss:152 vss:45 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.1140 $urx=0.0210 $ury=0.1260 $dir=0
R7_112 vss:152 vss:514 20.8287 $l=0.0335 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.1140 $urx=0.0545 $ury=0.1260 $dir=0
R7_113 vss:148 vss:149 31.94 $a=0.00018000 $lvl=35 $llx=0.3285 $lly=0.1380 $urx=0.3435 $ury=0.1500
R7_114 vss:148 vss:61 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3235 $lly=0.1380 $urx=0.3360 $ury=0.1500 $dir=0
R7_115 vss:149 vss:403 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.1180 $urx=0.3435 $ury=0.1440 $dir=1
R7_116 vss:149 vss:402 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.1180 $urx=0.3435 $ury=0.1440 $dir=1
R7_117 vss:149 vss:401 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.1180 $urx=0.3435 $ury=0.1440 $dir=1
R7_118 vss:149 vss:406 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.1440 $urx=0.3435 $ury=0.1700 $dir=1
R7_119 vss:149 vss:404 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.1440 $urx=0.3435 $ury=0.1700 $dir=1
R7_120 vss:149 vss:405 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.1440 $urx=0.3435 $ury=0.1700 $dir=1
R7_121 vss:403 vss:398 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.0260 $urx=0.3435 $ury=0.1180 $dir=1
R7_122 vss:402 vss:399 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.0260 $urx=0.3435 $ury=0.1180 $dir=1
R7_123 vss:124 vss:125 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.1380 $urx=0.0495 $ury=0.1500
R7_124 vss:124 vss:515 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.1380 $urx=0.0545 $ury=0.1500 $dir=0
R7_125 vss:125 vss:241 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1180 $urx=0.0495 $ury=0.1440 $dir=1
R7_126 vss:125 vss:240 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1180 $urx=0.0495 $ury=0.1440 $dir=1
R7_127 vss:125 vss:239 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1180 $urx=0.0495 $ury=0.1440 $dir=1
R7_128 vss:125 vss:244 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1440 $urx=0.0495 $ury=0.1700 $dir=1
R7_129 vss:125 vss:242 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1440 $urx=0.0495 $ury=0.1700 $dir=1
R7_130 vss:125 vss:243 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1440 $urx=0.0495 $ury=0.1700 $dir=1
R7_131 vss:241 vss:236 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0260 $urx=0.0495 $ury=0.1180 $dir=1
R7_132 vss:240 vss:237 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0260 $urx=0.0495 $ury=0.1180 $dir=1
R7_133 vss:120 vss:121 32 $a=0.00016500 $lvl=34 $llx=0.3495 $lly=0.0050 $urx=0.3645 $ury=0.0160
R7_134 vss:120 vss:513 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.0050 $urx=0.3645 $ury=0.0105 $dir=1
R7_135 vss:121 vss:117 4.08344 $l=0.1680 $w=0.0320 $lvl=32 $llx=0.1890 $lly=-0.0160 $urx=0.3570 $ury=0.0160 $dir=0
R7_136 vss:117 vss:116 32 $a=0.00016500 $lvl=34 $llx=0.1815 $lly=0.0050 $urx=0.1965 $ury=0.0160
R7_137 vss:116 vss:512 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.0050 $urx=0.1965 $ury=0.0105 $dir=1
R7_138 vss:110 vss:511 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.0050 $urx=0.0285 $ury=0.0105 $dir=1
R7_139 vss:404 vss:409 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.1700 $urx=0.3435 $ury=0.2260 $dir=1
R7_140 vss:409 vss:410 26.4348 $l=0.0570 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.2260 $urx=0.3435 $ury=0.2830 $dir=1
R7_141 vss:405 vss:408 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.1700 $urx=0.3435 $ury=0.2260 $dir=1
R7_142 vss:408 vss:411 26.4348 $l=0.0570 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.2260 $urx=0.3435 $ury=0.2830 $dir=1
R7_143 vss:398 vss:525 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.0050 $urx=0.3435 $ury=0.0260 $dir=1
R7_144 vss:399 vss:526 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.0050 $urx=0.3435 $ury=0.0260 $dir=1
R7_145 vss:242 vss:247 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1700 $urx=0.0495 $ury=0.2260 $dir=1
R7_146 vss:247 vss:248 26.4348 $l=0.0570 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2260 $urx=0.0495 $ury=0.2830 $dir=1
R7_147 vss:243 vss:246 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1700 $urx=0.0495 $ury=0.2260 $dir=1
R7_148 vss:246 vss:249 26.4348 $l=0.0570 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2260 $urx=0.0495 $ury=0.2830 $dir=1
R7_149 vss:236 vss:522 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0260 $dir=1
R7_150 vss:237 vss:523 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0260 $dir=1

*|NET vdd 0.000647831PF
*|I (vdd:F43 MM14 GATE I 7.5e-19 0.3360 0.3710) // $llx=0.3360 $lly=0.3710 $urx=0.3360 $ury=0.3710 $lvl=9
*|I (vdd:F67 MM11 GATE I 7.5e-19 0.0420 0.3710) // $llx=0.0420 $lly=0.3710 $urx=0.0420 $ury=0.3710 $lvl=9
*|P (vdd_1 B 0 0.1400 0.4320) // $llx=0.1400 $lly=0.4320 $urx=0.1400 $ury=0.4320 $lvl=33
*|P (vdd B 0 0.1240 0.4160) // $llx=0.1240 $lly=0.4160 $urx=0.1240 $ury=0.4160 $lvl=33
*|P (vdd_3 B 0 0.1720 0.1440) // $llx=0.1720 $lly=0.1440 $urx=0.1720 $ury=0.1440 $lvl=33
*|P (vdd_2 B 0 0.1560 0.1280) // $llx=0.1560 $lly=0.1280 $urx=0.1560 $ury=0.1280 $lvl=33
*|I (vdd:F42 MM14 SRC B 0 0.3435 0.3710) // $llx=0.3435 $lly=0.3710 $urx=0.3435 $ury=0.3710 $lvl=6
*|I (vdd:F47 MM0 SRC B 0 0.2865 0.3710) // $llx=0.2865 $lly=0.3710 $urx=0.2865 $ury=0.3710 $lvl=6
*|I (vdd:F48 MM1 SRC B 0 0.2595 0.3710) // $llx=0.2595 $lly=0.3710 $urx=0.2595 $ury=0.3710 $lvl=6
*|I (vdd:F62 MM3 SRC B 0 0.1185 0.3710) // $llx=0.1185 $lly=0.3710 $urx=0.1185 $ury=0.3710 $lvl=6
*|I (vdd:F63 MM2 SRC B 0 0.0915 0.3710) // $llx=0.0915 $lly=0.3710 $urx=0.0915 $ury=0.3710 $lvl=6
*|I (vdd:F68 MM11 SRC B 0 0.0345 0.3710) // $llx=0.0345 $lly=0.3710 $urx=0.0345 $ury=0.3710 $lvl=6
Rxvdd_2 vdd_2 vdd:F99 0.001
Rxvdd_3 vdd_3 vdd:F100 0.001
Rxvdd vdd vdd:F10 0.001
Rxvdd_1 vdd_1 vdd:F98 0.001
C8_20 vdd:587 vss:504 1.87514e-19
C8_21 vdd:587 vss:493 2.31632e-19
C8_22 vdd:587 vss:100 6.11653e-19
Cg8_23 vdd:587 0 3.27332e-18
C8_24 vdd:585 vss:504 7.03277e-19
C8_25 vdd:585 vss:493 1.68074e-21
C8_26 vdd:585 vss:491 1.05592e-21
C8_27 vdd:585 vss:100 2.43343e-18
Cg8_28 vdd:585 0 2.55653e-18
C8_29 vdd:574 vss:100 1.08182e-18
Cg8_30 vdd:574 0 7.6435e-19
C8_31 vdd:572 vss:100 3.33062e-19
Cg8_32 vdd:572 0 7.14695e-21
C8_33 vdd:563 vss:100 1.09421e-18
Cg8_34 vdd:563 0 8.63487e-19
C8_35 vdd:561 vss:100 3.33537e-19
Cg8_36 vdd:561 0 4.19341e-20
C8_37 vdd:550 vss:446 4.51787e-19
C8_38 vdd:550 vss:457 3.34007e-19
C8_39 vdd:550 vss:100 1.37217e-18
Cg8_40 vdd:550 0 2.50626e-18
C8_41 vdd:548 vss:457 4.84418e-19
C8_42 vdd:548 vss:446 1.67691e-21
C8_43 vdd:548 vss:444 7.25943e-22
C8_44 vdd:548 vss:100 2.12648e-18
Cg8_45 vdd:548 0 1.92678e-19
C8_46 vdd:416 vss:100 2.84622e-34
C8_47 vdd:416 vss:410 1.09077e-21
C8_48 vdd:254 vss:248 1.09077e-21
C8_49 vdd:99 vss:100 6.73038e-18
C8_50 vdd:99 vss:491 3.92604e-18
C8_51 vdd:99 vss:493 4.51391e-18
C8_52 vdd:99 vss:401 5.00778e-19
C8_53 vdd:99 vss:111 6.76836e-18
C8_54 vdd:99 vss:404 1.54307e-18
C8_55 vdd:99 vss:407 4.74865e-19
C8_56 vdd:99 vss:504 3.65295e-18
C8_57 vdd:99 vss:239 5.00778e-19
C8_58 vdd:99 vss:46 4.03029e-20
C8_59 vdd:99 vss:242 1.53286e-18
C8_60 vdd:99 vss:245 4.74865e-19
C8_61 vdd:99 vss:444 2.94095e-18
C8_62 vdd:99 vss:446 3.28378e-18
C8_63 vdd:99 vss:61 4.03029e-20
C8_64 vdd:99 vss:457 2.8399e-18
C8_65 vdd:99 vss:468 3.84703e-19
C8_66 vdd:99 vss:470 3.12448e-18
C8_67 vdd:99 vss:480 3.39969e-19
Cg8_68 vdd:99 0 1.79303e-16
C8_69 vdd:79 vss:61 9.28725e-20
C8_70 vdd:79 vss:78 3.59998e-19
C8_71 vdd:79 vss:100 4.52623e-21
Cg8_72 vdd:79 0 1.97208e-18
C8_73 vdd:47 vss:64 8.80552e-20
C8_74 vdd:47 vss:446 1.14094e-19
C8_75 vdd:47 vss:457 2.55258e-19
C8_76 vdd:47 vss:248 1.53252e-19
C8_77 vdd:47 vss:45 1.00295e-21
C8_78 vdd:47 vss:46 8.39046e-20
Cg8_79 vdd:47 0 2.7512e-19
C8_80 vdd:65 vss:64 3.60724e-19
C8_81 vdd:65 vss:45 7.44801e-21
C8_82 vdd:65 vss:46 9.2887e-20
C8_83 vdd:65 vss:100 4.52623e-21
Cg8_84 vdd:65 0 2.26106e-18
C8_85 vdd:63 vss:504 1.36736e-20
C8_86 vdd:63 vss:493 1.18032e-20
C8_87 vdd:63 vss:61 7.0422e-22
Cg8_88 vdd:63 0 6.85404e-19
C8_89 vdd:48 vss:46 7.0422e-22
C8_90 vdd:48 vss:457 1.35384e-20
C8_91 vdd:48 vss:446 5.12178e-21
C8_92 vdd:48 vss:64 9.3484e-21
Cg8_93 vdd:48 0 6.83366e-19
C8_94 vdd:62 vss:60 1.00295e-21
C8_95 vdd:62 vss:61 8.48443e-20
C8_96 vdd:62 vss:493 1.71008e-19
C8_97 vdd:62 vss:78 8.8823e-20
C8_98 vdd:62 vss:504 3.28034e-19
C8_99 vdd:62 vss:410 1.53252e-19
Cg8_100 vdd:62 0 1.82934e-19
C8_101 vdd:113 vss:100 7.25212e-18
Cg8_102 vdd:113 0 2.19257e-16
C8_103 vdd:413 vss:100 2.31353e-18
C8_104 vdd:413 vss:407 1.09077e-21
C8_105 vdd:413 vss:410 2.54851e-18
Cg8_106 vdd:413 0 2.14885e-18
Cg8_107 vdd:419 0 2.99037e-19
C8_108 vdd:251 vss:100 1.77577e-18
C8_109 vdd:251 vss:245 1.09077e-21
C8_110 vdd:251 vss:248 2.54851e-18
Cg8_111 vdd:251 0 1.02346e-18
Cg8_112 vdd:257 0 3.01583e-19
R8_151 vdd:591 vdd:592 36.6667 $l=0.0110 $w=0.0030 $lvl=6 $llx=0.3675 $lly=0.3600 $urx=0.3705 $ury=0.3710 $dir=1
R8_152 vdd:591 vdd:175 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3570 $lly=0.3530 $urx=0.3705 $ury=0.3655 $dir=0
R8_153 vdd:591 vdd:590 46.6667 $l=0.0140 $w=0.0030 $lvl=6 $llx=0.3675 $lly=0.3460 $urx=0.3705 $ury=0.3600 $dir=1
R8_154 vdd:592 vdd:589 7.5 $l=0.0060 $w=0.0180 $lvl=6 $llx=0.3570 $lly=0.3655 $urx=0.3705 $ury=0.3835 $dir=0
R8_155 vdd:592 vdd:593 83.3333 $l=0.0250 $w=0.0030 $lvl=6 $llx=0.3675 $lly=0.3710 $urx=0.3705 $ury=0.3960 $dir=1
R8_156 vdd:589 vdd:587 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.3464 $lly=0.3710 $urx=0.3674 $ury=0.3960 $dir=1
R8_157 vdd:589 vdd:175 5.2381 $l=0.0110 $w=0.0210 $lvl=6 $llx=0.3464 $lly=0.3600 $urx=0.3674 $ury=0.3710 $dir=1
R8_158 vdd:589 vdd:F42 7.44444 $l=0.0210 $w=0.0180 $lvl=6 $llx=0.3435 $lly=0.3655 $urx=0.3570 $ury=0.3835 $dir=0
R8_159 vdd:587 vdd:593 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3570 $lly=0.3834 $urx=0.3705 $ury=0.3959 $dir=0
R8_160 vdd:587 vdd:F42 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3435 $lly=0.3834 $urx=0.3570 $ury=0.3959 $dir=0
R8_161 vdd:587 vdd:122 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.3960 $urx=0.3645 $ury=0.4215 $dir=1
R8_162 vdd:585 vdd:175 7.00531 $l=0.0140 $w=0.0210 $lvl=6 $llx=0.3464 $lly=0.3435 $urx=0.3674 $ury=0.3600 $dir=1
R8_163 vdd:585 vdd:590 19.2857 $l=0.0135 $w=0.0070 $lvl=6 $llx=0.3570 $lly=0.3460 $urx=0.3705 $ury=0.3530 $dir=0
R8_164 vdd:585 vdd:F42 19.2857 $l=0.0135 $w=0.0070 $lvl=6 $llx=0.3435 $lly=0.3460 $urx=0.3570 $ury=0.3530 $dir=0
R8_165 vdd:175 vdd:F42 7.76 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3435 $lly=0.3530 $urx=0.3570 $ury=0.3655 $dir=0
R8_166 vdd:175 vdd:174 36.86 $a=0.00015600 $lvl=36 $llx=0.3505 $lly=0.3540 $urx=0.3635 $ury=0.3660
R8_167 vdd:574 vdd:118 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.3960 $urx=0.2805 $ury=0.4215 $dir=1
R8_168 vdd:574 vdd:F48 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2595 $lly=0.3834 $urx=0.2730 $ury=0.3959 $dir=0
R8_169 vdd:574 vdd:F47 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2730 $lly=0.3834 $urx=0.2865 $ury=0.3959 $dir=0
R8_170 vdd:574 vdd:575 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.2624 $lly=0.3710 $urx=0.2834 $ury=0.3960 $dir=1
R8_171 vdd:575 vdd:572 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.2624 $lly=0.3460 $urx=0.2834 $ury=0.3710 $dir=1
R8_172 vdd:575 vdd:F47 5.36 $l=0.0135 $w=0.0250 $lvl=6 $llx=0.2730 $lly=0.3585 $urx=0.2865 $ury=0.3835 $dir=0
R8_173 vdd:575 vdd:F48 5.4 $l=0.0135 $w=0.0250 $lvl=6 $llx=0.2595 $lly=0.3585 $urx=0.2730 $ury=0.3835 $dir=0
R8_174 vdd:572 vdd:598 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.3060 $urx=0.2805 $ury=0.3460 $dir=1
R8_175 vdd:572 vdd:F48 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2595 $lly=0.3460 $urx=0.2730 $ury=0.3585 $dir=0
R8_176 vdd:572 vdd:F47 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2730 $lly=0.3460 $urx=0.2865 $ury=0.3585 $dir=0
R8_177 vdd:563 vdd:F63 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0915 $lly=0.3834 $urx=0.1050 $ury=0.3959 $dir=0
R8_178 vdd:563 vdd:F62 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.1050 $lly=0.3834 $urx=0.1185 $ury=0.3959 $dir=0
R8_179 vdd:563 vdd:114 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.3960 $urx=0.1125 $ury=0.4215 $dir=1
R8_180 vdd:563 vdd:564 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.3710 $urx=0.1154 $ury=0.3960 $dir=1
R8_181 vdd:564 vdd:561 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.3460 $urx=0.1154 $ury=0.3710 $dir=1
R8_182 vdd:564 vdd:F62 5.36 $l=0.0135 $w=0.0250 $lvl=6 $llx=0.1050 $lly=0.3585 $urx=0.1185 $ury=0.3835 $dir=0
R8_183 vdd:564 vdd:F63 5.4 $l=0.0135 $w=0.0250 $lvl=6 $llx=0.0915 $lly=0.3585 $urx=0.1050 $ury=0.3835 $dir=0
R8_184 vdd:561 vdd:F63 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0915 $lly=0.3460 $urx=0.1050 $ury=0.3585 $dir=0
R8_185 vdd:561 vdd:F62 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.1050 $lly=0.3460 $urx=0.1185 $ury=0.3585 $dir=0
R8_186 vdd:561 vdd:596 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.3060 $urx=0.1125 $ury=0.3460 $dir=1
R8_187 vdd:550 vdd:F68 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0210 $lly=0.3834 $urx=0.0345 $ury=0.3959 $dir=0
R8_188 vdd:550 vdd:112 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.3960 $urx=0.0285 $ury=0.4215 $dir=1
R8_189 vdd:550 vdd:545 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0075 $lly=0.3834 $urx=0.0210 $ury=0.3959 $dir=0
R8_190 vdd:550 vdd:552 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.3710 $urx=0.0314 $ury=0.3960 $dir=1
R8_191 vdd:552 vdd:544 7.44444 $l=0.0210 $w=0.0180 $lvl=6 $llx=0.0075 $lly=0.3655 $urx=0.0210 $ury=0.3835 $dir=0
R8_192 vdd:552 vdd:155 5.2381 $l=0.0110 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.3600 $urx=0.0314 $ury=0.3710 $dir=1
R8_193 vdd:552 vdd:F68 7.5 $l=0.0060 $w=0.0180 $lvl=6 $llx=0.0210 $lly=0.3655 $urx=0.0345 $ury=0.3835 $dir=0
R8_194 vdd:544 vdd:543 36.6667 $l=0.0110 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.3600 $urx=0.0105 $ury=0.3710 $dir=1
R8_195 vdd:544 vdd:545 83.3333 $l=0.0250 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.3710 $urx=0.0105 $ury=0.3960 $dir=1
R8_196 vdd:155 vdd:548 6.66667 $l=0.0140 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.3460 $urx=0.0314 $ury=0.3600 $dir=1
R8_197 vdd:155 vdd:543 7.76 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0075 $lly=0.3530 $urx=0.0210 $ury=0.3655 $dir=0
R8_198 vdd:155 vdd:F68 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0210 $lly=0.3530 $urx=0.0345 $ury=0.3655 $dir=0
R8_199 vdd:155 vdd:154 36.86 $a=0.00015600 $lvl=36 $llx=0.0145 $lly=0.3540 $urx=0.0275 $ury=0.3660
R8_200 vdd:548 vdd:594 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.3060 $urx=0.0285 $ury=0.3460 $dir=1
R8_201 vdd:548 vdd:F68 19.2857 $l=0.0135 $w=0.0070 $lvl=6 $llx=0.0210 $lly=0.3460 $urx=0.0345 $ury=0.3530 $dir=0
R8_202 vdd:548 vdd:542 19.2857 $l=0.0135 $w=0.0070 $lvl=6 $llx=0.0075 $lly=0.3460 $urx=0.0210 $ury=0.3530 $dir=0
R8_203 vdd:543 vdd:542 46.6667 $l=0.0140 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.3460 $urx=0.0105 $ury=0.3600 $dir=1
R8_204 vdd:416 vdd:415 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.6640 $lly=0.3460 $urx=25.3360 $ury=0.3960
R8_205 vdd:416 vdd:F43 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.3285 $lly=0.3710 $urx=0.3435 $ury=0.3960 $dir=1
R8_206 vdd:416 vdd:421 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.3960 $urx=0.3435 $ury=0.4320 $dir=1
R8_207 vdd:F43 vdd:415 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.3285 $lly=0.3460 $urx=0.3435 $ury=0.3710 $dir=1
R8_208 vdd:F67 vdd:254 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.3710 $urx=0.0495 $ury=0.3960 $dir=1
R8_209 vdd:F67 vdd:253 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.3460 $urx=0.0495 $ury=0.3710 $dir=1
R8_210 vdd:254 vdd:253 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.3460 $urx=25.0420 $ury=0.3960
R8_211 vdd:254 vdd:259 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3960 $urx=0.0495 $ury=0.4320 $dir=1
R8_212 vdd:F98 vdd:103 0.001 $l=0 $w=10.0000 $lvl=32
R8_213 vdd:F98 vdd:F10 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1240 $lly=0.4160 $urx=0.1400 $ury=0.4480 $dir=0
R8_214 vdd:F98 vdd:119 3.23273 $l=0.1330 $w=0.0320 $lvl=32 $llx=0.1400 $lly=0.4160 $urx=0.2730 $ury=0.4480 $dir=0
R8_215 vdd:F10 vdd:115 0.461818 $l=0.0190 $w=0.0320 $lvl=32 $llx=0.1050 $lly=0.4160 $urx=0.1240 $ury=0.4480 $dir=0
R8_216 vdd:F10 vdd:102 0.001 $l=0 $w=10.0000 $lvl=32
R8_217 vdd:115 vdd:114 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.4160 $urx=0.1125 $ury=0.4270
R8_218 vdd:115 vdd:113 2.04172 $l=0.0840 $w=0.0320 $lvl=32 $llx=0.0210 $lly=0.4160 $urx=0.1050 $ury=0.4480 $dir=0
R8_219 vdd:F100 vdd:607 5.00708 $l=0.2060 $w=0.0320 $lvl=32 $llx=0.1720 $lly=0.1280 $urx=0.3780 $ury=0.1600 $dir=0
R8_220 vdd:F100 vdd:108 0.001 $l=0 $w=10.0000 $lvl=32
R8_221 vdd:F100 vdd:F99 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1560 $lly=0.1280 $urx=0.1720 $ury=0.1600 $dir=0
R8_222 vdd:607 vdd:614 0.01 $l=0.1548 $w=100.0000 $lvl=0
R8_223 vdd:99 vdd:F99 3.79177 $l=0.1560 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.1280 $urx=0.1560 $ury=0.1600 $dir=0
R8_224 vdd:F99 vdd:105 0.001 $l=0 $w=10.0000 $lvl=32
R8_225 vdd:606 vdd:210 4.59376 $l=0.0105 $w=0.0140 $lvl=15 $llx=0.3500 $lly=0.3600 $urx=0.3640 $ury=0.3705 $dir=1
R8_226 vdd:210 vdd:208 21 $l=0.0480 $w=0.0140 $lvl=15 $llx=0.3500 $lly=0.3120 $urx=0.3640 $ury=0.3600 $dir=1
R8_227 vdd:210 vdd:174 54.9899 $a=0.00016800 $lvl=37 $llx=0.3500 $lly=0.3540 $urx=0.3640 $ury=0.3660
R8_228 vdd:208 vdd:209 54.9899 $a=0.00016800 $lvl=37 $llx=0.3500 $lly=0.3060 $urx=0.3640 $ury=0.3180
R8_229 vdd:208 vdd:79 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.3500 $lly=0.3010 $urx=0.3640 $ury=0.3120 $dir=1
R8_230 vdd:209 vdd:603 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3570 $lly=0.3060 $urx=0.3695 $ury=0.3180 $dir=0
R8_231 vdd:209 vdd:150 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.3360 $lly=0.3060 $urx=0.3570 $ury=0.3180 $dir=0
R8_232 vdd:605 vdd:182 5.25001 $l=0.0120 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.3600 $urx=0.0280 $ury=0.3720 $dir=1
R8_233 vdd:182 vdd:180 21 $l=0.0480 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.3120 $urx=0.0280 $ury=0.3600 $dir=1
R8_234 vdd:182 vdd:154 54.9899 $a=0.00016800 $lvl=37 $llx=0.0140 $lly=0.3540 $urx=0.0280 $ury=0.3660
R8_235 vdd:180 vdd:181 54.9899 $a=0.00016800 $lvl=37 $llx=0.0140 $lly=0.3060 $urx=0.0280 $ury=0.3180
R8_236 vdd:180 vdd:65 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.3010 $urx=0.0280 $ury=0.3120 $dir=1
R8_237 vdd:181 vdd:47 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.3060 $urx=0.0210 $ury=0.3180 $dir=0
R8_238 vdd:181 vdd:126 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.3060 $urx=0.0420 $ury=0.3180 $dir=0
R8_239 vdd:174 vdd:63 20.8287 $l=0.0335 $w=0.0120 $lvl=13 $llx=0.3235 $lly=0.3540 $urx=0.3570 $ury=0.3660 $dir=0
R8_240 vdd:174 vdd:604 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3570 $lly=0.3540 $urx=0.3695 $ury=0.3660 $dir=0
R8_241 vdd:154 vdd:48 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.3540 $urx=0.0210 $ury=0.3660 $dir=0
R8_242 vdd:154 vdd:602 20.8287 $l=0.0335 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.3540 $urx=0.0545 $ury=0.3660 $dir=0
R8_243 vdd:150 vdd:151 31.94 $a=0.00018000 $lvl=35 $llx=0.3285 $lly=0.3060 $urx=0.3435 $ury=0.3180
R8_244 vdd:150 vdd:62 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3235 $lly=0.3060 $urx=0.3360 $ury=0.3180 $dir=0
R8_245 vdd:151 vdd:612 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.2930 $urx=0.3435 $ury=0.3120 $dir=1
R8_246 vdd:151 vdd:613 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.2930 $urx=0.3435 $ury=0.3120 $dir=1
R8_247 vdd:151 vdd:614 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.2930 $urx=0.3435 $ury=0.3120 $dir=1
R8_248 vdd:151 vdd:415 15.7681 $l=0.0340 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.3120 $urx=0.3435 $ury=0.3460 $dir=1
R8_249 vdd:151 vdd:413 15.7681 $l=0.0340 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.3120 $urx=0.3435 $ury=0.3460 $dir=1
R8_250 vdd:151 vdd:414 15.7681 $l=0.0340 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.3120 $urx=0.3435 $ury=0.3460 $dir=1
R8_251 vdd:126 vdd:127 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.3060 $urx=0.0495 $ury=0.3180
R8_252 vdd:126 vdd:601 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.3060 $urx=0.0545 $ury=0.3180 $dir=0
R8_253 vdd:127 vdd:609 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2930 $urx=0.0495 $ury=0.3120 $dir=1
R8_254 vdd:127 vdd:610 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2930 $urx=0.0495 $ury=0.3120 $dir=1
R8_255 vdd:127 vdd:611 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2930 $urx=0.0495 $ury=0.3120 $dir=1
R8_256 vdd:127 vdd:253 15.7681 $l=0.0340 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3120 $urx=0.0495 $ury=0.3460 $dir=1
R8_257 vdd:127 vdd:251 15.7681 $l=0.0340 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3120 $urx=0.0495 $ury=0.3460 $dir=1
R8_258 vdd:127 vdd:252 15.7681 $l=0.0340 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3120 $urx=0.0495 $ury=0.3460 $dir=1
R8_259 vdd:122 vdd:123 32 $a=0.00016500 $lvl=34 $llx=0.3495 $lly=0.4160 $urx=0.3645 $ury=0.4270
R8_260 vdd:122 vdd:600 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.4215 $urx=0.3645 $ury=0.4270 $dir=1
R8_261 vdd:123 vdd:119 2.04172 $l=0.0840 $w=0.0320 $lvl=32 $llx=0.2730 $lly=0.4160 $urx=0.3570 $ury=0.4480 $dir=0
R8_262 vdd:119 vdd:118 32 $a=0.00016500 $lvl=34 $llx=0.2655 $lly=0.4160 $urx=0.2805 $ury=0.4270
R8_263 vdd:118 vdd:599 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.4215 $urx=0.2805 $ury=0.4270 $dir=1
R8_264 vdd:114 vdd:597 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.4215 $urx=0.1125 $ury=0.4270 $dir=1
R8_265 vdd:113 vdd:112 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.4160 $urx=0.0285 $ury=0.4270
R8_266 vdd:112 vdd:595 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.4215 $urx=0.0285 $ury=0.4270 $dir=1
R8_267 vdd:413 vdd:418 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.3460 $urx=0.3435 $ury=0.3960 $dir=1
R8_268 vdd:418 vdd:419 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.3960 $urx=0.3435 $ury=0.4320 $dir=1
R8_269 vdd:414 vdd:417 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.3460 $urx=0.3435 $ury=0.3960 $dir=1
R8_270 vdd:417 vdd:420 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.3960 $urx=0.3435 $ury=0.4320 $dir=1
R8_271 vdd:251 vdd:256 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3460 $urx=0.0495 $ury=0.3960 $dir=1
R8_272 vdd:256 vdd:257 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3960 $urx=0.0495 $ury=0.4320 $dir=1
R8_273 vdd:252 vdd:255 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3460 $urx=0.0495 $ury=0.3960 $dir=1
R8_274 vdd:255 vdd:258 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3960 $urx=0.0495 $ury=0.4320 $dir=1

*|NET sao 0.000255039PF
*|I (sao:F46 MM0 GATE I 7.5e-19 0.2940 0.3710) // $llx=0.2940 $lly=0.3710 $urx=0.2940 $ury=0.3710 $lvl=9
*|I (sao:F70 MM4@2 GATE I 8.4e-19 0.2940 0.1980) // $llx=0.2940 $lly=0.1980 $urx=0.2940 $ury=0.1980 $lvl=8
*|I (sao:F73 MM4 GATE I 1.38e-18 0.2940 0.0720) // $llx=0.2940 $lly=0.0720 $urx=0.2940 $ury=0.0720 $lvl=8
*|P (sao_1 B 0 0.0630 0.2070) // $llx=0.0630 $lly=0.2070 $urx=0.0630 $ury=0.2070 $lvl=16
*|P (sao B 0 0.0560 0.2000) // $llx=0.0560 $lly=0.2000 $urx=0.0560 $ury=0.2000 $lvl=16
*|I (sao:F59 MM6 SRC B 0 0.1605 0.3710) // $llx=0.1605 $lly=0.3710 $urx=0.1605 $ury=0.3710 $lvl=6
*|I (sao:F60 MM3 DRN B 0 0.1335 0.3710) // $llx=0.1335 $lly=0.3710 $urx=0.1335 $ury=0.3710 $lvl=6
*|I (sao:F65 MM2 DRN B 0 0.0765 0.3710) // $llx=0.0765 $lly=0.3710 $urx=0.0765 $ury=0.3710 $lvl=6
*|I (sao:F66 MM11 DRN B 0 0.0495 0.3710) // $llx=0.0495 $lly=0.3710 $urx=0.0495 $ury=0.3710 $lvl=6
*|I (sao:F32 MM5@2 DRN B 0 0.0765 0.1980) // $llx=0.0765 $lly=0.1980 $urx=0.0765 $ury=0.1980 $lvl=5
*|I (sao:F36 MM12@2 DRN B 0 0.0495 0.1980) // $llx=0.0495 $lly=0.1980 $urx=0.0495 $ury=0.1980 $lvl=5
*|I (sao:F35 MM5 DRN B 0 0.0765 0.0720) // $llx=0.0765 $lly=0.0720 $urx=0.0765 $ury=0.0720 $lvl=5
*|I (sao:F39 MM12 DRN B 0 0.0495 0.0720) // $llx=0.0495 $lly=0.0720 $urx=0.0495 $ury=0.0720 $lvl=5
Rxsao sao sao:F9 0.001
Rxsao_1 sao_1 sao:F97 0.001
C5_113 sao:679 vdd:113 1.18987e-18
C5_114 sao:679 vdd:563 5.92639e-20
C5_115 sao:679 vss:100 1.04314e-18
Cg5_116 sao:679 0 1.85269e-18
C5_117 sao:677 vdd:113 1.04559e-18
C5_118 sao:677 vdd:563 5.8635e-20
C5_119 sao:677 vss:100 3.32777e-19
Cg5_120 sao:677 0 7.30124e-19
C5_121 sao:664 vdd:113 1.18963e-18
C5_122 sao:664 vdd:65 1.13234e-20
C5_123 sao:664 vdd:550 5.92818e-20
C5_124 sao:664 vdd:561 3.26442e-20
C5_125 sao:664 vdd:563 6.84894e-20
C5_126 sao:664 vdd:251 4.60288e-18
C5_127 sao:664 vdd:257 7.95367e-19
C5_128 sao:664 vdd:47 4.87739e-19
C5_129 sao:664 vss:100 1.13443e-18
Cg5_130 sao:664 0 9.50214e-19
C5_131 sao:662 vdd:113 1.04559e-18
C5_132 sao:662 vdd:550 1.06765e-19
C5_133 sao:662 vss:100 3.32461e-19
C5_134 sao:662 vdd:47 1.95172e-19
C5_135 sao:662 vdd:48 8.5319e-19
Cg5_136 sao:662 0 2.43599e-20
C5_137 sao:649 vss:446 2.03418e-19
C5_138 sao:649 vss:45 5.44159e-20
C5_139 sao:649 vss:46 2.3661e-19
C5_140 sao:649 vdd:99 3.39964e-19
C5_141 sao:649 vdd:47 1.52735e-19
C5_142 sao:649 vss:100 4.2284e-19
C5_143 sao:649 vdd:48 1.54949e-20
C5_144 sao:637 vss:111 9.9552e-19
C5_145 sao:637 vss:446 2.18256e-20
C5_146 sao:637 vss:242 4.81552e-18
C5_147 sao:637 vss:45 1.86551e-20
C5_148 sao:637 vdd:99 3.10808e-18
C5_149 sao:637 vss:46 3.40233e-19
C5_150 sao:637 vss:100 4.20605e-19
C5_151 sao:637 vdd:47 1.70956e-20
Cg5_152 sao:637 0 1.23416e-18
C5_153 sao:635 vdd:99 3.87116e-19
C5_154 sao:635 vss:111 8.3554e-19
C5_155 sao:635 vss:446 2.75631e-19
C5_156 sao:635 vss:46 8.94487e-20
C5_157 sao:635 vss:45 7.40816e-19
C5_158 sao:392 vdd:574 3.59768e-18
C5_159 sao:392 vss:100 3.36575e-19
C5_160 sao:74 vdd:62 8.2049e-21
C5_161 sao:74 vdd:79 4.92025e-20
Cg5_162 sao:74 0 5.30734e-19
Cg5_163 sao:80 0 3.38951e-18
C5_164 sao:58 vdd:79 3.02233e-20
C5_165 sao:58 vss:410 2.92318e-19
C5_166 sao:58 vdd:572 1.04054e-19
C5_167 sao:58 vdd:413 1.28619e-19
C5_168 sao:58 vdd:574 1.84909e-19
C5_169 sao:58 vss:100 7.30489e-20
Cg5_170 sao:58 0 1.16519e-19
C5_171 sao:66 vdd:63 2.40638e-22
C5_172 sao:66 vss:64 2.10462e-18
C5_173 sao:66 vdd:65 3.09142e-18
C5_174 sao:66 vdd:550 6.34695e-20
C5_175 sao:66 vss:446 4.29404e-19
C5_176 sao:66 vss:78 8.15378e-23
C5_177 sao:66 vdd:79 6.25123e-22
C5_178 sao:66 vss:242 3.38706e-20
C5_179 sao:66 vss:245 6.95533e-19
C5_180 sao:66 vdd:563 3.29985e-20
C5_181 sao:66 vdd:251 6.5788e-20
C5_182 sao:66 vss:45 5.08837e-19
C5_183 sao:66 vdd:257 1.36812e-20
C5_184 sao:66 vss:46 7.76541e-19
C5_185 sao:66 vss:100 4.82798e-20
C5_186 sao:66 vdd:47 1.02424e-18
C5_187 sao:66 vdd:48 6.91468e-19
Cg5_188 sao:66 0 8.60732e-19
C5_189 sao:50 vdd:65 8.08763e-20
C5_190 sao:50 vdd:550 3.09425e-19
C5_191 sao:50 vdd:561 9.68421e-19
C5_192 sao:50 vdd:563 1.2344e-18
C5_193 sao:50 vdd:254 8.02911e-19
C5_194 sao:50 vdd:47 1.37839e-20
C5_195 sao:50 vdd:48 1.70445e-18
Cg5_196 sao:50 0 8.82815e-19
C5_197 sao:49 vss:64 1.95923e-19
C5_198 sao:49 vss:446 4.13722e-19
C5_199 sao:49 vss:236 3.06393e-19
C5_200 sao:49 vss:239 1.45899e-18
C5_201 sao:49 vss:242 1.01224e-19
C5_202 sao:49 vss:45 2.30036e-18
C5_203 sao:49 vss:46 4.26461e-20
Cg5_204 sao:49 0 2.81648e-19
C5_205 sao:386 vss:100 3.3736e-19
C5_206 sao:386 vdd:99 4.74865e-19
C5_207 sao:389 vdd:62 9.1718e-20
C5_208 sao:389 vss:410 7.64585e-18
C5_209 sao:389 vdd:413 2.03292e-18
C5_210 sao:389 vdd:574 5.404e-18
C5_211 sao:389 vss:100 3.89764e-18
Cg5_212 sao:389 0 2.14092e-18
C5_213 sao:395 vdd:587 9.94445e-20
C5_214 sao:395 vdd:113 1.77299e-18
C5_215 sao:395 vdd:574 4.05827e-18
C5_216 sao:395 vdd:419 3.51235e-18
Cg5_217 sao:395 0 5.61826e-19
C5_218 sao:383 vss:60 1.32007e-20
C5_219 sao:383 vss:61 9.24047e-20
C5_220 sao:383 vss:404 4.71515e-21
C5_221 sao:383 vdd:99 1.59358e-18
Cg5_222 sao:383 0 4.92732e-19
C5_223 sao:380 vdd:99 5.00778e-19
C5_224 sao:377 vss:111 1.298e-18
C5_225 sao:377 vss:493 5.90452e-20
C5_226 sao:377 vss:398 1.57898e-18
Cg5_227 sao:377 0 3.96909e-19
R5_275 sao:679 sao:163 5.71429 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.3840 $urx=0.1574 $ury=0.3960 $dir=1
R5_276 sao:679 sao:F60 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.1335 $lly=0.3900 $urx=0.1470 $ury=0.3960 $dir=0
R5_277 sao:679 sao:F59 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.1470 $lly=0.3900 $urx=0.1605 $ury=0.3960 $dir=0
R5_278 sao:679 sao:688 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.3960 $urx=0.1545 $ury=0.4110 $dir=1
R5_279 sao:677 sao:F60 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.1335 $lly=0.3460 $urx=0.1470 $ury=0.3585 $dir=0
R5_280 sao:677 sao:F59 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.1470 $lly=0.3460 $urx=0.1605 $ury=0.3585 $dir=0
R5_281 sao:677 sao:680 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.3460 $urx=0.1574 $ury=0.3710 $dir=1
R5_282 sao:677 sao:687 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.3060 $urx=0.1545 $ury=0.3460 $dir=1
R5_283 sao:680 sao:163 6.19048 $l=0.0130 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.3710 $urx=0.1574 $ury=0.3840 $dir=1
R5_284 sao:680 sao:F59 7.10526 $l=0.0060 $w=0.0190 $lvl=6 $llx=0.1470 $lly=0.3585 $urx=0.1605 $ury=0.3775 $dir=0
R5_285 sao:680 sao:F60 7.05263 $l=0.0210 $w=0.0190 $lvl=6 $llx=0.1335 $lly=0.3585 $urx=0.1470 $ury=0.3775 $dir=0
R5_286 sao:163 sao:F59 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.1470 $lly=0.3774 $urx=0.1605 $ury=0.3899 $dir=0
R5_287 sao:163 sao:F60 7.76 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.1335 $lly=0.3774 $urx=0.1470 $ury=0.3899 $dir=0
R5_288 sao:163 sao:162 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.3780 $urx=0.1535 $ury=0.3900
R5_289 sao:664 sao:159 5.71429 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3840 $urx=0.0734 $ury=0.3960 $dir=1
R5_290 sao:664 sao:F66 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.0495 $lly=0.3900 $urx=0.0630 $ury=0.3960 $dir=0
R5_291 sao:664 sao:F65 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.0630 $lly=0.3900 $urx=0.0765 $ury=0.3960 $dir=0
R5_292 sao:664 sao:686 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3960 $urx=0.0705 $ury=0.4110 $dir=1
R5_293 sao:662 sao:665 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3460 $urx=0.0734 $ury=0.3710 $dir=1
R5_294 sao:662 sao:685 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3060 $urx=0.0705 $ury=0.3460 $dir=1
R5_295 sao:662 sao:F65 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0630 $lly=0.3460 $urx=0.0765 $ury=0.3585 $dir=0
R5_296 sao:662 sao:F66 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0495 $lly=0.3460 $urx=0.0630 $ury=0.3585 $dir=0
R5_297 sao:665 sao:159 6.19048 $l=0.0130 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3710 $urx=0.0734 $ury=0.3840 $dir=1
R5_298 sao:665 sao:F65 7.10526 $l=0.0060 $w=0.0190 $lvl=6 $llx=0.0630 $lly=0.3585 $urx=0.0765 $ury=0.3775 $dir=0
R5_299 sao:665 sao:F66 7.05263 $l=0.0210 $w=0.0190 $lvl=6 $llx=0.0495 $lly=0.3585 $urx=0.0630 $ury=0.3775 $dir=0
R5_300 sao:159 sao:F65 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0630 $lly=0.3774 $urx=0.0765 $ury=0.3899 $dir=0
R5_301 sao:159 sao:F66 7.76 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.0495 $lly=0.3774 $urx=0.0630 $ury=0.3899 $dir=0
R5_302 sao:159 sao:158 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.3780 $urx=0.0695 $ury=0.3900
R5_303 sao:651 sao:652 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.1980 $urx=0.0734 $ury=0.2285 $dir=1
R5_304 sao:651 sao:F32 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0630 $lly=0.2120 $urx=0.0765 $ury=0.2260 $dir=0
R5_305 sao:651 sao:F36 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0495 $lly=0.2120 $urx=0.0630 $ury=0.2260 $dir=0
R5_306 sao:652 sao:649 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.1700 $urx=0.0734 $ury=0.1980 $dir=1
R5_307 sao:652 sao:F32 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.0630 $lly=0.1840 $urx=0.0765 $ury=0.2120 $dir=0
R5_308 sao:652 sao:F36 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.0495 $lly=0.1840 $urx=0.0630 $ury=0.2120 $dir=0
R5_309 sao:649 sao:637 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.1180 $urx=0.0705 $ury=0.1700 $dir=1
R5_310 sao:649 sao:F36 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0495 $lly=0.1700 $urx=0.0630 $ury=0.1840 $dir=0
R5_311 sao:649 sao:F32 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0630 $lly=0.1700 $urx=0.0765 $ury=0.1840 $dir=0
R5_312 sao:637 sao:F39 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.0495 $lly=0.1070 $urx=0.0630 $ury=0.1180 $dir=0
R5_313 sao:637 sao:F35 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.0630 $lly=0.1070 $urx=0.0765 $ury=0.1180 $dir=0
R5_314 sao:637 sao:157 10.4762 $l=0.0220 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0960 $urx=0.0734 $ury=0.1180 $dir=1
R5_315 sao:635 sao:638 22.4377 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0222 $urx=0.0734 $ury=0.0720 $dir=1
R5_316 sao:635 sao:F35 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0630 $lly=0.0260 $urx=0.0765 $ury=0.0490 $dir=0
R5_317 sao:635 sao:F39 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0495 $lly=0.0260 $urx=0.0630 $ury=0.0490 $dir=0
R5_318 sao:638 sao:157 11.4286 $l=0.0240 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0720 $urx=0.0734 $ury=0.0960 $dir=1
R5_319 sao:638 sao:F35 3.85714 $l=0.0060 $w=0.0350 $lvl=5 $llx=0.0630 $lly=0.0490 $urx=0.0765 $ury=0.0840 $dir=0
R5_320 sao:638 sao:F39 3.82857 $l=0.0210 $w=0.0350 $lvl=5 $llx=0.0495 $lly=0.0490 $urx=0.0630 $ury=0.0840 $dir=0
R5_321 sao:157 sao:F35 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0630 $lly=0.0840 $urx=0.0765 $ury=0.1070 $dir=0
R5_322 sao:157 sao:F39 4.21739 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0495 $lly=0.0840 $urx=0.0630 $ury=0.1070 $dir=0
R5_323 sao:157 sao:156 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.0900 $urx=0.0695 $ury=0.1020
R5_324 sao:F46 sao:392 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.2865 $lly=0.3710 $urx=0.3015 $ury=0.3960 $dir=1
R5_325 sao:F46 sao:391 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.2865 $lly=0.3460 $urx=0.3015 $ury=0.3710 $dir=1
R5_326 sao:392 sao:391 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.7060 $lly=0.3460 $urx=25.2940 $ury=0.3960
R5_327 sao:392 sao:397 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.3960 $urx=0.3015 $ury=0.4320 $dir=1
R5_328 sao:F70 sao:384 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.2865 $lly=0.1700 $urx=0.3015 $ury=0.1980 $dir=1
R5_329 sao:F70 sao:386 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.2865 $lly=0.1980 $urx=0.3015 $ury=0.2260 $dir=1
R5_330 sao:384 sao:386 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.7060 $lly=0.1700 $urx=25.2940 $ury=0.2260
R5_331 sao:384 sao:380 24.1159 $l=0.0520 $w=0.0150 $lvl=10 $llx=0.2865 $lly=0.1180 $urx=0.3015 $ury=0.1700 $dir=1
R5_332 sao:F73 sao:378 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.2865 $lly=0.0260 $urx=0.3015 $ury=0.0720 $dir=1
R5_333 sao:F73 sao:380 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.2865 $lly=0.0720 $urx=0.3015 $ury=0.1180 $dir=1
R5_334 sao:378 sao:380 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.7060 $lly=0.0260 $urx=25.2940 $ury=0.1180
R5_335 sao:378 sao:696 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.2865 $lly=0.0050 $urx=0.3015 $ury=0.0260 $dir=1
R5_336 sao:F97 sao:213 14.4375 $l=0.0330 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2070 $urx=0.0700 $ury=0.2400 $dir=1
R5_337 sao:F97 sao:68 0.001 $l=0 $w=10.0000 $lvl=15
R5_338 sao:F97 sao:F9 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2000 $urx=0.0700 $ury=0.2070 $dir=1
R5_339 sao:213 sao:212 47.1342 $a=0.00019600 $lvl=38 $llx=0.0560 $lly=0.2330 $urx=0.0700 $ury=0.2470
R5_340 sao:213 sao:186 63.0001 $l=0.1440 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2400 $urx=0.0700 $ury=0.3840 $dir=1
R5_341 sao:F9 sao:184 45.5001 $l=0.1040 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.0960 $urx=0.0700 $ury=0.2000 $dir=1
R5_342 sao:F9 sao:67 0.001 $l=0 $w=10.0000 $lvl=15
R5_343 sao:184 sao:66 6.56251 $l=0.0150 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.0810 $urx=0.0700 $ury=0.0960 $dir=1
R5_344 sao:184 sao:156 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.0900 $urx=0.0700 $ury=0.1020
R5_345 sao:224 sao:225 47.1342 $a=0.00019600 $lvl=38 $llx=0.2660 $lly=0.2330 $urx=0.2800 $ury=0.2470
R5_346 sao:224 sao:694 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.2730 $lly=0.2330 $urx=0.2840 $ury=0.2470 $dir=0
R5_347 sao:224 sao:212 111.915 $l=0.2100 $w=0.0140 $lvl=17 $llx=0.0630 $lly=0.2330 $urx=0.2730 $ury=0.2470 $dir=0
R5_348 sao:225 sao:74 6.78126 $l=0.0155 $w=0.0140 $lvl=15 $llx=0.2660 $lly=0.2245 $urx=0.2800 $ury=0.2400 $dir=1
R5_349 sao:225 sao:198 21 $l=0.0480 $w=0.0140 $lvl=15 $llx=0.2660 $lly=0.2400 $urx=0.2800 $ury=0.2880 $dir=1
R5_350 sao:212 sao:80 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.0520 $lly=0.2330 $urx=0.0630 $ury=0.2470 $dir=0
R5_351 sao:186 sao:692 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3840 $urx=0.0700 $ury=0.3940 $dir=1
R5_352 sao:186 sao:158 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.3780 $urx=0.0700 $ury=0.3900
R5_353 sao:198 sao:199 54.9899 $a=0.00016800 $lvl=37 $llx=0.2660 $lly=0.2820 $urx=0.2800 $ury=0.2940
R5_354 sao:198 sao:693 4.59376 $l=0.0105 $w=0.0140 $lvl=15 $llx=0.2660 $lly=0.2880 $urx=0.2800 $ury=0.2985 $dir=1
R5_355 sao:199 sao:58 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.2620 $lly=0.2820 $urx=0.2730 $ury=0.2940 $dir=0
R5_356 sao:199 sao:146 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.2730 $lly=0.2820 $urx=0.2940 $ury=0.2940 $dir=0
R5_357 sao:162 sao:690 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.3780 $urx=0.1595 $ury=0.3900 $dir=0
R5_358 sao:162 sao:158 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.3780 $urx=0.1470 $ury=0.3900 $dir=0
R5_359 sao:158 sao:50 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0505 $lly=0.3780 $urx=0.0630 $ury=0.3900 $dir=0
R5_360 sao:156 sao:49 14.3003 $l=0.0230 $w=0.0120 $lvl=13 $llx=0.0400 $lly=0.0900 $urx=0.0630 $ury=0.1020 $dir=0
R5_361 sao:156 sao:689 14.3003 $l=0.0230 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.0900 $urx=0.0860 $ury=0.1020 $dir=0
R5_362 sao:146 sao:147 31.94 $a=0.00018000 $lvl=35 $llx=0.2865 $lly=0.2820 $urx=0.3015 $ury=0.2940
R5_363 sao:146 sao:691 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.2940 $lly=0.2820 $urx=0.3060 $ury=0.2940 $dir=0
R5_364 sao:147 sao:387 28.7536 $l=0.0620 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.2260 $urx=0.3015 $ury=0.2880 $dir=1
R5_365 sao:147 sao:386 28.7536 $l=0.0620 $w=0.0150 $lvl=10 $llx=0.2865 $lly=0.2260 $urx=0.3015 $ury=0.2880 $dir=1
R5_366 sao:147 sao:388 28.7536 $l=0.0620 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.2260 $urx=0.3015 $ury=0.2880 $dir=1
R5_367 sao:147 sao:391 26.8986 $l=0.0580 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.2880 $urx=0.3015 $ury=0.3460 $dir=1
R5_368 sao:147 sao:390 26.8986 $l=0.0580 $w=0.0150 $lvl=10 $llx=0.2865 $lly=0.2880 $urx=0.3015 $ury=0.3460 $dir=1
R5_369 sao:147 sao:389 26.8986 $l=0.0580 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.2880 $urx=0.3015 $ury=0.3460 $dir=1
R5_370 sao:387 sao:383 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.1700 $urx=0.3015 $ury=0.2260 $dir=1
R5_371 sao:388 sao:385 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.1700 $urx=0.3015 $ury=0.2260 $dir=1
R5_372 sao:390 sao:394 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.2865 $lly=0.3460 $urx=0.3015 $ury=0.3960 $dir=1
R5_373 sao:394 sao:396 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.2865 $lly=0.3960 $urx=0.3015 $ury=0.4320 $dir=1
R5_374 sao:389 sao:393 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.3460 $urx=0.3015 $ury=0.3960 $dir=1
R5_375 sao:393 sao:395 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.3960 $urx=0.3015 $ury=0.4320 $dir=1
R5_376 sao:385 sao:382 24.1159 $l=0.0520 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.1180 $urx=0.3015 $ury=0.1700 $dir=1
R5_377 sao:383 sao:381 24.1159 $l=0.0520 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.1180 $urx=0.3015 $ury=0.1700 $dir=1
R5_378 sao:382 sao:379 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.0260 $urx=0.3015 $ury=0.1180 $dir=1
R5_379 sao:381 sao:377 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.0260 $urx=0.3015 $ury=0.1180 $dir=1
R5_380 sao:379 sao:697 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2865 $lly=0.0050 $urx=0.3015 $ury=0.0260 $dir=1
R5_381 sao:377 sao:695 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2865 $lly=0.0050 $urx=0.3015 $ury=0.0260 $dir=1

*|NET net28 3.6073e-05PF
*|I (net28:F26 MM9@2 DRN B 0 0.1185 0.1980) // $llx=0.1185 $lly=0.1980 $urx=0.1185 $ury=0.1980 $lvl=5
*|I (net28:F30 MM5@2 SRC B 0 0.0915 0.1980) // $llx=0.0915 $lly=0.1980 $urx=0.0915 $ury=0.1980 $lvl=5
*|I (net28:F29 MM9 DRN B 0 0.1185 0.0720) // $llx=0.1185 $lly=0.0720 $urx=0.1185 $ury=0.0720 $lvl=5
*|I (net28:F33 MM5 SRC B 0 0.0915 0.0720) // $llx=0.0915 $lly=0.0720 $urx=0.0915 $ury=0.0720 $lvl=5
C11_228 net28:711 vdd:561 4.77544e-19
C11_229 net28:711 vdd:563 3.20178e-19
C11_230 net28:711 vdd:99 3.39966e-19
C11_231 net28:711 vss:100 4.21665e-19
C11_232 net28:702 vdd:561 7.25943e-22
C11_233 net28:702 vdd:99 3.86785e-19
C11_234 net28:702 vss:111 8.3554e-19
Cg11_235 net28:702 0 5.41062e-20
C11_236 net28:703 vss:111 9.75475e-19
C11_237 net28:703 vdd:561 1.67629e-21
C11_238 net28:703 vdd:563 4.37207e-19
C11_239 net28:703 vdd:99 3.14837e-18
C11_240 net28:703 vss:100 4.26252e-19
Cg11_241 net28:703 0 2.23303e-18
R11_382 net28:711 net28:703 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1180 $urx=0.1125 $ury=0.1700 $dir=1
R11_383 net28:711 net28:716 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.1700 $urx=0.1154 $ury=0.1980 $dir=1
R11_384 net28:711 net28:F30 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0915 $lly=0.1700 $urx=0.1050 $ury=0.1840 $dir=0
R11_385 net28:711 net28:F26 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1050 $lly=0.1700 $urx=0.1185 $ury=0.1840 $dir=0
R11_386 net28:716 net28:712 13.9031 $l=0.0305 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.1980 $urx=0.1154 $ury=0.2285 $dir=1
R11_387 net28:716 net28:F26 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.1050 $lly=0.1840 $urx=0.1185 $ury=0.2120 $dir=0
R11_388 net28:716 net28:F30 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.0915 $lly=0.1840 $urx=0.1050 $ury=0.2120 $dir=0
R11_389 net28:712 net28:F26 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1050 $lly=0.2120 $urx=0.1185 $ury=0.2260 $dir=0
R11_390 net28:712 net28:F30 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.0915 $lly=0.2120 $urx=0.1050 $ury=0.2260 $dir=0
R11_391 net28:702 net28:707 22.4843 $l=0.0485 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0235 $urx=0.1154 $ury=0.0720 $dir=1
R11_392 net28:702 net28:F29 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1050 $lly=0.0260 $urx=0.1185 $ury=0.0490 $dir=0
R11_393 net28:702 net28:F33 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0915 $lly=0.0260 $urx=0.1050 $ury=0.0490 $dir=0
R11_394 net28:707 net28:703 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0720 $urx=0.1154 $ury=0.1180 $dir=1
R11_395 net28:707 net28:F29 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.1050 $lly=0.0490 $urx=0.1185 $ury=0.0950 $dir=0
R11_396 net28:707 net28:F33 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.0915 $lly=0.0490 $urx=0.1050 $ury=0.0950 $dir=0
R11_397 net28:703 net28:F33 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.0915 $lly=0.0950 $urx=0.1050 $ury=0.1180 $dir=0
R11_398 net28:703 net28:F29 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1050 $lly=0.0950 $urx=0.1185 $ury=0.1180 $dir=0

*|NET net29 7.94919e-05PF
*|I (net29:F77 MM8@2 SRC B 0 0.2445 0.1980) // $llx=0.2445 $lly=0.1980 $urx=0.2445 $ury=0.1980 $lvl=5
*|I (net29:F81 MM10@4 DRN B 0 0.2175 0.1980) // $llx=0.2175 $lly=0.1980 $urx=0.2175 $ury=0.1980 $lvl=5
*|I (net29:F80 MM8 SRC B 0 0.2445 0.0720) // $llx=0.2445 $lly=0.0720 $urx=0.2445 $ury=0.0720 $lvl=5
*|I (net29:F84 MM10 DRN B 0 0.2175 0.0720) // $llx=0.2175 $lly=0.0720 $urx=0.2175 $ury=0.0720 $lvl=5
*|I (net29:F89 MM10@2 DRN B 0 0.1605 0.1980) // $llx=0.1605 $lly=0.1980 $urx=0.1605 $ury=0.1980 $lvl=5
*|I (net29:F24 MM9@2 SRC B 0 0.1335 0.1980) // $llx=0.1335 $lly=0.1980 $urx=0.1335 $ury=0.1980 $lvl=5
*|I (net29:F23 MM10@3 DRN B 0 0.1605 0.0720) // $llx=0.1605 $lly=0.0720 $urx=0.1605 $ury=0.0720 $lvl=5
*|I (net29:F27 MM9 SRC B 0 0.1335 0.0720) // $llx=0.1335 $lly=0.0720 $urx=0.1335 $ury=0.0720 $lvl=5
C10_242 net29:775 vss:470 1.05147e-19
C10_243 net29:775 vdd:99 3.39966e-19
C10_244 net29:775 vss:100 4.23309e-19
Cg10_245 net29:775 0 2.86039e-19
C10_246 net29:763 vss:111 1.15184e-18
C10_247 net29:763 vdd:99 3.26043e-18
C10_248 net29:763 vss:470 1.10216e-19
C10_249 net29:763 vss:100 4.28058e-19
Cg10_250 net29:763 0 2.37184e-18
C10_251 net29:761 vdd:99 3.8773e-19
C10_252 net29:761 vss:111 6.13317e-19
C10_253 net29:761 vss:470 1.90572e-19
C10_254 net29:748 vdd:99 3.39964e-19
C10_255 net29:748 vss:100 4.22889e-19
Cg10_256 net29:748 0 8.14295e-19
C10_257 net29:736 vss:480 2.14535e-19
C10_258 net29:736 vss:111 9.83011e-19
C10_259 net29:736 vss:468 1.74396e-19
C10_260 net29:736 vdd:99 2.99874e-18
C10_261 net29:736 vss:470 5.78499e-20
C10_262 net29:736 vss:100 4.0395e-19
Cg10_263 net29:736 0 2.05675e-18
C10_264 net29:734 vdd:99 3.88577e-19
C10_265 net29:734 vss:111 6.13317e-19
Cg10_266 net29:734 0 1.58686e-19
C10_267 net29:54 vss:480 4.97678e-20
C10_268 net29:54 vss:468 1.05092e-18
C10_269 net29:54 vss:470 1.17343e-18
Cg10_270 net29:54 0 1.38041e-18
R10_399 net29:777 net29:778 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.1980 $urx=0.2414 $ury=0.2285 $dir=1
R10_400 net29:777 net29:F77 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2310 $lly=0.2120 $urx=0.2445 $ury=0.2260 $dir=0
R10_401 net29:777 net29:F81 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2175 $lly=0.2120 $urx=0.2310 $ury=0.2260 $dir=0
R10_402 net29:778 net29:775 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.1700 $urx=0.2414 $ury=0.1980 $dir=1
R10_403 net29:778 net29:F77 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.2310 $lly=0.1840 $urx=0.2445 $ury=0.2120 $dir=0
R10_404 net29:778 net29:F81 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.2175 $lly=0.1840 $urx=0.2310 $ury=0.2120 $dir=0
R10_405 net29:775 net29:763 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.1180 $urx=0.2385 $ury=0.1700 $dir=1
R10_406 net29:775 net29:F81 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2175 $lly=0.1700 $urx=0.2310 $ury=0.1840 $dir=0
R10_407 net29:775 net29:F77 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2310 $lly=0.1700 $urx=0.2445 $ury=0.1840 $dir=0
R10_408 net29:763 net29:765 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0720 $urx=0.2414 $ury=0.1180 $dir=1
R10_409 net29:763 net29:F84 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2175 $lly=0.0950 $urx=0.2310 $ury=0.1180 $dir=0
R10_410 net29:763 net29:F80 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2310 $lly=0.0950 $urx=0.2445 $ury=0.1180 $dir=0
R10_411 net29:765 net29:165 11.4286 $l=0.0240 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0480 $urx=0.2414 $ury=0.0720 $dir=1
R10_412 net29:765 net29:F80 3.85714 $l=0.0060 $w=0.0350 $lvl=5 $llx=0.2310 $lly=0.0600 $urx=0.2445 $ury=0.0950 $dir=0
R10_413 net29:765 net29:F84 3.82857 $l=0.0210 $w=0.0350 $lvl=5 $llx=0.2175 $lly=0.0600 $urx=0.2310 $ury=0.0950 $dir=0
R10_414 net29:761 net29:165 10.4762 $l=0.0220 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0260 $urx=0.2414 $ury=0.0480 $dir=1
R10_415 net29:761 net29:781 7.08333 $l=0.0085 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.0175 $urx=0.2385 $ury=0.0260 $dir=1
R10_416 net29:761 net29:F80 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.2310 $lly=0.0260 $urx=0.2445 $ury=0.0370 $dir=0
R10_417 net29:761 net29:F84 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.2175 $lly=0.0260 $urx=0.2310 $ury=0.0370 $dir=0
R10_418 net29:165 net29:F80 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2310 $lly=0.0370 $urx=0.2445 $ury=0.0600 $dir=0
R10_419 net29:165 net29:F84 4.21739 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2175 $lly=0.0370 $urx=0.2310 $ury=0.0600 $dir=0
R10_420 net29:165 net29:164 36.86 $a=0.00015600 $lvl=36 $llx=0.2245 $lly=0.0420 $urx=0.2375 $ury=0.0540
R10_421 net29:750 net29:751 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.1980 $urx=0.1574 $ury=0.2285 $dir=1
R10_422 net29:750 net29:F89 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1470 $lly=0.2120 $urx=0.1605 $ury=0.2260 $dir=0
R10_423 net29:750 net29:F24 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1335 $lly=0.2120 $urx=0.1470 $ury=0.2260 $dir=0
R10_424 net29:751 net29:748 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.1700 $urx=0.1574 $ury=0.1980 $dir=1
R10_425 net29:751 net29:F89 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.1470 $lly=0.1840 $urx=0.1605 $ury=0.2120 $dir=0
R10_426 net29:751 net29:F24 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.1335 $lly=0.1840 $urx=0.1470 $ury=0.2120 $dir=0
R10_427 net29:748 net29:F89 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1470 $lly=0.1700 $urx=0.1605 $ury=0.1840 $dir=0
R10_428 net29:748 net29:F24 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.1335 $lly=0.1700 $urx=0.1470 $ury=0.1840 $dir=0
R10_429 net29:748 net29:736 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.1180 $urx=0.1545 $ury=0.1700 $dir=1
R10_430 net29:736 net29:F27 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1335 $lly=0.0950 $urx=0.1470 $ury=0.1180 $dir=0
R10_431 net29:736 net29:F23 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1470 $lly=0.0950 $urx=0.1605 $ury=0.1180 $dir=0
R10_432 net29:736 net29:738 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0720 $urx=0.1574 $ury=0.1180 $dir=1
R10_433 net29:738 net29:161 11.4286 $l=0.0240 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0480 $urx=0.1574 $ury=0.0720 $dir=1
R10_434 net29:738 net29:F23 3.85714 $l=0.0060 $w=0.0350 $lvl=5 $llx=0.1470 $lly=0.0600 $urx=0.1605 $ury=0.0950 $dir=0
R10_435 net29:738 net29:F27 3.82857 $l=0.0210 $w=0.0350 $lvl=5 $llx=0.1335 $lly=0.0600 $urx=0.1470 $ury=0.0950 $dir=0
R10_436 net29:161 net29:734 10.8287 $l=0.0220 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0235 $urx=0.1574 $ury=0.0480 $dir=1
R10_437 net29:161 net29:F23 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1470 $lly=0.0370 $urx=0.1605 $ury=0.0600 $dir=0
R10_438 net29:161 net29:F27 4.21739 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.1335 $lly=0.0370 $urx=0.1470 $ury=0.0600 $dir=0
R10_439 net29:161 net29:160 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.0420 $urx=0.1535 $ury=0.0540
R10_440 net29:734 net29:F23 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.1470 $lly=0.0260 $urx=0.1605 $ury=0.0370 $dir=0
R10_441 net29:734 net29:F27 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.1335 $lly=0.0260 $urx=0.1470 $ury=0.0370 $dir=0
R10_442 net29:164 net29:782 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.0420 $urx=0.2435 $ury=0.0540 $dir=0
R10_443 net29:164 net29:160 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.0420 $urx=0.2310 $ury=0.0540 $dir=0
R10_444 net29:160 net29:54 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1345 $lly=0.0420 $urx=0.1470 $ury=0.0540 $dir=0

*|NET net23 3.8025e-06PF
*|I (net23:F56 MM7 DRN B 0 0.2025 0.3710) // $llx=0.2025 $lly=0.3710 $urx=0.2025 $ury=0.3710 $lvl=6
*|I (net23:F57 MM6 DRN B 0 0.1755 0.3710) // $llx=0.1755 $lly=0.3710 $urx=0.1755 $ury=0.3710 $lvl=6
C14_271 net23:F57 vss:480 5.58103e-19
C14_272 net23:F57 vdd:113 1.33254e-18
C14_273 net23:F57 vss:468 3.95969e-22
C14_274 net23:F57 vss:470 3.91913e-19
C14_275 net23:F57 vss:100 6.03001e-19
Cg14_276 net23:F57 0 1.8537e-19
R14_445 net23:F56 net23:F57 5.4 $l=0.0270 $w=0.0500 $lvl=6 $llx=0.1755 $lly=0.3459 $urx=0.2025 $ury=0.3959 $dir=0

*|NET saon 0.000247157PF
*|I (saon:F64 MM2 GATE I 7.5e-19 0.0840 0.3710) // $llx=0.0840 $lly=0.3710 $urx=0.0840 $ury=0.3710 $lvl=9
*|I (saon:F31 MM5@2 GATE I 8.4e-19 0.0840 0.1980) // $llx=0.0840 $lly=0.1980 $urx=0.0840 $ury=0.1980 $lvl=8
*|I (saon:F34 MM5 GATE I 1.38e-18 0.0840 0.0720) // $llx=0.0840 $lly=0.0720 $urx=0.0840 $ury=0.0720 $lvl=8
*|P (saon_1 B 0 0.3150 0.2480) // $llx=0.3150 $lly=0.2480 $urx=0.3150 $ury=0.2480 $lvl=16
*|P (saon B 0 0.3080 0.2410) // $llx=0.3080 $lly=0.2410 $urx=0.3080 $ury=0.2410 $lvl=16
*|I (saon:F44 MM14 DRN B 0 0.3285 0.3710) // $llx=0.3285 $lly=0.3710 $urx=0.3285 $ury=0.3710 $lvl=6
*|I (saon:F45 MM0 DRN B 0 0.3015 0.3710) // $llx=0.3015 $lly=0.3710 $urx=0.3015 $ury=0.3710 $lvl=6
*|I (saon:F20 MM13@2 DRN B 0 0.3285 0.1980) // $llx=0.3285 $lly=0.1980 $urx=0.3285 $ury=0.1980 $lvl=5
*|I (saon:F69 MM4@2 DRN B 0 0.3015 0.1980) // $llx=0.3015 $lly=0.1980 $urx=0.3015 $ury=0.1980 $lvl=5
*|I (saon:F53 MM13 DRN B 0 0.3285 0.0720) // $llx=0.3285 $lly=0.0720 $urx=0.3285 $ury=0.0720 $lvl=5
*|I (saon:F72 MM4 DRN B 0 0.3015 0.0720) // $llx=0.3015 $lly=0.0720 $urx=0.3015 $ury=0.0720 $lvl=5
*|I (saon:F50 MM1 DRN B 0 0.2445 0.3710) // $llx=0.2445 $lly=0.3710 $urx=0.2445 $ury=0.3710 $lvl=6
*|I (saon:F54 MM7 SRC B 0 0.2175 0.3710) // $llx=0.2175 $lly=0.3710 $urx=0.2175 $ury=0.3710 $lvl=6
Rxsaon saon saon:F8 0.001
Rxsaon_1 saon_1 saon:F96 0.001
C6_277 saon:850 vdd:113 1.04559e-18
C6_278 saon:850 vdd:574 1.17371e-19
C6_279 saon:850 vss:100 3.33312e-19
C6_280 saon:850 sao:58 1.77119e-19
C6_281 saon:850 vdd:63 8.5319e-19
C6_282 saon:850 vdd:62 1.20265e-19
C6_283 saon:852 vdd:585 3.26581e-20
C6_284 saon:852 vdd:587 2.82368e-20
C6_285 saon:852 vdd:113 1.20639e-18
C6_286 saon:852 vdd:62 4.87739e-19
C6_287 saon:852 vdd:63 2.02852e-19
C6_288 saon:852 sao:389 4.54712e-18
C6_289 saon:852 sao:395 7.88972e-19
C6_290 saon:852 vdd:79 2.25094e-20
C6_291 saon:852 vdd:413 5.35841e-18
C6_292 saon:852 vdd:574 7.15765e-20
C6_293 saon:852 vdd:416 3.65564e-18
C6_294 saon:852 vss:100 1.11534e-18
C6_295 saon:852 vdd:419 1.53996e-18
Cg6_296 saon:852 0 7.92823e-19
C6_297 saon:837 sao:58 2.50093e-19
C6_298 saon:837 vss:60 5.44159e-20
C6_299 saon:837 vss:61 1.52165e-19
C6_300 saon:837 vdd:62 9.84375e-20
C6_301 saon:837 vdd:63 1.54949e-20
C6_302 saon:837 vdd:99 3.39965e-19
C6_303 saon:837 vss:100 4.23076e-19
C6_304 saon:825 vss:111 1.15932e-18
C6_305 saon:825 sao:58 6.09934e-20
C6_306 saon:825 sao:377 2.38754e-19
C6_307 saon:825 vss:60 1.47954e-19
C6_308 saon:825 vss:61 5.1256e-19
C6_309 saon:825 vdd:62 1.70956e-20
C6_310 saon:825 sao:383 4.81925e-18
C6_311 saon:825 vss:491 1.884e-19
C6_312 saon:825 vss:493 3.14489e-20
C6_313 saon:825 vss:78 9.6488e-21
C6_314 saon:825 vss:504 8.65065e-20
C6_315 saon:825 vss:398 1.01552e-18
C6_316 saon:825 vss:401 6.95712e-18
C6_317 saon:825 vss:404 6.31975e-18
C6_318 saon:825 vss:407 4.31943e-18
C6_319 saon:825 vss:410 3.85663e-19
C6_320 saon:825 vdd:99 3.13793e-18
C6_321 saon:825 vss:100 4.24595e-19
Cg6_322 saon:825 0 9.5729e-19
C6_323 saon:823 vdd:99 3.86162e-19
C6_324 saon:823 vss:111 8.3554e-19
C6_325 saon:823 sao:58 1.21588e-20
C6_326 saon:823 vss:60 6.75363e-19
C6_327 saon:823 vss:61 8.94487e-20
C6_328 saon:810 vdd:113 1.21477e-18
C6_329 saon:810 vdd:572 9.1582e-20
C6_330 saon:810 vdd:574 6.00536e-20
C6_331 saon:810 vss:100 1.10864e-18
Cg6_332 saon:810 0 1.95754e-18
C6_333 saon:808 vdd:113 1.04559e-18
C6_334 saon:808 vss:100 3.32777e-19
Cg6_335 saon:808 0 6.97944e-19
C6_336 saon:275 sao:664 3.5684e-18
C6_337 saon:275 vss:100 3.36575e-19
C6_338 saon:275 sao:50 6.91096e-19
C6_339 saon:70 sao:637 1.56286e-19
C6_340 saon:70 vdd:65 5.78853e-20
C6_341 saon:70 sao:66 4.58749e-18
C6_342 saon:70 net28:703 2.29304e-19
C6_343 saon:70 net28:711 1.27805e-19
C6_344 saon:70 sao:80 1.24604e-18
C6_345 saon:70 vdd:47 9.26272e-21
C6_346 saon:70 sao:50 1.29508e-19
Cg6_347 saon:70 0 6.88858e-19
C6_348 saon:83 sao:66 2.54655e-19
C6_349 saon:83 sao:386 9.44285e-21
C6_350 saon:83 sao:74 4.69259e-19
C6_351 saon:83 sao:80 4.6026e-18
Cg6_352 saon:83 0 1.40155e-18
C6_353 saon:75 sao:58 1.2496e-18
C6_354 saon:75 vss:60 5.0939e-19
C6_355 saon:75 vss:61 8.29056e-19
C6_356 saon:75 vdd:62 1.13223e-18
C6_357 saon:75 vdd:63 6.918e-19
C6_358 saon:75 vss:64 8.15378e-23
C6_359 saon:75 vdd:65 6.52302e-22
C6_360 saon:75 sao:383 2.84173e-20
C6_361 saon:75 sao:66 2.123e-19
C6_362 saon:75 sao:386 2.85037e-19
C6_363 saon:75 sao:389 1.64055e-19
C6_364 saon:75 sao:74 3.16766e-18
C6_365 saon:75 sao:395 7.68606e-21
C6_366 saon:75 vss:78 2.25006e-18
C6_367 saon:75 vdd:79 3.208e-18
C6_368 saon:75 sao:80 3.03231e-19
C6_369 saon:75 vss:404 3.38706e-20
C6_370 saon:75 vss:407 5.79961e-19
C6_371 saon:75 vss:410 3.4197e-19
C6_372 saon:75 vdd:413 6.68576e-20
C6_373 saon:75 vdd:574 2.3099e-19
C6_374 saon:75 vss:100 4.82798e-20
C6_375 saon:75 vdd:48 8.30609e-21
C6_376 saon:75 vdd:419 1.36812e-20
C6_377 saon:75 sao:49 3.46378e-20
C6_378 saon:75 sao:50 3.57784e-20
Cg6_379 saon:75 0 2.00785e-18
C6_380 saon:59 sao:58 3.27627e-20
C6_381 saon:59 sao:377 3.06393e-19
C6_382 saon:59 vss:60 2.29968e-18
C6_383 saon:59 vss:61 4.26461e-20
C6_384 saon:59 sao:380 1.43534e-18
C6_385 saon:59 sao:383 5.38746e-19
C6_386 saon:59 sao:66 1.88718e-20
C6_387 saon:59 sao:74 1.59644e-20
C6_388 saon:59 vss:78 1.97582e-19
C6_389 saon:59 vss:398 3.06393e-19
C6_390 saon:59 vss:401 1.45899e-18
C6_391 saon:59 vss:404 1.01224e-19
C6_392 saon:59 sao:49 1.26554e-19
Cg6_393 saon:59 0 3.11721e-19
C6_394 saon:56 sao:58 1.89957e-19
C6_395 saon:56 vdd:62 1.69336e-20
C6_396 saon:56 vdd:63 1.72756e-18
C6_397 saon:56 sao:66 2.84699e-20
C6_398 saon:56 sao:74 1.19458e-19
C6_399 saon:56 sao:392 6.91606e-19
C6_400 saon:56 sao:395 4.71147e-19
C6_401 saon:56 vdd:79 7.38418e-20
C6_402 saon:56 vdd:572 9.69267e-19
C6_403 saon:56 vdd:574 1.2412e-18
C6_404 saon:56 vdd:416 8.03924e-19
C6_405 saon:56 sao:50 4.54962e-19
Cg6_406 saon:56 0 9.0464e-19
C6_407 saon:269 vss:100 3.3736e-19
C6_408 saon:269 vdd:99 4.74865e-19
C6_409 saon:269 sao:66 1.9189e-19
C6_410 saon:269 sao:637 4.06758e-18
C6_411 saon:51 sao:637 6.09934e-20
C6_412 saon:51 sao:58 9.06503e-20
C6_413 saon:51 vdd:65 5.70252e-21
C6_414 saon:51 sao:66 1.26219e-18
C6_415 saon:51 sao:649 1.72655e-19
C6_416 saon:51 net28:703 1.98553e-19
C6_417 saon:51 sao:389 1.94618e-20
C6_418 saon:51 net28:711 3.42846e-19
C6_419 saon:51 sao:662 1.06914e-19
C6_420 saon:51 sao:80 2.81175e-21
C6_421 saon:51 vdd:561 1.73648e-19
C6_422 saon:51 vdd:563 1.83901e-19
C6_423 saon:51 vss:248 2.92318e-19
C6_424 saon:51 vdd:251 1.28619e-19
C6_425 saon:51 vss:100 7.30489e-20
C6_426 saon:51 sao:49 1.37621e-20
C6_427 saon:51 sao:50 1.81508e-19
C6_428 saon:51 sao:635 6.0794e-21
Cg6_429 saon:51 0 1.12172e-19
C6_430 saon:272 sao:637 3.63177e-19
C6_431 saon:272 sao:58 1.86263e-20
C6_432 saon:272 sao:66 1.12598e-19
C6_433 saon:272 sao:389 7.39002e-20
C6_434 saon:272 sao:80 1.88857e-20
C6_435 saon:272 sao:664 5.27636e-18
C6_436 saon:272 vdd:563 4.6417e-18
C6_437 saon:272 vss:248 7.65513e-18
C6_438 saon:272 vdd:251 2.03292e-18
C6_439 saon:272 vss:100 3.92814e-18
C6_440 saon:272 vdd:47 9.1718e-20
Cg6_441 saon:272 0 2.02852e-18
C6_442 saon:278 vdd:113 1.77299e-18
C6_443 saon:278 sao:66 7.68606e-21
C6_444 saon:278 vdd:550 9.94445e-20
C6_445 saon:278 sao:664 1.49008e-18
C6_446 saon:278 vdd:563 3.34167e-18
C6_447 saon:278 vdd:257 3.51155e-18
C6_448 saon:278 sao:50 4.71147e-19
Cg6_449 saon:278 0 5.61361e-19
C6_450 saon:266 sao:637 6.15922e-18
C6_451 saon:266 sao:66 2.26338e-20
C6_452 saon:266 net28:703 4.79291e-18
C6_453 saon:266 vss:242 4.66695e-21
C6_454 saon:266 vss:45 1.01157e-20
C6_455 saon:266 vdd:99 1.56372e-18
C6_456 saon:266 vss:46 7.081e-20
C6_457 saon:266 sao:49 3.74774e-19
Cg6_458 saon:266 0 4.7382e-19
C6_459 saon:263 vdd:99 5.00778e-19
C6_460 saon:263 sao:49 1.39116e-18
C6_461 saon:263 sao:637 6.64021e-18
C6_462 saon:260 sao:637 5.47786e-19
C6_463 saon:260 vss:111 1.30086e-18
C6_464 saon:260 vss:446 6.15395e-20
C6_465 saon:260 vss:236 1.82481e-18
C6_466 saon:260 sao:49 3.06393e-19
Cg6_467 saon:260 0 3.36086e-19
R6_446 saon:850 saon:853 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.3044 $lly=0.3460 $urx=0.3254 $ury=0.3710 $dir=1
R6_447 saon:850 saon:861 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.3075 $lly=0.3060 $urx=0.3225 $ury=0.3460 $dir=1
R6_448 saon:850 saon:F44 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3150 $lly=0.3460 $urx=0.3285 $ury=0.3585 $dir=0
R6_449 saon:850 saon:F45 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3015 $lly=0.3460 $urx=0.3150 $ury=0.3585 $dir=0
R6_450 saon:853 saon:171 6.19048 $l=0.0130 $w=0.0210 $lvl=6 $llx=0.3044 $lly=0.3710 $urx=0.3254 $ury=0.3840 $dir=1
R6_451 saon:853 saon:F44 7.10526 $l=0.0060 $w=0.0190 $lvl=6 $llx=0.3150 $lly=0.3585 $urx=0.3285 $ury=0.3775 $dir=0
R6_452 saon:853 saon:F45 7.05263 $l=0.0210 $w=0.0190 $lvl=6 $llx=0.3015 $lly=0.3585 $urx=0.3150 $ury=0.3775 $dir=0
R6_453 saon:171 saon:852 5.71429 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.3044 $lly=0.3840 $urx=0.3254 $ury=0.3960 $dir=1
R6_454 saon:171 saon:F44 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3150 $lly=0.3774 $urx=0.3285 $ury=0.3899 $dir=0
R6_455 saon:171 saon:F45 7.76 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.3015 $lly=0.3774 $urx=0.3150 $ury=0.3899 $dir=0
R6_456 saon:171 saon:170 36.86 $a=0.00015600 $lvl=36 $llx=0.3085 $lly=0.3780 $urx=0.3215 $ury=0.3900
R6_457 saon:852 saon:862 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.3075 $lly=0.3960 $urx=0.3225 $ury=0.4110 $dir=1
R6_458 saon:852 saon:F45 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.3015 $lly=0.3900 $urx=0.3150 $ury=0.3960 $dir=0
R6_459 saon:852 saon:F44 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.3150 $lly=0.3900 $urx=0.3285 $ury=0.3960 $dir=0
R6_460 saon:839 saon:840 13.6914 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.1980 $urx=0.3254 $ury=0.2285 $dir=1
R6_461 saon:839 saon:F20 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3150 $lly=0.2120 $urx=0.3285 $ury=0.2260 $dir=0
R6_462 saon:839 saon:F69 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3015 $lly=0.2120 $urx=0.3150 $ury=0.2260 $dir=0
R6_463 saon:840 saon:837 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.1700 $urx=0.3254 $ury=0.1980 $dir=1
R6_464 saon:840 saon:F20 4.78571 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.3150 $lly=0.1840 $urx=0.3285 $ury=0.2120 $dir=0
R6_465 saon:840 saon:F69 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.3015 $lly=0.1840 $urx=0.3150 $ury=0.2120 $dir=0
R6_466 saon:837 saon:825 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.3075 $lly=0.1180 $urx=0.3225 $ury=0.1700 $dir=1
R6_467 saon:837 saon:F20 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3150 $lly=0.1700 $urx=0.3285 $ury=0.1840 $dir=0
R6_468 saon:837 saon:F69 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.3015 $lly=0.1700 $urx=0.3150 $ury=0.1840 $dir=0
R6_469 saon:825 saon:169 10.4762 $l=0.0220 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.0960 $urx=0.3254 $ury=0.1180 $dir=1
R6_470 saon:825 saon:F53 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.3150 $lly=0.1070 $urx=0.3285 $ury=0.1180 $dir=0
R6_471 saon:825 saon:F72 12.2727 $l=0.0135 $w=0.0110 $lvl=5 $llx=0.3015 $lly=0.1070 $urx=0.3150 $ury=0.1180 $dir=0
R6_472 saon:823 saon:826 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.0260 $urx=0.3254 $ury=0.0720 $dir=1
R6_473 saon:823 saon:860 9.58333 $l=0.0115 $w=0.0150 $lvl=12 $llx=0.3075 $lly=0.0145 $urx=0.3225 $ury=0.0260 $dir=1
R6_474 saon:823 saon:F53 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3150 $lly=0.0260 $urx=0.3285 $ury=0.0490 $dir=0
R6_475 saon:823 saon:F72 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3015 $lly=0.0260 $urx=0.3150 $ury=0.0490 $dir=0
R6_476 saon:826 saon:169 11.4286 $l=0.0240 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.0720 $urx=0.3254 $ury=0.0960 $dir=1
R6_477 saon:826 saon:F53 3.85714 $l=0.0060 $w=0.0350 $lvl=5 $llx=0.3150 $lly=0.0490 $urx=0.3285 $ury=0.0840 $dir=0
R6_478 saon:826 saon:F72 3.82857 $l=0.0210 $w=0.0350 $lvl=5 $llx=0.3015 $lly=0.0490 $urx=0.3150 $ury=0.0840 $dir=0
R6_479 saon:169 saon:F53 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3150 $lly=0.0840 $urx=0.3285 $ury=0.1070 $dir=0
R6_480 saon:169 saon:F72 4.21739 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.3015 $lly=0.0840 $urx=0.3150 $ury=0.1070 $dir=0
R6_481 saon:169 saon:168 36.86 $a=0.00015600 $lvl=36 $llx=0.3085 $lly=0.0900 $urx=0.3215 $ury=0.1020
R6_482 saon:810 saon:167 5.71429 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.3840 $urx=0.2414 $ury=0.3960 $dir=1
R6_483 saon:810 saon:859 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.3960 $urx=0.2385 $ury=0.4110 $dir=1
R6_484 saon:810 saon:F54 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.2175 $lly=0.3900 $urx=0.2310 $ury=0.3960 $dir=0
R6_485 saon:810 saon:F50 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.2310 $lly=0.3900 $urx=0.2445 $ury=0.3960 $dir=0
R6_486 saon:808 saon:811 11.9048 $l=0.0250 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.3460 $urx=0.2414 $ury=0.3710 $dir=1
R6_487 saon:808 saon:858 33.3333 $l=0.0400 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.3060 $urx=0.2385 $ury=0.3460 $dir=1
R6_488 saon:808 saon:F50 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2310 $lly=0.3460 $urx=0.2445 $ury=0.3585 $dir=0
R6_489 saon:808 saon:F54 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2175 $lly=0.3460 $urx=0.2310 $ury=0.3585 $dir=0
R6_490 saon:811 saon:167 6.19048 $l=0.0130 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.3710 $urx=0.2414 $ury=0.3840 $dir=1
R6_491 saon:811 saon:F50 7.10526 $l=0.0060 $w=0.0190 $lvl=6 $llx=0.2310 $lly=0.3585 $urx=0.2445 $ury=0.3775 $dir=0
R6_492 saon:811 saon:F54 7.05263 $l=0.0210 $w=0.0190 $lvl=6 $llx=0.2175 $lly=0.3585 $urx=0.2310 $ury=0.3775 $dir=0
R6_493 saon:167 saon:F50 10.8 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2310 $lly=0.3774 $urx=0.2445 $ury=0.3899 $dir=0
R6_494 saon:167 saon:F54 7.76 $l=0.0135 $w=0.0125 $lvl=6 $llx=0.2175 $lly=0.3774 $urx=0.2310 $ury=0.3899 $dir=0
R6_495 saon:167 saon:166 36.86 $a=0.00015600 $lvl=36 $llx=0.2245 $lly=0.3780 $urx=0.2375 $ury=0.3900
R6_496 saon:275 saon:274 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.3460 $urx=25.0840 $ury=0.3960
R6_497 saon:275 saon:F64 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.3710 $urx=0.0915 $ury=0.3960 $dir=1
R6_498 saon:275 saon:280 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3960 $urx=0.0915 $ury=0.4320 $dir=1
R6_499 saon:F64 saon:274 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.3460 $urx=0.0915 $ury=0.3710 $dir=1
R6_500 saon:F31 saon:267 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.1700 $urx=0.0915 $ury=0.1980 $dir=1
R6_501 saon:F31 saon:269 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.1980 $urx=0.0915 $ury=0.2260 $dir=1
R6_502 saon:267 saon:269 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.1700 $urx=25.0840 $ury=0.2260
R6_503 saon:267 saon:263 24.1159 $l=0.0520 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1180 $urx=0.0915 $ury=0.1700 $dir=1
R6_504 saon:F34 saon:261 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0260 $urx=0.0915 $ury=0.0720 $dir=1
R6_505 saon:F34 saon:263 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.1180 $dir=1
R6_506 saon:261 saon:263 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.0260 $urx=25.0840 $ury=0.1180
R6_507 saon:261 saon:870 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0260 $dir=1
R6_508 saon:F96 saon:202 59.5001 $l=0.1360 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.2480 $urx=0.3220 $ury=0.3840 $dir=1
R6_509 saon:F96 saon:77 0.001 $l=0 $w=10.0000 $lvl=15
R6_510 saon:F96 saon:F8 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.2410 $urx=0.3220 $ury=0.2480 $dir=1
R6_511 saon:202 saon:867 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.3840 $urx=0.3220 $ury=0.3940 $dir=1
R6_512 saon:202 saon:170 54.9899 $a=0.00016800 $lvl=37 $llx=0.3080 $lly=0.3780 $urx=0.3220 $ury=0.3900
R6_513 saon:F8 saon:227 21.4375 $l=0.0490 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.1920 $urx=0.3220 $ury=0.2410 $dir=1
R6_514 saon:F8 saon:76 0.001 $l=0 $w=10.0000 $lvl=15
R6_515 saon:227 saon:226 47.1342 $a=0.00019600 $lvl=38 $llx=0.3080 $lly=0.1850 $urx=0.3220 $ury=0.1990
R6_516 saon:227 saon:200 42.0001 $l=0.0960 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.0960 $urx=0.3220 $ury=0.1920 $dir=1
R6_517 saon:226 saon:868 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.3150 $lly=0.1850 $urx=0.3260 $ury=0.1990 $dir=0
R6_518 saon:226 saon:216 111.915 $l=0.2100 $w=0.0140 $lvl=17 $llx=0.1050 $lly=0.1850 $urx=0.3150 $ury=0.1990 $dir=0
R6_519 saon:200 saon:75 6.56251 $l=0.0150 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.0810 $urx=0.3220 $ury=0.0960 $dir=1
R6_520 saon:200 saon:168 54.9899 $a=0.00016800 $lvl=37 $llx=0.3080 $lly=0.0900 $urx=0.3220 $ury=0.1020
R6_521 saon:216 saon:217 47.1342 $a=0.00019600 $lvl=38 $llx=0.0980 $lly=0.1850 $urx=0.1120 $ury=0.1990
R6_522 saon:216 saon:83 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.0940 $lly=0.1850 $urx=0.1050 $ury=0.1990 $dir=0
R6_523 saon:217 saon:70 5.68751 $l=0.0130 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.1790 $urx=0.1120 $ury=0.1920 $dir=1
R6_524 saon:217 saon:190 42.0001 $l=0.0960 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.1920 $urx=0.1120 $ury=0.2880 $dir=1
R6_525 saon:190 saon:191 54.9899 $a=0.00016800 $lvl=37 $llx=0.0980 $lly=0.2820 $urx=0.1120 $ury=0.2940
R6_526 saon:190 saon:866 6.56251 $l=0.0150 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.2880 $urx=0.1120 $ury=0.3030 $dir=1
R6_527 saon:191 saon:863 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.2820 $urx=0.1160 $ury=0.2940 $dir=0
R6_528 saon:191 saon:128 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.2820 $urx=0.1050 $ury=0.2940 $dir=0
R6_529 saon:170 saon:864 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3150 $lly=0.3780 $urx=0.3275 $ury=0.3900 $dir=0
R6_530 saon:170 saon:166 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.3780 $urx=0.3150 $ury=0.3900 $dir=0
R6_531 saon:168 saon:59 14.3003 $l=0.0230 $w=0.0120 $lvl=13 $llx=0.2920 $lly=0.0900 $urx=0.3150 $ury=0.1020 $dir=0
R6_532 saon:168 saon:865 14.3003 $l=0.0230 $w=0.0120 $lvl=13 $llx=0.3150 $lly=0.0900 $urx=0.3380 $ury=0.1020 $dir=0
R6_533 saon:166 saon:56 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2185 $lly=0.3780 $urx=0.2310 $ury=0.3900 $dir=0
R6_534 saon:128 saon:129 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.2820 $urx=0.0915 $ury=0.2940
R6_535 saon:128 saon:51 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0720 $lly=0.2820 $urx=0.0840 $ury=0.2940 $dir=0
R6_536 saon:129 saon:270 28.7536 $l=0.0620 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2260 $urx=0.0915 $ury=0.2880 $dir=1
R6_537 saon:129 saon:269 28.7536 $l=0.0620 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2260 $urx=0.0915 $ury=0.2880 $dir=1
R6_538 saon:129 saon:271 28.7536 $l=0.0620 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2260 $urx=0.0915 $ury=0.2880 $dir=1
R6_539 saon:129 saon:274 26.8986 $l=0.0580 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2880 $urx=0.0915 $ury=0.3460 $dir=1
R6_540 saon:129 saon:273 26.8986 $l=0.0580 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2880 $urx=0.0915 $ury=0.3460 $dir=1
R6_541 saon:129 saon:272 26.8986 $l=0.0580 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2880 $urx=0.0915 $ury=0.3460 $dir=1
R6_542 saon:270 saon:266 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1700 $urx=0.0915 $ury=0.2260 $dir=1
R6_543 saon:271 saon:268 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1700 $urx=0.0915 $ury=0.2260 $dir=1
R6_544 saon:273 saon:277 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3460 $urx=0.0915 $ury=0.3960 $dir=1
R6_545 saon:277 saon:279 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3960 $urx=0.0915 $ury=0.4320 $dir=1
R6_546 saon:272 saon:276 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3460 $urx=0.0915 $ury=0.3960 $dir=1
R6_547 saon:276 saon:278 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3960 $urx=0.0915 $ury=0.4320 $dir=1
R6_548 saon:268 saon:265 24.1159 $l=0.0520 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1180 $urx=0.0915 $ury=0.1700 $dir=1
R6_549 saon:266 saon:264 24.1159 $l=0.0520 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1180 $urx=0.0915 $ury=0.1700 $dir=1
R6_550 saon:265 saon:262 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0260 $urx=0.0915 $ury=0.1180 $dir=1
R6_551 saon:264 saon:260 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0260 $urx=0.0915 $ury=0.1180 $dir=1
R6_552 saon:262 saon:871 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0260 $dir=1
R6_553 saon:260 saon:869 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0260 $dir=1

*|NET net26 3.54398e-05PF
*|I (net26:F71 MM4@2 SRC B 0 0.2865 0.1980) // $llx=0.2865 $lly=0.1980 $urx=0.2865 $ury=0.1980 $lvl=5
*|I (net26:F75 MM8@2 DRN B 0 0.2595 0.1980) // $llx=0.2595 $lly=0.1980 $urx=0.2595 $ury=0.1980 $lvl=5
*|I (net26:F74 MM4 SRC B 0 0.2865 0.0720) // $llx=0.2865 $lly=0.0720 $urx=0.2865 $ury=0.0720 $lvl=5
*|I (net26:F78 MM8 DRN B 0 0.2595 0.0720) // $llx=0.2595 $lly=0.0720 $urx=0.2595 $ury=0.0720 $lvl=5
C12_468 net26:885 sao:58 1.45585e-19
C12_469 net26:885 saon:59 2.0945e-20
C12_470 net26:885 sao:74 9.23351e-22
C12_471 net26:885 saon:83 4.8794e-20
C12_472 net26:885 vdd:572 5.06776e-19
C12_473 net26:885 vdd:574 3.33369e-19
C12_474 net26:885 vdd:99 3.39972e-19
C12_475 net26:885 vss:100 4.10512e-19
C12_476 net26:876 vdd:572 7.25943e-22
C12_477 net26:876 vdd:99 3.88016e-19
C12_478 net26:876 vss:111 8.3554e-19
C12_479 net26:876 sao:58 9.68043e-21
Cg12_480 net26:876 0 1.51693e-19
C12_481 net26:877 vss:111 1.10821e-18
C12_482 net26:877 sao:58 1.51818e-19
C12_483 net26:877 sao:377 5.76459e-19
C12_484 net26:877 saon:59 2.13827e-19
C12_485 net26:877 vss:60 4.86534e-20
C12_486 net26:877 vss:61 8.1089e-20
C12_487 net26:877 sao:380 6.80534e-18
C12_488 net26:877 sao:383 6.50124e-18
C12_489 net26:877 sao:386 4.25563e-18
C12_490 net26:877 sao:389 3.74628e-19
C12_491 net26:877 sao:74 4.44199e-21
C12_492 net26:877 saon:75 2.48808e-19
C12_493 net26:877 saon:823 3.39703e-19
C12_494 net26:877 saon:825 1.13562e-19
C12_495 net26:877 saon:83 1.82562e-20
C12_496 net26:877 saon:837 8.38146e-20
C12_497 net26:877 vdd:572 1.67713e-21
C12_498 net26:877 vdd:574 4.50159e-19
C12_499 net26:877 vdd:99 3.2155e-18
C12_500 net26:877 vss:100 4.31286e-19
Cg12_501 net26:877 0 1.17276e-18
R12_554 net26:885 net26:877 43.3333 $l=0.0520 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.1180 $urx=0.2805 $ury=0.1700 $dir=1
R12_555 net26:885 net26:890 13.3333 $l=0.0280 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.1700 $urx=0.2834 $ury=0.1980 $dir=1
R12_556 net26:885 net26:F75 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2595 $lly=0.1700 $urx=0.2730 $ury=0.1840 $dir=0
R12_557 net26:885 net26:F71 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2730 $lly=0.1700 $urx=0.2865 $ury=0.1840 $dir=0
R12_558 net26:890 net26:886 13.9031 $l=0.0305 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.1980 $urx=0.2834 $ury=0.2285 $dir=1
R12_559 net26:890 net26:F71 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.2730 $lly=0.1840 $urx=0.2865 $ury=0.2120 $dir=0
R12_560 net26:890 net26:F75 4.82143 $l=0.0135 $w=0.0280 $lvl=5 $llx=0.2595 $lly=0.1840 $urx=0.2730 $ury=0.2120 $dir=0
R12_561 net26:886 net26:F71 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2730 $lly=0.2120 $urx=0.2865 $ury=0.2260 $dir=0
R12_562 net26:886 net26:F75 9.64286 $l=0.0135 $w=0.0140 $lvl=5 $llx=0.2595 $lly=0.2120 $urx=0.2730 $ury=0.2260 $dir=0
R12_563 net26:876 net26:881 22.7517 $l=0.0498 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.0222 $urx=0.2834 $ury=0.0720 $dir=1
R12_564 net26:876 net26:F74 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2730 $lly=0.0260 $urx=0.2865 $ury=0.0490 $dir=0
R12_565 net26:876 net26:F78 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2595 $lly=0.0260 $urx=0.2730 $ury=0.0490 $dir=0
R12_566 net26:881 net26:877 21.9048 $l=0.0460 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.0720 $urx=0.2834 $ury=0.1180 $dir=1
R12_567 net26:881 net26:F74 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.2730 $lly=0.0490 $urx=0.2865 $ury=0.0950 $dir=0
R12_568 net26:881 net26:F78 2.93478 $l=0.0135 $w=0.0460 $lvl=5 $llx=0.2595 $lly=0.0490 $urx=0.2730 $ury=0.0950 $dir=0
R12_569 net26:877 net26:F78 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2595 $lly=0.0950 $urx=0.2730 $ury=0.1180 $dir=0
R12_570 net26:877 net26:F74 5.86957 $l=0.0135 $w=0.0230 $lvl=5 $llx=0.2730 $lly=0.0950 $urx=0.2865 $ury=0.1180 $dir=0

*|NET san 0.000116983PF
*|I (san:F25 MM9@2 GATE I 8.4e-19 0.1260 0.1980) // $llx=0.1260 $lly=0.1980 $urx=0.1260 $ury=0.1980 $lvl=8
*|I (san:F28 MM9 GATE I 1.38e-18 0.1260 0.0720) // $llx=0.1260 $lly=0.0720 $urx=0.1260 $ury=0.0720 $lvl=8
*|P (san_1 B 0 0.1050 0.1695) // $llx=0.1050 $lly=0.1695 $urx=0.1050 $ury=0.1695 $lvl=20
*|P (san B 0 0.0980 0.1625) // $llx=0.0980 $lly=0.1625 $urx=0.0980 $ury=0.1625 $lvl=20
Rxsan san san:F5 0.001
Rxsan_1 san_1 san:F93 0.001
C2_502 san:290 net28:703 4.10086e-18
C2_503 san:290 saon:70 2.27853e-19
C2_504 san:290 saon:83 1.88857e-20
Cg2_505 san:290 0 1.21447e-19
C2_506 san:89 net29:54 2.41991e-19
C2_507 san:89 net28:702 1.3295e-19
C2_508 san:89 saon:278 1.52531e-21
C2_509 san:89 sao:66 3.85345e-19
C2_510 san:89 net28:703 3.59368e-20
C2_511 san:89 saon:70 1.86571e-19
C2_512 san:89 net28:711 2.58155e-21
C2_513 san:89 sao:80 1.15803e-18
C2_514 san:89 saon:83 1.45052e-18
C2_515 san:89 saon:260 1.52531e-21
C2_516 san:89 sao:50 2.78963e-20
C2_517 san:89 saon:263 3.48757e-20
Cg2_518 san:89 0 2.08297e-18
C2_519 san:69 sao:637 1.54295e-20
C2_520 san:69 saon:59 5.71828e-21
C2_521 san:69 vss:60 8.16025e-21
C2_522 san:69 vss:61 2.46196e-21
C2_523 san:69 vss:64 1.09363e-19
C2_524 san:69 net28:702 7.5407e-21
C2_525 san:69 sao:66 1.98427e-18
C2_526 san:69 net28:703 2.75062e-20
C2_527 san:69 saon:70 1.74647e-18
C2_528 san:69 saon:75 8.70065e-20
C2_529 san:69 vss:78 1.13734e-21
C2_530 san:69 sao:80 5.7178e-21
C2_531 san:69 saon:83 2.10386e-19
C2_532 san:69 vss:45 3.50871e-20
C2_533 san:69 vss:46 1.98751e-20
C2_534 san:69 sao:49 9.40085e-20
C2_535 san:69 saon:51 1.92299e-20
Cg2_536 san:69 0 6.28475e-19
C2_537 san:82 saon:266 5.03619e-21
C2_538 san:82 net29:54 3.40885e-20
C2_539 san:82 vss:64 8.96854e-20
C2_540 san:82 sao:66 1.03397e-18
C2_541 san:82 saon:70 2.14559e-19
C2_542 san:82 saon:75 2.10172e-20
C2_543 san:82 sao:80 6.92026e-20
C2_544 san:82 saon:83 1.0139e-18
Cg2_545 san:82 0 7.9881e-19
C2_546 san:52 sao:637 2.65353e-19
C2_547 san:52 saon:266 6.50377e-19
C2_548 san:52 net29:54 1.86431e-19
C2_549 san:52 net29:748 2.52615e-19
C2_550 san:52 vss:61 8.69074e-20
C2_551 san:52 vss:64 7.56832e-21
C2_552 san:52 sao:383 2.83556e-20
C2_553 san:52 net28:702 4.46018e-19
C2_554 san:52 sao:66 2.02289e-19
C2_555 san:52 net28:703 1.8221e-18
C2_556 san:52 saon:70 1.84718e-19
C2_557 san:52 saon:75 1.74735e-20
C2_558 san:52 net28:711 3.27103e-19
C2_559 san:52 sao:80 2.61497e-20
C2_560 san:52 saon:83 1.54164e-19
C2_561 san:52 vss:242 6.03619e-20
C2_562 san:52 net29:734 3.19059e-19
C2_563 san:52 vss:46 6.04864e-19
C2_564 san:52 net29:736 5.77474e-19
C2_565 san:52 sao:49 3.10367e-19
C2_566 san:52 saon:51 5.52054e-20
C2_567 san:284 net29:54 1.04992e-18
C2_568 san:284 net28:703 6.57379e-18
Cg2_569 san:284 0 5.00778e-19
C2_570 san:287 vss:60 1.10202e-21
C2_571 san:287 vss:61 7.76337e-21
C2_572 san:287 net28:703 6.11501e-18
C2_573 san:287 net29:736 4.77076e-18
C2_574 san:287 saon:266 4.71515e-21
Cg2_575 san:287 0 2.00201e-18
C2_576 san:293 saon:272 7.55238e-18
C2_577 san:293 net28:703 3.66148e-19
C2_578 san:293 sao:80 2.83285e-20
C2_579 san:293 vss:248 1.06618e-19
C2_580 san:293 vss:100 1.63647e-18
C2_581 san:293 saon:51 3.87673e-19
Cg2_582 san:293 0 5.86507e-19
C2_583 san:281 vss:111 1.30305e-18
C2_584 san:281 net28:703 3.65477e-19
C2_585 san:281 vss:236 5.25079e-20
C2_586 san:281 vss:470 5.49795e-20
C2_587 san:281 saon:260 1.81621e-18
Cg2_588 san:281 0 3.42056e-19
R2_571 san:F25 san:290 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.1980 $urx=0.1335 $ury=0.2260 $dir=1
R2_572 san:F25 san:289 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.1700 $urx=0.1335 $ury=0.1980 $dir=1
R2_573 san:290 san:289 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.8740 $lly=0.1700 $urx=25.1260 $ury=0.2260
R2_574 san:290 san:295 26.4348 $l=0.0570 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2260 $urx=0.1335 $ury=0.2830 $dir=1
R2_575 san:F28 san:283 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.0260 $urx=0.1335 $ury=0.0720 $dir=1
R2_576 san:F28 san:284 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.0720 $urx=0.1335 $ury=0.1180 $dir=1
R2_577 san:283 san:284 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.8740 $lly=0.0260 $urx=25.1260 $ury=0.1180
R2_578 san:283 san:903 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0260 $dir=1
R2_579 san:F93 san:900 98.6564 $l=0.2255 $w=0.0140 $lvl=19 $llx=0.0980 $lly=0.1695 $urx=0.1120 $ury=0.3950 $dir=1
R2_580 san:F93 san:91 0.001 $l=0 $w=10.0000 $lvl=19
R2_581 san:F93 san:F5 3.06251 $l=0.0070 $w=0.0140 $lvl=19 $llx=0.0980 $lly=0.1625 $urx=0.1120 $ury=0.1695 $dir=1
R2_582 san:F5 san:230 8.53127 $l=0.0195 $w=0.0140 $lvl=19 $llx=0.0980 $lly=0.1430 $urx=0.1120 $ury=0.1625 $dir=1
R2_583 san:F5 san:90 0.001 $l=0 $w=10.0000 $lvl=19
R2_584 san:230 san:89 49.8751 $l=0.1140 $w=0.0140 $lvl=19 $llx=0.0980 $lly=0.0290 $urx=0.1120 $ury=0.1430 $dir=1
R2_585 san:230 san:214 47.1342 $a=0.00019600 $lvl=39 $llx=0.0980 $lly=0.1360 $urx=0.1120 $ury=0.1500
R2_586 san:214 san:215 47.1342 $a=0.00019600 $lvl=38 $llx=0.0980 $lly=0.1360 $urx=0.1120 $ury=0.1500
R2_587 san:214 san:82 16.7873 $l=0.0315 $w=0.0140 $lvl=17 $llx=0.0735 $lly=0.1360 $urx=0.1050 $ury=0.1500 $dir=0
R2_588 san:214 san:899 10.9251 $l=0.0205 $w=0.0140 $lvl=17 $llx=0.1050 $lly=0.1360 $urx=0.1255 $ury=0.1500 $dir=0
R2_589 san:215 san:69 12.4688 $l=0.0285 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.1145 $urx=0.1120 $ury=0.1430 $dir=1
R2_590 san:215 san:188 0.437501 $l=0.0010 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.1430 $urx=0.1120 $ury=0.1440 $dir=1
R2_591 san:188 san:189 54.9899 $a=0.00016800 $lvl=37 $llx=0.0980 $lly=0.1380 $urx=0.1120 $ury=0.1500
R2_592 san:188 san:898 5.90626 $l=0.0135 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.1440 $urx=0.1120 $ury=0.1575 $dir=1
R2_593 san:189 san:52 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0925 $lly=0.1380 $urx=0.1050 $ury=0.1500 $dir=0
R2_594 san:189 san:130 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.1380 $urx=0.1260 $ury=0.1500 $dir=0
R2_595 san:130 san:131 31.94 $a=0.00018000 $lvl=35 $llx=0.1185 $lly=0.1380 $urx=0.1335 $ury=0.1500
R2_596 san:130 san:897 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.1260 $lly=0.1380 $urx=0.1380 $ury=0.1500 $dir=0
R2_597 san:131 san:286 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1180 $urx=0.1335 $ury=0.1440 $dir=1
R2_598 san:131 san:285 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1180 $urx=0.1335 $ury=0.1440 $dir=1
R2_599 san:131 san:284 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.1180 $urx=0.1335 $ury=0.1440 $dir=1
R2_600 san:131 san:289 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.1440 $urx=0.1335 $ury=0.1700 $dir=1
R2_601 san:131 san:287 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1440 $urx=0.1335 $ury=0.1700 $dir=1
R2_602 san:131 san:288 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1440 $urx=0.1335 $ury=0.1700 $dir=1
R2_603 san:286 san:281 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0260 $urx=0.1335 $ury=0.1180 $dir=1
R2_604 san:285 san:282 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0260 $urx=0.1335 $ury=0.1180 $dir=1
R2_605 san:287 san:292 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1700 $urx=0.1335 $ury=0.2260 $dir=1
R2_606 san:292 san:293 26.4348 $l=0.0570 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2260 $urx=0.1335 $ury=0.2830 $dir=1
R2_607 san:288 san:291 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1700 $urx=0.1335 $ury=0.2260 $dir=1
R2_608 san:291 san:294 26.4348 $l=0.0570 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2260 $urx=0.1335 $ury=0.2830 $dir=1
R2_609 san:281 san:901 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0260 $dir=1
R2_610 san:282 san:902 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0260 $dir=1

*|NET prechn 0.000155964PF
*|I (prechn:F49 MM1 GATE I 7.5e-19 0.2520 0.3710) // $llx=0.2520 $lly=0.3710 $urx=0.2520 $ury=0.3710 $lvl=9
*|I (prechn:F55 MM7 GATE I 7.5e-19 0.2100 0.3710) // $llx=0.2100 $lly=0.3710 $urx=0.2100 $ury=0.3710 $lvl=9
*|I (prechn:F58 MM6 GATE I 7.5e-19 0.1680 0.3710) // $llx=0.1680 $lly=0.3710 $urx=0.1680 $ury=0.3710 $lvl=9
*|I (prechn:F61 MM3 GATE I 7.5e-19 0.1260 0.3710) // $llx=0.1260 $lly=0.3710 $urx=0.1260 $ury=0.3710 $lvl=9
*|P (prechn_1 B 0 0.1550 0.3600) // $llx=0.1550 $lly=0.3600 $urx=0.1550 $ury=0.3600 $lvl=20
*|P (prechn B 0 0.1480 0.3530) // $llx=0.1480 $lly=0.3530 $urx=0.1480 $ury=0.3530 $lvl=20
Rxprechn prechn prechn:F4 0.001
Rxprechn_1 prechn_1 prechn:F92 0.001
C3_589 prechn:371 saon:810 3.6687e-18
C3_590 prechn:371 saon:56 6.81778e-19
C3_591 prechn:347 saon:56 5.82461e-19
C3_592 prechn:323 sao:679 3.62243e-18
C3_593 prechn:323 vdd:113 6.09904e-34
C3_594 prechn:323 vss:100 2.84622e-34
C3_595 prechn:323 sao:50 5.82461e-19
C3_596 prechn:299 vdd:563 3.5306e-18
C3_597 prechn:299 sao:50 6.81881e-19
C3_598 prechn:299 san:293 1.09077e-21
C3_599 prechn:84 vdd:65 1.18655e-20
C3_600 prechn:84 sao:66 1.71676e-19
C3_601 prechn:84 saon:75 7.01534e-20
C3_602 prechn:84 vdd:79 9.16903e-21
C3_603 prechn:84 sao:80 8.46878e-20
C3_604 prechn:84 san:89 6.64839e-19
C3_605 prechn:84 sao:679 5.39591e-21
C3_606 prechn:84 sao:50 2.01526e-19
Cg3_607 prechn:84 0 1.30858e-20
C3_608 prechn:92 sao:66 1.18762e-19
C3_609 prechn:92 san:69 1.20978e-19
C3_610 prechn:92 san:281 1.31044e-20
C3_611 prechn:92 saon:70 1.92444e-19
C3_612 prechn:92 saon:75 1.30291e-19
C3_613 prechn:92 sao:80 1.3213e-18
C3_614 prechn:92 san:82 5.77316e-19
C3_615 prechn:92 saon:83 1.63673e-18
C3_616 prechn:92 vdd:563 1.07298e-20
C3_617 prechn:92 san:89 1.08082e-17
C3_618 prechn:92 sao:677 3.07327e-20
C3_619 prechn:92 sao:679 7.33233e-20
C3_620 prechn:92 vdd:99 1.58311e-20
C3_621 prechn:92 vss:470 2.0271e-20
C3_622 prechn:92 vss:100 1.66975e-20
C3_623 prechn:92 saon:260 1.05568e-20
C3_624 prechn:92 sao:50 2.29148e-20
Cg3_625 prechn:92 0 2.55681e-18
C3_626 prechn:72 sao:58 1.79455e-20
C3_627 prechn:72 vdd:65 1.86827e-21
C3_628 prechn:72 sao:66 1.24914e-19
C3_629 prechn:72 saon:810 3.36059e-20
C3_630 prechn:72 saon:70 2.97333e-19
C3_631 prechn:72 sao:74 2.43022e-19
C3_632 prechn:72 saon:75 2.26409e-19
C3_633 prechn:72 vdd:79 1.89704e-21
C3_634 prechn:72 sao:80 1.79037e-20
C3_635 prechn:72 san:89 5.15884e-20
C3_636 prechn:72 sao:679 1.1202e-19
C3_637 prechn:72 vss:100 1.207e-20
C3_638 prechn:72 saon:51 3.76939e-20
Cg3_639 prechn:72 0 4.25021e-19
C3_640 prechn:53 vss:480 2.46804e-20
C3_641 prechn:53 saon:56 7.9165e-19
C3_642 prechn:53 sao:58 1.67419e-18
C3_643 prechn:53 saon:272 1.91711e-19
C3_644 prechn:53 vdd:62 3.14925e-19
C3_645 prechn:53 net23:F57 5.92502e-19
C3_646 prechn:53 sao:66 9.73565e-20
C3_647 prechn:53 saon:808 3.70281e-19
C3_648 prechn:53 saon:810 1.36103e-18
C3_649 prechn:53 saon:70 4.68271e-19
C3_650 prechn:53 sao:389 1.91711e-19
C3_651 prechn:53 sao:74 3.33126e-19
C3_652 prechn:53 saon:75 2.36684e-19
C3_653 prechn:53 sao:80 1.31848e-20
C3_654 prechn:53 san:293 8.11116e-20
C3_655 prechn:53 vdd:561 1.62307e-19
C3_656 prechn:53 vdd:563 7.84145e-19
C3_657 prechn:53 sao:677 3.30775e-19
C3_658 prechn:53 vdd:572 3.36479e-19
C3_659 prechn:53 sao:679 1.3624e-18
C3_660 prechn:53 vdd:574 7.84836e-19
C3_661 prechn:53 vss:470 6.5163e-20
C3_662 prechn:53 vdd:47 3.14863e-19
C3_663 prechn:53 sao:50 7.94313e-19
C3_664 prechn:53 saon:51 1.66167e-18
C3_665 prechn:53 san:52 4.68803e-20
C3_666 prechn:368 sao:58 2.18989e-19
C3_667 prechn:368 saon:810 5.28786e-18
C3_668 prechn:368 sao:389 2.0149e-18
C3_669 prechn:368 vdd:413 1.89067e-21
C3_670 prechn:368 vdd:574 4.52448e-18
C3_671 prechn:368 vss:100 1.57148e-18
Cg3_672 prechn:368 0 5.37274e-19
C3_673 prechn:374 vdd:113 1.78496e-18
C3_674 prechn:374 vdd:419 3.0075e-20
C3_675 prechn:374 sao:395 9.46202e-19
C3_676 prechn:374 saon:56 4.71147e-19
C3_677 prechn:374 saon:75 9.27681e-21
C3_678 prechn:374 vdd:574 3.32763e-18
C3_679 prechn:374 saon:810 1.51377e-18
Cg3_680 prechn:374 0 5.78755e-19
C3_681 prechn:344 vss:100 1.50444e-18
C3_682 prechn:344 sao:679 3.54843e-20
C3_683 prechn:344 sao:389 4.83055e-21
C3_684 prechn:344 saon:810 4.47897e-18
C3_685 prechn:344 sao:58 1.05034e-20
Cg3_686 prechn:344 0 4.75388e-19
C3_687 prechn:350 vdd:113 1.76375e-18
C3_688 prechn:350 sao:395 3.0075e-20
C3_689 prechn:350 sao:66 1.18518e-21
C3_690 prechn:350 saon:75 1.22595e-21
C3_691 prechn:350 vdd:574 9.94445e-20
C3_692 prechn:350 sao:679 2.40249e-20
C3_693 prechn:350 saon:810 7.90247e-19
Cg3_694 prechn:350 0 5.55013e-19
C3_695 prechn:320 saon:51 1.05034e-20
C3_696 prechn:320 vss:100 1.50444e-18
C3_697 prechn:320 sao:679 5.20188e-18
C3_698 prechn:320 saon:810 3.54843e-20
C3_699 prechn:320 saon:272 4.83055e-21
Cg3_700 prechn:320 0 4.75388e-19
C3_701 prechn:326 vdd:113 1.76305e-18
C3_702 prechn:326 saon:75 4.17413e-21
C3_703 prechn:326 vdd:563 9.94445e-20
C3_704 prechn:326 sao:679 1.49319e-18
C3_705 prechn:326 saon:810 3.0273e-20
C3_706 prechn:326 saon:278 3.0075e-20
Cg3_707 prechn:326 0 5.54555e-19
C3_708 prechn:296 saon:51 2.19058e-19
C3_709 prechn:296 vss:100 1.55581e-18
C3_710 prechn:296 sao:679 4.51766e-18
C3_711 prechn:296 vdd:563 5.27058e-18
C3_712 prechn:296 san:290 1.09077e-21
C3_713 prechn:296 san:293 2.52994e-18
C3_714 prechn:296 saon:272 2.00786e-18
C3_715 prechn:296 vdd:251 1.89067e-21
Cg3_716 prechn:296 0 5.25993e-19
C3_717 prechn:302 vdd:113 1.78441e-18
C3_718 prechn:302 sao:50 4.71147e-19
C3_719 prechn:302 saon:75 3.11186e-21
C3_720 prechn:302 san:89 1.85249e-21
C3_721 prechn:302 vdd:563 4.02788e-18
C3_722 prechn:302 sao:679 7.97687e-19
C3_723 prechn:302 saon:278 9.40663e-19
C3_724 prechn:302 vdd:257 3.0075e-20
Cg3_725 prechn:302 0 5.78281e-19
R3_611 prechn:F49 prechn:371 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.2445 $lly=0.3710 $urx=0.2595 $ury=0.3960 $dir=1
R3_612 prechn:F49 prechn:370 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.2445 $lly=0.3460 $urx=0.2595 $ury=0.3710 $dir=1
R3_613 prechn:371 prechn:370 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.7480 $lly=0.3460 $urx=25.2520 $ury=0.3960
R3_614 prechn:371 prechn:376 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.3960 $urx=0.2595 $ury=0.4320 $dir=1
R3_615 prechn:F55 prechn:347 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.2025 $lly=0.3710 $urx=0.2175 $ury=0.3960 $dir=1
R3_616 prechn:F55 prechn:346 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.2025 $lly=0.3460 $urx=0.2175 $ury=0.3710 $dir=1
R3_617 prechn:347 prechn:346 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.7900 $lly=0.3460 $urx=25.2100 $ury=0.3960
R3_618 prechn:347 prechn:352 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.3960 $urx=0.2175 $ury=0.4320 $dir=1
R3_619 prechn:F58 prechn:323 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.1605 $lly=0.3710 $urx=0.1755 $ury=0.3960 $dir=1
R3_620 prechn:F58 prechn:322 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.1605 $lly=0.3460 $urx=0.1755 $ury=0.3710 $dir=1
R3_621 prechn:323 prechn:322 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.8320 $lly=0.3460 $urx=25.1680 $ury=0.3960
R3_622 prechn:323 prechn:328 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.3960 $urx=0.1755 $ury=0.4320 $dir=1
R3_623 prechn:F61 prechn:299 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.3710 $urx=0.1335 $ury=0.3960 $dir=1
R3_624 prechn:F61 prechn:298 3.86473 $l=0.0250 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.3460 $urx=0.1335 $ury=0.3710 $dir=1
R3_625 prechn:299 prechn:298 -11.5942 $l=0.0500 $w=50.0000 $lvl=9 $llx=-24.8740 $lly=0.3460 $urx=25.1260 $ury=0.3960
R3_626 prechn:299 prechn:304 16.6957 $l=0.0360 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.3960 $urx=0.1335 $ury=0.4320 $dir=1
R3_627 prechn:F92 prechn:913 15.3125 $l=0.0350 $w=0.0140 $lvl=19 $llx=0.1480 $lly=0.3600 $urx=0.1620 $ury=0.3950 $dir=1
R3_628 prechn:F92 prechn:94 0.001 $l=0 $w=10.0000 $lvl=19
R3_629 prechn:F92 prechn:F4 3.06251 $l=0.0070 $w=0.0140 $lvl=19 $llx=0.1480 $lly=0.3530 $urx=0.1620 $ury=0.3600 $dir=1
R3_630 prechn:F4 prechn:93 0.001 $l=0 $w=10.0000 $lvl=19
R3_631 prechn:F4 prechn:232 12.25 $l=0.0280 $w=0.0140 $lvl=19 $llx=0.1480 $lly=0.3250 $urx=0.1620 $ury=0.3530 $dir=1
R3_632 prechn:232 prechn:233 47.1342 $a=0.00019600 $lvl=39 $llx=0.1480 $lly=0.3180 $urx=0.1620 $ury=0.3320
R3_633 prechn:232 prechn:92 132.563 $l=0.3030 $w=0.0140 $lvl=19 $llx=0.1480 $lly=0.0220 $urx=0.1620 $ury=0.3250 $dir=1
R3_634 prechn:233 prechn:84 9.59274 $l=0.0180 $w=0.0140 $lvl=17 $llx=0.1370 $lly=0.3180 $urx=0.1550 $ury=0.3320 $dir=0
R3_635 prechn:233 prechn:220 18.1196 $l=0.0340 $w=0.0140 $lvl=17 $llx=0.1550 $lly=0.3180 $urx=0.1890 $ury=0.3320 $dir=0
R3_636 prechn:220 prechn:221 47.1342 $a=0.00019600 $lvl=38 $llx=0.1820 $lly=0.3180 $urx=0.1960 $ury=0.3320
R3_637 prechn:220 prechn:912 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.1890 $lly=0.3180 $urx=0.2000 $ury=0.3320 $dir=0
R3_638 prechn:221 prechn:911 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.3250 $urx=0.1960 $ury=0.3360 $dir=1
R3_639 prechn:221 prechn:194 5.68751 $l=0.0130 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.3120 $urx=0.1960 $ury=0.3250 $dir=1
R3_640 prechn:194 prechn:195 54.9899 $a=0.00016800 $lvl=37 $llx=0.1820 $lly=0.3060 $urx=0.1960 $ury=0.3180
R3_641 prechn:194 prechn:72 7.00001 $l=0.0160 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.2960 $urx=0.1960 $ury=0.3120 $dir=1
R3_642 prechn:195 prechn:140 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1890 $lly=0.3060 $urx=0.2100 $ury=0.3180 $dir=0
R3_643 prechn:195 prechn:136 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.3060 $urx=0.1890 $ury=0.3180 $dir=0
R3_644 prechn:144 prechn:145 31.94 $a=0.00018000 $lvl=35 $llx=0.2445 $lly=0.3060 $urx=0.2595 $ury=0.3180
R3_645 prechn:144 prechn:910 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.2520 $lly=0.3060 $urx=0.2640 $ury=0.3180 $dir=0
R3_646 prechn:144 prechn:140 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.2100 $lly=0.3060 $urx=0.2520 $ury=0.3180 $dir=0
R3_647 prechn:145 prechn:923 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2930 $urx=0.2595 $ury=0.3120 $dir=1
R3_648 prechn:145 prechn:924 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2930 $urx=0.2595 $ury=0.3120 $dir=1
R3_649 prechn:145 prechn:925 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.2930 $urx=0.2595 $ury=0.3120 $dir=1
R3_650 prechn:145 prechn:370 15.7681 $l=0.0340 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.3120 $urx=0.2595 $ury=0.3460 $dir=1
R3_651 prechn:145 prechn:368 15.7681 $l=0.0340 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.3120 $urx=0.2595 $ury=0.3460 $dir=1
R3_652 prechn:145 prechn:369 15.7681 $l=0.0340 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.3120 $urx=0.2595 $ury=0.3460 $dir=1
R3_653 prechn:140 prechn:141 31.94 $a=0.00018000 $lvl=35 $llx=0.2025 $lly=0.3060 $urx=0.2175 $ury=0.3180
R3_654 prechn:141 prechn:920 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.2930 $urx=0.2175 $ury=0.3120 $dir=1
R3_655 prechn:141 prechn:921 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.2930 $urx=0.2175 $ury=0.3120 $dir=1
R3_656 prechn:141 prechn:922 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.2930 $urx=0.2175 $ury=0.3120 $dir=1
R3_657 prechn:141 prechn:346 15.7681 $l=0.0340 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.3120 $urx=0.2175 $ury=0.3460 $dir=1
R3_658 prechn:141 prechn:344 15.7681 $l=0.0340 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.3120 $urx=0.2175 $ury=0.3460 $dir=1
R3_659 prechn:141 prechn:345 15.7681 $l=0.0340 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.3120 $urx=0.2175 $ury=0.3460 $dir=1
R3_660 prechn:136 prechn:137 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.3060 $urx=0.1755 $ury=0.3180
R3_661 prechn:136 prechn:132 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.1260 $lly=0.3060 $urx=0.1680 $ury=0.3180 $dir=0
R3_662 prechn:137 prechn:917 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2930 $urx=0.1755 $ury=0.3120 $dir=1
R3_663 prechn:137 prechn:918 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2930 $urx=0.1755 $ury=0.3120 $dir=1
R3_664 prechn:137 prechn:919 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2930 $urx=0.1755 $ury=0.3120 $dir=1
R3_665 prechn:137 prechn:322 15.7681 $l=0.0340 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.3120 $urx=0.1755 $ury=0.3460 $dir=1
R3_666 prechn:137 prechn:320 15.7681 $l=0.0340 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.3120 $urx=0.1755 $ury=0.3460 $dir=1
R3_667 prechn:137 prechn:321 15.7681 $l=0.0340 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3120 $urx=0.1755 $ury=0.3460 $dir=1
R3_668 prechn:132 prechn:133 31.94 $a=0.00018000 $lvl=35 $llx=0.1185 $lly=0.3060 $urx=0.1335 $ury=0.3180
R3_669 prechn:132 prechn:53 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.1140 $lly=0.3060 $urx=0.1260 $ury=0.3180 $dir=0
R3_670 prechn:133 prechn:914 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2930 $urx=0.1335 $ury=0.3120 $dir=1
R3_671 prechn:133 prechn:915 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2930 $urx=0.1335 $ury=0.3120 $dir=1
R3_672 prechn:133 prechn:916 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2930 $urx=0.1335 $ury=0.3120 $dir=1
R3_673 prechn:133 prechn:298 15.7681 $l=0.0340 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.3120 $urx=0.1335 $ury=0.3460 $dir=1
R3_674 prechn:133 prechn:296 15.7681 $l=0.0340 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3120 $urx=0.1335 $ury=0.3460 $dir=1
R3_675 prechn:133 prechn:297 15.7681 $l=0.0340 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3120 $urx=0.1335 $ury=0.3460 $dir=1
R3_676 prechn:368 prechn:373 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.3460 $urx=0.2595 $ury=0.3960 $dir=1
R3_677 prechn:373 prechn:374 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.3960 $urx=0.2595 $ury=0.4320 $dir=1
R3_678 prechn:369 prechn:372 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.3460 $urx=0.2595 $ury=0.3960 $dir=1
R3_679 prechn:372 prechn:375 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.3960 $urx=0.2595 $ury=0.4320 $dir=1
R3_680 prechn:344 prechn:349 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.3460 $urx=0.2175 $ury=0.3960 $dir=1
R3_681 prechn:349 prechn:350 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.3960 $urx=0.2175 $ury=0.4320 $dir=1
R3_682 prechn:345 prechn:348 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.3460 $urx=0.2175 $ury=0.3960 $dir=1
R3_683 prechn:348 prechn:351 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.3960 $urx=0.2175 $ury=0.4320 $dir=1
R3_684 prechn:320 prechn:325 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.3460 $urx=0.1755 $ury=0.3960 $dir=1
R3_685 prechn:325 prechn:326 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.3960 $urx=0.1755 $ury=0.4320 $dir=1
R3_686 prechn:321 prechn:324 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3460 $urx=0.1755 $ury=0.3960 $dir=1
R3_687 prechn:324 prechn:327 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3960 $urx=0.1755 $ury=0.4320 $dir=1
R3_688 prechn:296 prechn:301 23.1884 $l=0.0500 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3460 $urx=0.1335 $ury=0.3960 $dir=1
R3_689 prechn:301 prechn:302 16.6957 $l=0.0360 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3960 $urx=0.1335 $ury=0.4320 $dir=1
R3_690 prechn:297 prechn:300 23.1884 $l=0.0500 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3460 $urx=0.1335 $ury=0.3960 $dir=1
R3_691 prechn:300 prechn:303 16.6957 $l=0.0360 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3960 $urx=0.1335 $ury=0.4320 $dir=1

*|NET sae 0.000154761PF
*|I (sae:F82 MM10@4 GATE I 8.4e-19 0.2100 0.1980) // $llx=0.2100 $lly=0.1980 $urx=0.2100 $ury=0.1980 $lvl=8
*|I (sae:F85 MM10 GATE I 1.38e-18 0.2100 0.0720) // $llx=0.2100 $lly=0.0720 $urx=0.2100 $ury=0.0720 $lvl=8
*|I (sae:F88 MM10@2 GATE I 8.4e-19 0.1680 0.1980) // $llx=0.1680 $lly=0.1980 $urx=0.1680 $ury=0.1980 $lvl=8
*|I (sae:F22 MM10@3 GATE I 1.38e-18 0.1680 0.0720) // $llx=0.1680 $lly=0.0720 $urx=0.1680 $ury=0.0720 $lvl=8
*|P (sae_1 B 0 0.1890 0.2575) // $llx=0.1890 $lly=0.2575 $urx=0.1890 $ury=0.2575 $lvl=20
*|P (sae B 0 0.1820 0.2505) // $llx=0.1820 $lly=0.2505 $urx=0.1820 $ury=0.2505 $lvl=20
Rxsae sae sae:F6 0.001
Rxsae_1 sae_1 sae:F94 0.001
C4_726 sae:95 net29:54 3.57692e-19
C4_727 sae:95 prechn:326 1.63565e-21
C4_728 sae:95 net23:F57 8.08885e-20
C4_729 sae:95 san:69 3.03157e-20
C4_730 sae:95 san:281 7.16357e-22
C4_731 sae:95 prechn:72 1.80031e-19
C4_732 sae:95 saon:75 9.81251e-19
C4_733 sae:95 vss:78 1.24302e-19
C4_734 sae:95 vdd:79 6.99102e-20
C4_735 sae:95 san:82 1.28208e-19
C4_736 sae:95 saon:83 1.56982e-18
C4_737 sae:95 prechn:84 1.87175e-18
C4_738 sae:95 prechn:350 2.98211e-21
C4_739 sae:95 san:89 1.48782e-18
C4_740 sae:95 prechn:92 1.89599e-17
C4_741 sae:95 vss:468 1.05284e-19
C4_742 sae:95 vss:470 8.67003e-20
Cg4_743 sae:95 0 7.32928e-18
C4_744 sae:71 prechn:53 1.10648e-19
C4_745 sae:71 net29:54 1.893e-19
C4_746 sae:71 vss:480 3.5098e-19
C4_747 sae:71 san:69 2.8446e-19
C4_748 sae:71 saon:70 9.68921e-19
C4_749 sae:71 prechn:72 1.69055e-18
C4_750 sae:71 net29:763 6.1734e-20
C4_751 sae:71 saon:75 7.50161e-20
C4_752 sae:71 san:82 8.90233e-20
C4_753 sae:71 saon:83 1.31909e-18
C4_754 sae:71 prechn:84 6.56979e-20
C4_755 sae:71 san:89 2.05889e-20
C4_756 sae:71 prechn:92 2.49155e-20
C4_757 sae:71 vss:470 2.52822e-19
C4_758 sae:71 vss:100 3.01749e-21
C4_759 sae:71 net29:736 3.86468e-19
C4_760 sae:71 saon:51 5.00675e-20
C4_761 sae:71 san:52 2.5661e-19
Cg4_762 sae:71 0 2.61974e-18
C4_763 sae:85 net29:54 5.01867e-20
C4_764 sae:85 san:69 5.77867e-20
C4_765 sae:85 saon:70 2.46597e-20
C4_766 sae:85 saon:75 3.42312e-20
C4_767 sae:85 san:82 3.05705e-19
C4_768 sae:85 saon:83 3.24087e-18
C4_769 sae:85 san:89 9.21649e-20
C4_770 sae:85 prechn:92 9.13501e-19
C4_771 sae:85 vdd:99 2.4755e-21
Cg4_772 sae:85 0 4.64938e-19
C4_773 sae:341 prechn:53 1.13129e-19
C4_774 sae:341 prechn:344 2.49718e-18
C4_775 sae:341 san:293 3.62445e-20
C4_776 sae:341 prechn:347 1.09077e-21
C4_777 sae:341 vss:470 3.45032e-19
C4_778 sae:341 vss:100 1.61568e-18
Cg4_779 sae:341 0 6.35975e-19
C4_780 sae:338 vdd:99 4.74865e-19
C4_781 sae:338 saon:83 1.88857e-20
C4_782 sae:338 vss:470 4.04316e-18
C4_783 sae:338 prechn:344 1.09077e-21
C4_784 sae:317 prechn:53 1.14982e-19
C4_785 sae:317 prechn:320 2.49718e-18
C4_786 sae:317 prechn:323 1.09077e-21
C4_787 sae:317 saon:272 1.09619e-19
C4_788 sae:317 san:293 7.51117e-18
C4_789 sae:317 prechn:92 5.7597e-22
C4_790 sae:317 vss:100 1.63599e-18
C4_791 sae:317 net29:736 3.61457e-19
C4_792 sae:317 saon:51 2.91202e-20
Cg4_793 sae:317 0 5.96397e-19
C4_794 sae:314 vdd:99 4.74865e-19
C4_795 sae:314 saon:83 9.44285e-21
C4_796 sae:314 prechn:92 1.43992e-21
C4_797 sae:314 vss:100 1.93136e-34
C4_798 sae:314 net29:736 4.04832e-18
C4_799 sae:314 prechn:320 1.09077e-21
C4_800 sae:55 prechn:53 2.17991e-18
C4_801 sae:55 net29:54 9.20771e-20
C4_802 sae:55 prechn:320 1.08445e-19
C4_803 sae:55 saon:56 3.68217e-20
C4_804 sae:55 vss:480 4.78617e-19
C4_805 sae:55 net29:748 2.80016e-19
C4_806 sae:55 saon:272 1.29428e-19
C4_807 sae:55 net23:F57 5.77924e-20
C4_808 sae:55 saon:808 1.51651e-20
C4_809 sae:55 saon:810 1.72865e-19
C4_810 sae:55 saon:70 2.48216e-19
C4_811 sae:55 prechn:72 1.40518e-19
C4_812 sae:55 net29:763 7.58206e-20
C4_813 sae:55 prechn:344 1.08445e-19
C4_814 sae:55 san:293 6.9931e-19
C4_815 sae:55 saon:83 1.62012e-20
C4_816 sae:55 net29:775 1.9821e-20
C4_817 sae:55 vss:248 6.75539e-20
C4_818 sae:55 vss:468 5.00294e-20
C4_819 sae:55 net29:734 1.41975e-20
C4_820 sae:55 vss:470 3.52236e-19
C4_821 sae:55 net29:736 1.14372e-19
C4_822 sae:55 prechn:368 6.92725e-21
Cg4_823 sae:55 0 3.02075e-19
C4_824 sae:335 vdd:99 1.57931e-18
C4_825 sae:335 net29:54 2.51634e-19
C4_826 sae:335 vss:60 1.0989e-20
C4_827 sae:335 vss:61 7.69228e-20
C4_828 sae:335 vss:470 6.4192e-18
C4_829 sae:335 net29:763 4.98842e-18
Cg4_830 sae:335 0 4.81442e-19
C4_831 sae:332 vdd:99 5.00778e-19
C4_832 sae:332 net29:54 6.81511e-19
C4_833 sae:332 vss:470 6.57962e-18
C4_834 sae:329 vss:111 1.28391e-18
C4_835 sae:329 net29:54 3.50637e-19
C4_836 sae:329 vss:470 2.44961e-18
Cg4_837 sae:329 0 3.87342e-19
C4_838 sae:311 net29:54 2.5223e-19
C4_839 sae:311 vss:60 3.54852e-21
C4_840 sae:311 vss:61 2.48396e-20
C4_841 sae:311 san:287 4.66695e-21
C4_842 sae:311 prechn:92 4.60776e-21
C4_843 sae:311 vss:470 4.97214e-18
C4_844 sae:311 vdd:99 1.6141e-18
C4_845 sae:311 net29:736 6.40631e-18
C4_846 sae:311 san:52 2.67919e-20
Cg4_847 sae:311 0 5.04042e-19
C4_848 sae:308 vss:111 8.00499e-34
C4_849 sae:308 vdd:99 5.00778e-19
C4_850 sae:308 net29:54 6.82072e-19
C4_851 sae:308 prechn:92 1.70119e-20
C4_852 sae:308 net29:736 6.61931e-18
C4_853 sae:305 net29:54 3.50637e-19
C4_854 sae:305 vss:111 1.29211e-18
C4_855 sae:305 san:281 1.80144e-18
C4_856 sae:305 prechn:92 5.37969e-20
C4_857 sae:305 vss:470 1.71325e-18
C4_858 sae:305 net29:736 3.6516e-19
C4_859 sae:305 saon:260 5.25079e-20
Cg4_860 sae:305 0 3.33336e-19
R4_692 sae:F82 sae:337 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.2025 $lly=0.1700 $urx=0.2175 $ury=0.1980 $dir=1
R4_693 sae:F82 sae:338 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.2025 $lly=0.1980 $urx=0.2175 $ury=0.2260 $dir=1
R4_694 sae:337 sae:338 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.7900 $lly=0.1700 $urx=25.2100 $ury=0.2260
R4_695 sae:337 sae:332 24.1159 $l=0.0520 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.1180 $urx=0.2175 $ury=0.1700 $dir=1
R4_696 sae:F85 sae:331 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.2025 $lly=0.0260 $urx=0.2175 $ury=0.0720 $dir=1
R4_697 sae:F85 sae:332 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.2025 $lly=0.0720 $urx=0.2175 $ury=0.1180 $dir=1
R4_698 sae:331 sae:332 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.7900 $lly=0.0260 $urx=25.2100 $ury=0.1180
R4_699 sae:331 sae:941 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.0050 $urx=0.2175 $ury=0.0260 $dir=1
R4_700 sae:F88 sae:313 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.1700 $urx=0.1755 $ury=0.1980 $dir=1
R4_701 sae:F88 sae:314 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.1980 $urx=0.1755 $ury=0.2260 $dir=1
R4_702 sae:313 sae:314 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.8320 $lly=0.1700 $urx=25.1680 $ury=0.2260
R4_703 sae:313 sae:308 24.1159 $l=0.0520 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.1180 $urx=0.1755 $ury=0.1700 $dir=1
R4_704 sae:F22 sae:307 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.0260 $urx=0.1755 $ury=0.0720 $dir=1
R4_705 sae:F22 sae:308 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.0720 $urx=0.1755 $ury=0.1180 $dir=1
R4_706 sae:307 sae:308 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.8320 $lly=0.0260 $urx=25.1680 $ury=0.1180
R4_707 sae:307 sae:938 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0260 $dir=1
R4_708 sae:F94 sae:935 60.1564 $l=0.1375 $w=0.0140 $lvl=19 $llx=0.1820 $lly=0.2575 $urx=0.1960 $ury=0.3950 $dir=1
R4_709 sae:F94 sae:97 0.001 $l=0 $w=10.0000 $lvl=19
R4_710 sae:F94 sae:F6 3.06251 $l=0.0070 $w=0.0140 $lvl=19 $llx=0.1820 $lly=0.2505 $urx=0.1960 $ury=0.2575 $dir=1
R4_711 sae:F6 sae:234 37.8438 $l=0.0865 $w=0.0140 $lvl=19 $llx=0.1820 $lly=0.1640 $urx=0.1960 $ury=0.2505 $dir=1
R4_712 sae:F6 sae:96 0.001 $l=0 $w=10.0000 $lvl=19
R4_713 sae:234 sae:95 62.3439 $l=0.1425 $w=0.0140 $lvl=19 $llx=0.1820 $lly=0.0215 $urx=0.1960 $ury=0.1640 $dir=1
R4_714 sae:234 sae:218 47.1342 $a=0.00019600 $lvl=39 $llx=0.1820 $lly=0.1570 $urx=0.1960 $ury=0.1710
R4_715 sae:218 sae:219 47.1342 $a=0.00019600 $lvl=38 $llx=0.1820 $lly=0.1570 $urx=0.1960 $ury=0.1710
R4_716 sae:218 sae:85 11.7245 $l=0.0220 $w=0.0140 $lvl=17 $llx=0.1670 $lly=0.1570 $urx=0.1890 $ury=0.1710 $dir=0
R4_717 sae:218 sae:934 9.59274 $l=0.0180 $w=0.0140 $lvl=17 $llx=0.1890 $lly=0.1570 $urx=0.2070 $ury=0.1710 $dir=0
R4_718 sae:219 sae:71 7.43751 $l=0.0170 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.1470 $urx=0.1960 $ury=0.1640 $dir=1
R4_719 sae:219 sae:192 43.7501 $l=0.1000 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.1640 $urx=0.1960 $ury=0.2640 $dir=1
R4_720 sae:192 sae:193 54.9899 $a=0.00016800 $lvl=37 $llx=0.1820 $lly=0.2580 $urx=0.1960 $ury=0.2700
R4_721 sae:192 sae:933 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.2640 $urx=0.1960 $ury=0.2740 $dir=1
R4_722 sae:193 sae:138 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1890 $lly=0.2580 $urx=0.2100 $ury=0.2700 $dir=0
R4_723 sae:193 sae:134 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.2580 $urx=0.1890 $ury=0.2700 $dir=0
R4_724 sae:138 sae:139 31.94 $a=0.00018000 $lvl=35 $llx=0.2025 $lly=0.2580 $urx=0.2175 $ury=0.2700
R4_725 sae:138 sae:932 14.922 $l=0.0240 $w=0.0120 $lvl=13 $llx=0.2100 $lly=0.2580 $urx=0.2340 $ury=0.2700 $dir=0
R4_726 sae:139 sae:340 17.6232 $l=0.0380 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.2260 $urx=0.2175 $ury=0.2640 $dir=1
R4_727 sae:139 sae:341 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.2640 $urx=0.2175 $ury=0.2830 $dir=1
R4_728 sae:139 sae:339 17.6232 $l=0.0380 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.2260 $urx=0.2175 $ury=0.2640 $dir=1
R4_729 sae:139 sae:342 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.2640 $urx=0.2175 $ury=0.2830 $dir=1
R4_730 sae:139 sae:338 17.6232 $l=0.0380 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.2260 $urx=0.2175 $ury=0.2640 $dir=1
R4_731 sae:139 sae:343 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.2640 $urx=0.2175 $ury=0.2830 $dir=1
R4_732 sae:340 sae:335 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.1700 $urx=0.2175 $ury=0.2260 $dir=1
R4_733 sae:339 sae:336 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.1700 $urx=0.2175 $ury=0.2260 $dir=1
R4_734 sae:134 sae:135 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.2580 $urx=0.1755 $ury=0.2700
R4_735 sae:134 sae:55 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.1560 $lly=0.2580 $urx=0.1680 $ury=0.2700 $dir=0
R4_736 sae:135 sae:316 17.6232 $l=0.0380 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2260 $urx=0.1755 $ury=0.2640 $dir=1
R4_737 sae:135 sae:317 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2640 $urx=0.1755 $ury=0.2830 $dir=1
R4_738 sae:135 sae:315 17.6232 $l=0.0380 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2260 $urx=0.1755 $ury=0.2640 $dir=1
R4_739 sae:135 sae:318 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2640 $urx=0.1755 $ury=0.2830 $dir=1
R4_740 sae:135 sae:314 17.6232 $l=0.0380 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2260 $urx=0.1755 $ury=0.2640 $dir=1
R4_741 sae:135 sae:319 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2640 $urx=0.1755 $ury=0.2830 $dir=1
R4_742 sae:316 sae:311 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.1700 $urx=0.1755 $ury=0.2260 $dir=1
R4_743 sae:315 sae:312 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1700 $urx=0.1755 $ury=0.2260 $dir=1
R4_744 sae:335 sae:334 24.1159 $l=0.0520 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.1180 $urx=0.2175 $ury=0.1700 $dir=1
R4_745 sae:336 sae:333 24.1159 $l=0.0520 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.1180 $urx=0.2175 $ury=0.1700 $dir=1
R4_746 sae:333 sae:330 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0260 $urx=0.2175 $ury=0.1180 $dir=1
R4_747 sae:334 sae:329 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.0260 $urx=0.2175 $ury=0.1180 $dir=1
R4_748 sae:329 sae:939 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.0050 $urx=0.2175 $ury=0.0260 $dir=1
R4_749 sae:330 sae:940 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0050 $urx=0.2175 $ury=0.0260 $dir=1
R4_750 sae:311 sae:310 24.1159 $l=0.0520 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.1180 $urx=0.1755 $ury=0.1700 $dir=1
R4_751 sae:312 sae:309 24.1159 $l=0.0520 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1180 $urx=0.1755 $ury=0.1700 $dir=1
R4_752 sae:309 sae:306 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0260 $urx=0.1755 $ury=0.1180 $dir=1
R4_753 sae:310 sae:305 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0260 $urx=0.1755 $ury=0.1180 $dir=1
R4_754 sae:305 sae:936 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0260 $dir=1
R4_755 sae:306 sae:937 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0260 $dir=1

*|NET sa 0.000140614PF
*|I (sa:F76 MM8@2 GATE I 8.4e-19 0.2520 0.1980) // $llx=0.2520 $lly=0.1980 $urx=0.2520 $ury=0.1980 $lvl=8
*|I (sa:F79 MM8 GATE I 1.38e-18 0.2520 0.0720) // $llx=0.2520 $lly=0.0720 $urx=0.2520 $ury=0.0720 $lvl=8
*|P (sa_1 B 0 0.0770 0.1705) // $llx=0.0770 $lly=0.1705 $urx=0.0770 $ury=0.1705 $lvl=20
*|P (sa B 0 0.0700 0.1635) // $llx=0.0700 $lly=0.1635 $urx=0.0700 $ury=0.1635 $lvl=20
Rxsa sa sa:F7 0.001
Rxsa_1 sa_1 sa:F95 0.001
C1_861 sa:86 sao:637 1.45751e-19
C1_862 sa:86 net29:54 1.15414e-19
C1_863 sa:86 saon:266 5.88769e-21
C1_864 sa:86 saon:269 1.9199e-21
C1_865 sa:86 saon:272 1.58392e-20
C1_866 sa:86 saon:275 9.5995e-21
C1_867 sa:86 sao:66 2.0025e-18
C1_868 sa:86 saon:278 1.34259e-21
C1_869 sa:86 san:69 8.72762e-20
C1_870 sa:86 san:281 1.33404e-20
C1_871 sa:86 saon:70 9.93244e-20
C1_872 sa:86 sao:80 1.41946e-18
C1_873 sa:86 sao:664 2.97516e-21
C1_874 sa:86 san:82 1.76638e-18
C1_875 sa:86 saon:83 6.59315e-19
C1_876 sa:86 prechn:84 1.87378e-19
C1_877 sa:86 san:89 2.5164e-17
C1_878 sa:86 prechn:92 1.6266e-18
C1_879 sa:86 sae:305 7.37832e-22
C1_880 sa:86 saon:260 5.22535e-20
C1_881 sa:86 saon:263 3.36075e-20
C1_882 sa:86 sao:635 2.20049e-19
Cg1_883 sa:86 0 5.47156e-18
C1_884 sa:81 prechn:53 3.33345e-19
C1_885 sa:81 sae:55 2.2498e-19
C1_886 sa:81 saon:56 4.09e-20
C1_887 sa:81 saon:272 1.21408e-20
C1_888 sa:81 sao:66 1.50674e-18
C1_889 sa:81 saon:70 1.38794e-18
C1_890 sa:81 sae:71 1.20343e-18
C1_891 sa:81 prechn:72 2.2813e-19
C1_892 sa:81 sao:74 2.71968e-19
C1_893 sa:81 saon:75 5.16368e-20
C1_894 sa:81 sao:80 1.16518e-17
C1_895 sa:81 san:293 2.31575e-20
C1_896 sa:81 san:82 3.40103e-22
C1_897 sa:81 saon:83 2.89196e-19
C1_898 sa:81 prechn:84 1.31047e-18
C1_899 sa:81 san:89 1.44541e-18
C1_900 sa:81 prechn:92 1.37824e-18
C1_901 sa:81 sae:95 1.60724e-18
C1_902 sa:81 saon:51 9.69306e-21
Cg1_903 sa:81 0 6.8396e-19
C1_904 sa:57 prechn:53 7.68967e-20
C1_905 sa:57 net29:54 6.37494e-20
C1_906 sa:57 sae:55 2.22879e-18
C1_907 sa:57 sao:58 5.48373e-19
C1_908 sa:57 saon:272 2.13802e-20
C1_909 sa:57 sao:66 3.04845e-20
C1_910 sa:57 saon:810 3.79572e-20
C1_911 sa:57 saon:70 1.86216e-20
C1_912 sa:57 sae:71 2.61319e-19
C1_913 sa:57 sao:389 4.3505e-19
C1_914 sa:57 net29:761 4.70097e-20
C1_915 sa:57 sao:74 1.12489e-18
C1_916 sa:57 net29:763 5.27575e-19
C1_917 sa:57 saon:75 5.65302e-20
C1_918 sa:57 sae:341 8.49295e-19
C1_919 sa:57 sao:80 3.79914e-20
C1_920 sa:57 net26:876 5.76674e-20
C1_921 sa:57 san:293 3.2404e-20
C1_922 sa:57 net26:877 1.88306e-19
C1_923 sa:57 saon:83 1.56462e-20
C1_924 sa:57 net29:775 7.1809e-19
C1_925 sa:57 net26:885 8.362e-19
C1_926 sa:57 prechn:368 2.44825e-20
C1_927 sa:57 sae:317 6.98775e-20
Cg1_928 sa:57 0 1.35833e-19
C1_929 sa:73 prechn:53 2.39057e-19
C1_930 sa:73 net29:54 1.58453e-19
C1_931 sa:73 sae:55 1.00071e-18
C1_932 sa:73 saon:56 3.35286e-20
C1_933 sa:73 sao:58 2.60258e-19
C1_934 sa:73 san:69 2.3098e-22
C1_935 sa:73 saon:70 3.93961e-20
C1_936 sa:73 sae:71 2.8236e-18
C1_937 sa:73 sao:74 4.77167e-18
C1_938 sa:73 net29:763 3.08043e-19
C1_939 sa:73 saon:75 1.19802e-18
C1_940 sa:73 sao:80 1.03324e-18
C1_941 sa:73 saon:83 1.91137e-18
C1_942 sa:73 sae:85 2.60239e-19
C1_943 sa:73 net29:775 3.5113e-19
C1_944 sa:73 sae:95 1.28608e-19
C1_945 sa:73 san:52 1.03383e-20
Cg1_946 sa:73 0 4.16355e-19
C1_947 sa:365 prechn:53 5.35626e-20
C1_948 sa:365 prechn:371 1.09077e-21
C1_949 sa:365 sae:55 8.25993e-19
C1_950 sa:365 sao:58 3.72308e-19
C1_951 sa:365 sao:389 7.47371e-18
C1_952 sa:365 net29:763 3.45112e-19
C1_953 sa:365 sae:341 7.35815e-18
C1_954 sa:365 prechn:368 2.5179e-18
C1_955 sa:365 sae:317 3.62955e-20
Cg1_956 sa:365 0 2.28843e-18
C1_957 sa:362 net29:763 4.23482e-18
C1_958 sa:362 prechn:368 1.09077e-21
Cg1_959 sa:362 0 4.74865e-19
C1_960 sa:359 sao:383 9.8567e-20
C1_961 sa:359 net26:877 4.96823e-18
C1_962 sa:359 net29:763 6.5966e-18
C1_963 sa:359 sae:335 9.8567e-20
Cg1_964 sa:359 0 2.1641e-18
C1_965 sa:356 net29:54 1.05549e-18
C1_966 sa:356 net29:763 6.93888e-18
Cg1_967 sa:356 0 5.00778e-19
C1_968 sa:353 sae:95 2.26679e-20
C1_969 sa:353 saon:825 8.11788e-21
C1_970 sa:353 net29:763 6.49868e-19
C1_971 sa:353 sao:377 1.82525e-18
C1_972 sa:353 sae:329 1.80778e-18
Cg1_973 sa:353 0 1.74352e-18
R1_756 sa:F76 sa:361 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.1700 $urx=0.2595 $ury=0.1980 $dir=1
R1_757 sa:F76 sa:362 4.3285 $l=0.0280 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.1980 $urx=0.2595 $ury=0.2260 $dir=1
R1_758 sa:361 sa:362 -12.9855 $l=0.0560 $w=50.0000 $lvl=8 $llx=-24.7480 $lly=0.1700 $urx=25.2520 $ury=0.2260
R1_759 sa:361 sa:356 24.1159 $l=0.0520 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.1180 $urx=0.2595 $ury=0.1700 $dir=1
R1_760 sa:F79 sa:355 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.0260 $urx=0.2595 $ury=0.0720 $dir=1
R1_761 sa:F79 sa:356 7.11111 $l=0.0460 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.0720 $urx=0.2595 $ury=0.1180 $dir=1
R1_762 sa:355 sa:356 -21.3333 $l=0.0920 $w=50.0000 $lvl=8 $llx=-24.7480 $lly=0.0260 $urx=25.2520 $ury=0.1180
R1_763 sa:355 sa:952 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0260 $dir=1
R1_764 sa:F95 sa:88 0.001 $l=0 $w=10.0000 $lvl=19
R1_765 sa:F95 sa:F7 3.06251 $l=0.0070 $w=0.0140 $lvl=19 $llx=0.0700 $lly=0.1635 $urx=0.0840 $ury=0.1705 $dir=1
R1_766 sa:F95 sa:228 42.6563 $l=0.0975 $w=0.0140 $lvl=19 $llx=0.0700 $lly=0.1705 $urx=0.0840 $ury=0.2680 $dir=1
R1_767 sa:F7 sa:86 62.1251 $l=0.1420 $w=0.0140 $lvl=19 $llx=0.0700 $lly=0.0215 $urx=0.0840 $ury=0.1635 $dir=1
R1_768 sa:F7 sa:87 0.001 $l=0 $w=10.0000 $lvl=19
R1_769 sa:228 sa:229 47.1342 $a=0.00019600 $lvl=39 $llx=0.0700 $lly=0.2610 $urx=0.0840 $ury=0.2750
R1_770 sa:228 sa:949 55.5626 $l=0.1270 $w=0.0140 $lvl=19 $llx=0.0700 $lly=0.2680 $urx=0.0840 $ury=0.3950 $dir=1
R1_771 sa:229 sa:81 13.0568 $l=0.0245 $w=0.0140 $lvl=17 $llx=0.0525 $lly=0.2610 $urx=0.0770 $ury=0.2750 $dir=0
R1_772 sa:229 sa:222 89.5322 $l=0.1680 $w=0.0140 $lvl=17 $llx=0.0770 $lly=0.2610 $urx=0.2450 $ury=0.2750 $dir=0
R1_773 sa:222 sa:223 47.1342 $a=0.00019600 $lvl=38 $llx=0.2380 $lly=0.2610 $urx=0.2520 $ury=0.2750
R1_774 sa:222 sa:948 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.2450 $lly=0.2610 $urx=0.2560 $ury=0.2750 $dir=0
R1_775 sa:223 sa:947 5.03126 $l=0.0115 $w=0.0140 $lvl=15 $llx=0.2380 $lly=0.2680 $urx=0.2520 $ury=0.2795 $dir=1
R1_776 sa:223 sa:196 12.25 $l=0.0280 $w=0.0140 $lvl=15 $llx=0.2380 $lly=0.2400 $urx=0.2520 $ury=0.2680 $dir=1
R1_777 sa:196 sa:197 54.9899 $a=0.00016800 $lvl=37 $llx=0.2380 $lly=0.2340 $urx=0.2520 $ury=0.2460
R1_778 sa:196 sa:73 37.8438 $l=0.0865 $w=0.0140 $lvl=15 $llx=0.2380 $lly=0.1535 $urx=0.2520 $ury=0.2400 $dir=1
R1_779 sa:197 sa:57 13.6785 $l=0.0220 $w=0.0120 $lvl=13 $llx=0.2230 $lly=0.2340 $urx=0.2450 $ury=0.2460 $dir=0
R1_780 sa:197 sa:142 4.35226 $l=0.0070 $w=0.0120 $lvl=13 $llx=0.2450 $lly=0.2340 $urx=0.2520 $ury=0.2460 $dir=0
R1_781 sa:142 sa:143 31.94 $a=0.00018000 $lvl=35 $llx=0.2445 $lly=0.2340 $urx=0.2595 $ury=0.2460
R1_782 sa:142 sa:946 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.2520 $lly=0.2340 $urx=0.2640 $ury=0.2460 $dir=0
R1_783 sa:143 sa:364 6.49275 $l=0.0140 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.2260 $urx=0.2595 $ury=0.2400 $dir=1
R1_784 sa:143 sa:365 19.942 $l=0.0430 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.2400 $urx=0.2595 $ury=0.2830 $dir=1
R1_785 sa:143 sa:363 6.49275 $l=0.0140 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2260 $urx=0.2595 $ury=0.2400 $dir=1
R1_786 sa:143 sa:366 19.942 $l=0.0430 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2400 $urx=0.2595 $ury=0.2830 $dir=1
R1_787 sa:143 sa:362 6.49275 $l=0.0140 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2260 $urx=0.2595 $ury=0.2400 $dir=1
R1_788 sa:143 sa:367 19.942 $l=0.0430 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2400 $urx=0.2595 $ury=0.2830 $dir=1
R1_789 sa:364 sa:359 25.971 $l=0.0560 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.1700 $urx=0.2595 $ury=0.2260 $dir=1
R1_790 sa:363 sa:360 25.971 $l=0.0560 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.1700 $urx=0.2595 $ury=0.2260 $dir=1
R1_791 sa:359 sa:358 24.1159 $l=0.0520 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.1180 $urx=0.2595 $ury=0.1700 $dir=1
R1_792 sa:360 sa:357 24.1159 $l=0.0520 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.1180 $urx=0.2595 $ury=0.1700 $dir=1
R1_793 sa:357 sa:354 42.6667 $l=0.0920 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0260 $urx=0.2595 $ury=0.1180 $dir=1
R1_794 sa:358 sa:353 42.6667 $l=0.0920 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0260 $urx=0.2595 $ury=0.1180 $dir=1
R1_795 sa:353 sa:950 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0260 $dir=1
R1_796 sa:354 sa:951 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0260 $dir=1

*
* Instance Section
*
MMM0 saon:F45 sao:F46 vdd:F47 pmos_rvt wgaa=0.05u
MMM1 saon:F50 prechn:F49 vdd:F48 pmos_rvt wgaa=0.05u
MMM10 net29:F84 sae:F85 vss:F86 nmos_rvt wgaa=0.092u
MMM10@2 net29:F89 sae:F88 vss:F87 nmos_rvt wgaa=0.056u
MMM10@3 net29:F23 sae:F22 vss:F21 nmos_rvt wgaa=0.092u
MMM10@4 net29:F81 sae:F82 vss:F83 nmos_rvt wgaa=0.056u
MMM11 sao:F66 vdd:F67 vdd:F68 pmos_rvt wgaa=0.05u
MMM12 sao:F39 vss:F40 vss:F41 nmos_rvt wgaa=0.092u
MMM12@2 sao:F36 vss:F37 vss:F38 nmos_rvt wgaa=0.056u
MMM13 saon:F53 vss:F52 vss:F51 nmos_rvt wgaa=0.092u
MMM13@2 saon:F20 vss:F19 vss:F18 nmos_rvt wgaa=0.056u
MMM14 saon:F44 vdd:F43 vdd:F42 pmos_rvt wgaa=0.05u
MMM2 sao:F65 saon:F64 vdd:F63 pmos_rvt wgaa=0.05u
MMM3 sao:F60 prechn:F61 vdd:F62 pmos_rvt wgaa=0.05u
MMM4 saon:F72 sao:F73 net26:F74 nmos_rvt wgaa=0.092u
MMM4@2 saon:F69 sao:F70 net26:F71 nmos_rvt wgaa=0.056u
MMM5 sao:F35 saon:F34 net28:F33 nmos_rvt wgaa=0.092u
MMM5@2 sao:F32 saon:F31 net28:F30 nmos_rvt wgaa=0.056u
MMM6 net23:F57 prechn:F58 sao:F59 pmos_rvt wgaa=0.05u
MMM7 net23:F56 prechn:F55 saon:F54 pmos_rvt wgaa=0.05u
MMM8 net26:F78 sa:F79 net29:F80 nmos_rvt wgaa=0.092u
MMM8@2 net26:F75 sa:F76 net29:F77 nmos_rvt wgaa=0.056u
MMM9 net28:F29 san:F28 net29:F27 nmos_rvt wgaa=0.092u
MMM9@2 net28:F26 san:F25 net29:F24 nmos_rvt wgaa=0.056u

.ENDS

