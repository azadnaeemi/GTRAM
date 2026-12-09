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
*|DESIGN sram_srlatch_v2
*|DATE "Tue Sep 24 00:14:44 2024"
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

.SUBCKT sram_srlatch_v2 sao saon saob vdd vss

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


*|NET vdd 0.0005255PF
*|P (vdd_2 B 0 0.0945 0.2880) // $llx=0.0945 $lly=0.2880 $urx=0.0945 $ury=0.2880 $lvl=33
*|P (vdd B 0 0.0785 0.2720) // $llx=0.0785 $lly=0.2720 $urx=0.0785 $ury=0.2720 $lvl=33
*|P (vdd_3 B 0 0.1050 0.0000) // $llx=0.1050 $lly=0.0000 $urx=0.1050 $ury=0.0000 $lvl=33
*|P (vdd_1 B 0 0.0890 -0.0160) // $llx=0.0890 $lly=-0.0160 $urx=0.0890 $ury=-0.0160 $lvl=33
*|I (vdd:F42 XI2/MM1 SRC B 0 0.2595 0.2415) // $llx=0.2595 $lly=0.2415 $urx=0.2595 $ury=0.2415 $lvl=6
*|I (vdd:F45 XI3/MM1@6 SRC B 0 0.2595 0.0465) // $llx=0.2595 $lly=0.0465 $urx=0.2595 $ury=0.0465 $lvl=6
*|I (vdd:F50 XI3/MM1 SRC B 0 0.2025 0.0465) // $llx=0.2025 $lly=0.0465 $urx=0.2025 $ury=0.0465 $lvl=6
*|I (vdd:F51 XI3/MM1@2 SRC B 0 0.1755 0.0465) // $llx=0.1755 $lly=0.0465 $urx=0.1755 $ury=0.0465 $lvl=6
*|I (vdd:F59 XI0/MM0 SRC B 0 0.1185 0.3345) // $llx=0.1185 $lly=0.3345 $urx=0.1185 $ury=0.3345 $lvl=6
*|I (vdd:F66 XI0/MM1 SRC B 0 0.0915 0.3345) // $llx=0.0915 $lly=0.3345 $urx=0.0915 $ury=0.3345 $lvl=6
*|I (vdd:F62 XI1/MM0 SRC B 0 0.1185 0.2415) // $llx=0.1185 $lly=0.2415 $urx=0.1185 $ury=0.2415 $lvl=6
*|I (vdd:F69 XI1/MM1 SRC B 0 0.0915 0.2415) // $llx=0.0915 $lly=0.2415 $urx=0.0915 $ury=0.2415 $lvl=6
*|I (vdd:F65 XI3/MM1@3 SRC B 0 0.1185 0.0465) // $llx=0.1185 $lly=0.0465 $urx=0.1185 $ury=0.0465 $lvl=6
*|I (vdd:F72 XI3/MM1@4 SRC B 0 0.0915 0.0465) // $llx=0.0915 $lly=0.0465 $urx=0.0915 $ury=0.0465 $lvl=6
*|I (vdd:F77 XI3/MM1@5 SRC B 0 0.0345 0.0465) // $llx=0.0345 $lly=0.0465 $urx=0.0345 $ury=0.0465 $lvl=6
Rxvdd_1 vdd_1 vdd:F104 0.001
Rxvdd_3 vdd_3 vdd:F106 0.001
Rxvdd vdd vdd:F7 0.001
Rxvdd_2 vdd_2 vdd:F105 0.001
Cg4_1 vdd:525 0 1.35047e-18
Cg4_2 vdd:523 0 1.35696e-18
Cg4_3 vdd:513 0 1.80394e-18
Cg4_4 vdd:511 0 1.11021e-18
Cg4_5 vdd:502 0 2.28609e-19
Cg4_6 vdd:479 0 6.43467e-19
Cg4_7 vdd:468 0 2.32693e-19
Cg4_8 vdd:457 0 6.01762e-19
Cg4_9 vdd:97 0 1.71633e-16
Cg4_10 vdd:108 0 1.88015e-16
R4_1 vdd:526 vdd:528 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2730 $lly=0.2363 $urx=0.2865 $ury=0.2467 $dir=0
R4_2 vdd:526 vdd:525 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2624 $lly=0.2415 $urx=0.2834 $ury=0.2520 $dir=1
R4_3 vdd:526 vdd:523 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2624 $lly=0.2285 $urx=0.2834 $ury=0.2415 $dir=1
R4_4 vdd:526 vdd:F42 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2595 $lly=0.2363 $urx=0.2730 $ury=0.2467 $dir=0
R4_5 vdd:528 vdd:529 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.2835 $lly=0.2415 $urx=0.2865 $ury=0.2520 $dir=1
R4_6 vdd:528 vdd:527 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.2835 $lly=0.2310 $urx=0.2865 $ury=0.2415 $dir=1
R4_7 vdd:525 vdd:F42 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2595 $lly=0.2468 $urx=0.2730 $ury=0.2520 $dir=0
R4_8 vdd:525 vdd:133 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.2520 $urx=0.2805 $ury=0.2775 $dir=1
R4_9 vdd:525 vdd:529 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2730 $lly=0.2468 $urx=0.2865 $ury=0.2520 $dir=0
R4_10 vdd:523 vdd:527 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2730 $lly=0.2310 $urx=0.2865 $ury=0.2363 $dir=0
R4_11 vdd:523 vdd:F42 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2595 $lly=0.2310 $urx=0.2730 $ury=0.2363 $dir=0
R4_12 vdd:527 vdd:517 0.01 $l=0.1740 $w=100.0000 $lvl=0
R4_13 vdd:514 vdd:516 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2730 $lly=0.0413 $urx=0.2865 $ury=0.0517 $dir=0
R4_14 vdd:514 vdd:513 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2624 $lly=0.0465 $urx=0.2834 $ury=0.0595 $dir=1
R4_15 vdd:514 vdd:511 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2624 $lly=0.0360 $urx=0.2834 $ury=0.0465 $dir=1
R4_16 vdd:514 vdd:F45 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2595 $lly=0.0413 $urx=0.2730 $ury=0.0517 $dir=0
R4_17 vdd:516 vdd:517 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.2835 $lly=0.0465 $urx=0.2865 $ury=0.0570 $dir=1
R4_18 vdd:516 vdd:515 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.2835 $lly=0.0360 $urx=0.2865 $ury=0.0465 $dir=1
R4_19 vdd:513 vdd:F45 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2595 $lly=0.0518 $urx=0.2730 $ury=0.0570 $dir=0
R4_20 vdd:513 vdd:517 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2730 $lly=0.0518 $urx=0.2865 $ury=0.0570 $dir=0
R4_21 vdd:511 vdd:515 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2730 $lly=0.0360 $urx=0.2865 $ury=0.0413 $dir=0
R4_22 vdd:511 vdd:F45 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2595 $lly=0.0360 $urx=0.2730 $ury=0.0413 $dir=0
R4_23 vdd:511 vdd:127 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.0105 $urx=0.2805 $ury=0.0360 $dir=1
R4_24 vdd:502 vdd:F51 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1755 $lly=0.0518 $urx=0.1890 $ury=0.0570 $dir=0
R4_25 vdd:502 vdd:F50 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1890 $lly=0.0518 $urx=0.2025 $ury=0.0570 $dir=0
R4_26 vdd:502 vdd:503 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1784 $lly=0.0465 $urx=0.1994 $ury=0.0595 $dir=1
R4_27 vdd:503 vdd:500 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1784 $lly=0.0360 $urx=0.1994 $ury=0.0465 $dir=1
R4_28 vdd:503 vdd:F50 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1890 $lly=0.0413 $urx=0.2025 $ury=0.0517 $dir=0
R4_29 vdd:503 vdd:F51 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1755 $lly=0.0413 $urx=0.1890 $ury=0.0517 $dir=0
R4_30 vdd:500 vdd:123 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.0105 $urx=0.1965 $ury=0.0360 $dir=1
R4_31 vdd:500 vdd:F51 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1755 $lly=0.0360 $urx=0.1890 $ury=0.0413 $dir=0
R4_32 vdd:500 vdd:F50 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1890 $lly=0.0360 $urx=0.2025 $ury=0.0413 $dir=0
R4_33 vdd:491 vdd:492 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.3345 $urx=0.1154 $ury=0.3475 $dir=1
R4_34 vdd:491 vdd:F59 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1050 $lly=0.3398 $urx=0.1185 $ury=0.3450 $dir=0
R4_35 vdd:491 vdd:F66 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0915 $lly=0.3398 $urx=0.1050 $ury=0.3450 $dir=0
R4_36 vdd:492 vdd:489 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.3240 $urx=0.1154 $ury=0.3345 $dir=1
R4_37 vdd:492 vdd:F59 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1050 $lly=0.3293 $urx=0.1185 $ury=0.3397 $dir=0
R4_38 vdd:492 vdd:F66 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0915 $lly=0.3293 $urx=0.1050 $ury=0.3397 $dir=0
R4_39 vdd:489 vdd:F66 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0915 $lly=0.3240 $urx=0.1050 $ury=0.3293 $dir=0
R4_40 vdd:489 vdd:F59 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1050 $lly=0.3240 $urx=0.1185 $ury=0.3293 $dir=0
R4_41 vdd:489 vdd:117 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2985 $urx=0.1125 $ury=0.3240 $dir=1
R4_42 vdd:479 vdd:480 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.2415 $urx=0.1154 $ury=0.2520 $dir=1
R4_43 vdd:479 vdd:F62 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1050 $lly=0.2468 $urx=0.1185 $ury=0.2520 $dir=0
R4_44 vdd:479 vdd:115 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2520 $urx=0.1125 $ury=0.2775 $dir=1
R4_45 vdd:479 vdd:F69 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0915 $lly=0.2468 $urx=0.1050 $ury=0.2520 $dir=0
R4_46 vdd:480 vdd:477 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.2285 $urx=0.1154 $ury=0.2415 $dir=1
R4_47 vdd:480 vdd:F62 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1050 $lly=0.2363 $urx=0.1185 $ury=0.2467 $dir=0
R4_48 vdd:480 vdd:F69 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0915 $lly=0.2363 $urx=0.1050 $ury=0.2467 $dir=0
R4_49 vdd:477 vdd:F62 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1050 $lly=0.2310 $urx=0.1185 $ury=0.2363 $dir=0
R4_50 vdd:477 vdd:F69 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0915 $lly=0.2310 $urx=0.1050 $ury=0.2363 $dir=0
R4_51 vdd:468 vdd:F65 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1050 $lly=0.0518 $urx=0.1185 $ury=0.0570 $dir=0
R4_52 vdd:468 vdd:469 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.0465 $urx=0.1154 $ury=0.0595 $dir=1
R4_53 vdd:468 vdd:F72 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0915 $lly=0.0518 $urx=0.1050 $ury=0.0570 $dir=0
R4_54 vdd:469 vdd:466 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.0360 $urx=0.1154 $ury=0.0465 $dir=1
R4_55 vdd:469 vdd:F65 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1050 $lly=0.0413 $urx=0.1185 $ury=0.0517 $dir=0
R4_56 vdd:469 vdd:F72 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0915 $lly=0.0413 $urx=0.1050 $ury=0.0517 $dir=0
R4_57 vdd:466 vdd:F65 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1050 $lly=0.0360 $urx=0.1185 $ury=0.0413 $dir=0
R4_58 vdd:466 vdd:111 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0105 $urx=0.1125 $ury=0.0360 $dir=1
R4_59 vdd:466 vdd:F72 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0915 $lly=0.0360 $urx=0.1050 $ury=0.0413 $dir=0
R4_60 vdd:111 vdd:112 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.0050 $urx=0.1125 $ury=0.0160
R4_61 vdd:111 vdd:531 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0050 $urx=0.1125 $ury=0.0105 $dir=1
R4_62 vdd:457 vdd:453 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0075 $lly=0.0518 $urx=0.0210 $ury=0.0570 $dir=0
R4_63 vdd:457 vdd:458 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.0465 $urx=0.0314 $ury=0.0595 $dir=1
R4_64 vdd:457 vdd:F77 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0210 $lly=0.0518 $urx=0.0345 $ury=0.0570 $dir=0
R4_65 vdd:458 vdd:455 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.0360 $urx=0.0314 $ury=0.0465 $dir=1
R4_66 vdd:458 vdd:452 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0075 $lly=0.0413 $urx=0.0210 $ury=0.0517 $dir=0
R4_67 vdd:458 vdd:F77 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0210 $lly=0.0413 $urx=0.0345 $ury=0.0517 $dir=0
R4_68 vdd:455 vdd:F77 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0210 $lly=0.0360 $urx=0.0345 $ury=0.0413 $dir=0
R4_69 vdd:455 vdd:107 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.0105 $urx=0.0285 $ury=0.0360 $dir=1
R4_70 vdd:455 vdd:451 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0075 $lly=0.0360 $urx=0.0210 $ury=0.0413 $dir=0
R4_71 vdd:452 vdd:453 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.0465 $urx=0.0105 $ury=0.0570 $dir=1
R4_72 vdd:452 vdd:451 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.0360 $urx=0.0105 $ury=0.0465 $dir=1
R4_73 vdd:F105 vdd:104 0.001 $l=0 $w=10.0000 $lvl=32
R4_74 vdd:F105 vdd:F7 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0785 $lly=0.2720 $urx=0.0945 $ury=0.3040 $dir=0
R4_75 vdd:F105 vdd:118 0.255215 $l=0.0105 $w=0.0320 $lvl=32 $llx=0.0945 $lly=0.2720 $urx=0.1050 $ury=0.3040 $dir=0
R4_76 vdd:97 vdd:F7 1.90804 $l=0.0785 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.2720 $urx=0.0785 $ury=0.3040 $dir=0
R4_77 vdd:F7 vdd:100 0.001 $l=0 $w=10.0000 $lvl=32
R4_78 vdd:F106 vdd:106 0.001 $l=0 $w=10.0000 $lvl=32
R4_79 vdd:F106 vdd:F104 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0890 $lly=-0.0160 $urx=0.1050 $ury=0.0160 $dir=0
R4_80 vdd:F106 vdd:124 2.04172 $l=0.0840 $w=0.0320 $lvl=32 $llx=0.1050 $lly=-0.0160 $urx=0.1890 $ury=0.0160 $dir=0
R4_81 vdd:F106 vdd:112 0.001 $l=0.0105 $w=10.0000 $lvl=32
R4_82 vdd:F104 vdd:108 1.65282 $l=0.0680 $w=0.0320 $lvl=32 $llx=0.0210 $lly=-0.0160 $urx=0.0890 $ury=0.0160 $dir=0
R4_83 vdd:F104 vdd:102 0.001 $l=0 $w=10.0000 $lvl=32
R4_84 vdd:108 vdd:107 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.0050 $urx=0.0285 $ury=0.0160
R4_85 vdd:133 vdd:134 32 $a=0.00016500 $lvl=34 $llx=0.2655 $lly=0.2720 $urx=0.2805 $ury=0.2830
R4_86 vdd:133 vdd:534 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.2775 $urx=0.2805 $ury=0.2830 $dir=1
R4_87 vdd:134 vdd:118 4.08344 $l=0.1680 $w=0.0320 $lvl=32 $llx=0.1050 $lly=0.2720 $urx=0.2730 $ury=0.3040 $dir=0
R4_88 vdd:118 vdd:117 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.2930 $urx=0.1125 $ury=0.3040
R4_89 vdd:118 vdd:116 0.001 $l=0.0210 $w=10.0000 $lvl=32
R4_90 vdd:127 vdd:128 32 $a=0.00016500 $lvl=34 $llx=0.2655 $lly=0.0050 $urx=0.2805 $ury=0.0160
R4_91 vdd:127 vdd:533 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.0050 $urx=0.2805 $ury=0.0105 $dir=1
R4_92 vdd:128 vdd:124 2.04172 $l=0.0840 $w=0.0320 $lvl=32 $llx=0.1890 $lly=-0.0160 $urx=0.2730 $ury=0.0160 $dir=0
R4_93 vdd:124 vdd:123 32 $a=0.00016500 $lvl=34 $llx=0.1815 $lly=0.0050 $urx=0.1965 $ury=0.0160
R4_94 vdd:123 vdd:532 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.0050 $urx=0.1965 $ury=0.0105 $dir=1
R4_95 vdd:117 vdd:115 17.5 $l=0.0210 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2775 $urx=0.1125 $ury=0.2985 $dir=1
R4_96 vdd:115 vdd:116 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.2720 $urx=0.1125 $ury=0.2830
R4_97 vdd:107 vdd:530 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.0050 $urx=0.0285 $ury=0.0105 $dir=1

*|NET vss 0.000541389PF
*|P (vss_3 B 0 0.0980 0.4320) // $llx=0.0980 $lly=0.4320 $urx=0.0980 $ury=0.4320 $lvl=33
*|P (vss_1 B 0 0.0820 0.4160) // $llx=0.0820 $lly=0.4160 $urx=0.0820 $ury=0.4160 $lvl=33
*|P (vss_2 B 0 0.0945 0.1440) // $llx=0.0945 $lly=0.1440 $urx=0.0945 $ury=0.1440 $lvl=33
*|P (vss B 0 0.0785 0.1280) // $llx=0.0785 $lly=0.1280 $urx=0.0785 $ury=0.1280 $lvl=33
*|I (vss:F21 XI2/MM5 SRC B 0 0.2595 0.1905) // $llx=0.2595 $lly=0.1905 $urx=0.2595 $ury=0.1905 $lvl=5
*|I (vss:F54 XI3/MM5@6 SRC B 0 0.2595 0.0975) // $llx=0.2595 $lly=0.0975 $urx=0.2595 $ury=0.0975 $lvl=5
*|I (vss:F80 XI3/MM5 SRC B 0 0.2025 0.0975) // $llx=0.2025 $lly=0.0975 $urx=0.2025 $ury=0.0975 $lvl=5
*|I (vss:F87 XI3/MM5@2 SRC B 0 0.1755 0.0975) // $llx=0.1755 $lly=0.0975 $urx=0.1755 $ury=0.0975 $lvl=5
*|I (vss:F83 XI0/MM2@2 SRC B 0 0.1605 0.3855) // $llx=0.1605 $lly=0.3855 $urx=0.1605 $ury=0.3855 $lvl=5
*|I (vss:F90 XI0/MM2 SRC B 0 0.1335 0.3855) // $llx=0.1335 $lly=0.3855 $urx=0.1335 $ury=0.3855 $lvl=5
*|I (vss:F86 XI1/MM2@2 SRC B 0 0.1605 0.1905) // $llx=0.1605 $lly=0.1905 $urx=0.1605 $ury=0.1905 $lvl=5
*|I (vss:F93 XI1/MM2 SRC B 0 0.1335 0.1905) // $llx=0.1335 $lly=0.1905 $urx=0.1335 $ury=0.1905 $lvl=5
*|I (vss:F98 XI3/MM5@3 SRC B 0 0.1185 0.0975) // $llx=0.1185 $lly=0.0975 $urx=0.1185 $ury=0.0975 $lvl=5
*|I (vss:F30 XI3/MM5@4 SRC B 0 0.0915 0.0975) // $llx=0.0915 $lly=0.0975 $urx=0.0915 $ury=0.0975 $lvl=5
*|I (vss:F41 XI3/MM5@5 SRC B 0 0.0345 0.0975) // $llx=0.0345 $lly=0.0975 $urx=0.0345 $ury=0.0975 $lvl=5
Rxvss vss vss:F8 0.001
Rxvss_2 vss_2 vss:F108 0.001
Rxvss_1 vss_1 vss:F107 0.001
Rxvss_3 vss_3 vss:F109 0.001
C5_11 vss:626 vdd:511 8.81867e-20
C5_12 vss:626 vdd:97 1.45502e-19
C5_13 vss:626 vdd:523 3.71791e-18
C5_14 vss:626 vdd:525 8.1382e-19
C5_15 vss:615 vdd:511 8.26789e-19
C5_16 vss:615 vdd:513 1.16243e-18
C5_17 vss:615 vdd:97 2.28447e-20
C5_18 vss:615 vdd:523 1.74995e-20
C5_19 vss:615 vdd:525 1.17336e-18
Cg5_20 vss:615 0 3.80556e-18
C5_21 vss:613 vdd:108 1.0958e-19
C5_22 vss:613 vdd:511 3.71791e-18
C5_23 vss:613 vdd:513 1.76255e-20
C5_24 vss:613 vdd:523 8.81867e-20
C5_25 vss:613 vdd:525 1.4003e-20
Cg5_26 vss:613 0 7.25937e-19
C5_27 vss:604 vdd:500 7.90993e-19
C5_28 vss:604 vdd:502 1.12886e-18
Cg5_29 vss:604 0 2.32215e-19
C5_30 vss:602 vdd:108 4.89927e-20
C5_31 vss:602 vdd:500 2.38051e-18
C5_32 vss:602 vdd:502 4.98378e-21
Cg5_33 vss:593 0 5.55925e-19
C5_34 vss:591 vdd:97 4.89927e-20
Cg5_35 vss:591 0 8.6159e-20
Cg5_36 vss:582 0 2.67352e-19
C5_37 vss:580 vdd:97 7.83815e-20
C5_38 vss:571 vdd:466 7.90993e-19
C5_39 vss:571 vdd:468 1.12886e-18
Cg5_40 vss:571 0 2.36814e-19
C5_41 vss:569 vdd:477 8.07967e-21
C5_42 vss:569 vdd:108 4.89927e-20
C5_43 vss:569 vdd:466 2.38051e-18
C5_44 vss:569 vdd:468 4.98378e-21
C5_45 vss:560 vdd:455 8.22656e-19
C5_46 vss:560 vdd:457 1.16271e-18
Cg5_47 vss:560 0 6.03912e-19
C5_48 vss:558 vdd:108 5.22855e-20
C5_49 vss:558 vdd:457 1.75211e-20
C5_50 vss:558 vdd:455 2.54009e-18
C5_51 vss:98 vdd:489 7.83815e-20
C5_52 vss:98 vdd:97 8.32829e-18
C5_53 vss:98 vdd:523 1.06338e-18
C5_54 vss:98 vdd:525 1.67887e-19
Cg5_55 vss:98 0 1.86244e-16
C5_56 vss:110 vdd:97 6.62294e-18
C5_57 vss:110 vdd:108 7.23545e-18
C5_58 vss:110 vdd:500 7.73779e-20
C5_59 vss:110 vdd:502 1.89989e-20
C5_60 vss:110 vdd:511 1.37183e-19
C5_61 vss:110 vdd:513 2.14524e-20
C5_62 vss:110 vdd:523 1.05807e-19
C5_63 vss:110 vdd:455 7.87709e-20
C5_64 vss:110 vdd:457 2.28447e-20
C5_65 vss:110 vdd:466 7.73779e-20
C5_66 vss:110 vdd:468 1.89989e-20
C5_67 vss:110 vdd:477 4.89927e-20
Cg5_68 vss:110 0 1.64211e-16
R5_98 vss:629 vss:631 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2730 $lly=0.1853 $urx=0.2865 $ury=0.1957 $dir=0
R5_99 vss:629 vss:628 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.1905 $urx=0.2834 $ury=0.2035 $dir=1
R5_100 vss:629 vss:626 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.1800 $urx=0.2834 $ury=0.1905 $dir=1
R5_101 vss:629 vss:F21 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2595 $lly=0.1853 $urx=0.2730 $ury=0.1957 $dir=0
R5_102 vss:631 vss:632 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2835 $lly=0.1905 $urx=0.2865 $ury=0.2010 $dir=1
R5_103 vss:631 vss:630 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2835 $lly=0.1800 $urx=0.2865 $ury=0.1905 $dir=1
R5_104 vss:628 vss:632 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2730 $lly=0.1958 $urx=0.2865 $ury=0.2010 $dir=0
R5_105 vss:628 vss:F21 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2595 $lly=0.1958 $urx=0.2730 $ury=0.2010 $dir=0
R5_106 vss:626 vss:131 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.1545 $urx=0.2805 $ury=0.1800 $dir=1
R5_107 vss:626 vss:F21 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2595 $lly=0.1800 $urx=0.2730 $ury=0.1853 $dir=0
R5_108 vss:626 vss:630 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2730 $lly=0.1800 $urx=0.2865 $ury=0.1853 $dir=0
R5_109 vss:616 vss:618 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2730 $lly=0.0923 $urx=0.2865 $ury=0.1027 $dir=0
R5_110 vss:616 vss:615 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.0975 $urx=0.2834 $ury=0.1080 $dir=1
R5_111 vss:616 vss:613 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.0845 $urx=0.2834 $ury=0.0975 $dir=1
R5_112 vss:616 vss:F54 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2595 $lly=0.0923 $urx=0.2730 $ury=0.1027 $dir=0
R5_113 vss:618 vss:619 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2835 $lly=0.0975 $urx=0.2865 $ury=0.1080 $dir=1
R5_114 vss:618 vss:617 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2835 $lly=0.0870 $urx=0.2865 $ury=0.0975 $dir=1
R5_115 vss:615 vss:F54 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2595 $lly=0.1028 $urx=0.2730 $ury=0.1080 $dir=0
R5_116 vss:615 vss:129 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.1080 $urx=0.2805 $ury=0.1335 $dir=1
R5_117 vss:615 vss:619 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2730 $lly=0.1028 $urx=0.2865 $ury=0.1080 $dir=0
R5_118 vss:613 vss:F54 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2595 $lly=0.0870 $urx=0.2730 $ury=0.0923 $dir=0
R5_119 vss:613 vss:617 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2730 $lly=0.0870 $urx=0.2865 $ury=0.0923 $dir=0
R5_120 vss:604 vss:125 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.1080 $urx=0.1965 $ury=0.1335 $dir=1
R5_121 vss:604 vss:605 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.0975 $urx=0.1994 $ury=0.1080 $dir=1
R5_122 vss:604 vss:F87 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1755 $lly=0.1028 $urx=0.1890 $ury=0.1080 $dir=0
R5_123 vss:604 vss:F80 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1890 $lly=0.1028 $urx=0.2025 $ury=0.1080 $dir=0
R5_124 vss:605 vss:602 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.0845 $urx=0.1994 $ury=0.0975 $dir=1
R5_125 vss:605 vss:F80 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1890 $lly=0.0923 $urx=0.2025 $ury=0.1027 $dir=0
R5_126 vss:605 vss:F87 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1755 $lly=0.0923 $urx=0.1890 $ury=0.1027 $dir=0
R5_127 vss:602 vss:F87 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1755 $lly=0.0870 $urx=0.1890 $ury=0.0923 $dir=0
R5_128 vss:602 vss:F80 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1890 $lly=0.0870 $urx=0.2025 $ury=0.0923 $dir=0
R5_129 vss:593 vss:594 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.3855 $urx=0.1574 $ury=0.3960 $dir=1
R5_130 vss:593 vss:121 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.3960 $urx=0.1545 $ury=0.4215 $dir=1
R5_131 vss:593 vss:F90 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1335 $lly=0.3908 $urx=0.1470 $ury=0.3960 $dir=0
R5_132 vss:593 vss:F83 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1470 $lly=0.3908 $urx=0.1605 $ury=0.3960 $dir=0
R5_133 vss:594 vss:591 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.3725 $urx=0.1574 $ury=0.3855 $dir=1
R5_134 vss:594 vss:F83 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1470 $lly=0.3803 $urx=0.1605 $ury=0.3907 $dir=0
R5_135 vss:594 vss:F90 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1335 $lly=0.3803 $urx=0.1470 $ury=0.3907 $dir=0
R5_136 vss:591 vss:F90 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1335 $lly=0.3750 $urx=0.1470 $ury=0.3803 $dir=0
R5_137 vss:591 vss:F83 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1470 $lly=0.3750 $urx=0.1605 $ury=0.3803 $dir=0
R5_138 vss:591 vss:582 0.01 $l=0.1740 $w=100.0000 $lvl=0
R5_139 vss:582 vss:583 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.1905 $urx=0.1574 $ury=0.2035 $dir=1
R5_140 vss:582 vss:F93 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1335 $lly=0.1958 $urx=0.1470 $ury=0.2010 $dir=0
R5_141 vss:582 vss:F86 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1470 $lly=0.1958 $urx=0.1605 $ury=0.2010 $dir=0
R5_142 vss:583 vss:580 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.1800 $urx=0.1574 $ury=0.1905 $dir=1
R5_143 vss:583 vss:F86 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1470 $lly=0.1853 $urx=0.1605 $ury=0.1957 $dir=0
R5_144 vss:583 vss:F93 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1335 $lly=0.1853 $urx=0.1470 $ury=0.1957 $dir=0
R5_145 vss:580 vss:119 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.1545 $urx=0.1545 $ury=0.1800 $dir=1
R5_146 vss:580 vss:F93 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1335 $lly=0.1800 $urx=0.1470 $ury=0.1853 $dir=0
R5_147 vss:580 vss:F86 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1470 $lly=0.1800 $urx=0.1605 $ury=0.1853 $dir=0
R5_148 vss:571 vss:113 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1080 $urx=0.1125 $ury=0.1335 $dir=1
R5_149 vss:571 vss:F98 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1050 $lly=0.1028 $urx=0.1185 $ury=0.1080 $dir=0
R5_150 vss:571 vss:F30 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0915 $lly=0.1028 $urx=0.1050 $ury=0.1080 $dir=0
R5_151 vss:571 vss:572 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0975 $urx=0.1154 $ury=0.1080 $dir=1
R5_152 vss:572 vss:569 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0845 $urx=0.1154 $ury=0.0975 $dir=1
R5_153 vss:572 vss:F98 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1050 $lly=0.0923 $urx=0.1185 $ury=0.1027 $dir=0
R5_154 vss:572 vss:F30 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0915 $lly=0.0923 $urx=0.1050 $ury=0.1027 $dir=0
R5_155 vss:569 vss:F98 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1050 $lly=0.0870 $urx=0.1185 $ury=0.0923 $dir=0
R5_156 vss:569 vss:F30 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0915 $lly=0.0870 $urx=0.1050 $ury=0.0923 $dir=0
R5_157 vss:560 vss:109 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1080 $urx=0.0285 $ury=0.1335 $dir=1
R5_158 vss:560 vss:556 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0075 $lly=0.1028 $urx=0.0210 $ury=0.1080 $dir=0
R5_159 vss:560 vss:F41 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0210 $lly=0.1028 $urx=0.0345 $ury=0.1080 $dir=0
R5_160 vss:560 vss:561 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0975 $urx=0.0314 $ury=0.1080 $dir=1
R5_161 vss:561 vss:558 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0845 $urx=0.0314 $ury=0.0975 $dir=1
R5_162 vss:561 vss:555 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0075 $lly=0.0923 $urx=0.0210 $ury=0.1027 $dir=0
R5_163 vss:561 vss:F41 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0210 $lly=0.0923 $urx=0.0345 $ury=0.1027 $dir=0
R5_164 vss:558 vss:F41 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0210 $lly=0.0870 $urx=0.0345 $ury=0.0923 $dir=0
R5_165 vss:558 vss:554 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0075 $lly=0.0870 $urx=0.0210 $ury=0.0923 $dir=0
R5_166 vss:555 vss:556 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0975 $urx=0.0105 $ury=0.1080 $dir=1
R5_167 vss:555 vss:554 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0870 $urx=0.0105 $ury=0.0975 $dir=1
R5_168 vss:F109 vss:122 1.191 $l=0.0490 $w=0.0320 $lvl=32 $llx=0.0980 $lly=0.4160 $urx=0.1470 $ury=0.4480 $dir=0
R5_169 vss:F109 vss:105 0.001 $l=0 $w=10.0000 $lvl=32
R5_170 vss:F109 vss:F107 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0820 $lly=0.4160 $urx=0.0980 $ury=0.4480 $dir=0
R5_171 vss:122 vss:121 32 $a=0.00016500 $lvl=34 $llx=0.1395 $lly=0.4160 $urx=0.1545 $ury=0.4270
R5_172 vss:122 vss:639 3.57301 $l=0.1470 $w=0.0320 $lvl=32 $llx=0.1470 $lly=0.4160 $urx=0.2940 $ury=0.4480 $dir=0
R5_173 vss:98 vss:F107 1.99311 $l=0.0820 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.4160 $urx=0.0820 $ury=0.4480 $dir=0
R5_174 vss:F107 vss:101 0.001 $l=0 $w=10.0000 $lvl=32
R5_175 vss:F108 vss:103 0.001 $l=0 $w=10.0000 $lvl=32
R5_176 vss:F108 vss:F8 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0785 $lly=0.1280 $urx=0.0945 $ury=0.1600 $dir=0
R5_177 vss:F108 vss:114 0.255215 $l=0.0105 $w=0.0320 $lvl=32 $llx=0.0945 $lly=0.1280 $urx=0.1050 $ury=0.1600 $dir=0
R5_178 vss:F8 vss:110 1.39761 $l=0.0575 $w=0.0320 $lvl=32 $llx=0.0210 $lly=0.1280 $urx=0.0785 $ury=0.1600 $dir=0
R5_179 vss:F8 vss:99 0.001 $l=0 $w=10.0000 $lvl=32
R5_180 vss:110 vss:109 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.1280 $urx=0.0285 $ury=0.1390
R5_181 vss:131 vss:132 32 $a=0.00016500 $lvl=34 $llx=0.2655 $lly=0.1490 $urx=0.2805 $ury=0.1600
R5_182 vss:131 vss:129 17.5 $l=0.0210 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.1335 $urx=0.2805 $ury=0.1545 $dir=1
R5_183 vss:132 vss:126 2.04172 $l=0.0840 $w=0.0320 $lvl=32 $llx=0.1890 $lly=0.1280 $urx=0.2730 $ury=0.1600 $dir=0
R5_184 vss:132 vss:130 0.001 $l=0.0210 $w=10.0000 $lvl=32
R5_185 vss:126 vss:125 32 $a=0.00016500 $lvl=34 $llx=0.1815 $lly=0.1280 $urx=0.1965 $ury=0.1390
R5_186 vss:126 vss:120 1.02086 $l=0.0420 $w=0.0320 $lvl=32 $llx=0.1470 $lly=0.1280 $urx=0.1890 $ury=0.1600 $dir=0
R5_187 vss:129 vss:130 32 $a=0.00016500 $lvl=34 $llx=0.2655 $lly=0.1280 $urx=0.2805 $ury=0.1390
R5_188 vss:125 vss:637 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.1335 $urx=0.1965 $ury=0.1390 $dir=1
R5_189 vss:120 vss:119 32 $a=0.00016500 $lvl=34 $llx=0.1395 $lly=0.1490 $urx=0.1545 $ury=0.1600
R5_190 vss:120 vss:114 1.02086 $l=0.0420 $w=0.0320 $lvl=32 $llx=0.1050 $lly=0.1280 $urx=0.1470 $ury=0.1600 $dir=0
R5_191 vss:121 vss:636 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.4215 $urx=0.1545 $ury=0.4270 $dir=1
R5_192 vss:119 vss:635 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.1490 $urx=0.1545 $ury=0.1545 $dir=1
R5_193 vss:114 vss:113 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.1280 $urx=0.1125 $ury=0.1390
R5_194 vss:113 vss:634 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1335 $urx=0.1125 $ury=0.1390 $dir=1
R5_195 vss:109 vss:633 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1335 $urx=0.0285 $ury=0.1390 $dir=1

*|NET XI1/net10 7.22835e-05PF
*|I (XI1/net10:F84 XI1/MM2@2 DRN B 0 0.1755 0.1905) // $llx=0.1755 $lly=0.1905 $urx=0.1755 $ury=0.1905 $lvl=5
*|I (XI1/net10:F95 XI1/MM2 DRN B 0 0.1185 0.1905) // $llx=0.1185 $lly=0.1905 $urx=0.1185 $ury=0.1905 $lvl=5
*|I (XI1/net10:F27 XI1/MM5@2 SRC B 0 0.0915 0.1905) // $llx=0.0915 $lly=0.1905 $urx=0.0915 $ury=0.1905 $lvl=5
*|I (XI1/net10:F38 XI1/MM5 SRC B 0 0.0345 0.1905) // $llx=0.0345 $lly=0.1905 $urx=0.0345 $ury=0.1905 $lvl=5
C12_69 XI1/net10:674 vss:110 8.15677e-19
C12_70 XI1/net10:674 vss:602 4.58191e-19
C12_71 XI1/net10:674 vss:604 1.12395e-18
C12_72 XI1/net10:674 vss:615 2.85445e-20
C12_73 XI1/net10:674 vdd:97 2.30633e-20
C12_74 XI1/net10:674 vss:582 5.67874e-21
Cg12_75 XI1/net10:674 0 9.51749e-19
C12_76 XI1/net10:672 vss:110 8.03168e-19
C12_77 XI1/net10:672 vss:602 1.18209e-18
C12_78 XI1/net10:672 vss:604 4.97243e-21
C12_79 XI1/net10:672 vdd:500 9.45689e-21
C12_80 XI1/net10:672 vdd:97 9.90989e-20
C12_81 XI1/net10:672 vss:582 3.40182e-20
Cg12_82 XI1/net10:672 0 3.81595e-18
C12_83 XI1/net10:663 vdd:477 5.00858e-21
C12_84 XI1/net10:663 vdd:479 1.12339e-18
C12_85 XI1/net10:663 vss:110 7.30355e-19
C12_86 XI1/net10:663 vss:569 4.58191e-19
C12_87 XI1/net10:663 vss:571 1.12395e-18
C12_88 XI1/net10:663 vdd:97 1.77151e-20
C12_89 XI1/net10:663 vss:580 4.5254e-20
C12_90 XI1/net10:663 vss:582 5.67874e-21
Cg12_91 XI1/net10:663 0 1.86452e-19
C12_92 XI1/net10:661 vdd:477 2.37828e-18
C12_93 XI1/net10:661 vdd:479 7.91575e-19
C12_94 XI1/net10:661 vss:110 3.23362e-19
C12_95 XI1/net10:661 vdd:489 8.07967e-21
C12_96 XI1/net10:661 vss:569 1.011e-18
C12_97 XI1/net10:661 vss:571 4.97243e-21
C12_98 XI1/net10:661 vdd:466 8.07967e-21
C12_99 XI1/net10:661 vdd:97 7.45925e-20
C12_100 XI1/net10:652 vss:110 7.67678e-19
C12_101 XI1/net10:652 vss:558 4.73371e-19
C12_102 XI1/net10:652 vss:560 1.13925e-18
C12_103 XI1/net10:652 vdd:97 2.20643e-20
Cg12_104 XI1/net10:652 0 2.36248e-18
C12_105 XI1/net10:650 vss:110 2.70894e-18
C12_106 XI1/net10:650 vss:558 1.05728e-18
C12_107 XI1/net10:650 vss:560 4.96746e-21
C12_108 XI1/net10:650 vdd:455 4.62969e-20
C12_109 XI1/net10:650 vdd:97 8.41097e-20
Cg12_110 XI1/net10:650 0 3.22112e-18
C12_111 XI1/net10:66 vss:602 1.37359e-19
C12_112 XI1/net10:66 vss:604 1.77031e-19
C12_113 XI1/net10:66 vss:558 4.86891e-19
C12_114 XI1/net10:66 vss:560 2.82203e-19
C12_115 XI1/net10:66 vdd:455 6.0765e-20
C12_116 XI1/net10:66 vss:569 3.18874e-20
C12_117 XI1/net10:66 vss:571 1.57546e-19
C12_118 XI1/net10:66 vss:580 3.31709e-19
C12_119 XI1/net10:66 vss:582 1.43257e-18
R12_196 XI1/net10:675 XI1/net10:677 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1890 $lly=0.1853 $urx=0.2025 $ury=0.1957 $dir=0
R12_197 XI1/net10:675 XI1/net10:674 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.1905 $urx=0.1994 $ury=0.2035 $dir=1
R12_198 XI1/net10:675 XI1/net10:672 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.1800 $urx=0.1994 $ury=0.1905 $dir=1
R12_199 XI1/net10:675 XI1/net10:F84 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1755 $lly=0.1853 $urx=0.1890 $ury=0.1957 $dir=0
R12_200 XI1/net10:677 XI1/net10:678 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.1905 $urx=0.2025 $ury=0.2010 $dir=1
R12_201 XI1/net10:677 XI1/net10:676 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.1800 $urx=0.2025 $ury=0.1905 $dir=1
R12_202 XI1/net10:674 XI1/net10:F84 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1755 $lly=0.1958 $urx=0.1890 $ury=0.2010 $dir=0
R12_203 XI1/net10:674 XI1/net10:678 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1890 $lly=0.1958 $urx=0.2025 $ury=0.2010 $dir=0
R12_204 XI1/net10:672 XI1/net10:194 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.1680 $urx=0.1965 $ury=0.1800 $dir=1
R12_205 XI1/net10:672 XI1/net10:F84 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1755 $lly=0.1800 $urx=0.1890 $ury=0.1853 $dir=0
R12_206 XI1/net10:672 XI1/net10:676 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1890 $lly=0.1800 $urx=0.2025 $ury=0.1853 $dir=0
R12_207 XI1/net10:194 XI1/net10:193 36.86 $a=0.00015600 $lvl=36 $llx=0.1825 $lly=0.1620 $urx=0.1955 $ury=0.1740
R12_208 XI1/net10:194 XI1/net10:681 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.1620 $urx=0.1965 $ury=0.1680 $dir=1
R12_209 XI1/net10:663 XI1/net10:F95 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1050 $lly=0.1958 $urx=0.1185 $ury=0.2010 $dir=0
R12_210 XI1/net10:663 XI1/net10:664 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.1905 $urx=0.1154 $ury=0.2035 $dir=1
R12_211 XI1/net10:663 XI1/net10:F27 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0915 $lly=0.1958 $urx=0.1050 $ury=0.2010 $dir=0
R12_212 XI1/net10:664 XI1/net10:661 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.1800 $urx=0.1154 $ury=0.1905 $dir=1
R12_213 XI1/net10:664 XI1/net10:F95 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1050 $lly=0.1853 $urx=0.1185 $ury=0.1957 $dir=0
R12_214 XI1/net10:664 XI1/net10:F27 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0915 $lly=0.1853 $urx=0.1050 $ury=0.1957 $dir=0
R12_215 XI1/net10:661 XI1/net10:182 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1680 $urx=0.1125 $ury=0.1800 $dir=1
R12_216 XI1/net10:661 XI1/net10:F95 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1050 $lly=0.1800 $urx=0.1185 $ury=0.1853 $dir=0
R12_217 XI1/net10:661 XI1/net10:F27 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0915 $lly=0.1800 $urx=0.1050 $ury=0.1853 $dir=0
R12_218 XI1/net10:182 XI1/net10:181 36.86 $a=0.00015600 $lvl=36 $llx=0.0985 $lly=0.1620 $urx=0.1115 $ury=0.1740
R12_219 XI1/net10:182 XI1/net10:680 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1620 $urx=0.1125 $ury=0.1680 $dir=1
R12_220 XI1/net10:652 XI1/net10:648 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0075 $lly=0.1958 $urx=0.0210 $ury=0.2010 $dir=0
R12_221 XI1/net10:652 XI1/net10:653 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.1905 $urx=0.0314 $ury=0.2035 $dir=1
R12_222 XI1/net10:652 XI1/net10:F38 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0210 $lly=0.1958 $urx=0.0345 $ury=0.2010 $dir=0
R12_223 XI1/net10:653 XI1/net10:650 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.1800 $urx=0.0314 $ury=0.1905 $dir=1
R12_224 XI1/net10:653 XI1/net10:647 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0075 $lly=0.1853 $urx=0.0210 $ury=0.1957 $dir=0
R12_225 XI1/net10:653 XI1/net10:F38 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0210 $lly=0.1853 $urx=0.0345 $ury=0.1957 $dir=0
R12_226 XI1/net10:650 XI1/net10:166 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1680 $urx=0.0285 $ury=0.1800 $dir=1
R12_227 XI1/net10:650 XI1/net10:646 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0075 $lly=0.1800 $urx=0.0210 $ury=0.1853 $dir=0
R12_228 XI1/net10:650 XI1/net10:F38 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0210 $lly=0.1800 $urx=0.0345 $ury=0.1853 $dir=0
R12_229 XI1/net10:647 XI1/net10:648 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.1905 $urx=0.0105 $ury=0.2010 $dir=1
R12_230 XI1/net10:647 XI1/net10:646 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.1800 $urx=0.0105 $ury=0.1905 $dir=1
R12_231 XI1/net10:166 XI1/net10:165 36.86 $a=0.00015600 $lvl=36 $llx=0.0145 $lly=0.1620 $urx=0.0275 $ury=0.1740
R12_232 XI1/net10:166 XI1/net10:679 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1620 $urx=0.0285 $ury=0.1680 $dir=1
R12_233 XI1/net10:193 XI1/net10:682 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1890 $lly=0.1620 $urx=0.2015 $ury=0.1740 $dir=0
R12_234 XI1/net10:193 XI1/net10:181 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.1620 $urx=0.1890 $ury=0.1740 $dir=0
R12_235 XI1/net10:181 XI1/net10:165 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.1620 $urx=0.1050 $ury=0.1740 $dir=0
R12_236 XI1/net10:165 XI1/net10:66 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.1620 $urx=0.0210 $ury=0.1740 $dir=0

*|NET XI0/net10 5.84369e-05PF
*|I (XI0/net10:F81 XI0/MM2@2 DRN B 0 0.1755 0.3855) // $llx=0.1755 $lly=0.3855 $urx=0.1755 $ury=0.3855 $lvl=5
*|I (XI0/net10:F92 XI0/MM2 DRN B 0 0.1185 0.3855) // $llx=0.1185 $lly=0.3855 $urx=0.1185 $ury=0.3855 $lvl=5
*|I (XI0/net10:F24 XI0/MM5@2 SRC B 0 0.0915 0.3855) // $llx=0.0915 $lly=0.3855 $urx=0.0915 $ury=0.3855 $lvl=5
*|I (XI0/net10:F35 XI0/MM5 SRC B 0 0.0345 0.3855) // $llx=0.0345 $lly=0.3855 $urx=0.0345 $ury=0.3855 $lvl=5
C13_120 XI0/net10:717 vss:593 5.67874e-21
C13_121 XI0/net10:717 vss:98 2.72247e-18
Cg13_122 XI0/net10:717 0 2.01691e-18
C13_123 XI0/net10:715 vss:593 2.29075e-20
C13_124 XI0/net10:715 vss:98 1.93796e-18
C13_125 XI0/net10:715 vdd:97 7.33178e-20
Cg13_126 XI0/net10:715 0 4.52714e-18
C13_127 XI0/net10:706 vdd:477 3.01152e-21
C13_128 XI0/net10:706 vdd:479 1.15065e-18
C13_129 XI0/net10:706 vss:591 4.52858e-20
C13_130 XI0/net10:706 vss:593 5.67874e-21
C13_131 XI0/net10:706 vdd:489 7.90334e-19
C13_132 XI0/net10:706 vss:98 1.24642e-18
Cg13_133 XI0/net10:706 0 4.53681e-19
C13_134 XI0/net10:704 vdd:477 8.07967e-21
C13_135 XI0/net10:704 vdd:479 4.96729e-21
C13_136 XI0/net10:704 vdd:489 2.38051e-18
C13_137 XI0/net10:704 vdd:97 4.89927e-20
C13_138 XI0/net10:704 vss:98 5.25665e-19
Cg13_139 XI0/net10:704 0 4.36225e-20
C13_140 XI0/net10:695 vss:98 1.6065e-18
Cg13_141 XI0/net10:695 0 1.59417e-18
C13_142 XI0/net10:693 vss:98 4.08258e-18
C13_143 XI0/net10:693 vdd:97 4.89927e-20
Cg13_144 XI0/net10:693 0 2.85803e-18
C13_145 XI0/net10:67 vss:591 6.2346e-19
C13_146 XI0/net10:67 vss:593 1.69687e-18
R13_237 XI0/net10:718 XI0/net10:720 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1890 $lly=0.3803 $urx=0.2025 $ury=0.3907 $dir=0
R13_238 XI0/net10:718 XI0/net10:717 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.3855 $urx=0.1994 $ury=0.3960 $dir=1
R13_239 XI0/net10:718 XI0/net10:715 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.3725 $urx=0.1994 $ury=0.3855 $dir=1
R13_240 XI0/net10:718 XI0/net10:F81 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1755 $lly=0.3803 $urx=0.1890 $ury=0.3907 $dir=0
R13_241 XI0/net10:720 XI0/net10:721 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.3855 $urx=0.2025 $ury=0.3960 $dir=1
R13_242 XI0/net10:720 XI0/net10:719 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.3750 $urx=0.2025 $ury=0.3855 $dir=1
R13_243 XI0/net10:717 XI0/net10:196 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.3960 $urx=0.1965 $ury=0.4080 $dir=1
R13_244 XI0/net10:717 XI0/net10:721 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1890 $lly=0.3908 $urx=0.2025 $ury=0.3960 $dir=0
R13_245 XI0/net10:717 XI0/net10:F81 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1755 $lly=0.3908 $urx=0.1890 $ury=0.3960 $dir=0
R13_246 XI0/net10:715 XI0/net10:719 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1890 $lly=0.3750 $urx=0.2025 $ury=0.3803 $dir=0
R13_247 XI0/net10:715 XI0/net10:F81 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1755 $lly=0.3750 $urx=0.1890 $ury=0.3803 $dir=0
R13_248 XI0/net10:196 XI0/net10:195 36.86 $a=0.00015600 $lvl=36 $llx=0.1825 $lly=0.4020 $urx=0.1955 $ury=0.4140
R13_249 XI0/net10:196 XI0/net10:724 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1815 $lly=0.4080 $urx=0.1965 $ury=0.4140 $dir=1
R13_250 XI0/net10:706 XI0/net10:707 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.3855 $urx=0.1154 $ury=0.3960 $dir=1
R13_251 XI0/net10:706 XI0/net10:184 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.3960 $urx=0.1125 $ury=0.4080 $dir=1
R13_252 XI0/net10:706 XI0/net10:F92 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1050 $lly=0.3908 $urx=0.1185 $ury=0.3960 $dir=0
R13_253 XI0/net10:706 XI0/net10:F24 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0915 $lly=0.3908 $urx=0.1050 $ury=0.3960 $dir=0
R13_254 XI0/net10:707 XI0/net10:704 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.3725 $urx=0.1154 $ury=0.3855 $dir=1
R13_255 XI0/net10:707 XI0/net10:F92 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1050 $lly=0.3803 $urx=0.1185 $ury=0.3907 $dir=0
R13_256 XI0/net10:707 XI0/net10:F24 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0915 $lly=0.3803 $urx=0.1050 $ury=0.3907 $dir=0
R13_257 XI0/net10:704 XI0/net10:F92 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1050 $lly=0.3750 $urx=0.1185 $ury=0.3803 $dir=0
R13_258 XI0/net10:704 XI0/net10:F24 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0915 $lly=0.3750 $urx=0.1050 $ury=0.3803 $dir=0
R13_259 XI0/net10:184 XI0/net10:183 36.86 $a=0.00015600 $lvl=36 $llx=0.0985 $lly=0.4020 $urx=0.1115 $ury=0.4140
R13_260 XI0/net10:184 XI0/net10:723 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.4080 $urx=0.1125 $ury=0.4140 $dir=1
R13_261 XI0/net10:695 XI0/net10:691 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0075 $lly=0.3908 $urx=0.0210 $ury=0.3960 $dir=0
R13_262 XI0/net10:695 XI0/net10:696 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.3855 $urx=0.0314 $ury=0.3960 $dir=1
R13_263 XI0/net10:695 XI0/net10:168 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.3960 $urx=0.0285 $ury=0.4080 $dir=1
R13_264 XI0/net10:695 XI0/net10:F35 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0210 $lly=0.3908 $urx=0.0345 $ury=0.3960 $dir=0
R13_265 XI0/net10:696 XI0/net10:693 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.3725 $urx=0.0314 $ury=0.3855 $dir=1
R13_266 XI0/net10:696 XI0/net10:690 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0075 $lly=0.3803 $urx=0.0210 $ury=0.3907 $dir=0
R13_267 XI0/net10:696 XI0/net10:F35 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0210 $lly=0.3803 $urx=0.0345 $ury=0.3907 $dir=0
R13_268 XI0/net10:693 XI0/net10:F35 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0210 $lly=0.3750 $urx=0.0345 $ury=0.3803 $dir=0
R13_269 XI0/net10:693 XI0/net10:689 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0075 $lly=0.3750 $urx=0.0210 $ury=0.3803 $dir=0
R13_270 XI0/net10:690 XI0/net10:691 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.3855 $urx=0.0105 $ury=0.3960 $dir=1
R13_271 XI0/net10:690 XI0/net10:689 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.3750 $urx=0.0105 $ury=0.3855 $dir=1
R13_272 XI0/net10:168 XI0/net10:167 36.86 $a=0.00015600 $lvl=36 $llx=0.0145 $lly=0.4020 $urx=0.0275 $ury=0.4140
R13_273 XI0/net10:168 XI0/net10:722 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.4080 $urx=0.0285 $ury=0.4140 $dir=1
R13_274 XI0/net10:195 XI0/net10:725 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1890 $lly=0.4020 $urx=0.2015 $ury=0.4140 $dir=0
R13_275 XI0/net10:195 XI0/net10:183 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.4020 $urx=0.1890 $ury=0.4140 $dir=0
R13_276 XI0/net10:183 XI0/net10:167 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.4020 $urx=0.1050 $ury=0.4140 $dir=0
R13_277 XI0/net10:167 XI0/net10:67 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.4020 $urx=0.0210 $ury=0.4140 $dir=0

*|NET saob 9.95519e-05PF
*|P (saob_1 B 0 0.1050 0.0710) // $llx=0.1050 $lly=0.0710 $urx=0.1050 $ury=0.0710 $lvl=16
*|P (saob B 0 0.0980 0.0640) // $llx=0.0980 $lly=0.0640 $urx=0.0980 $ury=0.0640 $lvl=16
*|I (saob:F56 XI3/MM5@6 DRN B 0 0.2445 0.0975) // $llx=0.2445 $lly=0.0975 $urx=0.2445 $ury=0.0975 $lvl=5
*|I (saob:F78 XI3/MM5 DRN B 0 0.2175 0.0975) // $llx=0.2175 $lly=0.0975 $urx=0.2175 $ury=0.0975 $lvl=5
*|I (saob:F47 XI3/MM1@6 DRN B 0 0.2445 0.0465) // $llx=0.2445 $lly=0.0465 $urx=0.2445 $ury=0.0465 $lvl=6
*|I (saob:F48 XI3/MM1 DRN B 0 0.2175 0.0465) // $llx=0.2175 $lly=0.0465 $urx=0.2175 $ury=0.0465 $lvl=6
*|I (saob:F89 XI3/MM5@2 DRN B 0 0.1605 0.0975) // $llx=0.1605 $lly=0.0975 $urx=0.1605 $ury=0.0975 $lvl=5
*|I (saob:F96 XI3/MM5@3 DRN B 0 0.1335 0.0975) // $llx=0.1335 $lly=0.0975 $urx=0.1335 $ury=0.0975 $lvl=5
*|I (saob:F53 XI3/MM1@2 DRN B 0 0.1605 0.0465) // $llx=0.1605 $lly=0.0465 $urx=0.1605 $ury=0.0465 $lvl=6
*|I (saob:F63 XI3/MM1@3 DRN B 0 0.1335 0.0465) // $llx=0.1335 $lly=0.0465 $urx=0.1335 $ury=0.0465 $lvl=6
*|I (saob:F32 XI3/MM5@4 DRN B 0 0.0765 0.0975) // $llx=0.0765 $lly=0.0975 $urx=0.0765 $ury=0.0975 $lvl=5
*|I (saob:F39 XI3/MM5@5 DRN B 0 0.0495 0.0975) // $llx=0.0495 $lly=0.0975 $urx=0.0495 $ury=0.0975 $lvl=5
*|I (saob:F74 XI3/MM1@4 DRN B 0 0.0765 0.0465) // $llx=0.0765 $lly=0.0465 $urx=0.0765 $ury=0.0465 $lvl=6
*|I (saob:F75 XI3/MM1@5 DRN B 0 0.0495 0.0465) // $llx=0.0495 $lly=0.0465 $urx=0.0495 $ury=0.0465 $lvl=6
Rxsaob saob saob:F5 0.001
Rxsaob_1 saob_1 saob:F102 0.001
C3_147 saob:802 vss:110 1.05004e-18
C3_148 saob:802 vss:604 5.67874e-21
C3_149 saob:802 vss:613 2.297e-20
C3_150 saob:802 vss:615 2.86128e-20
C3_151 saob:800 vdd:108 4.89927e-20
C3_152 saob:800 vss:110 3.73641e-19
C3_153 saob:800 vss:604 4.51845e-20
C3_154 saob:791 vdd:108 1.03252e-18
C3_155 saob:791 vdd:502 5.67874e-21
C3_156 saob:791 vdd:511 3.40727e-20
C3_157 saob:791 vdd:513 2.86128e-20
C3_158 saob:789 vss:110 7.83815e-20
C3_159 saob:789 vdd:108 4.5736e-19
C3_160 saob:789 vdd:502 4.51527e-20
C3_161 saob:780 vss:110 9.72553e-19
C3_162 saob:780 XI1/net10:66 4.26891e-20
C3_163 saob:780 vss:602 4.52303e-20
C3_164 saob:780 vss:604 5.67874e-21
C3_165 saob:780 vss:571 5.67874e-21
C3_166 saob:780 vss:580 3.53679e-20
C3_167 saob:780 vss:582 1.08688e-18
C3_168 saob:778 vdd:108 4.89927e-20
C3_169 saob:778 vss:110 3.5796e-19
C3_170 saob:778 XI1/net10:66 3.69249e-20
C3_171 saob:778 vss:571 2.29165e-20
C3_172 saob:778 vss:580 1.011e-18
C3_173 saob:778 vss:582 6.03876e-19
C3_174 saob:769 vdd:108 1.04778e-18
C3_175 saob:769 vdd:500 4.52303e-20
C3_176 saob:769 vdd:502 5.67874e-21
C3_177 saob:769 vdd:468 5.67874e-21
C3_178 saob:767 vss:110 7.83815e-20
C3_179 saob:767 vss:580 8.07967e-21
C3_180 saob:767 vdd:108 4.5736e-19
C3_181 saob:767 vdd:468 2.29165e-20
C3_182 saob:758 vss:110 1.02358e-18
C3_183 saob:758 XI1/net10:66 1.01222e-19
C3_184 saob:758 vss:560 2.86128e-20
C3_185 saob:758 vss:569 4.52941e-20
C3_186 saob:758 vss:571 5.67874e-21
C3_187 saob:756 vdd:108 4.89927e-20
C3_188 saob:756 vss:110 3.75015e-19
C3_189 saob:756 XI1/net10:66 3.69249e-20
C3_190 saob:756 vss:560 8.95411e-20
Cg3_191 saob:756 0 9.53042e-19
C3_192 saob:747 vdd:108 1.00451e-18
C3_193 saob:747 vdd:457 2.86128e-20
C3_194 saob:747 vdd:466 4.5294e-20
C3_195 saob:747 vdd:468 5.67874e-21
Cg3_196 saob:747 0 2.67438e-19
C3_197 saob:745 vss:110 7.83815e-20
C3_198 saob:745 vdd:108 4.5736e-19
C3_199 saob:745 vdd:457 8.95411e-20
C3_200 saob:83 XI1/net10:66 3.78475e-19
C3_201 saob:83 vss:569 2.58538e-20
C3_202 saob:83 vss:571 1.06594e-19
C3_203 saob:83 vdd:466 2.58538e-20
C3_204 saob:83 vdd:468 1.10878e-19
Cg3_205 saob:83 0 2.78282e-18
C3_206 saob:74 XI1/net10:66 3.917e-18
C3_207 saob:74 vss:602 5.25364e-19
C3_208 saob:74 vss:604 1.43635e-18
C3_209 saob:74 XI1/net10:661 3.44356e-20
C3_210 saob:74 XI1/net10:663 5.13202e-20
C3_211 saob:74 vss:560 4.63686e-19
C3_212 saob:74 XI1/net10:672 7.16656e-20
C3_213 saob:74 XI1/net10:674 5.0958e-20
C3_214 saob:74 vss:569 4.9788e-19
C3_215 saob:74 vss:571 1.61962e-18
C3_216 saob:74 vss:580 3.4998e-20
C3_217 saob:74 vss:582 8.31943e-20
C3_218 saob:73 vdd:500 5.42862e-19
C3_219 saob:73 vdd:502 1.70258e-18
C3_220 saob:73 vdd:457 4.63686e-19
C3_221 saob:73 vdd:513 2.57603e-19
C3_222 saob:73 vdd:466 4.2928e-19
C3_223 saob:73 vdd:468 1.80039e-18
R3_278 saob:802 saob:803 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0975 $urx=0.2414 $ury=0.1080 $dir=1
R3_279 saob:802 saob:F56 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2310 $lly=0.1028 $urx=0.2445 $ury=0.1080 $dir=0
R3_280 saob:802 saob:200 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.1080 $urx=0.2385 $ury=0.1200 $dir=1
R3_281 saob:802 saob:F78 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2175 $lly=0.1028 $urx=0.2310 $ury=0.1080 $dir=0
R3_282 saob:803 saob:800 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0845 $urx=0.2414 $ury=0.0975 $dir=1
R3_283 saob:803 saob:F56 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2310 $lly=0.0923 $urx=0.2445 $ury=0.1027 $dir=0
R3_284 saob:803 saob:F78 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2175 $lly=0.0923 $urx=0.2310 $ury=0.1027 $dir=0
R3_285 saob:800 saob:F56 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2310 $lly=0.0870 $urx=0.2445 $ury=0.0923 $dir=0
R3_286 saob:800 saob:F78 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2175 $lly=0.0870 $urx=0.2310 $ury=0.0923 $dir=0
R3_287 saob:200 saob:199 36.86 $a=0.00015600 $lvl=36 $llx=0.2245 $lly=0.1140 $urx=0.2375 $ury=0.1260
R3_288 saob:200 saob:811 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.1200 $urx=0.2385 $ury=0.1260 $dir=1
R3_289 saob:791 saob:F48 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2175 $lly=0.0518 $urx=0.2310 $ury=0.0570 $dir=0
R3_290 saob:791 saob:F47 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2310 $lly=0.0518 $urx=0.2445 $ury=0.0570 $dir=0
R3_291 saob:791 saob:792 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.0465 $urx=0.2414 $ury=0.0595 $dir=1
R3_292 saob:792 saob:789 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.0360 $urx=0.2414 $ury=0.0465 $dir=1
R3_293 saob:792 saob:F47 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2310 $lly=0.0413 $urx=0.2445 $ury=0.0517 $dir=0
R3_294 saob:792 saob:F48 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2175 $lly=0.0413 $urx=0.2310 $ury=0.0517 $dir=0
R3_295 saob:789 saob:198 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.0240 $urx=0.2385 $ury=0.0360 $dir=1
R3_296 saob:789 saob:F47 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2310 $lly=0.0360 $urx=0.2445 $ury=0.0413 $dir=0
R3_297 saob:789 saob:F48 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2175 $lly=0.0360 $urx=0.2310 $ury=0.0413 $dir=0
R3_298 saob:198 saob:197 36.86 $a=0.00015600 $lvl=36 $llx=0.2245 $lly=0.0180 $urx=0.2375 $ury=0.0300
R3_299 saob:198 saob:810 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.0180 $urx=0.2385 $ury=0.0240 $dir=1
R3_300 saob:780 saob:F96 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1335 $lly=0.1028 $urx=0.1470 $ury=0.1080 $dir=0
R3_301 saob:780 saob:188 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.1080 $urx=0.1545 $ury=0.1200 $dir=1
R3_302 saob:780 saob:F89 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1470 $lly=0.1028 $urx=0.1605 $ury=0.1080 $dir=0
R3_303 saob:780 saob:781 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0975 $urx=0.1574 $ury=0.1080 $dir=1
R3_304 saob:781 saob:778 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0845 $urx=0.1574 $ury=0.0975 $dir=1
R3_305 saob:781 saob:F89 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1470 $lly=0.0923 $urx=0.1605 $ury=0.1027 $dir=0
R3_306 saob:781 saob:F96 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1335 $lly=0.0923 $urx=0.1470 $ury=0.1027 $dir=0
R3_307 saob:778 saob:F96 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1335 $lly=0.0870 $urx=0.1470 $ury=0.0923 $dir=0
R3_308 saob:778 saob:F89 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1470 $lly=0.0870 $urx=0.1605 $ury=0.0923 $dir=0
R3_309 saob:188 saob:187 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.1140 $urx=0.1535 $ury=0.1260
R3_310 saob:188 saob:809 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.1200 $urx=0.1545 $ury=0.1260 $dir=1
R3_311 saob:769 saob:F63 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1335 $lly=0.0518 $urx=0.1470 $ury=0.0570 $dir=0
R3_312 saob:769 saob:F53 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1470 $lly=0.0518 $urx=0.1605 $ury=0.0570 $dir=0
R3_313 saob:769 saob:770 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.0465 $urx=0.1574 $ury=0.0595 $dir=1
R3_314 saob:770 saob:767 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.0360 $urx=0.1574 $ury=0.0465 $dir=1
R3_315 saob:770 saob:F53 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1470 $lly=0.0413 $urx=0.1605 $ury=0.0517 $dir=0
R3_316 saob:770 saob:F63 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1335 $lly=0.0413 $urx=0.1470 $ury=0.0517 $dir=0
R3_317 saob:767 saob:186 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.0240 $urx=0.1545 $ury=0.0360 $dir=1
R3_318 saob:767 saob:F53 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1470 $lly=0.0360 $urx=0.1605 $ury=0.0413 $dir=0
R3_319 saob:767 saob:F63 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1335 $lly=0.0360 $urx=0.1470 $ury=0.0413 $dir=0
R3_320 saob:186 saob:185 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.0180 $urx=0.1535 $ury=0.0300
R3_321 saob:186 saob:808 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.0180 $urx=0.1545 $ury=0.0240 $dir=1
R3_322 saob:758 saob:172 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.1080 $urx=0.0705 $ury=0.1200 $dir=1
R3_323 saob:758 saob:759 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0975 $urx=0.0734 $ury=0.1080 $dir=1
R3_324 saob:758 saob:F39 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0495 $lly=0.1028 $urx=0.0630 $ury=0.1080 $dir=0
R3_325 saob:758 saob:F32 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0630 $lly=0.1028 $urx=0.0765 $ury=0.1080 $dir=0
R3_326 saob:759 saob:756 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0845 $urx=0.0734 $ury=0.0975 $dir=1
R3_327 saob:759 saob:F32 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0630 $lly=0.0923 $urx=0.0765 $ury=0.1027 $dir=0
R3_328 saob:759 saob:F39 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0495 $lly=0.0923 $urx=0.0630 $ury=0.1027 $dir=0
R3_329 saob:756 saob:F39 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0495 $lly=0.0870 $urx=0.0630 $ury=0.0923 $dir=0
R3_330 saob:756 saob:F32 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0630 $lly=0.0870 $urx=0.0765 $ury=0.0923 $dir=0
R3_331 saob:172 saob:171 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.1140 $urx=0.0695 $ury=0.1260
R3_332 saob:172 saob:807 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.1200 $urx=0.0705 $ury=0.1260 $dir=1
R3_333 saob:747 saob:748 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.0465 $urx=0.0734 $ury=0.0595 $dir=1
R3_334 saob:747 saob:F75 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0495 $lly=0.0518 $urx=0.0630 $ury=0.0570 $dir=0
R3_335 saob:747 saob:F74 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0630 $lly=0.0518 $urx=0.0765 $ury=0.0570 $dir=0
R3_336 saob:748 saob:745 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.0360 $urx=0.0734 $ury=0.0465 $dir=1
R3_337 saob:748 saob:F74 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0630 $lly=0.0413 $urx=0.0765 $ury=0.0517 $dir=0
R3_338 saob:748 saob:F75 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0495 $lly=0.0413 $urx=0.0630 $ury=0.0517 $dir=0
R3_339 saob:745 saob:170 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0240 $urx=0.0705 $ury=0.0360 $dir=1
R3_340 saob:745 saob:F74 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0630 $lly=0.0360 $urx=0.0765 $ury=0.0413 $dir=0
R3_341 saob:745 saob:F75 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0495 $lly=0.0360 $urx=0.0630 $ury=0.0413 $dir=0
R3_342 saob:170 saob:169 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.0180 $urx=0.0695 $ury=0.0300
R3_343 saob:170 saob:806 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0180 $urx=0.0705 $ury=0.0240 $dir=1
R3_344 saob:F102 saob:85 0.001 $l=0 $w=10.0000 $lvl=15
R3_345 saob:F102 saob:F5 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.0640 $urx=0.1120 $ury=0.0710 $dir=1
R3_346 saob:F102 saob:217 21.4375 $l=0.0490 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.0710 $urx=0.1120 $ury=0.1200 $dir=1
R3_347 saob:F5 saob:84 0.001 $l=0 $w=10.0000 $lvl=15
R3_348 saob:F5 saob:215 17.5 $l=0.0400 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.0240 $urx=0.1120 $ury=0.0640 $dir=1
R3_349 saob:217 saob:218 54.9899 $a=0.00016800 $lvl=37 $llx=0.0980 $lly=0.1140 $urx=0.1120 $ury=0.1260
R3_350 saob:217 saob:814 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.1200 $urx=0.1120 $ury=0.1300 $dir=1
R3_351 saob:218 saob:187 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.1140 $urx=0.1470 $ury=0.1260 $dir=0
R3_352 saob:218 saob:171 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.1140 $urx=0.1050 $ury=0.1260 $dir=0
R3_353 saob:215 saob:216 54.9899 $a=0.00016800 $lvl=37 $llx=0.0980 $lly=0.0180 $urx=0.1120 $ury=0.0300
R3_354 saob:215 saob:83 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0980 $lly=0.0140 $urx=0.1120 $ury=0.0240 $dir=1
R3_355 saob:216 saob:185 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.0180 $urx=0.1470 $ury=0.0300 $dir=0
R3_356 saob:216 saob:169 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.0180 $urx=0.1050 $ury=0.0300 $dir=0
R3_357 saob:199 saob:813 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.1140 $urx=0.2435 $ury=0.1260 $dir=0
R3_358 saob:199 saob:187 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.1140 $urx=0.2310 $ury=0.1260 $dir=0
R3_359 saob:197 saob:812 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.0180 $urx=0.2435 $ury=0.0300 $dir=0
R3_360 saob:197 saob:185 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.0180 $urx=0.2310 $ury=0.0300 $dir=0
R3_361 saob:171 saob:74 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0505 $lly=0.1140 $urx=0.0630 $ury=0.1260 $dir=0
R3_362 saob:169 saob:73 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0505 $lly=0.0180 $urx=0.0630 $ury=0.0300 $dir=0

*|NET net23 0.000131304PF
*|I (net23:F25 XI0/MM5@2 GATE I 3.15e-19 0.0840 0.3855) // $llx=0.0840 $lly=0.3855 $urx=0.0840 $ury=0.3855 $lvl=8
*|I (net23:F67 XI0/MM1 GATE I 3.15e-19 0.0840 0.3345) // $llx=0.0840 $lly=0.3345 $urx=0.0840 $ury=0.3345 $lvl=9
*|I (net23:F34 XI0/MM5 GATE I 3.15e-19 0.0420 0.3855) // $llx=0.0420 $lly=0.3855 $urx=0.0420 $ury=0.3855 $lvl=8
*|I (net23:F60 XI1/MM0 DRN B 0 0.1335 0.2415) // $llx=0.1335 $lly=0.2415 $urx=0.1335 $ury=0.2415 $lvl=6
*|I (net23:F71 XI1/MM1 DRN B 0 0.0765 0.2415) // $llx=0.0765 $lly=0.2415 $urx=0.0765 $ury=0.2415 $lvl=6
*|I (net23:F29 XI1/MM5@2 DRN B 0 0.0765 0.1905) // $llx=0.0765 $lly=0.1905 $urx=0.0765 $ury=0.1905 $lvl=5
*|I (net23:F36 XI1/MM5 DRN B 0 0.0495 0.1905) // $llx=0.0495 $lly=0.1905 $urx=0.0495 $ury=0.1905 $lvl=5
C9_224 net23:856 vdd:479 5.67874e-21
C9_225 net23:856 vdd:97 9.55666e-19
C9_226 net23:856 vdd:525 1.05088e-21
C9_227 net23:856 vss:580 7.90334e-19
C9_228 net23:856 vss:582 1.14122e-18
Cg9_229 net23:856 0 2.8641e-18
C9_230 net23:854 vdd:479 4.51763e-20
C9_231 net23:854 vss:110 6.56948e-20
C9_232 net23:854 vss:591 9.45689e-21
C9_233 net23:854 vdd:97 8.95662e-19
C9_234 net23:854 vss:580 2.78243e-18
C9_235 net23:854 vss:582 4.97757e-21
Cg9_236 net23:854 0 3.64871e-18
C9_237 net23:845 vdd:477 2.30138e-20
C9_238 net23:845 vdd:479 5.67874e-21
C9_239 net23:845 vdd:97 1.15071e-18
Cg9_240 net23:845 0 4.49783e-19
C9_241 net23:843 vss:110 4.89927e-20
C9_242 net23:843 vdd:97 5.14488e-19
Cg9_243 net23:843 0 1.87036e-18
C9_244 net23:829 XI1/net10:652 1.20786e-20
C9_245 net23:829 vss:110 3.24685e-19
C9_246 net23:829 vdd:97 7.87837e-20
C9_247 net23:829 XI1/net10:66 4.79107e-20
Cg9_248 net23:829 0 9.28347e-19
C9_249 net23:831 vss:110 5.74343e-19
C9_250 net23:831 XI1/net10:66 2.01677e-19
C9_251 net23:831 XI1/net10:661 1.05772e-20
Cg9_252 net23:831 0 1.19291e-18
C9_253 net23:305 XI0/net10:67 1.4413e-19
C9_254 net23:260 XI0/net10:695 1.43698e-18
C9_255 net23:260 XI0/net10:67 1.43509e-19
C9_256 net23:68 vdd:479 7.18968e-20
C9_257 net23:68 XI0/net10:693 2.93296e-19
C9_258 net23:68 XI0/net10:695 4.34033e-19
C9_259 net23:68 vdd:489 3.23624e-19
C9_260 net23:68 XI1/net10:66 2.02414e-20
C9_261 net23:68 XI0/net10:67 1.33413e-18
C9_262 net23:68 XI0/net10:704 2.31534e-19
Cg9_263 net23:68 0 1.18203e-18
C9_264 net23:71 vdd:477 5.21551e-19
C9_265 net23:71 vdd:479 1.52673e-18
C9_266 net23:71 vdd:489 8.99396e-20
C9_267 net23:71 XI1/net10:66 5.30689e-20
C9_268 net23:71 XI0/net10:67 1.11308e-21
Cg9_269 net23:71 0 1.80568e-19
C9_270 net23:69 XI1/net10:66 4.70013e-18
C9_271 net23:69 XI1/net10:650 6.4908e-19
C9_272 net23:69 XI1/net10:652 5.74537e-19
Cg9_273 net23:69 0 6.4967e-19
C9_274 net23:80 vdd:479 1.00397e-19
C9_275 net23:80 XI1/net10:66 3.95856e-19
C9_276 net23:80 XI0/net10:67 1.96017e-19
C9_277 net23:80 vdd:97 4.82798e-20
Cg9_278 net23:80 0 2.73628e-18
C9_279 net23:302 vdd:97 1.16587e-19
C9_280 net23:302 vss:98 1.16587e-19
Cg9_281 net23:302 0 1.52279e-19
C9_282 net23:308 vss:98 1.85919e-18
C9_283 net23:308 XI0/net10:67 1.28844e-18
C9_284 net23:308 vss:593 1.11802e-20
C9_285 net23:308 XI0/net10:695 3.53228e-21
C9_286 net23:308 XI0/net10:706 1.21267e-18
Cg9_287 net23:308 0 7.39985e-19
C9_288 net23:296 vdd:97 1.56452e-18
C9_289 net23:296 vdd:479 3.084e-18
Cg9_290 net23:296 0 6.83233e-19
C9_291 net23:257 vdd:97 2.22797e-19
C9_292 net23:257 vss:98 2.03146e-19
C9_293 net23:257 XI0/net10:695 3.39971e-19
Cg9_294 net23:257 0 1.05056e-18
C9_295 net23:263 vss:98 2.08334e-18
C9_296 net23:263 XI0/net10:67 1.12765e-18
C9_297 net23:263 XI0/net10:695 1.90398e-18
C9_298 net23:263 XI0/net10:706 3.53228e-21
Cg9_299 net23:263 0 1.17316e-18
R9_363 net23:857 net23:859 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1470 $lly=0.2363 $urx=0.1605 $ury=0.2467 $dir=0
R9_364 net23:857 net23:856 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.2415 $urx=0.1574 $ury=0.2520 $dir=1
R9_365 net23:857 net23:854 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.2285 $urx=0.1574 $ury=0.2415 $dir=1
R9_366 net23:857 net23:F60 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1335 $lly=0.2363 $urx=0.1470 $ury=0.2467 $dir=0
R9_367 net23:859 net23:860 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1575 $lly=0.2415 $urx=0.1605 $ury=0.2520 $dir=1
R9_368 net23:859 net23:858 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1575 $lly=0.2310 $urx=0.1605 $ury=0.2415 $dir=1
R9_369 net23:856 net23:F60 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1335 $lly=0.2468 $urx=0.1470 $ury=0.2520 $dir=0
R9_370 net23:856 net23:860 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1470 $lly=0.2468 $urx=0.1605 $ury=0.2520 $dir=0
R9_371 net23:856 net23:190 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.2520 $urx=0.1545 $ury=0.2640 $dir=1
R9_372 net23:854 net23:F60 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1335 $lly=0.2310 $urx=0.1470 $ury=0.2363 $dir=0
R9_373 net23:854 net23:858 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1470 $lly=0.2310 $urx=0.1605 $ury=0.2363 $dir=0
R9_374 net23:190 net23:189 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.2580 $urx=0.1535 $ury=0.2700
R9_375 net23:190 net23:862 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.2640 $urx=0.1545 $ury=0.2700 $dir=1
R9_376 net23:845 net23:176 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2520 $urx=0.0705 $ury=0.2640 $dir=1
R9_377 net23:845 net23:841 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0495 $lly=0.2468 $urx=0.0630 $ury=0.2520 $dir=0
R9_378 net23:845 net23:F71 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0630 $lly=0.2468 $urx=0.0765 $ury=0.2520 $dir=0
R9_379 net23:845 net23:846 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.2415 $urx=0.0734 $ury=0.2520 $dir=1
R9_380 net23:846 net23:843 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.2285 $urx=0.0734 $ury=0.2415 $dir=1
R9_381 net23:846 net23:840 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0495 $lly=0.2363 $urx=0.0630 $ury=0.2467 $dir=0
R9_382 net23:846 net23:F71 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0630 $lly=0.2363 $urx=0.0765 $ury=0.2467 $dir=0
R9_383 net23:843 net23:839 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0495 $lly=0.2310 $urx=0.0630 $ury=0.2363 $dir=0
R9_384 net23:843 net23:F71 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0630 $lly=0.2310 $urx=0.0765 $ury=0.2363 $dir=0
R9_385 net23:840 net23:841 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0495 $lly=0.2415 $urx=0.0525 $ury=0.2520 $dir=1
R9_386 net23:840 net23:839 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0495 $lly=0.2310 $urx=0.0525 $ury=0.2415 $dir=1
R9_387 net23:176 net23:175 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.2580 $urx=0.0695 $ury=0.2700
R9_388 net23:176 net23:861 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2640 $urx=0.0705 $ury=0.2700 $dir=1
R9_389 net23:829 net23:832 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.1775 $urx=0.0734 $ury=0.1905 $dir=1
R9_390 net23:829 net23:F29 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0630 $lly=0.1800 $urx=0.0765 $ury=0.1853 $dir=0
R9_391 net23:829 net23:F36 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0495 $lly=0.1800 $urx=0.0630 $ury=0.1853 $dir=0
R9_392 net23:832 net23:174 0.714286 $l=0.0015 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.1905 $urx=0.0734 $ury=0.1920 $dir=1
R9_393 net23:832 net23:F29 22.5 $l=0.0060 $w=0.0060 $lvl=5 $llx=0.0630 $lly=0.1853 $urx=0.0765 $ury=0.1913 $dir=0
R9_394 net23:832 net23:F36 22.3333 $l=0.0210 $w=0.0060 $lvl=5 $llx=0.0495 $lly=0.1853 $urx=0.0630 $ury=0.1913 $dir=0
R9_395 net23:174 net23:831 4.60512 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.1920 $urx=0.0734 $ury=0.2035 $dir=1
R9_396 net23:174 net23:F29 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0630 $lly=0.1913 $urx=0.0765 $ury=0.1965 $dir=0
R9_397 net23:174 net23:F36 18.6538 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0495 $lly=0.1913 $urx=0.0630 $ury=0.1965 $dir=0
R9_398 net23:174 net23:173 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.1860 $urx=0.0695 $ury=0.1980
R9_399 net23:831 net23:F36 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0495 $lly=0.1964 $urx=0.0630 $ury=0.2009 $dir=0
R9_400 net23:831 net23:F29 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0630 $lly=0.1964 $urx=0.0765 $ury=0.2009 $dir=0
R9_401 net23:305 net23:303 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.3750 $urx=25.0840 $ury=0.3960
R9_402 net23:305 net23:F25 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.3855 $urx=0.0915 $ury=0.3960 $dir=1
R9_403 net23:305 net23:309 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3960 $urx=0.0915 $ury=0.4270 $dir=1
R9_404 net23:F25 net23:303 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.3750 $urx=0.0915 $ury=0.3855 $dir=1
R9_405 net23:F67 net23:298 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.3240 $urx=0.0915 $ury=0.3345 $dir=1
R9_406 net23:F67 net23:299 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.3345 $urx=0.0915 $ury=0.3450 $dir=1
R9_407 net23:298 net23:299 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.3240 $urx=25.0840 $ury=0.3450
R9_408 net23:298 net23:872 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2930 $urx=0.0915 $ury=0.3240 $dir=1
R9_409 net23:260 net23:259 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.3750 $urx=25.0420 $ury=0.3960
R9_410 net23:260 net23:F34 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.3855 $urx=0.0495 $ury=0.3960 $dir=1
R9_411 net23:260 net23:265 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3960 $urx=0.0495 $ury=0.4270 $dir=1
R9_412 net23:F34 net23:259 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.3750 $urx=0.0495 $ury=0.3855 $dir=1
R9_413 net23:207 net23:208 54.9899 $a=0.00016800 $lvl=37 $llx=0.0280 $lly=0.3540 $urx=0.0420 $ury=0.3660
R9_414 net23:207 net23:866 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0280 $lly=0.3600 $urx=0.0420 $ury=0.3700 $dir=1
R9_415 net23:207 net23:205 42.0001 $l=0.0960 $w=0.0140 $lvl=15 $llx=0.0280 $lly=0.2640 $urx=0.0420 $ury=0.3600 $dir=1
R9_416 net23:208 net23:68 11.8133 $l=0.0190 $w=0.0120 $lvl=13 $llx=0.0160 $lly=0.3540 $urx=0.0350 $ury=0.3660 $dir=0
R9_417 net23:208 net23:139 4.35226 $l=0.0070 $w=0.0120 $lvl=13 $llx=0.0350 $lly=0.3540 $urx=0.0420 $ury=0.3660 $dir=0
R9_418 net23:205 net23:206 54.9899 $a=0.00016800 $lvl=37 $llx=0.0280 $lly=0.2580 $urx=0.0420 $ury=0.2700
R9_419 net23:205 net23:203 31.5001 $l=0.0720 $w=0.0140 $lvl=15 $llx=0.0280 $lly=0.1920 $urx=0.0420 $ury=0.2640 $dir=1
R9_420 net23:206 net23:71 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0240 $lly=0.2580 $urx=0.0350 $ury=0.2700 $dir=0
R9_421 net23:206 net23:175 17.409 $l=0.0280 $w=0.0120 $lvl=13 $llx=0.0350 $lly=0.2580 $urx=0.0630 $ury=0.2700 $dir=0
R9_422 net23:203 net23:204 54.9899 $a=0.00016800 $lvl=37 $llx=0.0280 $lly=0.1860 $urx=0.0420 $ury=0.1980
R9_423 net23:203 net23:80 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0280 $lly=0.1820 $urx=0.0420 $ury=0.1920 $dir=1
R9_424 net23:204 net23:69 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0240 $lly=0.1860 $urx=0.0350 $ury=0.1980 $dir=0
R9_425 net23:204 net23:173 17.409 $l=0.0280 $w=0.0120 $lvl=13 $llx=0.0350 $lly=0.1860 $urx=0.0630 $ury=0.1980 $dir=0
R9_426 net23:189 net23:865 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.2580 $urx=0.1595 $ury=0.2700 $dir=0
R9_427 net23:189 net23:175 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.2580 $urx=0.1470 $ury=0.2700 $dir=0
R9_428 net23:173 net23:864 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.1860 $urx=0.0755 $ury=0.1980 $dir=0
R9_429 net23:145 net23:146 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.3540 $urx=0.0915 $ury=0.3660
R9_430 net23:145 net23:863 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.3540 $urx=0.0960 $ury=0.3660 $dir=0
R9_431 net23:145 net23:139 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.3540 $urx=0.0840 $ury=0.3660 $dir=0
R9_432 net23:146 net23:300 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3450 $urx=0.0915 $ury=0.3600 $dir=1
R9_433 net23:146 net23:301 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3450 $urx=0.0915 $ury=0.3600 $dir=1
R9_434 net23:146 net23:303 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3600 $urx=0.0915 $ury=0.3750 $dir=1
R9_435 net23:146 net23:299 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3450 $urx=0.0915 $ury=0.3600 $dir=1
R9_436 net23:146 net23:304 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3600 $urx=0.0915 $ury=0.3750 $dir=1
R9_437 net23:146 net23:302 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3600 $urx=0.0915 $ury=0.3750 $dir=1
R9_438 net23:300 net23:296 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3240 $urx=0.0915 $ury=0.3450 $dir=1
R9_439 net23:301 net23:297 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3240 $urx=0.0915 $ury=0.3450 $dir=1
R9_440 net23:139 net23:140 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.3540 $urx=0.0495 $ury=0.3660
R9_441 net23:140 net23:867 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3480 $urx=0.0495 $ury=0.3600 $dir=1
R9_442 net23:140 net23:868 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3480 $urx=0.0495 $ury=0.3600 $dir=1
R9_443 net23:140 net23:869 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3480 $urx=0.0495 $ury=0.3600 $dir=1
R9_444 net23:140 net23:259 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3600 $urx=0.0495 $ury=0.3750 $dir=1
R9_445 net23:140 net23:257 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3600 $urx=0.0495 $ury=0.3750 $dir=1
R9_446 net23:140 net23:258 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3600 $urx=0.0495 $ury=0.3750 $dir=1
R9_447 net23:304 net23:307 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3750 $urx=0.0915 $ury=0.3960 $dir=1
R9_448 net23:307 net23:310 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3960 $urx=0.0915 $ury=0.4270 $dir=1
R9_449 net23:302 net23:306 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3750 $urx=0.0915 $ury=0.3960 $dir=1
R9_450 net23:306 net23:308 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3960 $urx=0.0915 $ury=0.4270 $dir=1
R9_451 net23:297 net23:871 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2930 $urx=0.0915 $ury=0.3240 $dir=1
R9_452 net23:296 net23:870 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2930 $urx=0.0915 $ury=0.3240 $dir=1
R9_453 net23:257 net23:262 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3750 $urx=0.0495 $ury=0.3960 $dir=1
R9_454 net23:262 net23:263 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3960 $urx=0.0495 $ury=0.4270 $dir=1
R9_455 net23:258 net23:261 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3750 $urx=0.0495 $ury=0.3960 $dir=1
R9_456 net23:261 net23:264 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3960 $urx=0.0495 $ury=0.4270 $dir=1

*|NET net21 0.000163503PF
*|I (net21:F43 XI2/MM1 GATE I 3.15e-19 0.2520 0.2415) // $llx=0.2520 $lly=0.2415 $urx=0.2520 $ury=0.2415 $lvl=9
*|I (net21:F22 XI2/MM5 GATE I 3.15e-19 0.2520 0.1905) // $llx=0.2520 $lly=0.1905 $urx=0.2520 $ury=0.1905 $lvl=8
*|I (net21:F85 XI1/MM2@2 GATE I 3.15e-19 0.1680 0.1905) // $llx=0.1680 $lly=0.1905 $urx=0.1680 $ury=0.1905 $lvl=8
*|I (net21:F61 XI1/MM0 GATE I 3.15e-19 0.1260 0.2415) // $llx=0.1260 $lly=0.2415 $urx=0.1260 $ury=0.2415 $lvl=9
*|I (net21:F94 XI1/MM2 GATE I 3.15e-19 0.1260 0.1905) // $llx=0.1260 $lly=0.1905 $urx=0.1260 $ury=0.1905 $lvl=8
*|I (net21:F57 XI0/MM0 DRN B 0 0.1335 0.3345) // $llx=0.1335 $lly=0.3345 $urx=0.1335 $ury=0.3345 $lvl=6
*|I (net21:F26 XI0/MM5@2 DRN B 0 0.0765 0.3855) // $llx=0.0765 $lly=0.3855 $urx=0.0765 $ury=0.3855 $lvl=5
*|I (net21:F33 XI0/MM5 DRN B 0 0.0495 0.3855) // $llx=0.0495 $lly=0.3855 $urx=0.0495 $ury=0.3855 $lvl=5
*|I (net21:F68 XI0/MM1 DRN B 0 0.0765 0.3345) // $llx=0.0765 $lly=0.3345 $urx=0.0765 $ury=0.3345 $lvl=6
C11_300 net21:916 vdd:479 5.67874e-21
C11_301 net21:916 net23:854 4.58191e-19
C11_302 net21:916 net23:856 9.06939e-19
C11_303 net21:916 vss:591 4.98817e-21
C11_304 net21:916 vss:593 1.12448e-18
C11_305 net21:916 net23:71 6.07396e-20
C11_306 net21:916 vdd:97 1.03613e-18
C11_307 net21:916 vss:98 1.89441e-20
Cg11_308 net21:916 0 2.99241e-18
C11_309 net21:914 vdd:479 4.51763e-20
C11_310 net21:914 net23:854 1.35318e-18
C11_311 net21:914 net23:856 4.97765e-21
C11_312 net21:914 vss:591 2.78542e-18
C11_313 net21:914 vss:593 7.90993e-19
C11_314 net21:914 net23:71 6.3058e-20
C11_315 net21:914 vdd:97 8.57401e-19
C11_316 net21:914 vss:98 9.40799e-20
C11_317 net21:914 vss:580 9.45689e-21
Cg11_318 net21:914 0 3.65073e-18
C11_319 net21:903 XI0/net10:67 5.74162e-19
C11_320 net21:903 net23:68 1.32589e-19
C11_321 net21:903 XI0/net10:704 1.05772e-20
C11_322 net21:903 net23:302 3.43374e-19
C11_323 net21:903 net23:305 1.53275e-18
C11_324 net21:903 net23:308 3.42031e-19
C11_325 net21:903 vss:98 9.96303e-19
Cg11_326 net21:903 0 3.54836e-19
C11_327 net21:901 net23:843 8.07967e-21
C11_328 net21:901 XI0/net10:695 4.54051e-20
C11_329 net21:901 vss:98 5.26964e-19
C11_330 net21:901 vdd:97 5.01345e-20
C11_331 net21:901 net23:68 5.0539e-20
C11_332 net21:901 XI0/net10:67 5.30611e-19
Cg11_333 net21:901 0 8.57594e-20
C11_334 net21:890 vdd:479 5.67874e-21
C11_335 net21:890 vdd:489 2.30138e-20
C11_336 net21:890 net23:68 4.09929e-19
C11_337 net21:890 net23:71 6.35221e-20
C11_338 net21:890 net23:296 1.90357e-18
C11_339 net21:890 net23:299 1.49441e-18
C11_340 net21:890 net23:302 3.42031e-19
C11_341 net21:890 vdd:97 9.35017e-19
C11_342 net21:890 net23:843 4.58191e-19
C11_343 net21:890 net23:845 8.51509e-19
Cg11_344 net21:890 0 6.50855e-19
C11_345 net21:888 net23:68 3.48744e-19
C11_346 net21:888 net23:71 5.40666e-20
C11_347 net21:888 net23:80 4.44196e-20
C11_348 net21:888 net23:829 8.07967e-21
C11_349 net21:888 vdd:97 4.73158e-19
C11_350 net21:888 net23:257 6.06642e-19
C11_351 net21:888 vss:98 8.03202e-20
C11_352 net21:888 net23:843 1.011e-18
C11_353 net21:888 net23:845 3.53721e-20
Cg11_354 net21:888 0 1.83141e-18
C11_355 net21:335 vdd:479 1.48567e-18
C11_356 net21:335 net23:71 2.39447e-19
C11_357 net21:86 vdd:479 2.58159e-19
C11_358 net21:86 net23:854 5.15593e-20
C11_359 net21:86 net23:856 7.52942e-20
C11_360 net21:86 XI1/net10:66 4.38007e-19
C11_361 net21:86 XI0/net10:67 3.3323e-21
C11_362 net21:86 net23:69 3.58251e-20
C11_363 net21:86 net23:71 1.85109e-18
C11_364 net21:86 XI1/net10:663 3.36059e-20
C11_365 net21:86 net23:80 2.44528e-19
C11_366 net21:86 vdd:97 4.82798e-20
Cg11_367 net21:86 0 2.15286e-18
C11_368 net21:82 vdd:479 3.35297e-20
C11_369 net21:82 XI0/net10:67 3.7961e-19
C11_370 net21:82 net23:68 1.04612e-18
C11_371 net21:82 net23:71 1.48286e-19
C11_372 net21:82 net23:80 5.94582e-18
C11_373 net21:82 net23:296 8.83987e-21
C11_374 net21:82 net23:299 5.29339e-20
C11_375 net21:82 vdd:97 3.01749e-21
Cg11_376 net21:82 0 1.15573e-18
C11_377 net21:76 net23:68 3.02511e-18
C11_378 net21:76 net23:80 1.49566e-19
C11_379 net21:76 net23:260 6.44126e-19
C11_380 net21:76 net23:305 6.415e-19
C11_381 net21:76 XI0/net10:695 1.47823e-19
C11_382 net21:76 XI0/net10:67 3.03497e-18
Cg11_383 net21:76 0 2.37981e-19
C11_384 net21:75 vdd:477 4.51017e-20
C11_385 net21:75 vdd:479 1.52214e-18
C11_386 net21:75 net23:854 6.32107e-20
C11_387 net21:75 net23:856 8.63488e-20
C11_388 net21:75 vdd:489 3.17818e-19
C11_389 net21:75 XI0/net10:67 1.05338e-19
C11_390 net21:75 net23:68 1.32694e-18
C11_391 net21:75 net23:71 2.74569e-18
C11_392 net21:75 net23:80 6.48054e-19
C11_393 net21:75 net23:296 9.21629e-19
C11_394 net21:75 net23:299 2.35846e-19
C11_395 net21:75 net23:843 6.54415e-20
C11_396 net21:75 net23:845 6.73259e-20
Cg11_397 net21:75 0 7.99235e-20
C11_398 net21:377 vss:110 1.54509e-19
C11_399 net21:377 vdd:97 1.7416e-19
C11_400 net21:377 vss:582 3.45112e-19
C11_401 net21:377 net23:854 6.06642e-19
C11_402 net21:377 net23:856 1.38045e-19
Cg11_403 net21:377 0 7.23707e-19
C11_404 net21:374 vss:110 4.26933e-34
C11_405 net21:374 XI1/net10:66 2.38608e-19
C11_406 net21:374 vss:582 1.53685e-18
C11_407 net21:329 XI1/net10:66 2.35427e-19
C11_408 net21:329 XI1/net10:663 1.50645e-18
C11_409 net21:77 vdd:477 2.05919e-19
C11_410 net21:77 vdd:479 9.69439e-20
C11_411 net21:77 net23:854 3.43378e-19
C11_412 net21:77 net23:856 3.37601e-19
C11_413 net21:77 XI1/net10:66 2.39569e-18
C11_414 net21:77 XI0/net10:67 8.03618e-20
C11_415 net21:77 net23:71 1.32134e-18
C11_416 net21:77 XI1/net10:661 2.23908e-19
C11_417 net21:77 net23:80 2.74743e-20
C11_418 net21:77 XI1/net10:663 1.77252e-19
C11_419 net21:77 vss:613 8.15113e-20
C11_420 net21:77 vss:615 1.9329e-19
C11_421 net21:77 XI1/net10:672 6.76365e-19
C11_422 net21:77 net23:831 1.13722e-20
C11_423 net21:77 XI1/net10:674 4.27825e-19
C11_424 net21:77 vss:626 6.26967e-19
C11_425 net21:77 vdd:523 7.17771e-19
C11_426 net21:77 vss:580 3.56155e-19
C11_427 net21:77 vss:582 5.04746e-19
Cg11_428 net21:77 0 1.50205e-18
C11_429 net21:425 vss:110 2.01301e-19
C11_430 net21:425 vdd:97 2.01301e-19
Cg11_431 net21:425 0 5.32565e-19
C11_432 net21:431 vdd:97 2.28131e-18
C11_433 net21:431 vss:98 1.72934e-19
C11_434 net21:431 net23:71 8.66171e-20
C11_435 net21:431 vdd:479 2.5171e-20
C11_436 net21:431 vdd:525 3.49601e-18
C11_437 net21:431 net23:856 3.43618e-19
Cg11_438 net21:431 0 8.26012e-19
C11_439 net21:419 vss:110 1.42825e-18
C11_440 net21:419 XI1/net10:66 4.24416e-19
C11_441 net21:419 vss:615 3.27738e-18
C11_442 net21:419 XI1/net10:674 6.706e-19
C11_443 net21:419 vss:582 6.17998e-21
Cg11_444 net21:419 0 2.81897e-19
C11_445 net21:371 vss:110 1.38267e-18
C11_446 net21:371 XI1/net10:66 1.1798e-18
C11_447 net21:371 vss:615 3.54843e-20
C11_448 net21:371 XI1/net10:674 1.19614e-18
C11_449 net21:371 vss:582 3.76992e-18
Cg11_450 net21:371 0 5.29102e-19
C11_451 net21:332 vdd:479 3.46221e-19
C11_452 net21:332 vss:110 1.15353e-19
C11_453 net21:332 XI1/net10:663 3.46221e-19
C11_454 net21:332 vdd:97 1.15353e-19
Cg11_455 net21:332 0 1.50674e-19
C11_456 net21:338 vdd:97 1.47824e-18
C11_457 net21:338 net23:71 1.22403e-18
C11_458 net21:338 vdd:479 3.72631e-18
C11_459 net21:338 vdd:525 5.06842e-22
C11_460 net21:338 net23:856 1.21279e-18
Cg11_461 net21:338 0 5.35088e-19
C11_462 net21:326 vss:110 1.22021e-18
C11_463 net21:326 XI1/net10:66 1.06934e-18
C11_464 net21:326 XI1/net10:663 1.9025e-18
C11_465 net21:326 vss:582 3.07645e-18
Cg11_466 net21:326 0 3.65973e-19
R11_457 net21:917 net21:919 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1470 $lly=0.3293 $urx=0.1605 $ury=0.3397 $dir=0
R11_458 net21:917 net21:916 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.3345 $urx=0.1574 $ury=0.3475 $dir=1
R11_459 net21:917 net21:914 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.3240 $urx=0.1574 $ury=0.3345 $dir=1
R11_460 net21:917 net21:F57 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1335 $lly=0.3293 $urx=0.1470 $ury=0.3397 $dir=0
R11_461 net21:919 net21:920 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1575 $lly=0.3345 $urx=0.1605 $ury=0.3450 $dir=1
R11_462 net21:919 net21:918 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1575 $lly=0.3240 $urx=0.1605 $ury=0.3345 $dir=1
R11_463 net21:916 net21:F57 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1335 $lly=0.3398 $urx=0.1470 $ury=0.3450 $dir=0
R11_464 net21:916 net21:920 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1470 $lly=0.3398 $urx=0.1605 $ury=0.3450 $dir=0
R11_465 net21:914 net21:F57 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1335 $lly=0.3240 $urx=0.1470 $ury=0.3293 $dir=0
R11_466 net21:914 net21:918 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1470 $lly=0.3240 $urx=0.1605 $ury=0.3293 $dir=0
R11_467 net21:914 net21:192 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.3120 $urx=0.1545 $ury=0.3240 $dir=1
R11_468 net21:192 net21:191 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.3060 $urx=0.1535 $ury=0.3180
R11_469 net21:192 net21:922 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.3060 $urx=0.1545 $ury=0.3120 $dir=1
R11_470 net21:903 net21:905 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.3855 $urx=0.0734 $ury=0.3985 $dir=1
R11_471 net21:903 net21:F33 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0495 $lly=0.3908 $urx=0.0630 $ury=0.3960 $dir=0
R11_472 net21:903 net21:F26 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0630 $lly=0.3908 $urx=0.0765 $ury=0.3960 $dir=0
R11_473 net21:905 net21:180 0.714286 $l=0.0015 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.3840 $urx=0.0734 $ury=0.3855 $dir=1
R11_474 net21:905 net21:F26 22.5 $l=0.0060 $w=0.0060 $lvl=5 $llx=0.0630 $lly=0.3848 $urx=0.0765 $ury=0.3908 $dir=0
R11_475 net21:905 net21:F33 22.3333 $l=0.0210 $w=0.0060 $lvl=5 $llx=0.0495 $lly=0.3848 $urx=0.0630 $ury=0.3908 $dir=0
R11_476 net21:180 net21:901 4.60512 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.3725 $urx=0.0734 $ury=0.3840 $dir=1
R11_477 net21:180 net21:F26 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0630 $lly=0.3795 $urx=0.0765 $ury=0.3848 $dir=0
R11_478 net21:180 net21:F33 18.3019 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0495 $lly=0.3795 $urx=0.0630 $ury=0.3848 $dir=0
R11_479 net21:180 net21:179 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.3780 $urx=0.0695 $ury=0.3900
R11_480 net21:901 net21:F26 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0630 $lly=0.3750 $urx=0.0765 $ury=0.3795 $dir=0
R11_481 net21:901 net21:F33 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0495 $lly=0.3750 $urx=0.0630 $ury=0.3795 $dir=0
R11_482 net21:890 net21:F68 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0630 $lly=0.3398 $urx=0.0765 $ury=0.3450 $dir=0
R11_483 net21:890 net21:886 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0495 $lly=0.3398 $urx=0.0630 $ury=0.3450 $dir=0
R11_484 net21:890 net21:891 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3345 $urx=0.0734 $ury=0.3475 $dir=1
R11_485 net21:891 net21:888 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3240 $urx=0.0734 $ury=0.3345 $dir=1
R11_486 net21:891 net21:885 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0495 $lly=0.3293 $urx=0.0630 $ury=0.3397 $dir=0
R11_487 net21:891 net21:F68 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0630 $lly=0.3293 $urx=0.0765 $ury=0.3397 $dir=0
R11_488 net21:888 net21:F68 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0630 $lly=0.3240 $urx=0.0765 $ury=0.3293 $dir=0
R11_489 net21:888 net21:178 10 $l=0.0120 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3120 $urx=0.0705 $ury=0.3240 $dir=1
R11_490 net21:888 net21:884 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0495 $lly=0.3240 $urx=0.0630 $ury=0.3293 $dir=0
R11_491 net21:885 net21:886 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0495 $lly=0.3345 $urx=0.0525 $ury=0.3450 $dir=1
R11_492 net21:885 net21:884 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0495 $lly=0.3240 $urx=0.0525 $ury=0.3345 $dir=1
R11_493 net21:178 net21:177 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.3060 $urx=0.0695 $ury=0.3180
R11_494 net21:178 net21:921 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3060 $urx=0.0705 $ury=0.3120 $dir=1
R11_495 net21:428 net21:427 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.7480 $lly=0.2310 $urx=25.2520 $ury=0.2520
R11_496 net21:428 net21:F43 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.2445 $lly=0.2415 $urx=0.2595 $ury=0.2520 $dir=1
R11_497 net21:428 net21:433 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.2520 $urx=0.2595 $ury=0.2830 $dir=1
R11_498 net21:F43 net21:427 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.2445 $lly=0.2310 $urx=0.2595 $ury=0.2415 $dir=1
R11_499 net21:F22 net21:420 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.1800 $urx=0.2595 $ury=0.1905 $dir=1
R11_500 net21:F22 net21:422 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.1905 $urx=0.2595 $ury=0.2010 $dir=1
R11_501 net21:420 net21:422 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.7480 $lly=0.1800 $urx=25.2520 $ury=0.2010
R11_502 net21:420 net21:935 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.1490 $urx=0.2595 $ury=0.1800 $dir=1
R11_503 net21:F85 net21:373 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.1800 $urx=0.1755 $ury=0.1905 $dir=1
R11_504 net21:F85 net21:374 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.1905 $urx=0.1755 $ury=0.2010 $dir=1
R11_505 net21:373 net21:374 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8320 $lly=0.1800 $urx=25.1680 $ury=0.2010
R11_506 net21:373 net21:933 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.1490 $urx=0.1755 $ury=0.1800 $dir=1
R11_507 net21:F61 net21:335 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.2415 $urx=0.1335 $ury=0.2520 $dir=1
R11_508 net21:F61 net21:334 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.2310 $urx=0.1335 $ury=0.2415 $dir=1
R11_509 net21:335 net21:334 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.8740 $lly=0.2310 $urx=25.1260 $ury=0.2520
R11_510 net21:335 net21:340 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2520 $urx=0.1335 $ury=0.2830 $dir=1
R11_511 net21:F94 net21:327 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.1800 $urx=0.1335 $ury=0.1905 $dir=1
R11_512 net21:F94 net21:329 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.1905 $urx=0.1335 $ury=0.2010 $dir=1
R11_513 net21:327 net21:329 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8740 $lly=0.1800 $urx=25.1260 $ury=0.2010
R11_514 net21:327 net21:929 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.1490 $urx=0.1335 $ury=0.1800 $dir=1
R11_515 net21:927 net21:221 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1400 $lly=0.3120 $urx=0.1540 $ury=0.3220 $dir=1
R11_516 net21:221 net21:219 42.0001 $l=0.0960 $w=0.0140 $lvl=15 $llx=0.1400 $lly=0.2160 $urx=0.1540 $ury=0.3120 $dir=1
R11_517 net21:221 net21:191 54.9899 $a=0.00016800 $lvl=37 $llx=0.1400 $lly=0.3060 $urx=0.1540 $ury=0.3180
R11_518 net21:219 net21:220 54.9899 $a=0.00016800 $lvl=37 $llx=0.1400 $lly=0.2100 $urx=0.1540 $ury=0.2220
R11_519 net21:219 net21:86 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1400 $lly=0.2060 $urx=0.1540 $ury=0.2160 $dir=1
R11_520 net21:220 net21:155 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.2100 $urx=0.1680 $ury=0.2220 $dir=0
R11_521 net21:220 net21:149 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.1260 $lly=0.2100 $urx=0.1470 $ury=0.2220 $dir=0
R11_522 net21:211 net21:213 31.5001 $l=0.0720 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3120 $urx=0.0700 $ury=0.3840 $dir=1
R11_523 net21:211 net21:82 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3020 $urx=0.0700 $ury=0.3120 $dir=1
R11_524 net21:211 net21:177 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.3060 $urx=0.0700 $ury=0.3180
R11_525 net21:213 net21:926 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3840 $urx=0.0700 $ury=0.3940 $dir=1
R11_526 net21:213 net21:179 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.3780 $urx=0.0700 $ury=0.3900
R11_527 net21:191 net21:923 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.3060 $urx=0.1595 $ury=0.3180 $dir=0
R11_528 net21:191 net21:177 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.3060 $urx=0.1470 $ury=0.3180 $dir=0
R11_529 net21:179 net21:76 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0505 $lly=0.3780 $urx=0.0630 $ury=0.3900 $dir=0
R11_530 net21:179 net21:924 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.3780 $urx=0.0755 $ury=0.3900 $dir=0
R11_531 net21:177 net21:75 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0505 $lly=0.3060 $urx=0.0630 $ury=0.3180 $dir=0
R11_532 net21:163 net21:164 31.94 $a=0.00018000 $lvl=35 $llx=0.2445 $lly=0.2100 $urx=0.2595 $ury=0.2220
R11_533 net21:163 net21:925 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.2520 $lly=0.2100 $urx=0.2640 $ury=0.2220 $dir=0
R11_534 net21:163 net21:155 52.2271 $l=0.0840 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.2100 $urx=0.2520 $ury=0.2220 $dir=0
R11_535 net21:164 net21:423 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2010 $urx=0.2595 $ury=0.2160 $dir=1
R11_536 net21:164 net21:422 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2010 $urx=0.2595 $ury=0.2160 $dir=1
R11_537 net21:164 net21:424 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.2010 $urx=0.2595 $ury=0.2160 $dir=1
R11_538 net21:164 net21:427 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.2160 $urx=0.2595 $ury=0.2310 $dir=1
R11_539 net21:164 net21:426 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2160 $urx=0.2595 $ury=0.2310 $dir=1
R11_540 net21:164 net21:425 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2160 $urx=0.2595 $ury=0.2310 $dir=1
R11_541 net21:423 net21:419 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.1800 $urx=0.2595 $ury=0.2010 $dir=1
R11_542 net21:424 net21:421 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.1800 $urx=0.2595 $ury=0.2010 $dir=1
R11_543 net21:155 net21:156 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.2100 $urx=0.1755 $ury=0.2220
R11_544 net21:156 net21:376 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2010 $urx=0.1755 $ury=0.2160 $dir=1
R11_545 net21:156 net21:377 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2160 $urx=0.1755 $ury=0.2280 $dir=1
R11_546 net21:156 net21:375 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2010 $urx=0.1755 $ury=0.2160 $dir=1
R11_547 net21:156 net21:378 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2160 $urx=0.1755 $ury=0.2280 $dir=1
R11_548 net21:156 net21:374 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2010 $urx=0.1755 $ury=0.2160 $dir=1
R11_549 net21:156 net21:379 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2160 $urx=0.1755 $ury=0.2280 $dir=1
R11_550 net21:376 net21:371 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.1800 $urx=0.1755 $ury=0.2010 $dir=1
R11_551 net21:375 net21:372 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1800 $urx=0.1755 $ury=0.2010 $dir=1
R11_552 net21:149 net21:150 31.94 $a=0.00018000 $lvl=35 $llx=0.1185 $lly=0.2100 $urx=0.1335 $ury=0.2220
R11_553 net21:149 net21:77 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.1140 $lly=0.2100 $urx=0.1260 $ury=0.2220 $dir=0
R11_554 net21:150 net21:330 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2010 $urx=0.1335 $ury=0.2160 $dir=1
R11_555 net21:150 net21:329 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2010 $urx=0.1335 $ury=0.2160 $dir=1
R11_556 net21:150 net21:331 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2010 $urx=0.1335 $ury=0.2160 $dir=1
R11_557 net21:150 net21:334 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2160 $urx=0.1335 $ury=0.2310 $dir=1
R11_558 net21:150 net21:333 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2160 $urx=0.1335 $ury=0.2310 $dir=1
R11_559 net21:150 net21:332 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2160 $urx=0.1335 $ury=0.2310 $dir=1
R11_560 net21:330 net21:326 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1800 $urx=0.1335 $ury=0.2010 $dir=1
R11_561 net21:331 net21:328 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1800 $urx=0.1335 $ury=0.2010 $dir=1
R11_562 net21:426 net21:430 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2310 $urx=0.2595 $ury=0.2520 $dir=1
R11_563 net21:430 net21:432 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.2520 $urx=0.2595 $ury=0.2830 $dir=1
R11_564 net21:425 net21:429 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2310 $urx=0.2595 $ury=0.2520 $dir=1
R11_565 net21:429 net21:431 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.2520 $urx=0.2595 $ury=0.2830 $dir=1
R11_566 net21:421 net21:936 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.1490 $urx=0.2595 $ury=0.1800 $dir=1
R11_567 net21:419 net21:934 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.1490 $urx=0.2595 $ury=0.1800 $dir=1
R11_568 net21:371 net21:931 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.1490 $urx=0.1755 $ury=0.1800 $dir=1
R11_569 net21:372 net21:932 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1490 $urx=0.1755 $ury=0.1800 $dir=1
R11_570 net21:333 net21:337 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2310 $urx=0.1335 $ury=0.2520 $dir=1
R11_571 net21:337 net21:339 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2520 $urx=0.1335 $ury=0.2830 $dir=1
R11_572 net21:332 net21:336 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2310 $urx=0.1335 $ury=0.2520 $dir=1
R11_573 net21:336 net21:338 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2520 $urx=0.1335 $ury=0.2830 $dir=1
R11_574 net21:328 net21:930 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1490 $urx=0.1335 $ury=0.1800 $dir=1
R11_575 net21:326 net21:928 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1490 $urx=0.1335 $ury=0.1800 $dir=1

*|NET net18 0.000199314PF
*|I (net18:F55 XI3/MM5@6 GATE I 3.15e-19 0.2520 0.0975) // $llx=0.2520 $lly=0.0975 $urx=0.2520 $ury=0.0975 $lvl=8
*|I (net18:F46 XI3/MM1@6 GATE I 3.15e-19 0.2520 0.0465) // $llx=0.2520 $lly=0.0465 $urx=0.2520 $ury=0.0465 $lvl=9
*|I (net18:F79 XI3/MM5 GATE I 3.15e-19 0.2100 0.0975) // $llx=0.2100 $lly=0.0975 $urx=0.2100 $ury=0.0975 $lvl=8
*|I (net18:F49 XI3/MM1 GATE I 3.15e-19 0.2100 0.0465) // $llx=0.2100 $lly=0.0465 $urx=0.2100 $ury=0.0465 $lvl=9
*|I (net18:F88 XI3/MM5@2 GATE I 3.15e-19 0.1680 0.0975) // $llx=0.1680 $lly=0.0975 $urx=0.1680 $ury=0.0975 $lvl=8
*|I (net18:F52 XI3/MM1@2 GATE I 3.15e-19 0.1680 0.0465) // $llx=0.1680 $lly=0.0465 $urx=0.1680 $ury=0.0465 $lvl=9
*|I (net18:F97 XI3/MM5@3 GATE I 3.15e-19 0.1260 0.0975) // $llx=0.1260 $lly=0.0975 $urx=0.1260 $ury=0.0975 $lvl=8
*|I (net18:F64 XI3/MM1@3 GATE I 3.15e-19 0.1260 0.0465) // $llx=0.1260 $lly=0.0465 $urx=0.1260 $ury=0.0465 $lvl=9
*|I (net18:F31 XI3/MM5@4 GATE I 3.15e-19 0.0840 0.0975) // $llx=0.0840 $lly=0.0975 $urx=0.0840 $ury=0.0975 $lvl=8
*|I (net18:F73 XI3/MM1@4 GATE I 3.15e-19 0.0840 0.0465) // $llx=0.0840 $lly=0.0465 $urx=0.0840 $ury=0.0465 $lvl=9
*|I (net18:F40 XI3/MM5@5 GATE I 3.15e-19 0.0420 0.0975) // $llx=0.0420 $lly=0.0975 $urx=0.0420 $ury=0.0975 $lvl=8
*|I (net18:F76 XI3/MM1@5 GATE I 3.15e-19 0.0420 0.0465) // $llx=0.0420 $lly=0.0465 $urx=0.0420 $ury=0.0465 $lvl=9
*|I (net18:F44 XI2/MM1 DRN B 0 0.2445 0.2415) // $llx=0.2445 $lly=0.2415 $urx=0.2445 $ury=0.2415 $lvl=6
*|I (net18:F23 XI2/MM5 DRN B 0 0.2445 0.1905) // $llx=0.2445 $lly=0.1905 $urx=0.2445 $ury=0.1905 $lvl=5
C10_467 net18:974 saob:800 8.07967e-21
C10_468 net18:974 vss:110 4.65398e-20
C10_469 net18:974 vss:98 1.37471e-19
C10_470 net18:974 vdd:97 1.17781e-18
C10_471 net18:974 net21:77 6.43054e-19
Cg10_472 net18:974 0 2.31804e-18
C10_473 net18:961 net21:425 2.91544e-18
C10_474 net18:961 net21:428 1.60425e-18
C10_475 net18:961 vss:110 7.52669e-19
C10_476 net18:961 saob:800 3.63887e-19
C10_477 net18:961 net21:377 7.66297e-19
C10_478 net18:961 saob:802 6.05066e-19
C10_479 net18:961 net21:431 3.8791e-19
C10_480 net18:961 net21:332 2.40373e-21
C10_481 net18:961 saob:74 6.23651e-20
C10_482 net18:961 net21:77 1.34788e-18
C10_483 net18:961 XI1/net10:672 5.17331e-20
C10_484 net18:961 XI1/net10:674 4.49728e-20
C10_485 net18:961 vss:626 1.22196e-20
C10_486 net18:961 vdd:97 1.45916e-18
C10_487 net18:961 vss:98 1.32735e-19
C10_488 net18:961 vdd:523 7.54797e-20
C10_489 net18:961 net21:419 3.64159e-19
C10_490 net18:961 net21:422 1.6007e-18
Cg10_491 net18:961 0 1.0611e-18
C10_492 net18:959 vss:110 4.51616e-19
C10_493 net18:959 saob:800 1.04227e-18
C10_494 net18:959 saob:802 3.56501e-20
C10_495 net18:959 XI1/net10:66 5.1694e-20
C10_496 net18:959 saob:74 7.46782e-20
C10_497 net18:959 net21:77 2.8763e-19
C10_498 net18:959 XI1/net10:672 1.54924e-18
C10_499 net18:959 XI1/net10:674 2.4463e-18
C10_500 net18:959 vdd:97 8.25364e-20
C10_501 net18:959 saob:789 8.07967e-21
C10_502 net18:413 saob:802 1.57036e-18
C10_503 net18:413 net21:419 2.66191e-20
C10_504 net18:398 vss:604 1.53668e-18
C10_505 net18:398 saob:74 2.39447e-19
C10_506 net18:365 saob:780 1.53866e-18
C10_507 net18:365 vss:110 4.26933e-34
C10_508 net18:365 saob:74 2.43086e-19
C10_509 net18:365 net21:371 2.66191e-20
C10_510 net18:320 vss:571 1.49441e-18
C10_511 net18:320 saob:83 6.22981e-20
C10_512 net18:320 saob:74 2.36198e-19
C10_513 net18:320 net21:326 2.66191e-20
C10_514 net18:275 saob:758 1.48315e-18
C10_515 net18:275 saob:83 9.43398e-20
C10_516 net18:275 saob:74 2.39379e-19
C10_517 net18:242 vss:560 1.52359e-18
C10_518 net18:88 net21:371 1.35001e-20
C10_519 net18:88 vss:110 4.82798e-20
C10_520 net18:88 saob:800 2.58538e-20
C10_521 net18:88 saob:802 1.06594e-19
C10_522 net18:88 XI1/net10:66 8.41926e-19
C10_523 net18:88 saob:73 4.37935e-19
C10_524 net18:88 vss:604 6.49106e-20
C10_525 net18:88 saob:74 2.05595e-18
C10_526 net18:88 net21:77 5.34727e-19
C10_527 net18:88 vdd:502 2.99587e-20
C10_528 net18:88 saob:83 6.65043e-19
C10_529 net18:88 vss:615 3.263e-19
C10_530 net18:88 net21:86 3.03381e-19
C10_531 net18:88 net21:419 1.60574e-20
C10_532 net18:88 saob:791 1.1577e-35
C10_533 net18:88 vss:582 3.38267e-21
Cg10_534 net18:88 0 3.07755e-18
C10_535 net18:79 net21:86 4.88839e-20
C10_536 net18:79 XI1/net10:672 1.94405e-19
C10_537 net18:79 XI1/net10:674 6.59986e-20
C10_538 net18:79 saob:74 4.05496e-19
C10_539 net18:79 net21:422 8.12363e-19
C10_540 net18:79 net21:77 3.05087e-18
Cg10_541 net18:79 0 4.1365e-19
C10_542 net18:407 saob:791 1.57305e-18
C10_543 net18:392 saob:73 2.38608e-19
C10_544 net18:392 vdd:502 1.54047e-18
C10_545 net18:359 vdd:108 4.26933e-34
C10_546 net18:359 saob:73 2.46267e-19
C10_547 net18:359 saob:769 1.53866e-18
C10_548 net18:314 saob:73 2.39379e-19
C10_549 net18:314 saob:83 7.8319e-20
C10_550 net18:314 vdd:468 1.49441e-18
C10_551 net18:269 saob:73 2.39379e-19
C10_552 net18:269 saob:83 9.43398e-20
C10_553 net18:269 saob:747 1.48315e-18
C10_554 net18:236 vdd:457 1.52359e-18
C10_555 net18:72 saob:745 4.01333e-19
C10_556 net18:72 saob:800 2.97358e-19
C10_557 net18:72 saob:747 4.50064e-19
C10_558 net18:72 saob:802 3.35397e-19
C10_559 net18:72 XI1/net10:66 3.35843e-19
C10_560 net18:72 saob:756 2.79446e-19
C10_561 net18:72 saob:758 2.80441e-19
C10_562 net18:72 vss:602 3.0823e-19
C10_563 net18:72 saob:73 4.78074e-18
C10_564 net18:72 saob:74 4.54698e-18
C10_565 net18:72 vss:604 2.83859e-19
C10_566 net18:72 vdd:500 4.29023e-19
C10_567 net18:72 net21:77 1.22263e-19
C10_568 net18:72 vdd:502 4.53122e-19
C10_569 net18:72 saob:767 4.29744e-19
C10_570 net18:72 saob:769 4.51967e-19
C10_571 net18:72 vss:558 4.28554e-19
C10_572 net18:72 saob:83 2.19879e-18
C10_573 net18:72 vss:560 1.77139e-19
C10_574 net18:72 vss:613 6.48971e-19
C10_575 net18:72 vdd:455 7.32519e-19
C10_576 net18:72 vdd:457 3.71993e-19
C10_577 net18:72 vdd:511 8.6722e-19
C10_578 net18:72 vdd:513 1.9454e-19
C10_579 net18:72 saob:778 3.0823e-19
C10_580 net18:72 saob:780 2.82424e-19
C10_581 net18:72 vss:569 2.48666e-19
C10_582 net18:72 vss:571 2.67476e-19
C10_583 net18:72 vdd:466 3.69459e-19
C10_584 net18:72 vss:626 5.17781e-20
C10_585 net18:72 vdd:468 4.3674e-19
C10_586 net18:72 saob:789 3.7117e-19
C10_587 net18:72 saob:791 5.10488e-19
Cg10_588 net18:72 0 1.31833e-19
C10_589 net18:410 vss:110 2.01301e-19
C10_590 net18:410 vdd:108 2.01301e-19
C10_591 net18:410 saob:791 3.46293e-19
C10_592 net18:410 saob:802 3.46293e-19
Cg10_593 net18:410 0 5.32929e-19
C10_594 net18:416 vss:110 1.18232e-18
C10_595 net18:416 saob:74 1.09508e-18
C10_596 net18:416 net21:419 2.42512e-18
C10_597 net18:416 net21:422 2.66191e-20
C10_598 net18:416 vss:604 9.2138e-21
C10_599 net18:416 vss:615 3.31452e-18
C10_600 net18:416 saob:802 1.9957e-18
Cg10_601 net18:416 0 3.97344e-20
C10_602 net18:404 vdd:108 1.81104e-18
C10_603 net18:404 saob:73 1.13142e-18
C10_604 net18:404 vdd:502 1.11802e-20
C10_605 net18:404 vdd:513 3.1685e-18
C10_606 net18:404 saob:791 1.9957e-18
Cg10_607 net18:404 0 4.84167e-19
C10_608 net18:395 vss:110 1.16342e-19
C10_609 net18:395 vdd:108 1.16342e-19
C10_610 net18:395 vdd:502 3.45513e-19
C10_611 net18:395 vss:604 3.45513e-19
Cg10_612 net18:395 0 1.49777e-19
C10_613 net18:401 vss:110 1.24312e-18
C10_614 net18:401 saob:74 1.07521e-18
C10_615 net18:401 XI1/net10:66 8.72998e-20
C10_616 net18:401 vss:604 3.76869e-18
C10_617 net18:401 vss:615 4.36149e-20
C10_618 net18:401 XI1/net10:672 3.80187e-19
C10_619 net18:401 saob:802 1.1964e-18
Cg10_620 net18:401 0 3.01844e-19
C10_621 net18:389 vdd:108 1.85333e-18
C10_622 net18:389 saob:73 1.28227e-18
C10_623 net18:389 vdd:502 3.76913e-18
C10_624 net18:389 vdd:513 4.55813e-20
C10_625 net18:389 saob:791 1.1964e-18
Cg10_626 net18:389 0 7.26697e-19
C10_627 net18:362 vss:110 1.1276e-19
C10_628 net18:362 vdd:108 1.1276e-19
C10_629 net18:362 saob:769 3.45112e-19
C10_630 net18:362 saob:780 3.45112e-19
Cg10_631 net18:362 0 1.45063e-19
C10_632 net18:368 net21:371 2.36979e-18
C10_633 net18:368 net21:374 2.66191e-20
C10_634 net18:368 vss:110 1.21867e-18
C10_635 net18:368 XI1/net10:66 8.12144e-20
C10_636 net18:368 vss:604 3.03586e-18
C10_637 net18:368 saob:74 1.07633e-18
C10_638 net18:368 saob:83 4.72091e-21
C10_639 net18:368 saob:780 1.9247e-18
C10_640 net18:368 vss:571 9.25971e-21
Cg10_641 net18:368 0 2.836e-19
C10_642 net18:356 vdd:108 1.84491e-18
C10_643 net18:356 saob:73 1.29658e-18
C10_644 net18:356 saob:83 4.72091e-21
C10_645 net18:356 vdd:468 9.25971e-21
C10_646 net18:356 vdd:502 3.03769e-18
C10_647 net18:356 saob:769 1.9247e-18
Cg10_648 net18:356 0 7.25859e-19
C10_649 net18:317 vss:110 1.1276e-19
C10_650 net18:317 vdd:108 1.1276e-19
C10_651 net18:317 vdd:468 3.42031e-19
C10_652 net18:317 vss:571 3.42031e-19
Cg10_653 net18:317 0 1.45063e-19
C10_654 net18:323 vss:110 1.22018e-18
C10_655 net18:323 net21:326 2.36979e-18
C10_656 net18:323 net21:329 2.66191e-20
C10_657 net18:323 XI1/net10:66 8.12144e-20
C10_658 net18:323 vss:604 7.29332e-21
C10_659 net18:323 saob:74 1.0696e-18
C10_660 net18:323 saob:83 5.82536e-21
C10_661 net18:323 saob:780 1.21197e-18
C10_662 net18:323 vss:571 3.71795e-18
Cg10_663 net18:323 0 2.8431e-19
C10_664 net18:311 vdd:108 1.84641e-18
C10_665 net18:311 saob:73 1.29526e-18
C10_666 net18:311 saob:83 5.82536e-21
C10_667 net18:311 vdd:468 3.71795e-18
C10_668 net18:311 vdd:502 9.2138e-21
C10_669 net18:311 saob:769 1.21197e-18
Cg10_670 net18:311 0 7.2657e-19
C10_671 net18:272 vss:110 1.16342e-19
C10_672 net18:272 vdd:108 1.16342e-19
C10_673 net18:272 saob:747 3.42031e-19
C10_674 net18:272 saob:758 3.42031e-19
Cg10_675 net18:272 0 1.49777e-19
C10_676 net18:278 vss:110 1.22433e-18
C10_677 net18:278 XI1/net10:66 8.12144e-20
C10_678 net18:278 saob:758 1.90276e-18
C10_679 net18:278 saob:74 1.06213e-18
C10_680 net18:278 vss:560 4.36149e-20
C10_681 net18:278 saob:83 6.84058e-21
C10_682 net18:278 vss:571 3.07593e-18
Cg10_683 net18:278 0 2.82553e-19
C10_684 net18:266 vdd:108 1.85056e-18
C10_685 net18:266 saob:73 1.28242e-18
C10_686 net18:266 saob:83 6.84058e-21
C10_687 net18:266 vdd:457 4.36149e-20
C10_688 net18:266 vdd:468 3.07593e-18
C10_689 net18:266 saob:747 1.90276e-18
Cg10_690 net18:266 0 7.24812e-19
C10_691 net18:239 vss:110 2.01301e-19
C10_692 net18:239 vdd:108 2.01301e-19
C10_693 net18:239 vdd:457 3.41003e-19
C10_694 net18:239 vss:560 3.41003e-19
Cg10_695 net18:239 0 5.32929e-19
C10_696 net18:245 vss:110 1.18361e-18
C10_697 net18:245 XI1/net10:66 9.10219e-20
C10_698 net18:245 saob:758 1.24363e-18
C10_699 net18:245 saob:74 1.13142e-18
C10_700 net18:245 vss:560 3.84942e-18
C10_701 net18:245 saob:83 4.72091e-21
C10_702 net18:245 vss:571 9.25971e-21
Cg10_703 net18:245 0 4.0678e-20
C10_704 net18:233 vdd:108 1.80972e-18
C10_705 net18:233 saob:73 1.13142e-18
C10_706 net18:233 saob:83 4.72091e-21
C10_707 net18:233 vdd:457 3.84942e-18
C10_708 net18:233 vdd:468 9.25971e-21
C10_709 net18:233 saob:747 1.24363e-18
Cg10_710 net18:233 0 4.83347e-19
R10_576 net18:976 net18:977 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.2415 $urx=0.2414 $ury=0.2545 $dir=1
R10_577 net18:976 net18:972 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2175 $lly=0.2468 $urx=0.2310 $ury=0.2520 $dir=0
R10_578 net18:976 net18:F44 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.2310 $lly=0.2468 $urx=0.2445 $ury=0.2520 $dir=0
R10_579 net18:977 net18:974 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.2204 $lly=0.2310 $urx=0.2414 $ury=0.2415 $dir=1
R10_580 net18:977 net18:971 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2175 $lly=0.2363 $urx=0.2310 $ury=0.2467 $dir=0
R10_581 net18:977 net18:F44 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.2310 $lly=0.2363 $urx=0.2445 $ury=0.2467 $dir=0
R10_582 net18:974 net18:961 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.2010 $urx=0.2385 $ury=0.2310 $dir=1
R10_583 net18:974 net18:F44 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2310 $lly=0.2310 $urx=0.2445 $ury=0.2363 $dir=0
R10_584 net18:974 net18:970 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.2175 $lly=0.2310 $urx=0.2310 $ury=0.2363 $dir=0
R10_585 net18:971 net18:972 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.2175 $lly=0.2415 $urx=0.2205 $ury=0.2520 $dir=1
R10_586 net18:971 net18:970 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.2175 $lly=0.2310 $urx=0.2205 $ury=0.2415 $dir=1
R10_587 net18:961 net18:956 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.2175 $lly=0.1964 $urx=0.2310 $ury=0.2009 $dir=0
R10_588 net18:961 net18:202 4.28571 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.1920 $urx=0.2414 $ury=0.2010 $dir=1
R10_589 net18:961 net18:F23 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.2310 $lly=0.1964 $urx=0.2445 $ury=0.2009 $dir=0
R10_590 net18:959 net18:202 5.32683 $l=0.0120 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.1775 $urx=0.2414 $ury=0.1920 $dir=1
R10_591 net18:959 net18:F23 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2310 $lly=0.1800 $urx=0.2445 $ury=0.1853 $dir=0
R10_592 net18:959 net18:953 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2175 $lly=0.1800 $urx=0.2310 $ury=0.1853 $dir=0
R10_593 net18:202 net18:954 22.3333 $l=0.0135 $w=0.0060 $lvl=5 $llx=0.2175 $lly=0.1853 $urx=0.2310 $ury=0.1913 $dir=0
R10_594 net18:202 net18:955 18.6538 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2175 $lly=0.1913 $urx=0.2310 $ury=0.1965 $dir=0
R10_595 net18:202 net18:F23 12.0536 $l=0.0135 $w=0.0112 $lvl=5 $llx=0.2310 $lly=0.1853 $urx=0.2445 $ury=0.1965 $dir=0
R10_596 net18:202 net18:201 36.86 $a=0.00015600 $lvl=36 $llx=0.2245 $lly=0.1860 $urx=0.2375 $ury=0.1980
R10_597 net18:955 net18:954 5 $l=0.0015 $w=0.0030 $lvl=5 $llx=0.2175 $lly=0.1905 $urx=0.2205 $ury=0.1920 $dir=1
R10_598 net18:955 net18:956 30 $l=0.0090 $w=0.0030 $lvl=5 $llx=0.2175 $lly=0.1920 $urx=0.2205 $ury=0.2010 $dir=1
R10_599 net18:954 net18:953 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2175 $lly=0.1800 $urx=0.2205 $ury=0.1905 $dir=1
R10_600 net18:F55 net18:413 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.0975 $urx=0.2595 $ury=0.1080 $dir=1
R10_601 net18:F55 net18:411 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.0870 $urx=0.2595 $ury=0.0975 $dir=1
R10_602 net18:413 net18:411 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.7480 $lly=0.0870 $urx=25.2520 $ury=0.1080
R10_603 net18:413 net18:417 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.1080 $urx=0.2595 $ury=0.1390 $dir=1
R10_604 net18:F46 net18:406 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.2445 $lly=0.0360 $urx=0.2595 $ury=0.0465 $dir=1
R10_605 net18:F46 net18:407 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.2445 $lly=0.0465 $urx=0.2595 $ury=0.0570 $dir=1
R10_606 net18:406 net18:407 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.7480 $lly=0.0360 $urx=25.2520 $ury=0.0570
R10_607 net18:406 net18:1000 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0360 $dir=1
R10_608 net18:F79 net18:398 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2025 $lly=0.0975 $urx=0.2175 $ury=0.1080 $dir=1
R10_609 net18:F79 net18:396 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2025 $lly=0.0870 $urx=0.2175 $ury=0.0975 $dir=1
R10_610 net18:398 net18:396 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.7900 $lly=0.0870 $urx=25.2100 $ury=0.1080
R10_611 net18:398 net18:402 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.1080 $urx=0.2175 $ury=0.1390 $dir=1
R10_612 net18:F49 net18:391 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.2025 $lly=0.0360 $urx=0.2175 $ury=0.0465 $dir=1
R10_613 net18:F49 net18:392 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.2025 $lly=0.0465 $urx=0.2175 $ury=0.0570 $dir=1
R10_614 net18:391 net18:392 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.7900 $lly=0.0360 $urx=25.2100 $ury=0.0570
R10_615 net18:391 net18:997 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.0050 $urx=0.2175 $ury=0.0360 $dir=1
R10_616 net18:F88 net18:365 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.0975 $urx=0.1755 $ury=0.1080 $dir=1
R10_617 net18:F88 net18:363 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.0870 $urx=0.1755 $ury=0.0975 $dir=1
R10_618 net18:365 net18:363 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8320 $lly=0.0870 $urx=25.1680 $ury=0.1080
R10_619 net18:365 net18:369 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.1080 $urx=0.1755 $ury=0.1390 $dir=1
R10_620 net18:F52 net18:358 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1605 $lly=0.0360 $urx=0.1755 $ury=0.0465 $dir=1
R10_621 net18:F52 net18:359 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1605 $lly=0.0465 $urx=0.1755 $ury=0.0570 $dir=1
R10_622 net18:358 net18:359 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.8320 $lly=0.0360 $urx=25.1680 $ury=0.0570
R10_623 net18:358 net18:994 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0360 $dir=1
R10_624 net18:F97 net18:320 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.0975 $urx=0.1335 $ury=0.1080 $dir=1
R10_625 net18:F97 net18:318 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.0870 $urx=0.1335 $ury=0.0975 $dir=1
R10_626 net18:320 net18:318 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8740 $lly=0.0870 $urx=25.1260 $ury=0.1080
R10_627 net18:320 net18:324 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.1080 $urx=0.1335 $ury=0.1390 $dir=1
R10_628 net18:F64 net18:313 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.0360 $urx=0.1335 $ury=0.0465 $dir=1
R10_629 net18:F64 net18:314 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.0465 $urx=0.1335 $ury=0.0570 $dir=1
R10_630 net18:313 net18:314 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.8740 $lly=0.0360 $urx=25.1260 $ury=0.0570
R10_631 net18:313 net18:991 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0360 $dir=1
R10_632 net18:F31 net18:275 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0975 $urx=0.0915 $ury=0.1080 $dir=1
R10_633 net18:F31 net18:273 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.0975 $dir=1
R10_634 net18:275 net18:273 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.0870 $urx=25.0840 $ury=0.1080
R10_635 net18:275 net18:279 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1080 $urx=0.0915 $ury=0.1390 $dir=1
R10_636 net18:F73 net18:268 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0465 $dir=1
R10_637 net18:F73 net18:269 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.0465 $urx=0.0915 $ury=0.0570 $dir=1
R10_638 net18:268 net18:269 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.0360 $urx=25.0840 $ury=0.0570
R10_639 net18:268 net18:988 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0360 $dir=1
R10_640 net18:F40 net18:242 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0975 $urx=0.0495 $ury=0.1080 $dir=1
R10_641 net18:F40 net18:240 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.0975 $dir=1
R10_642 net18:242 net18:240 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.0870 $urx=25.0420 $ury=0.1080
R10_643 net18:242 net18:246 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1080 $urx=0.0495 $ury=0.1390 $dir=1
R10_644 net18:F76 net18:235 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.0360 $urx=0.0495 $ury=0.0465 $dir=1
R10_645 net18:F76 net18:236 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.0465 $urx=0.0495 $ury=0.0570 $dir=1
R10_646 net18:235 net18:236 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.0360 $urx=25.0420 $ury=0.0570
R10_647 net18:235 net18:985 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0360 $dir=1
R10_648 net18:982 net18:227 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.2240 $lly=0.1920 $urx=0.2380 $ury=0.2020 $dir=1
R10_649 net18:227 net18:225 52.5001 $l=0.1200 $w=0.0140 $lvl=15 $llx=0.2240 $lly=0.0720 $urx=0.2380 $ury=0.1920 $dir=1
R10_650 net18:227 net18:201 54.9899 $a=0.00016800 $lvl=37 $llx=0.2240 $lly=0.1860 $urx=0.2380 $ury=0.1980
R10_651 net18:225 net18:226 54.9899 $a=0.00016800 $lvl=37 $llx=0.2240 $lly=0.0660 $urx=0.2380 $ury=0.0780
R10_652 net18:225 net18:88 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.2240 $lly=0.0620 $urx=0.2380 $ury=0.0720 $dir=1
R10_653 net18:226 net18:161 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.0660 $urx=0.2520 $ury=0.0780 $dir=0
R10_654 net18:226 net18:159 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.2100 $lly=0.0660 $urx=0.2310 $ury=0.0780 $dir=0
R10_655 net18:201 net18:79 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2185 $lly=0.1860 $urx=0.2310 $ury=0.1980 $dir=0
R10_656 net18:201 net18:981 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.1860 $urx=0.2435 $ury=0.1980 $dir=0
R10_657 net18:161 net18:162 31.94 $a=0.00018000 $lvl=35 $llx=0.2445 $lly=0.0660 $urx=0.2595 $ury=0.0780
R10_658 net18:161 net18:980 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.2520 $lly=0.0660 $urx=0.2640 $ury=0.0780 $dir=0
R10_659 net18:162 net18:408 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0570 $urx=0.2595 $ury=0.0720 $dir=1
R10_660 net18:162 net18:409 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0570 $urx=0.2595 $ury=0.0720 $dir=1
R10_661 net18:162 net18:411 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0720 $urx=0.2595 $ury=0.0870 $dir=1
R10_662 net18:162 net18:407 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0570 $urx=0.2595 $ury=0.0720 $dir=1
R10_663 net18:162 net18:412 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0720 $urx=0.2595 $ury=0.0870 $dir=1
R10_664 net18:162 net18:410 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0720 $urx=0.2595 $ury=0.0870 $dir=1
R10_665 net18:408 net18:404 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0360 $urx=0.2595 $ury=0.0570 $dir=1
R10_666 net18:409 net18:405 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0360 $urx=0.2595 $ury=0.0570 $dir=1
R10_667 net18:159 net18:160 31.94 $a=0.00018000 $lvl=35 $llx=0.2025 $lly=0.0660 $urx=0.2175 $ury=0.0780
R10_668 net18:159 net18:153 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.0660 $urx=0.2100 $ury=0.0780 $dir=0
R10_669 net18:160 net18:393 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0570 $urx=0.2175 $ury=0.0720 $dir=1
R10_670 net18:160 net18:394 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.0570 $urx=0.2175 $ury=0.0720 $dir=1
R10_671 net18:160 net18:396 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.0720 $urx=0.2175 $ury=0.0870 $dir=1
R10_672 net18:160 net18:392 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.0570 $urx=0.2175 $ury=0.0720 $dir=1
R10_673 net18:160 net18:397 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.0720 $urx=0.2175 $ury=0.0870 $dir=1
R10_674 net18:160 net18:395 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0720 $urx=0.2175 $ury=0.0870 $dir=1
R10_675 net18:393 net18:389 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0360 $urx=0.2175 $ury=0.0570 $dir=1
R10_676 net18:394 net18:390 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.0360 $urx=0.2175 $ury=0.0570 $dir=1
R10_677 net18:153 net18:154 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.0660 $urx=0.1755 $ury=0.0780
R10_678 net18:153 net18:147 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.1260 $lly=0.0660 $urx=0.1680 $ury=0.0780 $dir=0
R10_679 net18:154 net18:360 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0570 $urx=0.1755 $ury=0.0720 $dir=1
R10_680 net18:154 net18:361 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0570 $urx=0.1755 $ury=0.0720 $dir=1
R10_681 net18:154 net18:363 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0720 $urx=0.1755 $ury=0.0870 $dir=1
R10_682 net18:154 net18:359 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0570 $urx=0.1755 $ury=0.0720 $dir=1
R10_683 net18:154 net18:364 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0720 $urx=0.1755 $ury=0.0870 $dir=1
R10_684 net18:154 net18:362 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0720 $urx=0.1755 $ury=0.0870 $dir=1
R10_685 net18:360 net18:356 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0360 $urx=0.1755 $ury=0.0570 $dir=1
R10_686 net18:361 net18:357 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0360 $urx=0.1755 $ury=0.0570 $dir=1
R10_687 net18:147 net18:148 31.94 $a=0.00018000 $lvl=35 $llx=0.1185 $lly=0.0660 $urx=0.1335 $ury=0.0780
R10_688 net18:147 net18:141 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.0660 $urx=0.1260 $ury=0.0780 $dir=0
R10_689 net18:148 net18:315 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0570 $urx=0.1335 $ury=0.0720 $dir=1
R10_690 net18:148 net18:316 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0570 $urx=0.1335 $ury=0.0720 $dir=1
R10_691 net18:148 net18:318 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0720 $urx=0.1335 $ury=0.0870 $dir=1
R10_692 net18:148 net18:314 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0570 $urx=0.1335 $ury=0.0720 $dir=1
R10_693 net18:148 net18:319 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0720 $urx=0.1335 $ury=0.0870 $dir=1
R10_694 net18:148 net18:317 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0720 $urx=0.1335 $ury=0.0870 $dir=1
R10_695 net18:315 net18:311 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0360 $urx=0.1335 $ury=0.0570 $dir=1
R10_696 net18:316 net18:312 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0360 $urx=0.1335 $ury=0.0570 $dir=1
R10_697 net18:141 net18:142 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.0660 $urx=0.0915 $ury=0.0780
R10_698 net18:141 net18:135 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.0660 $urx=0.0840 $ury=0.0780 $dir=0
R10_699 net18:142 net18:270 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0720 $dir=1
R10_700 net18:142 net18:271 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0720 $dir=1
R10_701 net18:142 net18:273 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.0870 $dir=1
R10_702 net18:142 net18:269 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0720 $dir=1
R10_703 net18:142 net18:274 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.0870 $dir=1
R10_704 net18:142 net18:272 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.0870 $dir=1
R10_705 net18:270 net18:266 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0570 $dir=1
R10_706 net18:271 net18:267 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0570 $dir=1
R10_707 net18:135 net18:136 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.0660 $urx=0.0495 $ury=0.0780
R10_708 net18:135 net18:72 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0300 $lly=0.0660 $urx=0.0420 $ury=0.0780 $dir=0
R10_709 net18:136 net18:237 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.0720 $dir=1
R10_710 net18:136 net18:238 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.0720 $dir=1
R10_711 net18:136 net18:240 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.0870 $dir=1
R10_712 net18:136 net18:236 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.0720 $dir=1
R10_713 net18:136 net18:241 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.0870 $dir=1
R10_714 net18:136 net18:239 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.0870 $dir=1
R10_715 net18:237 net18:233 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0360 $urx=0.0495 $ury=0.0570 $dir=1
R10_716 net18:238 net18:234 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0360 $urx=0.0495 $ury=0.0570 $dir=1
R10_717 net18:412 net18:415 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0870 $urx=0.2595 $ury=0.1080 $dir=1
R10_718 net18:415 net18:418 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.1080 $urx=0.2595 $ury=0.1390 $dir=1
R10_719 net18:410 net18:414 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0870 $urx=0.2595 $ury=0.1080 $dir=1
R10_720 net18:414 net18:416 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.1080 $urx=0.2595 $ury=0.1390 $dir=1
R10_721 net18:405 net18:999 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0360 $dir=1
R10_722 net18:404 net18:998 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0360 $dir=1
R10_723 net18:397 net18:400 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.0870 $urx=0.2175 $ury=0.1080 $dir=1
R10_724 net18:400 net18:403 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2025 $lly=0.1080 $urx=0.2175 $ury=0.1390 $dir=1
R10_725 net18:395 net18:399 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0870 $urx=0.2175 $ury=0.1080 $dir=1
R10_726 net18:399 net18:401 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.1080 $urx=0.2175 $ury=0.1390 $dir=1
R10_727 net18:390 net18:996 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2025 $lly=0.0050 $urx=0.2175 $ury=0.0360 $dir=1
R10_728 net18:389 net18:995 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2025 $lly=0.0050 $urx=0.2175 $ury=0.0360 $dir=1
R10_729 net18:364 net18:367 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0870 $urx=0.1755 $ury=0.1080 $dir=1
R10_730 net18:367 net18:370 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.1080 $urx=0.1755 $ury=0.1390 $dir=1
R10_731 net18:362 net18:366 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0870 $urx=0.1755 $ury=0.1080 $dir=1
R10_732 net18:366 net18:368 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1080 $urx=0.1755 $ury=0.1390 $dir=1
R10_733 net18:357 net18:993 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0360 $dir=1
R10_734 net18:356 net18:992 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0360 $dir=1
R10_735 net18:319 net18:322 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0870 $urx=0.1335 $ury=0.1080 $dir=1
R10_736 net18:322 net18:325 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1080 $urx=0.1335 $ury=0.1390 $dir=1
R10_737 net18:317 net18:321 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0870 $urx=0.1335 $ury=0.1080 $dir=1
R10_738 net18:321 net18:323 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1080 $urx=0.1335 $ury=0.1390 $dir=1
R10_739 net18:312 net18:990 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0360 $dir=1
R10_740 net18:311 net18:989 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0360 $dir=1
R10_741 net18:274 net18:277 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.1080 $dir=1
R10_742 net18:277 net18:280 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1080 $urx=0.0915 $ury=0.1390 $dir=1
R10_743 net18:272 net18:276 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.1080 $dir=1
R10_744 net18:276 net18:278 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1080 $urx=0.0915 $ury=0.1390 $dir=1
R10_745 net18:267 net18:987 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0360 $dir=1
R10_746 net18:266 net18:986 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0360 $dir=1
R10_747 net18:241 net18:244 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1080 $dir=1
R10_748 net18:244 net18:247 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1080 $urx=0.0495 $ury=0.1390 $dir=1
R10_749 net18:239 net18:243 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1080 $dir=1
R10_750 net18:243 net18:245 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1080 $urx=0.0495 $ury=0.1390 $dir=1
R10_751 net18:234 net18:984 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0360 $dir=1
R10_752 net18:233 net18:983 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0360 $dir=1

*|NET sao 6.5389e-05PF
*|I (sao:F70 XI1/MM1 GATE I 3.15e-19 0.0840 0.2415) // $llx=0.0840 $lly=0.2415 $urx=0.0840 $ury=0.2415 $lvl=9
*|I (sao:F28 XI1/MM5@2 GATE I 3.15e-19 0.0840 0.1905) // $llx=0.0840 $lly=0.1905 $urx=0.0840 $ury=0.1905 $lvl=8
*|I (sao:F37 XI1/MM5 GATE I 3.15e-19 0.0420 0.1905) // $llx=0.0420 $lly=0.1905 $urx=0.0420 $ury=0.1905 $lvl=8
*|P (sao_1 B 0 0.0190 0.2380) // $llx=0.0190 $lly=0.2380 $urx=0.0190 $ury=0.2380 $lvl=18
*|P (sao B 0 0.0120 0.2310) // $llx=0.0120 $lly=0.2310 $urx=0.0120 $ury=0.2310 $lvl=18
Rxsao sao sao:F4 0.001
Rxsao_1 sao_1 sao:F101 0.001
C1_711 sao:290 net23:845 1.49441e-18
C1_712 sao:290 net23:71 2.36889e-19
C1_713 sao:290 net23:296 2.66191e-20
C1_714 sao:89 net23:843 1.12209e-20
C1_715 sao:89 net21:86 3.19379e-19
C1_716 sao:89 net21:82 2.79724e-19
C1_717 sao:89 net23:68 1.46285e-20
C1_718 sao:89 net23:71 2.41719e-20
C1_719 sao:89 net23:80 1.92713e-18
C1_720 sao:89 net21:75 6.42525e-21
C1_721 sao:89 XI1/net10:66 1.09059e-19
Cg1_722 sao:89 0 2.69295e-18
C1_723 sao:81 XI1/net10:66 5.74686e-20
C1_724 sao:81 net23:68 6.86792e-21
C1_725 sao:81 net23:69 2.90689e-19
C1_726 sao:81 net23:71 8.54849e-19
C1_727 sao:81 net21:75 2.10842e-20
C1_728 sao:81 net21:77 1.3927e-19
C1_729 sao:81 net23:80 4.76172e-18
C1_730 sao:81 net21:82 7.5654e-19
C1_731 sao:81 net21:86 8.67737e-19
C1_732 sao:81 net23:843 3.6996e-20
C1_733 sao:81 net23:845 4.32234e-20
Cg1_734 sao:81 0 7.05734e-19
C1_735 sao:284 XI1/net10:66 1.50978e-19
C1_736 sao:284 net23:69 5.56792e-19
C1_737 sao:284 net23:831 1.53275e-18
C1_738 sao:284 net18:278 2.66191e-20
C1_739 sao:254 vss:110 2.03146e-19
C1_740 sao:254 net23:69 1.26408e-19
C1_741 sao:254 net21:77 2.75709e-21
C1_742 sao:254 vdd:97 2.22797e-19
C1_743 sao:254 XI1/net10:652 3.40521e-19
C1_744 sao:254 net23:843 6.06642e-19
C1_745 sao:254 net21:332 1.51619e-21
Cg1_746 sao:254 0 1.05056e-18
C1_747 sao:251 XI1/net10:66 1.10163e-19
C1_748 sao:251 net23:69 4.12848e-19
C1_749 sao:251 XI1/net10:652 1.43291e-18
C1_750 sao:251 net18:245 2.66191e-20
C1_751 sao:70 vdd:477 2.681e-19
C1_752 sao:70 net21:377 2.75709e-21
C1_753 sao:70 XI1/net10:66 5.23529e-19
C1_754 sao:70 net21:332 5.59448e-20
C1_755 sao:70 XI1/net10:650 2.64012e-19
C1_756 sao:70 net23:68 4.40317e-22
C1_757 sao:70 XI1/net10:652 2.84022e-19
C1_758 sao:70 net23:69 4.63268e-18
C1_759 sao:70 net23:71 1.84064e-18
C1_760 sao:70 net21:75 1.98974e-20
C1_761 sao:70 net21:77 1.49068e-18
C1_762 sao:70 XI1/net10:661 2.78728e-19
C1_763 sao:70 net23:80 1.07327e-18
C1_764 sao:70 XI1/net10:663 6.98681e-20
C1_765 sao:70 net21:82 1.10357e-20
C1_766 sao:70 net21:86 1.49975e-19
C1_767 sao:70 net23:829 2.37997e-19
C1_768 sao:70 net18:88 3.18123e-20
C1_769 sao:70 net23:831 2.76006e-19
C1_770 sao:70 net23:843 2.41413e-19
C1_771 sao:70 net23:845 3.36179e-19
Cg1_772 sao:70 0 9.35913e-19
C1_773 sao:287 vss:110 1.16604e-19
C1_774 sao:287 net21:77 8.24212e-20
C1_775 sao:287 net21:332 1.55314e-18
C1_776 sao:287 net21:377 1.51619e-21
C1_777 sao:287 vdd:97 1.16604e-19
C1_778 sao:287 net23:831 3.43374e-19
C1_779 sao:287 net23:845 3.42031e-19
Cg1_780 sao:287 0 1.52296e-19
C1_781 sao:293 net23:845 1.90357e-18
C1_782 sao:293 vdd:97 1.50249e-18
C1_783 sao:293 net23:299 2.66191e-20
C1_784 sao:293 net23:296 2.36979e-18
C1_785 sao:293 net23:80 1.81708e-20
C1_786 sao:293 net21:75 7.4836e-20
C1_787 sao:293 net21:338 4.99093e-21
C1_788 sao:293 net23:71 1.34312e-18
C1_789 sao:293 vdd:479 3.08413e-18
Cg1_790 sao:293 0 7.0991e-19
C1_791 sao:281 vss:110 1.23295e-18
C1_792 sao:281 net21:326 1.99437e-18
C1_793 sao:281 net18:275 2.66191e-20
C1_794 sao:281 net18:278 2.36979e-18
C1_795 sao:281 XI1/net10:66 1.06459e-18
C1_796 sao:281 XI1/net10:652 3.53228e-21
C1_797 sao:281 XI1/net10:663 1.21267e-18
C1_798 sao:281 net23:831 3.42031e-19
C1_799 sao:281 vss:582 9.25971e-21
Cg1_800 sao:281 0 3.7894e-19
C1_801 sao:248 vss:110 1.45726e-18
C1_802 sao:248 net21:326 7.76024e-21
C1_803 sao:248 XI1/net10:66 9.23673e-19
C1_804 sao:248 XI1/net10:652 1.90398e-18
C1_805 sao:248 XI1/net10:663 3.53228e-21
C1_806 sao:248 net18:242 2.66191e-20
C1_807 sao:248 net18:245 2.38216e-18
Cg1_808 sao:248 0 7.89957e-19
R1_753 sao:F70 sao:290 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.2415 $urx=0.0915 $ury=0.2520 $dir=1
R1_754 sao:F70 sao:289 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2415 $dir=1
R1_755 sao:290 sao:289 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.2310 $urx=25.0840 $ury=0.2520
R1_756 sao:290 sao:295 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2520 $urx=0.0915 $ury=0.2830 $dir=1
R1_757 sao:F28 sao:282 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.1905 $dir=1
R1_758 sao:F28 sao:284 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.1905 $urx=0.0915 $ury=0.2010 $dir=1
R1_759 sao:282 sao:284 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.1800 $urx=25.0840 $ury=0.2010
R1_760 sao:282 sao:1013 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1490 $urx=0.0915 $ury=0.1800 $dir=1
R1_761 sao:F37 sao:250 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.1905 $dir=1
R1_762 sao:F37 sao:251 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.1905 $urx=0.0495 $ury=0.2010 $dir=1
R1_763 sao:250 sao:251 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.1800 $urx=25.0420 $ury=0.2010
R1_764 sao:250 sao:1011 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1800 $dir=1
R1_765 sao:F101 sao:92 0.001 $l=0 $w=10.0000 $lvl=17
R1_766 sao:F101 sao:F4 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0120 $lly=0.2310 $urx=0.0190 $ury=0.2450 $dir=0
R1_767 sao:F101 sao:229 23.4489 $l=0.0440 $w=0.0140 $lvl=17 $llx=0.0190 $lly=0.2310 $urx=0.0630 $ury=0.2450 $dir=0
R1_768 sao:89 sao:F4 6.39516 $l=0.0120 $w=0.0140 $lvl=17 $llx=0.0000 $lly=0.2310 $urx=0.0120 $ury=0.2450 $dir=0
R1_769 sao:F4 sao:91 0.001 $l=0 $w=10.0000 $lvl=17
R1_770 sao:229 sao:230 47.1342 $a=0.00019600 $lvl=38 $llx=0.0560 $lly=0.2310 $urx=0.0700 $ury=0.2450
R1_771 sao:229 sao:1008 7.19455 $l=0.0135 $w=0.0140 $lvl=17 $llx=0.0630 $lly=0.2310 $urx=0.0765 $ury=0.2450 $dir=0
R1_772 sao:230 sao:1007 8.96877 $l=0.0205 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2380 $urx=0.0700 $ury=0.2585 $dir=1
R1_773 sao:230 sao:209 9.62502 $l=0.0220 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2160 $urx=0.0700 $ury=0.2380 $dir=1
R1_774 sao:209 sao:210 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.2100 $urx=0.0700 $ury=0.2220
R1_775 sao:209 sao:81 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2060 $urx=0.0700 $ury=0.2160 $dir=1
R1_776 sao:210 sao:143 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.2100 $urx=0.0840 $ury=0.2220 $dir=0
R1_777 sao:210 sao:137 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.2100 $urx=0.0630 $ury=0.2220 $dir=0
R1_778 sao:143 sao:144 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.2100 $urx=0.0915 $ury=0.2220
R1_779 sao:143 sao:1006 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.2100 $urx=0.0960 $ury=0.2220 $dir=0
R1_780 sao:144 sao:285 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2160 $dir=1
R1_781 sao:144 sao:284 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2160 $dir=1
R1_782 sao:144 sao:286 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2160 $dir=1
R1_783 sao:144 sao:289 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2160 $urx=0.0915 $ury=0.2310 $dir=1
R1_784 sao:144 sao:288 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2160 $urx=0.0915 $ury=0.2310 $dir=1
R1_785 sao:144 sao:287 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2160 $urx=0.0915 $ury=0.2310 $dir=1
R1_786 sao:285 sao:281 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.2010 $dir=1
R1_787 sao:286 sao:283 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.2010 $dir=1
R1_788 sao:137 sao:138 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.2100 $urx=0.0495 $ury=0.2220
R1_789 sao:137 sao:70 11.1915 $l=0.0180 $w=0.0120 $lvl=13 $llx=0.0240 $lly=0.2100 $urx=0.0420 $ury=0.2220 $dir=0
R1_790 sao:138 sao:253 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2160 $dir=1
R1_791 sao:138 sao:254 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2160 $urx=0.0495 $ury=0.2280 $dir=1
R1_792 sao:138 sao:252 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2160 $dir=1
R1_793 sao:138 sao:255 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2160 $urx=0.0495 $ury=0.2280 $dir=1
R1_794 sao:138 sao:251 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2160 $dir=1
R1_795 sao:138 sao:256 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2160 $urx=0.0495 $ury=0.2280 $dir=1
R1_796 sao:253 sao:248 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.2010 $dir=1
R1_797 sao:252 sao:249 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.2010 $dir=1
R1_798 sao:288 sao:292 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2520 $dir=1
R1_799 sao:292 sao:294 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2520 $urx=0.0915 $ury=0.2830 $dir=1
R1_800 sao:287 sao:291 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2520 $dir=1
R1_801 sao:291 sao:293 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2520 $urx=0.0915 $ury=0.2830 $dir=1
R1_802 sao:283 sao:1014 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1490 $urx=0.0915 $ury=0.1800 $dir=1
R1_803 sao:281 sao:1012 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1490 $urx=0.0915 $ury=0.1800 $dir=1
R1_804 sao:248 sao:1009 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1800 $dir=1
R1_805 sao:249 sao:1010 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1800 $dir=1

*|NET saon 6.50924e-05PF
*|I (saon:F82 XI0/MM2@2 GATE I 3.15e-19 0.1680 0.3855) // $llx=0.1680 $lly=0.3855 $urx=0.1680 $ury=0.3855 $lvl=8
*|I (saon:F91 XI0/MM2 GATE I 3.15e-19 0.1260 0.3855) // $llx=0.1260 $lly=0.3855 $urx=0.1260 $ury=0.3855 $lvl=8
*|I (saon:F58 XI0/MM0 GATE I 3.15e-19 0.1260 0.3345) // $llx=0.1260 $lly=0.3345 $urx=0.1260 $ury=0.3345 $lvl=9
*|P (saon_1 B 0 0.0370 0.3950) // $llx=0.0370 $lly=0.3950 $urx=0.0370 $ury=0.3950 $lvl=18
*|P (saon B 0 0.0300 0.3880) // $llx=0.0300 $lly=0.3880 $urx=0.0300 $ury=0.3880 $lvl=18
Rxsaon saon saon:F6 0.001
Rxsaon_1 saon_1 saon:F103 0.001
C2_809 saon:383 vss:593 1.5382e-18
C2_810 saon:383 vss:98 4.26933e-34
C2_811 saon:383 XI0/net10:67 2.26275e-19
C2_812 saon:350 XI0/net10:706 1.48624e-18
C2_813 saon:350 XI0/net10:67 2.30166e-19
C2_814 saon:90 XI0/net10:693 9.18075e-21
C2_815 saon:90 XI0/net10:695 2.69796e-21
C2_816 saon:90 vss:591 1.02008e-21
C2_817 saon:90 XI0/net10:67 5.65359e-19
C2_818 saon:90 XI0/net10:704 9.18075e-21
C2_819 saon:90 net23:68 1.2833e-19
C2_820 saon:90 XI0/net10:706 2.69796e-21
C2_821 saon:90 net21:75 1.06341e-19
C2_822 saon:90 XI0/net10:715 2.38019e-21
C2_823 saon:90 net23:80 6.97473e-19
C2_824 saon:90 XI0/net10:717 1.79864e-22
C2_825 saon:90 net21:82 1.96124e-18
C2_826 saon:90 net21:86 3.34134e-19
C2_827 saon:90 net23:305 2.06843e-21
C2_828 saon:90 net23:260 1.65475e-21
Cg2_829 saon:90 0 4.61504e-18
C2_830 saon:87 vdd:479 3.28292e-20
C2_831 saon:87 vss:591 2.58538e-20
C2_832 saon:87 vss:593 7.87482e-20
C2_833 saon:87 XI0/net10:67 1.55557e-18
C2_834 saon:87 net21:916 2.66844e-20
C2_835 saon:87 net23:68 1.59749e-19
C2_836 saon:87 XI0/net10:706 6.56584e-20
C2_837 saon:87 net23:71 1.06021e-20
C2_838 saon:87 net21:75 1.22611e-19
C2_839 saon:87 net21:76 8.85841e-20
C2_840 saon:87 net23:80 4.55018e-20
C2_841 saon:87 net21:82 7.01158e-19
C2_842 saon:87 net21:86 1.45406e-18
Cg2_843 saon:87 0 1.27786e-18
C2_844 saon:344 net21:75 2.3553e-19
C2_845 saon:344 vdd:479 1.48595e-18
C2_846 saon:344 net21:338 2.66191e-20
C2_847 saon:78 net21:903 1.13722e-20
C2_848 saon:78 vdd:479 1.67164e-19
C2_849 saon:78 vss:591 2.22635e-19
C2_850 saon:78 vss:593 3.30342e-19
C2_851 saon:78 vdd:489 2.51385e-19
C2_852 saon:78 net21:914 4.91126e-19
C2_853 saon:78 XI0/net10:67 2.00022e-18
C2_854 saon:78 net23:68 1.63208e-18
C2_855 saon:78 XI0/net10:704 1.9762e-19
C2_856 saon:78 net21:916 4.17209e-19
C2_857 saon:78 XI0/net10:706 9.69439e-20
C2_858 saon:78 net23:71 3.98859e-20
C2_859 saon:78 net21:75 1.33636e-18
C2_860 saon:78 net21:77 1.25871e-19
C2_861 saon:78 XI0/net10:715 3.98024e-19
C2_862 saon:78 net23:80 2.80197e-20
C2_863 saon:78 XI0/net10:717 1.7507e-19
C2_864 saon:78 net21:82 1.77901e-19
C2_865 saon:78 net21:86 1.19454e-19
C2_866 saon:78 net23:302 8.24487e-20
C2_867 saon:78 net23:257 2.75709e-21
Cg2_868 saon:78 0 1.19776e-18
C2_869 saon:380 vdd:97 2.85422e-19
C2_870 saon:380 vss:98 2.6577e-19
C2_871 saon:380 vss:593 3.45112e-19
C2_872 saon:380 net21:914 6.06642e-19
C2_873 saon:380 net21:916 1.38045e-19
C2_874 saon:380 net23:302 1.51619e-21
Cg2_875 saon:380 0 9.95233e-19
C2_876 saon:386 vss:98 2.24766e-18
C2_877 saon:386 XI0/net10:67 1.14367e-18
C2_878 saon:386 vss:593 3.77511e-18
C2_879 saon:386 XI0/net10:717 1.19695e-18
Cg2_880 saon:386 0 1.10048e-18
C2_881 saon:347 net23:68 5.59723e-20
C2_882 saon:347 vdd:97 1.17158e-19
C2_883 saon:347 vss:98 1.17158e-19
C2_884 saon:347 vdd:479 3.46221e-19
C2_885 saon:347 XI0/net10:706 3.46221e-19
C2_886 saon:347 net23:302 1.55314e-18
C2_887 saon:347 net23:257 1.51619e-21
Cg2_888 saon:347 0 1.55557e-19
C2_889 saon:353 vss:98 1.84644e-18
C2_890 saon:353 XI0/net10:67 1.29349e-18
C2_891 saon:353 vss:593 3.07609e-18
C2_892 saon:353 XI0/net10:706 1.9025e-18
C2_893 saon:353 net23:308 1.99438e-18
C2_894 saon:353 net23:263 7.76024e-21
Cg2_895 saon:353 0 7.27018e-19
C2_896 saon:341 vdd:479 3.72619e-18
C2_897 saon:341 net21:916 1.21279e-18
C2_898 saon:341 net21:335 2.66191e-20
C2_899 saon:341 net23:71 7.75736e-20
C2_900 saon:341 net21:338 2.36979e-18
C2_901 saon:341 net21:75 9.21855e-19
C2_902 saon:341 net23:296 4.99093e-21
C2_903 saon:341 net21:86 1.84797e-20
C2_904 saon:341 vdd:97 1.65119e-18
Cg2_905 saon:341 0 6.25645e-19
R2_806 saon:F82 saon:383 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.3855 $urx=0.1755 $ury=0.3960 $dir=1
R2_807 saon:F82 saon:382 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.3750 $urx=0.1755 $ury=0.3855 $dir=1
R2_808 saon:383 saon:382 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8320 $lly=0.3750 $urx=25.1680 $ury=0.3960
R2_809 saon:383 saon:388 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.3960 $urx=0.1755 $ury=0.4270 $dir=1
R2_810 saon:F91 saon:350 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.3855 $urx=0.1335 $ury=0.3960 $dir=1
R2_811 saon:F91 saon:348 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.3750 $urx=0.1335 $ury=0.3855 $dir=1
R2_812 saon:350 saon:348 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8740 $lly=0.3750 $urx=25.1260 $ury=0.3960
R2_813 saon:350 saon:354 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3960 $urx=0.1335 $ury=0.4270 $dir=1
R2_814 saon:F58 saon:343 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.3240 $urx=0.1335 $ury=0.3345 $dir=1
R2_815 saon:F58 saon:344 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.3345 $urx=0.1335 $ury=0.3450 $dir=1
R2_816 saon:343 saon:344 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.8740 $lly=0.3240 $urx=25.1260 $ury=0.3450
R2_817 saon:343 saon:1025 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2930 $urx=0.1335 $ury=0.3240 $dir=1
R2_818 saon:F103 saon:94 0.001 $l=0 $w=10.0000 $lvl=17
R2_819 saon:F103 saon:F6 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0300 $lly=0.3880 $urx=0.0370 $ury=0.4020 $dir=0
R2_820 saon:F103 saon:231 59.9546 $l=0.1125 $w=0.0140 $lvl=17 $llx=0.0370 $lly=0.3880 $urx=0.1495 $ury=0.4020 $dir=0
R2_821 saon:F6 saon:90 12.2574 $l=0.0230 $w=0.0140 $lvl=17 $llx=0.0070 $lly=0.3880 $urx=0.0300 $ury=0.4020 $dir=0
R2_822 saon:F6 saon:93 0.001 $l=0 $w=10.0000 $lvl=17
R2_823 saon:231 saon:232 47.1342 $a=0.00019600 $lvl=38 $llx=0.1425 $lly=0.3880 $urx=0.1565 $ury=0.4020
R2_824 saon:231 saon:1022 17.5867 $l=0.0330 $w=0.0140 $lvl=17 $llx=0.1495 $lly=0.3880 $urx=0.1825 $ury=0.4020 $dir=0
R2_825 saon:232 saon:1021 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.1425 $lly=0.3950 $urx=0.1565 $ury=0.4060 $dir=1
R2_826 saon:232 saon:223 15.3125 $l=0.0350 $w=0.0140 $lvl=15 $llx=0.1425 $lly=0.3600 $urx=0.1565 $ury=0.3950 $dir=1
R2_827 saon:223 saon:224 54.9899 $a=0.00016800 $lvl=37 $llx=0.1425 $lly=0.3540 $urx=0.1565 $ury=0.3660
R2_828 saon:223 saon:87 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1425 $lly=0.3500 $urx=0.1565 $ury=0.3600 $dir=1
R2_829 saon:224 saon:157 11.5024 $l=0.0185 $w=0.0120 $lvl=13 $llx=0.1495 $lly=0.3540 $urx=0.1680 $ury=0.3660 $dir=0
R2_830 saon:224 saon:151 14.6112 $l=0.0235 $w=0.0120 $lvl=13 $llx=0.1260 $lly=0.3540 $urx=0.1495 $ury=0.3660 $dir=0
R2_831 saon:157 saon:158 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.3540 $urx=0.1755 $ury=0.3660
R2_832 saon:157 saon:1020 11.5024 $l=0.0185 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.3540 $urx=0.1865 $ury=0.3660 $dir=0
R2_833 saon:158 saon:1026 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.3480 $urx=0.1755 $ury=0.3600 $dir=1
R2_834 saon:158 saon:1027 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3480 $urx=0.1755 $ury=0.3600 $dir=1
R2_835 saon:158 saon:1028 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.3480 $urx=0.1755 $ury=0.3600 $dir=1
R2_836 saon:158 saon:382 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.3600 $urx=0.1755 $ury=0.3750 $dir=1
R2_837 saon:158 saon:380 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.3600 $urx=0.1755 $ury=0.3750 $dir=1
R2_838 saon:158 saon:381 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3600 $urx=0.1755 $ury=0.3750 $dir=1
R2_839 saon:151 saon:152 31.94 $a=0.00018000 $lvl=35 $llx=0.1185 $lly=0.3540 $urx=0.1335 $ury=0.3660
R2_840 saon:151 saon:78 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.1140 $lly=0.3540 $urx=0.1260 $ury=0.3660 $dir=0
R2_841 saon:152 saon:345 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3450 $urx=0.1335 $ury=0.3600 $dir=1
R2_842 saon:152 saon:346 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3450 $urx=0.1335 $ury=0.3600 $dir=1
R2_843 saon:152 saon:348 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3600 $urx=0.1335 $ury=0.3750 $dir=1
R2_844 saon:152 saon:344 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.3450 $urx=0.1335 $ury=0.3600 $dir=1
R2_845 saon:152 saon:349 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.3600 $urx=0.1335 $ury=0.3750 $dir=1
R2_846 saon:152 saon:347 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3600 $urx=0.1335 $ury=0.3750 $dir=1
R2_847 saon:345 saon:341 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3240 $urx=0.1335 $ury=0.3450 $dir=1
R2_848 saon:346 saon:342 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.3240 $urx=0.1335 $ury=0.3450 $dir=1
R2_849 saon:380 saon:385 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.3750 $urx=0.1755 $ury=0.3960 $dir=1
R2_850 saon:385 saon:386 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.3960 $urx=0.1755 $ury=0.4270 $dir=1
R2_851 saon:381 saon:384 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3750 $urx=0.1755 $ury=0.3960 $dir=1
R2_852 saon:384 saon:387 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.3960 $urx=0.1755 $ury=0.4270 $dir=1
R2_853 saon:349 saon:352 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.3750 $urx=0.1335 $ury=0.3960 $dir=1
R2_854 saon:352 saon:355 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.3960 $urx=0.1335 $ury=0.4270 $dir=1
R2_855 saon:347 saon:351 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3750 $urx=0.1335 $ury=0.3960 $dir=1
R2_856 saon:351 saon:353 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.3960 $urx=0.1335 $ury=0.4270 $dir=1
R2_857 saon:342 saon:1024 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2930 $urx=0.1335 $ury=0.3240 $dir=1
R2_858 saon:341 saon:1023 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2930 $urx=0.1335 $ury=0.3240 $dir=1

*
* Instance Section
*
MXI0/MM0 net21:F57 saon:F58 vdd:F59 pmos_rvt wgaa=0.021u
MXI0/MM1 net21:F68 net23:F67 vdd:F66 pmos_rvt wgaa=0.021u
MXI0/MM2 XI0/net10:F92 saon:F91 vss:F90 nmos_rvt wgaa=0.021u
MXI0/MM2@2 XI0/net10:F81 saon:F82 vss:F83 nmos_rvt wgaa=0.021u
MXI0/MM5 net21:F33 net23:F34 XI0/net10:F35 nmos_rvt wgaa=0.021u
MXI0/MM5@2 net21:F26 net23:F25 XI0/net10:F24 nmos_rvt wgaa=0.021u
MXI1/MM0 net23:F60 net21:F61 vdd:F62 pmos_rvt wgaa=0.021u
MXI1/MM1 net23:F71 sao:F70 vdd:F69 pmos_rvt wgaa=0.021u
MXI1/MM2 XI1/net10:F95 net21:F94 vss:F93 nmos_rvt wgaa=0.021u
MXI1/MM2@2 XI1/net10:F84 net21:F85 vss:F86 nmos_rvt wgaa=0.021u
MXI1/MM5 net23:F36 sao:F37 XI1/net10:F38 nmos_rvt wgaa=0.021u
MXI1/MM5@2 net23:F29 sao:F28 XI1/net10:F27 nmos_rvt wgaa=0.021u
MXI2/MM1 net18:F44 net21:F43 vdd:F42 pmos_rvt wgaa=0.021u
MXI2/MM5 net18:F23 net21:F22 vss:F21 nmos_rvt wgaa=0.021u
MXI3/MM1 saob:F48 net18:F49 vdd:F50 pmos_rvt wgaa=0.021u
MXI3/MM1@2 saob:F53 net18:F52 vdd:F51 pmos_rvt wgaa=0.021u
MXI3/MM1@3 saob:F63 net18:F64 vdd:F65 pmos_rvt wgaa=0.021u
MXI3/MM1@4 saob:F74 net18:F73 vdd:F72 pmos_rvt wgaa=0.021u
MXI3/MM1@5 saob:F75 net18:F76 vdd:F77 pmos_rvt wgaa=0.021u
MXI3/MM1@6 saob:F47 net18:F46 vdd:F45 pmos_rvt wgaa=0.021u
MXI3/MM5 saob:F78 net18:F79 vss:F80 nmos_rvt wgaa=0.021u
MXI3/MM5@2 saob:F89 net18:F88 vss:F87 nmos_rvt wgaa=0.021u
MXI3/MM5@3 saob:F96 net18:F97 vss:F98 nmos_rvt wgaa=0.021u
MXI3/MM5@4 saob:F32 net18:F31 vss:F30 nmos_rvt wgaa=0.021u
MXI3/MM5@5 saob:F39 net18:F40 vss:F41 nmos_rvt wgaa=0.021u
MXI3/MM5@6 saob:F56 net18:F55 vss:F54 nmos_rvt wgaa=0.021u

.ENDS

