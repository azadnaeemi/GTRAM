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
*|DESIGN sram_wl_driver_x4
*|DATE "Sat Sep  6 20:58:57 2025"
*|VENDOR "Synopsys"
*|PROGRAM "StarRC"
*|VERSION "W-2024.09-SP5"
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

.SUBCKT sram_wl_driver_x4 wl_in wl_out_t wl_out_b vdd vss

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
*50 gP_GATE_cont:gN_GATE_cont:GATEPOLY    ITF=GATE


*|NET vss 0.000481726PF
*|P (vss_5 B 0 0.0630 0.5760) // $llx=0.0630 $lly=0.5760 $urx=0.0630 $ury=0.5760 $lvl=33
*|P (vss_4 B 0 0.0545 0.2880) // $llx=0.0545 $lly=0.2880 $urx=0.0545 $ury=0.2880 $lvl=33
*|P (vss_3 B 0 0.0420 0.0035) // $llx=0.0420 $lly=0.0035 $urx=0.0420 $ury=0.0035 $lvl=33
*|I (vss:F9 MM3 SRC B 0 0.0915 0.5340) // $llx=0.0915 $lly=0.5340 $urx=0.0915 $ury=0.5340 $lvl=5
*|I (vss:F33 MM3@4 SRC B 0 0.0915 0.3300) // $llx=0.0915 $lly=0.3300 $urx=0.0915 $ury=0.3300 $lvl=5
*|I (vss:F36 MM1 SRC B 0 0.0915 0.2460) // $llx=0.0915 $lly=0.2460 $urx=0.0915 $ury=0.2460 $lvl=5
*|I (vss:F39 MM1@4 SRC B 0 0.0915 0.0420) // $llx=0.0915 $lly=0.0420 $urx=0.0915 $ury=0.0420 $lvl=5
*|I (vss:F44 MM3@3 SRC B 0 0.0345 0.5340) // $llx=0.0345 $lly=0.5340 $urx=0.0345 $ury=0.5340 $lvl=5
*|I (vss:F47 MM3@2 SRC B 0 0.0345 0.3300) // $llx=0.0345 $lly=0.3300 $urx=0.0345 $ury=0.3300 $lvl=5
*|I (vss:F50 MM1@3 SRC B 0 0.0345 0.2460) // $llx=0.0345 $lly=0.2460 $urx=0.0345 $ury=0.2460 $lvl=5
*|I (vss:F53 MM1@2 SRC B 0 0.0345 0.0420) // $llx=0.0345 $lly=0.0420 $urx=0.0345 $ury=0.0420 $lvl=5
*|P (vss_2 B 0 0.0000 0.5600) // $llx=0.0000 $lly=0.5600 $urx=0.0000 $ury=0.5600 $lvl=33
*|P (vss_1 B 0 0.0000 0.2720) // $llx=0.0000 $lly=0.2720 $urx=0.0000 $ury=0.2720 $lvl=33
*|P (vss B 0 0.0000 -0.0160) // $llx=0.0000 $lly=-0.0160 $urx=0.0000 $ury=-0.0160 $lvl=33
Rxvss vss vss:F5 0.001
Rxvss_1 vss_1 vss:F62 0.001
Rxvss_2 vss_2 vss:F63 0.001
Rxvss_3 vss_3 vss:F64 0.001
Rxvss_4 vss_4 vss:F65 0.001
Rxvss_5 vss_5 vss:F66 0.001
Cg4_1 vss:428 0 9.43721e-19
Cg4_2 vss:426 0 1.40425e-18
Cg4_3 vss:416 0 1.8028e-18
Cg4_4 vss:414 0 8.04477e-19
Cg4_5 vss:404 0 1.80224e-18
Cg4_6 vss:402 0 8.04153e-19
Cg4_7 vss:392 0 1.8028e-18
Cg4_8 vss:390 0 1.18928e-18
Cg4_9 vss:381 0 5.41321e-19
Cg4_10 vss:379 0 7.53003e-20
Cg4_11 vss:369 0 2.82175e-19
Cg4_12 vss:357 0 2.81554e-19
Cg4_13 vss:345 0 2.82175e-19
Cg4_14 vss:89 0 1.23445e-16
Cg4_15 vss:85 0 1.05982e-16
Cg4_16 vss:81 0 1.23445e-16
R4_1 vss:429 vss:431 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.1050 $lly=0.5265 $urx=0.1185 $ury=0.5415 $dir=0
R4_2 vss:429 vss:428 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.5340 $urx=0.1154 $ury=0.5490 $dir=1
R4_3 vss:429 vss:426 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.5165 $urx=0.1154 $ury=0.5340 $dir=1
R4_4 vss:429 vss:F9 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0915 $lly=0.5265 $urx=0.1050 $ury=0.5415 $dir=0
R4_5 vss:431 vss:432 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.5340 $urx=0.1185 $ury=0.5490 $dir=1
R4_6 vss:431 vss:430 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.5190 $urx=0.1185 $ury=0.5340 $dir=1
R4_7 vss:428 vss:F9 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.5414 $urx=0.1050 $ury=0.5489 $dir=0
R4_8 vss:428 vss:432 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.5414 $urx=0.1185 $ury=0.5489 $dir=0
R4_9 vss:428 vss:125 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.5490 $urx=0.1125 $ury=0.5655 $dir=1
R4_10 vss:426 vss:F9 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.5190 $urx=0.1050 $ury=0.5265 $dir=0
R4_11 vss:426 vss:430 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.5190 $urx=0.1185 $ury=0.5265 $dir=0
R4_12 vss:430 vss:420 0.01 $l=0.1740 $w=100.0000 $lvl=0
R4_13 vss:417 vss:419 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.1050 $lly=0.3225 $urx=0.1185 $ury=0.3375 $dir=0
R4_14 vss:417 vss:416 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.3300 $urx=0.1154 $ury=0.3475 $dir=1
R4_15 vss:417 vss:414 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.3150 $urx=0.1154 $ury=0.3300 $dir=1
R4_16 vss:417 vss:F33 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0915 $lly=0.3225 $urx=0.1050 $ury=0.3375 $dir=0
R4_17 vss:419 vss:420 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.3300 $urx=0.1185 $ury=0.3450 $dir=1
R4_18 vss:419 vss:418 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.3150 $urx=0.1185 $ury=0.3300 $dir=1
R4_19 vss:416 vss:F33 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.3374 $urx=0.1050 $ury=0.3449 $dir=0
R4_20 vss:416 vss:420 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.3374 $urx=0.1185 $ury=0.3449 $dir=0
R4_21 vss:414 vss:119 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2985 $urx=0.1125 $ury=0.3150 $dir=1
R4_22 vss:414 vss:F33 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.3150 $urx=0.1050 $ury=0.3225 $dir=0
R4_23 vss:414 vss:418 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.3150 $urx=0.1185 $ury=0.3225 $dir=0
R4_24 vss:405 vss:407 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.1050 $lly=0.2385 $urx=0.1185 $ury=0.2535 $dir=0
R4_25 vss:405 vss:404 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.2460 $urx=0.1154 $ury=0.2610 $dir=1
R4_26 vss:405 vss:402 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.2285 $urx=0.1154 $ury=0.2460 $dir=1
R4_27 vss:405 vss:F36 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0915 $lly=0.2385 $urx=0.1050 $ury=0.2535 $dir=0
R4_28 vss:407 vss:408 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.2460 $urx=0.1185 $ury=0.2610 $dir=1
R4_29 vss:407 vss:406 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.2310 $urx=0.1185 $ury=0.2460 $dir=1
R4_30 vss:404 vss:117 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2610 $urx=0.1125 $ury=0.2775 $dir=1
R4_31 vss:404 vss:F36 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.2534 $urx=0.1050 $ury=0.2609 $dir=0
R4_32 vss:404 vss:408 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.2534 $urx=0.1185 $ury=0.2609 $dir=0
R4_33 vss:402 vss:F36 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.2310 $urx=0.1050 $ury=0.2385 $dir=0
R4_34 vss:402 vss:406 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.2310 $urx=0.1185 $ury=0.2385 $dir=0
R4_35 vss:117 vss:118 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.2720 $urx=0.1125 $ury=0.2830
R4_36 vss:117 vss:438 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2775 $urx=0.1125 $ury=0.2830 $dir=1
R4_37 vss:406 vss:396 0.01 $l=0.1740 $w=100.0000 $lvl=0
R4_38 vss:393 vss:395 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.1050 $lly=0.0345 $urx=0.1185 $ury=0.0495 $dir=0
R4_39 vss:393 vss:392 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0420 $urx=0.1154 $ury=0.0595 $dir=1
R4_40 vss:393 vss:390 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0270 $urx=0.1154 $ury=0.0420 $dir=1
R4_41 vss:393 vss:F39 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0915 $lly=0.0345 $urx=0.1050 $ury=0.0495 $dir=0
R4_42 vss:395 vss:396 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.0420 $urx=0.1185 $ury=0.0570 $dir=1
R4_43 vss:395 vss:394 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.0270 $urx=0.1185 $ury=0.0420 $dir=1
R4_44 vss:392 vss:396 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.0494 $urx=0.1185 $ury=0.0569 $dir=0
R4_45 vss:392 vss:F39 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.0494 $urx=0.1050 $ury=0.0569 $dir=0
R4_46 vss:390 vss:111 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0105 $urx=0.1125 $ury=0.0270 $dir=1
R4_47 vss:390 vss:394 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.1050 $lly=0.0270 $urx=0.1185 $ury=0.0345 $dir=0
R4_48 vss:390 vss:F39 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0915 $lly=0.0270 $urx=0.1050 $ury=0.0345 $dir=0
R4_49 vss:381 vss:109 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.5490 $urx=0.0285 $ury=0.5655 $dir=1
R4_50 vss:381 vss:377 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.5414 $urx=0.0210 $ury=0.5489 $dir=0
R4_51 vss:381 vss:382 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.5340 $urx=0.0314 $ury=0.5490 $dir=1
R4_52 vss:381 vss:F44 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.5414 $urx=0.0345 $ury=0.5489 $dir=0
R4_53 vss:382 vss:379 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.5165 $urx=0.0314 $ury=0.5340 $dir=1
R4_54 vss:382 vss:376 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0075 $lly=0.5265 $urx=0.0210 $ury=0.5415 $dir=0
R4_55 vss:382 vss:F44 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0210 $lly=0.5265 $urx=0.0345 $ury=0.5415 $dir=0
R4_56 vss:379 vss:F44 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.5190 $urx=0.0345 $ury=0.5265 $dir=0
R4_57 vss:379 vss:375 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.5190 $urx=0.0210 $ury=0.5265 $dir=0
R4_58 vss:376 vss:377 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.5340 $urx=0.0105 $ury=0.5490 $dir=1
R4_59 vss:376 vss:375 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.5190 $urx=0.0105 $ury=0.5340 $dir=1
R4_60 vss:369 vss:F47 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.3374 $urx=0.0345 $ury=0.3449 $dir=0
R4_61 vss:369 vss:365 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.3374 $urx=0.0210 $ury=0.3449 $dir=0
R4_62 vss:369 vss:370 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.3300 $urx=0.0314 $ury=0.3475 $dir=1
R4_63 vss:370 vss:367 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.3150 $urx=0.0314 $ury=0.3300 $dir=1
R4_64 vss:370 vss:364 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0075 $lly=0.3225 $urx=0.0210 $ury=0.3375 $dir=0
R4_65 vss:370 vss:F47 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0210 $lly=0.3225 $urx=0.0345 $ury=0.3375 $dir=0
R4_66 vss:367 vss:F47 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.3150 $urx=0.0345 $ury=0.3225 $dir=0
R4_67 vss:367 vss:103 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.2985 $urx=0.0285 $ury=0.3150 $dir=1
R4_68 vss:367 vss:363 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.3150 $urx=0.0210 $ury=0.3225 $dir=0
R4_69 vss:364 vss:365 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.3300 $urx=0.0105 $ury=0.3450 $dir=1
R4_70 vss:364 vss:363 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.3150 $urx=0.0105 $ury=0.3300 $dir=1
R4_71 vss:357 vss:F50 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.2534 $urx=0.0345 $ury=0.2609 $dir=0
R4_72 vss:357 vss:353 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.2534 $urx=0.0210 $ury=0.2609 $dir=0
R4_73 vss:357 vss:358 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.2460 $urx=0.0314 $ury=0.2610 $dir=1
R4_74 vss:357 vss:101 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.2610 $urx=0.0285 $ury=0.2775 $dir=1
R4_75 vss:358 vss:355 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.2285 $urx=0.0314 $ury=0.2460 $dir=1
R4_76 vss:358 vss:352 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0075 $lly=0.2385 $urx=0.0210 $ury=0.2535 $dir=0
R4_77 vss:358 vss:F50 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0210 $lly=0.2385 $urx=0.0345 $ury=0.2535 $dir=0
R4_78 vss:355 vss:F50 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.2310 $urx=0.0345 $ury=0.2385 $dir=0
R4_79 vss:355 vss:351 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.2310 $urx=0.0210 $ury=0.2385 $dir=0
R4_80 vss:352 vss:353 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.2460 $urx=0.0105 $ury=0.2610 $dir=1
R4_81 vss:352 vss:351 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.2310 $urx=0.0105 $ury=0.2460 $dir=1
R4_82 vss:101 vss:102 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.2720 $urx=0.0285 $ury=0.2830
R4_83 vss:101 vss:434 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.2775 $urx=0.0285 $ury=0.2830 $dir=1
R4_84 vss:345 vss:F53 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.0494 $urx=0.0345 $ury=0.0569 $dir=0
R4_85 vss:345 vss:341 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.0494 $urx=0.0210 $ury=0.0569 $dir=0
R4_86 vss:345 vss:346 7.48396 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0420 $urx=0.0314 $ury=0.0595 $dir=1
R4_87 vss:346 vss:343 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0270 $urx=0.0314 $ury=0.0420 $dir=1
R4_88 vss:346 vss:340 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0075 $lly=0.0345 $urx=0.0210 $ury=0.0495 $dir=0
R4_89 vss:346 vss:F53 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0210 $lly=0.0345 $urx=0.0345 $ury=0.0495 $dir=0
R4_90 vss:343 vss:F53 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0210 $lly=0.0270 $urx=0.0345 $ury=0.0345 $dir=0
R4_91 vss:343 vss:95 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.0105 $urx=0.0285 $ury=0.0270 $dir=1
R4_92 vss:343 vss:339 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0075 $lly=0.0270 $urx=0.0210 $ury=0.0345 $dir=0
R4_93 vss:340 vss:341 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0420 $urx=0.0105 $ury=0.0570 $dir=1
R4_94 vss:340 vss:339 50 $l=0.0150 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0270 $urx=0.0105 $ury=0.0420 $dir=1
R4_95 vss:F66 vss:126 1.02086 $l=0.0420 $w=0.0320 $lvl=32 $llx=0.0630 $lly=0.5600 $urx=0.1050 $ury=0.5920 $dir=0
R4_96 vss:F66 vss:110 1.02086 $l=0.0420 $w=0.0320 $lvl=32 $llx=0.0210 $lly=0.5600 $urx=0.0630 $ury=0.5920 $dir=0
R4_97 vss:F66 vss:94 0.001 $l=0 $w=10.0000 $lvl=32
R4_98 vss:126 vss:125 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.5600 $urx=0.1125 $ury=0.5710
R4_99 vss:110 vss:109 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.5600 $urx=0.0285 $ury=0.5710
R4_100 vss:110 vss:89 0.480048 $l=0.0210 $w=0.0320 $lvl=32 $llx=0.0012 $lly=0.5600 $urx=0.0210 $ury=0.5920 $dir=0
R4_101 vss:F65 vss:120 1.22746 $l=0.0505 $w=0.0320 $lvl=32 $llx=0.0545 $lly=0.2720 $urx=0.1050 $ury=0.3040 $dir=0
R4_102 vss:F65 vss:104 0.814258 $l=0.0335 $w=0.0320 $lvl=32 $llx=0.0210 $lly=0.2720 $urx=0.0545 $ury=0.3040 $dir=0
R4_103 vss:F65 vss:92 0.001 $l=0 $w=10.0000 $lvl=32
R4_104 vss:120 vss:119 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.2930 $urx=0.1125 $ury=0.3040
R4_105 vss:120 vss:118 0.001 $l=0.0210 $w=10.0000 $lvl=32
R4_106 vss:104 vss:103 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.2930 $urx=0.0285 $ury=0.3040
R4_107 vss:104 vss:85 0.480048 $l=0.0210 $w=0.0320 $lvl=32 $llx=0.0012 $lly=0.2720 $urx=0.0210 $ury=0.3040 $dir=0
R4_108 vss:104 vss:102 0.001 $l=0.0210 $w=10.0000 $lvl=32
R4_109 vss:F64 vss:112 1.53129 $l=0.0630 $w=0.0320 $lvl=32 $llx=0.0420 $lly=-0.0160 $urx=0.1050 $ury=0.0160 $dir=0
R4_110 vss:F64 vss:96 0.51043 $l=0.0210 $w=0.0320 $lvl=32 $llx=0.0210 $lly=-0.0160 $urx=0.0420 $ury=0.0160 $dir=0
R4_111 vss:F64 vss:91 0.001 $l=0 $w=10.0000 $lvl=32
R4_112 vss:112 vss:111 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.0050 $urx=0.1125 $ury=0.0160
R4_113 vss:96 vss:95 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.0050 $urx=0.0285 $ury=0.0160
R4_114 vss:96 vss:81 0.480048 $l=0.0210 $w=0.0320 $lvl=32 $llx=0.0012 $lly=-0.0160 $urx=0.0210 $ury=0.0160 $dir=0
R4_115 vss:125 vss:440 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.5655 $urx=0.1125 $ury=0.5710 $dir=1
R4_116 vss:119 vss:439 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2930 $urx=0.1125 $ury=0.2985 $dir=1
R4_117 vss:111 vss:437 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0050 $urx=0.1125 $ury=0.0105 $dir=1
R4_118 vss:109 vss:436 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.5655 $urx=0.0285 $ury=0.5710 $dir=1
R4_119 vss:89 vss:F63 0.001 $l=0 $w=10.0000 $lvl=32
R4_120 vss:103 vss:435 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.2930 $urx=0.0285 $ury=0.2985 $dir=1
R4_121 vss:85 vss:F62 0.001 $l=0 $w=10.0000 $lvl=32
R4_122 vss:95 vss:433 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.0050 $urx=0.0285 $ury=0.0105 $dir=1
R4_123 vss:81 vss:F5 0.001 $l=0 $w=10.0000 $lvl=32

*|NET vdd 0.000335787PF
*|P (vdd_3 B 0 0.0630 0.4320) // $llx=0.0630 $lly=0.4320 $urx=0.0630 $ury=0.4320 $lvl=33
*|P (vdd_2 B 0 0.0220 0.1440) // $llx=0.0220 $lly=0.1440 $urx=0.0220 $ury=0.1440 $lvl=33
*|I (vdd:F54 MM2 SRC B 0 0.0915 0.4740) // $llx=0.0915 $lly=0.4740 $urx=0.0915 $ury=0.4740 $lvl=6
*|I (vdd:F12 MM2@4 SRC B 0 0.0915 0.3900) // $llx=0.0915 $lly=0.3900 $urx=0.0915 $ury=0.3900 $lvl=6
*|I (vdd:F15 MM0 SRC B 0 0.0915 0.1860) // $llx=0.0915 $lly=0.1860 $urx=0.0915 $ury=0.1860 $lvl=6
*|I (vdd:F18 MM0@4 SRC B 0 0.0915 0.1020) // $llx=0.0915 $lly=0.1020 $urx=0.0915 $ury=0.1020 $lvl=6
*|I (vdd:F23 MM2@3 SRC B 0 0.0345 0.4740) // $llx=0.0345 $lly=0.4740 $urx=0.0345 $ury=0.4740 $lvl=6
*|I (vdd:F26 MM2@2 SRC B 0 0.0345 0.3900) // $llx=0.0345 $lly=0.3900 $urx=0.0345 $ury=0.3900 $lvl=6
*|I (vdd:F29 MM0@3 SRC B 0 0.0345 0.1860) // $llx=0.0345 $lly=0.1860 $urx=0.0345 $ury=0.1860 $lvl=6
*|I (vdd:F32 MM0@2 SRC B 0 0.0345 0.1020) // $llx=0.0345 $lly=0.1020 $urx=0.0345 $ury=0.1020 $lvl=6
*|P (vdd_1 B 0 0.0000 0.4160) // $llx=0.0000 $lly=0.4160 $urx=0.0000 $ury=0.4160 $lvl=33
*|P (vdd B 0 0.0000 0.1280) // $llx=0.0000 $lly=0.1280 $urx=0.0000 $ury=0.1280 $lvl=33
Rxvdd vdd vdd:F4 0.001
Rxvdd_1 vdd_1 vdd:F59 0.001
Rxvdd_2 vdd_2 vdd:F60 0.001
Rxvdd_3 vdd_3 vdd:F61 0.001
C5_17 vdd:547 vss:426 1.75214e-20
C5_18 vdd:547 vss:428 1.1642e-18
C5_19 vdd:547 vss:89 1.1205e-20
C5_20 vdd:545 vss:426 3.75881e-18
C5_21 vdd:545 vss:428 8.26971e-19
C5_22 vdd:545 vss:89 6.3079e-20
C5_23 vdd:545 vss:414 5.82546e-20
Cg5_24 vdd:545 0 6.94764e-19
C5_25 vdd:535 vss:414 8.27884e-19
C5_26 vdd:535 vss:416 1.16608e-18
Cg5_27 vdd:535 0 1.79897e-18
C5_28 vdd:533 vss:426 5.82546e-20
C5_29 vdd:533 vss:402 7.73232e-20
C5_30 vdd:533 vss:85 4.4503e-20
C5_31 vdd:533 vss:414 3.71305e-18
C5_32 vdd:533 vss:416 1.25286e-20
Cg5_33 vdd:533 0 8.08764e-19
C5_34 vdd:523 vss:402 1.75214e-20
C5_35 vdd:523 vss:85 1.1205e-20
C5_36 vdd:523 vss:404 1.1642e-18
Cg5_37 vdd:523 0 1.80082e-18
C5_38 vdd:521 vss:390 5.82546e-20
C5_39 vdd:521 vss:402 3.71851e-18
C5_40 vdd:521 vss:85 6.3079e-20
C5_41 vdd:521 vss:404 8.26971e-19
C5_42 vdd:521 vss:414 7.73232e-20
Cg5_43 vdd:521 0 8.06683e-19
C5_44 vdd:511 vss:390 8.38212e-19
C5_45 vdd:511 vss:392 1.16608e-18
Cg5_46 vdd:511 0 1.79897e-18
C5_47 vdd:509 vss:390 3.75336e-18
C5_48 vdd:509 vss:392 1.25286e-20
C5_49 vdd:509 vss:81 4.4503e-20
C5_50 vdd:509 vss:402 5.82546e-20
Cg5_51 vdd:509 0 8.08763e-19
C5_52 vdd:500 vss:379 1.75214e-20
C5_53 vdd:500 vss:381 1.16271e-18
C5_54 vdd:500 vss:89 1.83341e-20
Cg5_55 vdd:500 0 2.74932e-19
C5_56 vdd:498 vss:381 8.35518e-19
C5_57 vdd:498 vss:379 2.67922e-18
C5_58 vdd:498 vss:367 9.19299e-20
C5_59 vdd:498 vss:89 1.0427e-19
C5_60 vdd:488 vss:367 8.35518e-19
C5_61 vdd:488 vss:369 1.16271e-18
Cg5_62 vdd:488 0 2.74312e-19
C5_63 vdd:486 vss:379 9.19299e-20
C5_64 vdd:486 vss:369 1.75214e-20
C5_65 vdd:486 vss:367 2.6363e-18
C5_66 vdd:486 vss:355 9.19299e-20
C5_67 vdd:486 vss:85 7.54965e-20
C5_68 vdd:476 vss:85 1.83341e-20
C5_69 vdd:476 vss:355 1.75214e-20
C5_70 vdd:476 vss:357 1.16271e-18
Cg5_71 vdd:476 0 2.74932e-19
C5_72 vdd:474 vss:367 9.19299e-20
C5_73 vdd:474 vss:357 8.35518e-19
C5_74 vdd:474 vss:355 2.6363e-18
C5_75 vdd:474 vss:343 9.19299e-20
C5_76 vdd:474 vss:85 1.0427e-19
C5_77 vdd:464 vss:343 8.35518e-19
C5_78 vdd:464 vss:345 1.16271e-18
Cg5_79 vdd:464 0 2.74312e-19
C5_80 vdd:462 vss:355 9.19299e-20
C5_81 vdd:462 vss:345 1.75214e-20
C5_82 vdd:462 vss:343 2.67922e-18
C5_83 vdd:462 vss:81 7.54965e-20
C5_84 vdd:83 vss:390 6.21528e-20
C5_85 vdd:83 vss:392 1.14197e-20
C5_86 vdd:83 vss:343 1.0427e-19
C5_87 vdd:83 vss:345 1.83341e-20
C5_88 vdd:83 vss:81 4.71091e-18
C5_89 vdd:83 vss:402 4.58604e-20
C5_90 vdd:83 vss:85 4.65077e-18
C5_91 vdd:83 vss:355 7.54965e-20
Cg5_92 vdd:83 0 1.06021e-16
C5_93 vdd:87 vss:426 4.39384e-20
C5_94 vdd:87 vss:379 7.54965e-20
C5_95 vdd:87 vss:85 4.65077e-18
C5_96 vdd:87 vss:89 4.71091e-18
C5_97 vdd:87 vss:414 6.46687e-20
C5_98 vdd:87 vss:416 1.14197e-20
C5_99 vdd:87 vss:367 1.0427e-19
C5_100 vdd:87 vss:369 1.83341e-20
Cg5_101 vdd:87 0 1.06021e-16
R5_124 vdd:548 vdd:550 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.1050 $lly=0.4665 $urx=0.1185 $ury=0.4815 $dir=0
R5_125 vdd:548 vdd:547 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.4740 $urx=0.1154 $ury=0.4915 $dir=1
R5_126 vdd:548 vdd:545 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.4590 $urx=0.1154 $ury=0.4740 $dir=1
R5_127 vdd:548 vdd:F54 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0915 $lly=0.4665 $urx=0.1050 $ury=0.4815 $dir=0
R5_128 vdd:550 vdd:551 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.4740 $urx=0.1185 $ury=0.4890 $dir=1
R5_129 vdd:550 vdd:549 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.4590 $urx=0.1185 $ury=0.4740 $dir=1
R5_130 vdd:547 vdd:F54 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.4814 $urx=0.1050 $ury=0.4889 $dir=0
R5_131 vdd:547 vdd:551 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.4814 $urx=0.1185 $ury=0.4889 $dir=0
R5_132 vdd:545 vdd:F54 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.4590 $urx=0.1050 $ury=0.4665 $dir=0
R5_133 vdd:545 vdd:123 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.4425 $urx=0.1125 $ury=0.4590 $dir=1
R5_134 vdd:545 vdd:549 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.4590 $urx=0.1185 $ury=0.4665 $dir=0
R5_135 vdd:536 vdd:538 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.1050 $lly=0.3825 $urx=0.1185 $ury=0.3975 $dir=0
R5_136 vdd:536 vdd:535 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.3900 $urx=0.1154 $ury=0.4050 $dir=1
R5_137 vdd:536 vdd:533 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.3725 $urx=0.1154 $ury=0.3900 $dir=1
R5_138 vdd:536 vdd:F12 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0915 $lly=0.3825 $urx=0.1050 $ury=0.3975 $dir=0
R5_139 vdd:538 vdd:539 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.3900 $urx=0.1185 $ury=0.4050 $dir=1
R5_140 vdd:538 vdd:537 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.3750 $urx=0.1185 $ury=0.3900 $dir=1
R5_141 vdd:535 vdd:F12 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.3974 $urx=0.1050 $ury=0.4049 $dir=0
R5_142 vdd:535 vdd:539 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.3974 $urx=0.1185 $ury=0.4049 $dir=0
R5_143 vdd:535 vdd:121 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.4050 $urx=0.1125 $ury=0.4215 $dir=1
R5_144 vdd:533 vdd:F12 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.3750 $urx=0.1050 $ury=0.3825 $dir=0
R5_145 vdd:533 vdd:537 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.3750 $urx=0.1185 $ury=0.3825 $dir=0
R5_146 vdd:121 vdd:122 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.4160 $urx=0.1125 $ury=0.4270
R5_147 vdd:121 vdd:558 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.4215 $urx=0.1125 $ury=0.4270 $dir=1
R5_148 vdd:537 vdd:527 0.01 $l=0.1740 $w=100.0000 $lvl=0
R5_149 vdd:524 vdd:526 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.1050 $lly=0.1785 $urx=0.1185 $ury=0.1935 $dir=0
R5_150 vdd:524 vdd:523 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1860 $urx=0.1154 $ury=0.2035 $dir=1
R5_151 vdd:524 vdd:521 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1710 $urx=0.1154 $ury=0.1860 $dir=1
R5_152 vdd:524 vdd:F15 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0915 $lly=0.1785 $urx=0.1050 $ury=0.1935 $dir=0
R5_153 vdd:526 vdd:527 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.1860 $urx=0.1185 $ury=0.2010 $dir=1
R5_154 vdd:526 vdd:525 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.1710 $urx=0.1185 $ury=0.1860 $dir=1
R5_155 vdd:523 vdd:F15 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.1934 $urx=0.1050 $ury=0.2009 $dir=0
R5_156 vdd:523 vdd:527 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.1934 $urx=0.1185 $ury=0.2009 $dir=0
R5_157 vdd:521 vdd:F15 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.1710 $urx=0.1050 $ury=0.1785 $dir=0
R5_158 vdd:521 vdd:115 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1545 $urx=0.1125 $ury=0.1710 $dir=1
R5_159 vdd:521 vdd:525 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.1710 $urx=0.1185 $ury=0.1785 $dir=0
R5_160 vdd:512 vdd:514 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.1050 $lly=0.0945 $urx=0.1185 $ury=0.1095 $dir=0
R5_161 vdd:512 vdd:511 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1020 $urx=0.1154 $ury=0.1170 $dir=1
R5_162 vdd:512 vdd:509 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.0845 $urx=0.1154 $ury=0.1020 $dir=1
R5_163 vdd:512 vdd:F18 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0915 $lly=0.0945 $urx=0.1050 $ury=0.1095 $dir=0
R5_164 vdd:514 vdd:515 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.1020 $urx=0.1185 $ury=0.1170 $dir=1
R5_165 vdd:514 vdd:513 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.0870 $urx=0.1185 $ury=0.1020 $dir=1
R5_166 vdd:511 vdd:113 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1170 $urx=0.1125 $ury=0.1335 $dir=1
R5_167 vdd:511 vdd:515 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.1094 $urx=0.1185 $ury=0.1169 $dir=0
R5_168 vdd:511 vdd:F18 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.1094 $urx=0.1050 $ury=0.1169 $dir=0
R5_169 vdd:509 vdd:513 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.1050 $lly=0.0870 $urx=0.1185 $ury=0.0945 $dir=0
R5_170 vdd:509 vdd:F18 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0915 $lly=0.0870 $urx=0.1050 $ury=0.0945 $dir=0
R5_171 vdd:113 vdd:114 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.1280 $urx=0.1125 $ury=0.1390
R5_172 vdd:113 vdd:556 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1335 $urx=0.1125 $ury=0.1390 $dir=1
R5_173 vdd:500 vdd:496 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.4814 $urx=0.0210 $ury=0.4889 $dir=0
R5_174 vdd:500 vdd:501 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.4740 $urx=0.0314 $ury=0.4915 $dir=1
R5_175 vdd:500 vdd:F23 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.4814 $urx=0.0345 $ury=0.4889 $dir=0
R5_176 vdd:501 vdd:498 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.4590 $urx=0.0314 $ury=0.4740 $dir=1
R5_177 vdd:501 vdd:495 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0075 $lly=0.4665 $urx=0.0210 $ury=0.4815 $dir=0
R5_178 vdd:501 vdd:F23 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0210 $lly=0.4665 $urx=0.0345 $ury=0.4815 $dir=0
R5_179 vdd:498 vdd:F23 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.4590 $urx=0.0345 $ury=0.4665 $dir=0
R5_180 vdd:498 vdd:107 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.4425 $urx=0.0285 $ury=0.4590 $dir=1
R5_181 vdd:498 vdd:494 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.4590 $urx=0.0210 $ury=0.4665 $dir=0
R5_182 vdd:495 vdd:496 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.4740 $urx=0.0105 $ury=0.4890 $dir=1
R5_183 vdd:495 vdd:494 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.4590 $urx=0.0105 $ury=0.4740 $dir=1
R5_184 vdd:488 vdd:484 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.3974 $urx=0.0210 $ury=0.4049 $dir=0
R5_185 vdd:488 vdd:489 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.3900 $urx=0.0314 $ury=0.4050 $dir=1
R5_186 vdd:488 vdd:F26 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.3974 $urx=0.0345 $ury=0.4049 $dir=0
R5_187 vdd:488 vdd:105 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.4050 $urx=0.0285 $ury=0.4215 $dir=1
R5_188 vdd:489 vdd:486 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.3725 $urx=0.0314 $ury=0.3900 $dir=1
R5_189 vdd:489 vdd:483 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0075 $lly=0.3825 $urx=0.0210 $ury=0.3975 $dir=0
R5_190 vdd:489 vdd:F26 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0210 $lly=0.3825 $urx=0.0345 $ury=0.3975 $dir=0
R5_191 vdd:486 vdd:F26 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.3750 $urx=0.0345 $ury=0.3825 $dir=0
R5_192 vdd:486 vdd:482 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.3750 $urx=0.0210 $ury=0.3825 $dir=0
R5_193 vdd:483 vdd:484 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.3900 $urx=0.0105 $ury=0.4050 $dir=1
R5_194 vdd:483 vdd:482 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.3750 $urx=0.0105 $ury=0.3900 $dir=1
R5_195 vdd:105 vdd:106 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.4160 $urx=0.0285 $ury=0.4270
R5_196 vdd:105 vdd:554 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.4215 $urx=0.0285 $ury=0.4270 $dir=1
R5_197 vdd:476 vdd:477 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1860 $urx=0.0314 $ury=0.2035 $dir=1
R5_198 vdd:476 vdd:F29 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.1934 $urx=0.0345 $ury=0.2009 $dir=0
R5_199 vdd:476 vdd:472 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.1934 $urx=0.0210 $ury=0.2009 $dir=0
R5_200 vdd:477 vdd:474 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1710 $urx=0.0314 $ury=0.1860 $dir=1
R5_201 vdd:477 vdd:471 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0075 $lly=0.1785 $urx=0.0210 $ury=0.1935 $dir=0
R5_202 vdd:477 vdd:F29 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0210 $lly=0.1785 $urx=0.0345 $ury=0.1935 $dir=0
R5_203 vdd:474 vdd:99 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1545 $urx=0.0285 $ury=0.1710 $dir=1
R5_204 vdd:474 vdd:F29 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.1710 $urx=0.0345 $ury=0.1785 $dir=0
R5_205 vdd:474 vdd:470 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.1710 $urx=0.0210 $ury=0.1785 $dir=0
R5_206 vdd:471 vdd:472 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1860 $urx=0.0105 $ury=0.2010 $dir=1
R5_207 vdd:471 vdd:470 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1710 $urx=0.0105 $ury=0.1860 $dir=1
R5_208 vdd:99 vdd:100 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.1490 $urx=0.0285 $ury=0.1600
R5_209 vdd:99 vdd:553 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1490 $urx=0.0285 $ury=0.1545 $dir=1
R5_210 vdd:464 vdd:460 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.1094 $urx=0.0210 $ury=0.1169 $dir=0
R5_211 vdd:464 vdd:F32 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.1094 $urx=0.0345 $ury=0.1169 $dir=0
R5_212 vdd:464 vdd:465 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1020 $urx=0.0314 $ury=0.1170 $dir=1
R5_213 vdd:464 vdd:97 13.75 $l=0.0165 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1170 $urx=0.0285 $ury=0.1335 $dir=1
R5_214 vdd:465 vdd:462 7.48396 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.0845 $urx=0.0314 $ury=0.1020 $dir=1
R5_215 vdd:465 vdd:459 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0075 $lly=0.0945 $urx=0.0210 $ury=0.1095 $dir=0
R5_216 vdd:465 vdd:F32 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0210 $lly=0.0945 $urx=0.0345 $ury=0.1095 $dir=0
R5_217 vdd:462 vdd:F32 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0210 $lly=0.0870 $urx=0.0345 $ury=0.0945 $dir=0
R5_218 vdd:462 vdd:458 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0075 $lly=0.0870 $urx=0.0210 $ury=0.0945 $dir=0
R5_219 vdd:459 vdd:460 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1020 $urx=0.0105 $ury=0.1170 $dir=1
R5_220 vdd:459 vdd:458 50 $l=0.0150 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.0870 $urx=0.0105 $ury=0.1020 $dir=1
R5_221 vdd:97 vdd:98 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.1280 $urx=0.0285 $ury=0.1390
R5_222 vdd:97 vdd:552 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1335 $urx=0.0285 $ury=0.1390 $dir=1
R5_223 vdd:F61 vdd:124 1.02086 $l=0.0420 $w=0.0320 $lvl=32 $llx=0.0630 $lly=0.4160 $urx=0.1050 $ury=0.4480 $dir=0
R5_224 vdd:F61 vdd:108 1.02086 $l=0.0420 $w=0.0320 $lvl=32 $llx=0.0210 $lly=0.4160 $urx=0.0630 $ury=0.4480 $dir=0
R5_225 vdd:F61 vdd:93 0.001 $l=0 $w=10.0000 $lvl=32
R5_226 vdd:124 vdd:123 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.4370 $urx=0.1125 $ury=0.4480
R5_227 vdd:124 vdd:122 0.001 $l=0.0210 $w=10.0000 $lvl=32
R5_228 vdd:108 vdd:107 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.4370 $urx=0.0285 $ury=0.4480
R5_229 vdd:108 vdd:87 0.480048 $l=0.0210 $w=0.0320 $lvl=32 $llx=0.0012 $lly=0.4160 $urx=0.0210 $ury=0.4480 $dir=0
R5_230 vdd:108 vdd:106 0.001 $l=0.0210 $w=10.0000 $lvl=32
R5_231 vdd:83 vdd:F60 0.504354 $l=0.0220 $w=0.0320 $lvl=32 $llx=0.0012 $lly=0.1280 $urx=0.0220 $ury=0.1600 $dir=0
R5_232 vdd:83 vdd:F4 0.001 $l=0 $w=10.0000 $lvl=32
R5_233 vdd:F60 vdd:116 2.01742 $l=0.0830 $w=0.0320 $lvl=32 $llx=0.0220 $lly=0.1280 $urx=0.1050 $ury=0.1600 $dir=0
R5_234 vdd:F60 vdd:90 0.001 $l=0 $w=10.0000 $lvl=32
R5_235 vdd:F60 vdd:100 0.001 $l=0.0105 $w=10.0000 $lvl=32
R5_236 vdd:F60 vdd:98 0.001 $l=0.0105 $w=10.0000 $lvl=32
R5_237 vdd:116 vdd:115 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.1490 $urx=0.1125 $ury=0.1600
R5_238 vdd:116 vdd:114 0.001 $l=0.0210 $w=10.0000 $lvl=32
R5_239 vdd:123 vdd:559 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.4370 $urx=0.1125 $ury=0.4425 $dir=1
R5_240 vdd:115 vdd:557 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1490 $urx=0.1125 $ury=0.1545 $dir=1
R5_241 vdd:107 vdd:555 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.4370 $urx=0.0285 $ury=0.4425 $dir=1
R5_242 vdd:87 vdd:F59 0.001 $l=0 $w=10.0000 $lvl=32

*|NET wl_out_t 8.458e-05PF
*|P (wl_out_t_1 B 0 0.0630 0.0120) // $llx=0.0630 $lly=0.0120 $urx=0.0630 $ury=0.0120 $lvl=20
*|I (wl_out_t:F38 MM1 DRN B 0 0.0765 0.2460) // $llx=0.0765 $lly=0.2460 $urx=0.0765 $ury=0.2460 $lvl=5
*|I (wl_out_t:F48 MM1@3 DRN B 0 0.0495 0.2460) // $llx=0.0495 $lly=0.2460 $urx=0.0495 $ury=0.2460 $lvl=5
*|I (wl_out_t:F17 MM0 DRN B 0 0.0765 0.1860) // $llx=0.0765 $lly=0.1860 $urx=0.0765 $ury=0.1860 $lvl=6
*|I (wl_out_t:F27 MM0@3 DRN B 0 0.0495 0.1860) // $llx=0.0495 $lly=0.1860 $urx=0.0495 $ury=0.1860 $lvl=6
*|I (wl_out_t:F20 MM0@4 DRN B 0 0.0765 0.1020) // $llx=0.0765 $lly=0.1020 $urx=0.0765 $ury=0.1020 $lvl=6
*|I (wl_out_t:F30 MM0@2 DRN B 0 0.0495 0.1020) // $llx=0.0495 $lly=0.1020 $urx=0.0495 $ury=0.1020 $lvl=6
*|I (wl_out_t:F41 MM1@4 DRN B 0 0.0765 0.0420) // $llx=0.0765 $lly=0.0420 $urx=0.0765 $ury=0.0420 $lvl=5
*|I (wl_out_t:F51 MM1@2 DRN B 0 0.0495 0.0420) // $llx=0.0495 $lly=0.0420 $urx=0.0495 $ury=0.0420 $lvl=5
*|P (wl_out_t B 0 0.0510 0.0000) // $llx=0.0510 $lly=0.0000 $urx=0.0510 $ury=0.0000 $lvl=20
Rxwl_out_t wl_out_t wl_out_t:F7 0.001
Rxwl_out_t_1 wl_out_t_1 wl_out_t:F68 0.001
C2_102 wl_out_t:612 vdd:83 3.02331e-20
C2_103 wl_out_t:612 vss:85 3.0945e-19
C2_104 wl_out_t:612 vss:357 1.1765e-19
C2_105 wl_out_t:602 vdd:83 8.06325e-19
C2_106 wl_out_t:602 vss:402 2.78212e-20
C2_107 wl_out_t:602 vss:85 1.00356e-18
C2_108 wl_out_t:602 vdd:521 4.53586e-20
C2_109 wl_out_t:600 vdd:83 2.87911e-19
C2_110 wl_out_t:600 vss:85 5.30356e-20
C2_111 wl_out_t:600 vdd:476 1.17343e-19
C2_112 wl_out_t:589 vdd:464 1.17343e-19
C2_113 wl_out_t:589 vdd:83 3.1191e-19
C2_114 wl_out_t:589 vss:81 3.15347e-20
C2_115 wl_out_t:579 vss:390 2.78212e-20
C2_116 wl_out_t:579 vss:81 1.12373e-18
C2_117 wl_out_t:579 vdd:83 9.50937e-19
C2_118 wl_out_t:579 vdd:509 4.53586e-20
C2_119 wl_out_t:577 vdd:83 5.08465e-20
C2_120 wl_out_t:577 vss:345 1.1765e-19
C2_121 wl_out_t:577 vss:81 4.71142e-19
C2_122 wl_out_t:70 vss:81 7.56114e-21
Cg2_123 wl_out_t:70 0 1.31301e-18
C2_124 wl_out_t:78 vss:390 1.69645e-20
C2_125 wl_out_t:78 vss:392 5.27972e-21
C2_126 wl_out_t:78 vss:81 6.30095e-22
C2_127 wl_out_t:78 vdd:83 3.77673e-20
C2_128 wl_out_t:78 vss:402 1.69645e-20
C2_129 wl_out_t:78 vdd:509 3.69715e-20
C2_130 wl_out_t:78 vss:85 6.30095e-22
C2_131 wl_out_t:78 vss:404 5.27972e-21
C2_132 wl_out_t:78 vdd:511 2.14709e-20
C2_133 wl_out_t:78 vdd:521 3.69715e-20
C2_134 wl_out_t:78 vdd:523 2.14709e-20
Cg2_135 wl_out_t:78 0 3.7596e-18
C2_136 wl_out_t:66 vss:402 6.55017e-20
C2_137 wl_out_t:66 vss:404 1.02522e-20
C2_138 wl_out_t:66 vdd:521 4.30227e-20
C2_139 wl_out_t:66 vdd:523 1.24569e-20
Cg2_140 wl_out_t:66 0 6.00999e-19
C2_141 wl_out_t:65 vss:390 6.60535e-20
C2_142 wl_out_t:65 vss:392 1.02522e-20
C2_143 wl_out_t:65 vdd:509 3.15321e-20
Cg2_144 wl_out_t:65 0 8.82409e-19
C2_145 wl_out_t:56 vss:85 9.05247e-21
C2_146 wl_out_t:56 vss:404 2.99587e-21
C2_147 wl_out_t:56 vss:357 2.69629e-20
Cg2_148 wl_out_t:56 0 4.65757e-19
C2_149 wl_out_t:53 vss:345 2.69629e-20
C2_150 wl_out_t:53 vss:392 2.99587e-21
C2_151 wl_out_t:53 vss:81 9.05247e-21
Cg2_152 wl_out_t:53 0 7.92771e-19
C2_153 wl_out_t:50 vss:404 5.33199e-20
C2_154 wl_out_t:50 vss:357 1.74502e-19
Cg2_155 wl_out_t:50 0 2.34005e-19
C2_156 wl_out_t:49 vss:345 1.74502e-19
C2_157 wl_out_t:49 vss:392 5.33199e-20
Cg2_158 wl_out_t:49 0 2.53029e-19
R2_243 wl_out_t:614 wl_out_t:615 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.2460 $urx=0.0734 $ury=0.2610 $dir=1
R2_244 wl_out_t:614 wl_out_t:146 2.5 $l=0.0030 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2610 $urx=0.0705 $ury=0.2640 $dir=1
R2_245 wl_out_t:614 wl_out_t:F38 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.2534 $urx=0.0765 $ury=0.2609 $dir=0
R2_246 wl_out_t:614 wl_out_t:F48 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.2534 $urx=0.0630 $ury=0.2609 $dir=0
R2_247 wl_out_t:615 wl_out_t:612 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.2310 $urx=0.0734 $ury=0.2460 $dir=1
R2_248 wl_out_t:615 wl_out_t:F38 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0630 $lly=0.2385 $urx=0.0765 $ury=0.2535 $dir=0
R2_249 wl_out_t:615 wl_out_t:F48 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0495 $lly=0.2385 $urx=0.0630 $ury=0.2535 $dir=0
R2_250 wl_out_t:612 wl_out_t:602 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2010 $urx=0.0705 $ury=0.2310 $dir=1
R2_251 wl_out_t:612 wl_out_t:F48 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.2310 $urx=0.0630 $ury=0.2385 $dir=0
R2_252 wl_out_t:612 wl_out_t:F38 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.2310 $urx=0.0765 $ury=0.2385 $dir=0
R2_253 wl_out_t:146 wl_out_t:145 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.2580 $urx=0.0695 $ury=0.2700
R2_254 wl_out_t:146 wl_out_t:619 5.83333 $l=0.0070 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2640 $urx=0.0705 $ury=0.2710 $dir=1
R2_255 wl_out_t:602 wl_out_t:603 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1860 $urx=0.0734 $ury=0.2010 $dir=1
R2_256 wl_out_t:602 wl_out_t:F27 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.1934 $urx=0.0630 $ury=0.2009 $dir=0
R2_257 wl_out_t:602 wl_out_t:F17 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.1934 $urx=0.0765 $ury=0.2009 $dir=0
R2_258 wl_out_t:603 wl_out_t:600 7.54401 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1680 $urx=0.0734 $ury=0.1860 $dir=1
R2_259 wl_out_t:603 wl_out_t:F17 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0630 $lly=0.1785 $urx=0.0765 $ury=0.1935 $dir=0
R2_260 wl_out_t:603 wl_out_t:F27 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0495 $lly=0.1785 $urx=0.0630 $ury=0.1935 $dir=0
R2_261 wl_out_t:600 wl_out_t:F27 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.1710 $urx=0.0630 $ury=0.1785 $dir=0
R2_262 wl_out_t:600 wl_out_t:F17 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.1710 $urx=0.0765 $ury=0.1785 $dir=0
R2_263 wl_out_t:591 wl_out_t:592 7.54401 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1020 $urx=0.0734 $ury=0.1200 $dir=1
R2_264 wl_out_t:591 wl_out_t:F20 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.1094 $urx=0.0765 $ury=0.1169 $dir=0
R2_265 wl_out_t:591 wl_out_t:F30 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.1094 $urx=0.0630 $ury=0.1169 $dir=0
R2_266 wl_out_t:592 wl_out_t:589 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.0870 $urx=0.0734 $ury=0.1020 $dir=1
R2_267 wl_out_t:592 wl_out_t:F20 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0630 $lly=0.0945 $urx=0.0765 $ury=0.1095 $dir=0
R2_268 wl_out_t:592 wl_out_t:F30 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0495 $lly=0.0945 $urx=0.0630 $ury=0.1095 $dir=0
R2_269 wl_out_t:589 wl_out_t:579 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0570 $urx=0.0705 $ury=0.0870 $dir=1
R2_270 wl_out_t:589 wl_out_t:F20 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.0870 $urx=0.0765 $ury=0.0945 $dir=0
R2_271 wl_out_t:589 wl_out_t:F30 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.0870 $urx=0.0630 $ury=0.0945 $dir=0
R2_272 wl_out_t:579 wl_out_t:F51 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.0494 $urx=0.0630 $ury=0.0569 $dir=0
R2_273 wl_out_t:579 wl_out_t:F41 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.0494 $urx=0.0765 $ury=0.0569 $dir=0
R2_274 wl_out_t:579 wl_out_t:580 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0420 $urx=0.0734 $ury=0.0570 $dir=1
R2_275 wl_out_t:580 wl_out_t:577 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0270 $urx=0.0734 $ury=0.0420 $dir=1
R2_276 wl_out_t:580 wl_out_t:F41 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0630 $lly=0.0345 $urx=0.0765 $ury=0.0495 $dir=0
R2_277 wl_out_t:580 wl_out_t:F51 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0495 $lly=0.0345 $urx=0.0630 $ury=0.0495 $dir=0
R2_278 wl_out_t:577 wl_out_t:144 2.5 $l=0.0030 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0240 $urx=0.0705 $ury=0.0270 $dir=1
R2_279 wl_out_t:577 wl_out_t:F41 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.0270 $urx=0.0765 $ury=0.0345 $dir=0
R2_280 wl_out_t:577 wl_out_t:F51 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.0270 $urx=0.0630 $ury=0.0345 $dir=0
R2_281 wl_out_t:144 wl_out_t:143 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.0180 $urx=0.0695 $ury=0.0300
R2_282 wl_out_t:144 wl_out_t:618 5.83333 $l=0.0070 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0170 $urx=0.0705 $ury=0.0240 $dir=1
R2_283 wl_out_t:F68 wl_out_t:183 3.06251 $l=0.0120 $w=0.0240 $lvl=19 $llx=0.0510 $lly=0.0120 $urx=0.0750 $ury=0.0240 $dir=1
R2_284 wl_out_t:F68 wl_out_t:70 2.74349 $l=0.0120 $w=0.0240 $lvl=19 $llx=0.0510 $lly=0.0012 $urx=0.0750 $ury=0.0120 $dir=1
R2_285 wl_out_t:F68 wl_out_t:75 0.001 $l=0 $w=10.0000 $lvl=19
R2_286 wl_out_t:183 wl_out_t:167 32.0774 $a=0.00028800 $lvl=39 $llx=0.0510 $lly=0.0180 $urx=0.0750 $ury=0.0300
R2_287 wl_out_t:183 wl_out_t:626 2.55209 $l=0.0100 $w=0.0240 $lvl=19 $llx=0.0510 $lly=0.0240 $urx=0.0750 $ury=0.0340 $dir=1
R2_288 wl_out_t:70 wl_out_t:F7 0.001 $l=0 $w=10.0000 $lvl=19
R2_289 wl_out_t:197 wl_out_t:198 54.9899 $a=0.00016800 $lvl=39 $llx=0.0890 $lly=0.2580 $urx=0.1030 $ury=0.2700
R2_290 wl_out_t:197 wl_out_t:627 4.37501 $l=0.0100 $w=0.0140 $lvl=19 $llx=0.0890 $lly=0.2640 $urx=0.1030 $ury=0.2740 $dir=1
R2_291 wl_out_t:197 wl_out_t:195 105 $l=0.2400 $w=0.0140 $lvl=19 $llx=0.0890 $lly=0.0240 $urx=0.1030 $ury=0.2640 $dir=1
R2_292 wl_out_t:198 wl_out_t:173 20.5178 $l=0.0330 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.2580 $urx=0.0960 $ury=0.2700 $dir=0
R2_293 wl_out_t:198 wl_out_t:625 6.83926 $l=0.0110 $w=0.0120 $lvl=17 $llx=0.0960 $lly=0.2580 $urx=0.1070 $ury=0.2700 $dir=0
R2_294 wl_out_t:173 wl_out_t:157 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.2580 $urx=0.0700 $ury=0.2700
R2_295 wl_out_t:173 wl_out_t:66 11.1915 $l=0.0180 $w=0.0120 $lvl=17 $llx=0.0450 $lly=0.2580 $urx=0.0630 $ury=0.2700 $dir=0
R2_296 wl_out_t:195 wl_out_t:196 54.9899 $a=0.00016800 $lvl=39 $llx=0.0890 $lly=0.0180 $urx=0.1030 $ury=0.0300
R2_297 wl_out_t:195 wl_out_t:78 4.37501 $l=0.0100 $w=0.0140 $lvl=19 $llx=0.0890 $lly=0.0140 $urx=0.1030 $ury=0.0240 $dir=1
R2_298 wl_out_t:196 wl_out_t:624 6.83926 $l=0.0110 $w=0.0120 $lvl=17 $llx=0.0960 $lly=0.0180 $urx=0.1070 $ury=0.0300 $dir=0
R2_299 wl_out_t:196 wl_out_t:167 20.5178 $l=0.0330 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.0180 $urx=0.0960 $ury=0.0300 $dir=0
R2_300 wl_out_t:167 wl_out_t:151 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.0180 $urx=0.0700 $ury=0.0300
R2_301 wl_out_t:167 wl_out_t:65 11.1915 $l=0.0180 $w=0.0120 $lvl=17 $llx=0.0450 $lly=0.0180 $urx=0.0630 $ury=0.0300 $dir=0
R2_302 wl_out_t:157 wl_out_t:56 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2500 $urx=0.0700 $ury=0.2640 $dir=1
R2_303 wl_out_t:157 wl_out_t:623 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2640 $urx=0.0700 $ury=0.2780 $dir=1
R2_304 wl_out_t:157 wl_out_t:145 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.2580 $urx=0.0700 $ury=0.2700
R2_305 wl_out_t:151 wl_out_t:53 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.0100 $urx=0.0700 $ury=0.0240 $dir=1
R2_306 wl_out_t:151 wl_out_t:622 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.0240 $urx=0.0700 $ury=0.0380 $dir=1
R2_307 wl_out_t:151 wl_out_t:143 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.0180 $urx=0.0700 $ury=0.0300
R2_308 wl_out_t:145 wl_out_t:50 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0465 $lly=0.2580 $urx=0.0630 $ury=0.2700 $dir=0
R2_309 wl_out_t:145 wl_out_t:621 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.2580 $urx=0.0795 $ury=0.2700 $dir=0
R2_310 wl_out_t:143 wl_out_t:49 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0465 $lly=0.0180 $urx=0.0630 $ury=0.0300 $dir=0
R2_311 wl_out_t:143 wl_out_t:620 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.0180 $urx=0.0795 $ury=0.0300 $dir=0

*|NET wl_out_b 8.52894e-05PF
*|P (wl_out_b_1 B 0 0.0630 0.5540) // $llx=0.0630 $lly=0.5540 $urx=0.0630 $ury=0.5540 $lvl=20
*|I (wl_out_b:F11 MM3 DRN B 0 0.0765 0.5340) // $llx=0.0765 $lly=0.5340 $urx=0.0765 $ury=0.5340 $lvl=5
*|I (wl_out_b:F42 MM3@3 DRN B 0 0.0495 0.5340) // $llx=0.0495 $lly=0.5340 $urx=0.0495 $ury=0.5340 $lvl=5
*|I (wl_out_b:F56 MM2 DRN B 0 0.0765 0.4740) // $llx=0.0765 $lly=0.4740 $urx=0.0765 $ury=0.4740 $lvl=6
*|I (wl_out_b:F21 MM2@3 DRN B 0 0.0495 0.4740) // $llx=0.0495 $lly=0.4740 $urx=0.0495 $ury=0.4740 $lvl=6
*|I (wl_out_b:F14 MM2@4 DRN B 0 0.0765 0.3900) // $llx=0.0765 $lly=0.3900 $urx=0.0765 $ury=0.3900 $lvl=6
*|I (wl_out_b:F24 MM2@2 DRN B 0 0.0495 0.3900) // $llx=0.0495 $lly=0.3900 $urx=0.0495 $ury=0.3900 $lvl=6
*|I (wl_out_b:F35 MM3@4 DRN B 0 0.0765 0.3300) // $llx=0.0765 $lly=0.3300 $urx=0.0765 $ury=0.3300 $lvl=5
*|I (wl_out_b:F45 MM3@2 DRN B 0 0.0495 0.3300) // $llx=0.0495 $lly=0.3300 $urx=0.0495 $ury=0.3300 $lvl=5
*|P (wl_out_b B 0 0.0510 0.5420) // $llx=0.0510 $lly=0.5420 $urx=0.0510 $ury=0.5420 $lvl=20
Rxwl_out_b wl_out_b wl_out_b:F8 0.001
Rxwl_out_b_1 wl_out_b_1 wl_out_b:F69 0.001
C3_159 wl_out_b:678 vss:381 1.1765e-19
C3_160 wl_out_b:678 vss:89 5.23657e-19
C3_161 wl_out_b:678 vdd:87 3.02331e-20
C3_162 wl_out_b:668 vss:426 2.78212e-20
C3_163 wl_out_b:668 vdd:545 4.53586e-20
C3_164 wl_out_b:668 vdd:87 8.06325e-19
C3_165 wl_out_b:668 vss:89 1.32517e-18
Cg3_166 wl_out_b:668 0 4.43611e-19
C3_167 wl_out_b:666 vdd:500 1.17343e-19
C3_168 wl_out_b:666 vss:89 5.30356e-20
C3_169 wl_out_b:666 vdd:87 2.87911e-19
C3_170 wl_out_b:655 vdd:488 1.17343e-19
C3_171 wl_out_b:655 wl_out_t:612 9.81636e-21
C3_172 wl_out_b:655 vss:85 3.15347e-20
C3_173 wl_out_b:655 vdd:87 3.1191e-19
C3_174 wl_out_b:645 vdd:533 4.53586e-20
C3_175 wl_out_b:645 wl_out_t:600 4.03549e-21
C3_176 wl_out_b:645 wl_out_t:602 9.14668e-19
C3_177 wl_out_b:645 wl_out_t:612 5.83359e-19
C3_178 wl_out_b:645 vss:85 8.5899e-19
C3_179 wl_out_b:645 vdd:87 9.50937e-19
C3_180 wl_out_b:645 vss:414 2.78212e-20
C3_181 wl_out_b:645 wl_out_t:50 6.63474e-20
C3_182 wl_out_b:643 wl_out_t:600 9.81636e-21
C3_183 wl_out_b:643 wl_out_t:602 3.55779e-20
C3_184 wl_out_b:643 wl_out_t:612 1.42631e-18
C3_185 wl_out_b:643 vss:85 2.86912e-19
C3_186 wl_out_b:643 vdd:87 5.08465e-20
C3_187 wl_out_b:643 wl_out_t:50 3.42048e-20
C3_188 wl_out_b:643 vss:369 1.1765e-19
C3_189 wl_out_b:72 vss:89 7.56114e-21
Cg3_190 wl_out_b:72 0 1.41915e-18
C3_191 wl_out_b:79 vss:426 1.69645e-20
C3_192 wl_out_b:79 vdd:533 3.69715e-20
C3_193 wl_out_b:79 vss:428 5.27972e-21
C3_194 wl_out_b:79 vdd:535 2.14709e-20
C3_195 wl_out_b:79 wl_out_t:65 1.6643e-21
C3_196 wl_out_b:79 wl_out_t:66 1.19034e-19
C3_197 wl_out_b:79 vdd:545 3.69715e-20
C3_198 wl_out_b:79 vdd:547 2.14709e-20
C3_199 wl_out_b:79 wl_out_t:78 1.50795e-18
C3_200 wl_out_b:79 vss:85 6.30095e-22
C3_201 wl_out_b:79 vdd:87 3.77673e-20
C3_202 wl_out_b:79 vss:89 6.30095e-22
C3_203 wl_out_b:79 vss:414 1.69645e-20
C3_204 wl_out_b:79 vss:416 5.27972e-21
Cg3_205 wl_out_b:79 0 3.7596e-18
C3_206 wl_out_b:68 vss:426 8.7859e-20
C3_207 wl_out_b:68 vss:428 1.02522e-20
C3_208 wl_out_b:68 wl_out_t:66 3.42684e-21
C3_209 wl_out_b:68 vdd:545 4.30227e-20
C3_210 wl_out_b:68 vdd:547 1.24569e-20
C3_211 wl_out_b:68 wl_out_t:78 1.6643e-21
Cg3_212 wl_out_b:68 0 8.94506e-19
C3_213 wl_out_b:67 wl_out_t:56 1.89892e-19
C3_214 wl_out_b:67 vdd:533 3.15321e-20
C3_215 wl_out_b:67 wl_out_t:65 3.42684e-21
C3_216 wl_out_b:67 wl_out_t:66 1.56066e-18
C3_217 wl_out_b:67 wl_out_t:78 1.19169e-19
C3_218 wl_out_b:67 vss:404 6.65789e-21
C3_219 wl_out_b:67 vss:414 5.08681e-20
C3_220 wl_out_b:67 vss:416 1.02522e-20
Cg3_221 wl_out_b:67 0 5.97547e-19
C3_222 wl_out_b:60 vss:381 2.69629e-20
C3_223 wl_out_b:60 vss:428 2.99587e-21
C3_224 wl_out_b:60 vss:89 9.05247e-21
Cg3_225 wl_out_b:60 0 7.92771e-19
C3_226 wl_out_b:57 wl_out_t:56 1.7415e-18
C3_227 wl_out_b:57 wl_out_t:66 1.89892e-19
C3_228 wl_out_b:57 vss:85 9.05247e-21
C3_229 wl_out_b:57 vss:416 2.99587e-21
C3_230 wl_out_b:57 wl_out_t:50 1.11896e-19
C3_231 wl_out_b:57 vss:369 2.69629e-20
Cg3_232 wl_out_b:57 0 4.65757e-19
C3_233 wl_out_b:52 vss:381 1.74502e-19
C3_234 wl_out_b:52 vss:428 5.33199e-20
Cg3_235 wl_out_b:52 0 2.53029e-19
C3_236 wl_out_b:51 wl_out_t:56 1.11896e-19
C3_237 wl_out_b:51 wl_out_t:66 8.83607e-21
C3_238 wl_out_b:51 wl_out_t:602 6.63474e-20
C3_239 wl_out_b:51 wl_out_t:612 3.42048e-20
C3_240 wl_out_b:51 vss:416 5.33199e-20
C3_241 wl_out_b:51 wl_out_t:50 1.03313e-18
C3_242 wl_out_b:51 vss:369 1.74502e-19
Cg3_243 wl_out_b:51 0 2.34005e-19
R3_312 wl_out_b:680 wl_out_b:681 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.5340 $urx=0.0734 $ury=0.5490 $dir=1
R3_313 wl_out_b:680 wl_out_b:150 2.5 $l=0.0030 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.5490 $urx=0.0705 $ury=0.5520 $dir=1
R3_314 wl_out_b:680 wl_out_b:F11 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.5414 $urx=0.0765 $ury=0.5489 $dir=0
R3_315 wl_out_b:680 wl_out_b:F42 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.5414 $urx=0.0630 $ury=0.5489 $dir=0
R3_316 wl_out_b:681 wl_out_b:678 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.5190 $urx=0.0734 $ury=0.5340 $dir=1
R3_317 wl_out_b:681 wl_out_b:F11 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0630 $lly=0.5265 $urx=0.0765 $ury=0.5415 $dir=0
R3_318 wl_out_b:681 wl_out_b:F42 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0495 $lly=0.5265 $urx=0.0630 $ury=0.5415 $dir=0
R3_319 wl_out_b:678 wl_out_b:668 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.4890 $urx=0.0705 $ury=0.5190 $dir=1
R3_320 wl_out_b:678 wl_out_b:F11 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.5190 $urx=0.0765 $ury=0.5265 $dir=0
R3_321 wl_out_b:678 wl_out_b:F42 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.5190 $urx=0.0630 $ury=0.5265 $dir=0
R3_322 wl_out_b:150 wl_out_b:149 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.5460 $urx=0.0695 $ury=0.5580
R3_323 wl_out_b:150 wl_out_b:685 5.83333 $l=0.0070 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.5520 $urx=0.0705 $ury=0.5590 $dir=1
R3_324 wl_out_b:668 wl_out_b:F56 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.4814 $urx=0.0765 $ury=0.4889 $dir=0
R3_325 wl_out_b:668 wl_out_b:669 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.4740 $urx=0.0734 $ury=0.4890 $dir=1
R3_326 wl_out_b:668 wl_out_b:F21 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.4814 $urx=0.0630 $ury=0.4889 $dir=0
R3_327 wl_out_b:669 wl_out_b:666 7.54401 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.4560 $urx=0.0734 $ury=0.4740 $dir=1
R3_328 wl_out_b:669 wl_out_b:F56 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0630 $lly=0.4665 $urx=0.0765 $ury=0.4815 $dir=0
R3_329 wl_out_b:669 wl_out_b:F21 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0495 $lly=0.4665 $urx=0.0630 $ury=0.4815 $dir=0
R3_330 wl_out_b:666 wl_out_b:F56 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.4590 $urx=0.0765 $ury=0.4665 $dir=0
R3_331 wl_out_b:666 wl_out_b:F21 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.4590 $urx=0.0630 $ury=0.4665 $dir=0
R3_332 wl_out_b:657 wl_out_b:658 7.54401 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3900 $urx=0.0734 $ury=0.4080 $dir=1
R3_333 wl_out_b:657 wl_out_b:F14 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.3974 $urx=0.0765 $ury=0.4049 $dir=0
R3_334 wl_out_b:657 wl_out_b:F24 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.3974 $urx=0.0630 $ury=0.4049 $dir=0
R3_335 wl_out_b:658 wl_out_b:655 7.14286 $l=0.0150 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.3750 $urx=0.0734 $ury=0.3900 $dir=1
R3_336 wl_out_b:658 wl_out_b:F14 8.93333 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0630 $lly=0.3825 $urx=0.0765 $ury=0.3975 $dir=0
R3_337 wl_out_b:658 wl_out_b:F24 9 $l=0.0135 $w=0.0150 $lvl=6 $llx=0.0495 $lly=0.3825 $urx=0.0630 $ury=0.3975 $dir=0
R3_338 wl_out_b:655 wl_out_b:F14 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0630 $lly=0.3750 $urx=0.0765 $ury=0.3825 $dir=0
R3_339 wl_out_b:655 wl_out_b:645 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3450 $urx=0.0705 $ury=0.3750 $dir=1
R3_340 wl_out_b:655 wl_out_b:F24 18 $l=0.0135 $w=0.0075 $lvl=6 $llx=0.0495 $lly=0.3750 $urx=0.0630 $ury=0.3825 $dir=0
R3_341 wl_out_b:645 wl_out_b:646 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.3300 $urx=0.0734 $ury=0.3450 $dir=1
R3_342 wl_out_b:645 wl_out_b:F45 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.3374 $urx=0.0630 $ury=0.3449 $dir=0
R3_343 wl_out_b:645 wl_out_b:F35 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.3374 $urx=0.0765 $ury=0.3449 $dir=0
R3_344 wl_out_b:646 wl_out_b:643 7.14286 $l=0.0150 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.3150 $urx=0.0734 $ury=0.3300 $dir=1
R3_345 wl_out_b:646 wl_out_b:F35 8.93333 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0630 $lly=0.3225 $urx=0.0765 $ury=0.3375 $dir=0
R3_346 wl_out_b:646 wl_out_b:F45 9 $l=0.0135 $w=0.0150 $lvl=5 $llx=0.0495 $lly=0.3225 $urx=0.0630 $ury=0.3375 $dir=0
R3_347 wl_out_b:643 wl_out_b:F45 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0495 $lly=0.3150 $urx=0.0630 $ury=0.3225 $dir=0
R3_348 wl_out_b:643 wl_out_b:F35 18 $l=0.0135 $w=0.0075 $lvl=5 $llx=0.0630 $lly=0.3150 $urx=0.0765 $ury=0.3225 $dir=0
R3_349 wl_out_b:643 wl_out_b:148 2.5 $l=0.0030 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3120 $urx=0.0705 $ury=0.3150 $dir=1
R3_350 wl_out_b:148 wl_out_b:147 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.3060 $urx=0.0695 $ury=0.3180
R3_351 wl_out_b:148 wl_out_b:684 5.83333 $l=0.0070 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.3050 $urx=0.0705 $ury=0.3120 $dir=1
R3_352 wl_out_b:F69 wl_out_b:692 5.61459 $l=0.0220 $w=0.0240 $lvl=19 $llx=0.0510 $lly=0.5540 $urx=0.0750 $ury=0.5760 $dir=1
R3_353 wl_out_b:F69 wl_out_b:72 2.74349 $l=0.0120 $w=0.0240 $lvl=19 $llx=0.0510 $lly=0.5432 $urx=0.0750 $ury=0.5540 $dir=1
R3_354 wl_out_b:F69 wl_out_b:77 0.001 $l=0 $w=10.0000 $lvl=19
R3_355 wl_out_b:F69 wl_out_b:185 0.001 $l=0.0020 $w=10.0000 $lvl=20
R3_356 wl_out_b:72 wl_out_b:F8 0.001 $l=0 $w=10.0000 $lvl=19
R3_357 wl_out_b:201 wl_out_b:202 54.9899 $a=0.00016800 $lvl=39 $llx=0.0890 $lly=0.5460 $urx=0.1030 $ury=0.5580
R3_358 wl_out_b:201 wl_out_b:693 4.37501 $l=0.0100 $w=0.0140 $lvl=19 $llx=0.0890 $lly=0.5520 $urx=0.1030 $ury=0.5620 $dir=1
R3_359 wl_out_b:201 wl_out_b:199 105 $l=0.2400 $w=0.0140 $lvl=19 $llx=0.0890 $lly=0.3120 $urx=0.1030 $ury=0.5520 $dir=1
R3_360 wl_out_b:202 wl_out_b:181 20.5178 $l=0.0330 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.5460 $urx=0.0960 $ury=0.5580 $dir=0
R3_361 wl_out_b:202 wl_out_b:691 6.83926 $l=0.0110 $w=0.0120 $lvl=17 $llx=0.0960 $lly=0.5460 $urx=0.1070 $ury=0.5580 $dir=0
R3_362 wl_out_b:181 wl_out_b:165 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.5460 $urx=0.0700 $ury=0.5580
R3_363 wl_out_b:181 wl_out_b:185 32.0774 $a=0.00028800 $lvl=39 $llx=0.0510 $lly=0.5460 $urx=0.0750 $ury=0.5580
R3_364 wl_out_b:181 wl_out_b:68 11.1915 $l=0.0180 $w=0.0120 $lvl=17 $llx=0.0450 $lly=0.5460 $urx=0.0630 $ury=0.5580 $dir=0
R3_365 wl_out_b:199 wl_out_b:200 54.9899 $a=0.00016800 $lvl=39 $llx=0.0890 $lly=0.3060 $urx=0.1030 $ury=0.3180
R3_366 wl_out_b:199 wl_out_b:79 4.37501 $l=0.0100 $w=0.0140 $lvl=19 $llx=0.0890 $lly=0.3020 $urx=0.1030 $ury=0.3120 $dir=1
R3_367 wl_out_b:200 wl_out_b:175 20.5178 $l=0.0330 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.3060 $urx=0.0960 $ury=0.3180 $dir=0
R3_368 wl_out_b:200 wl_out_b:690 6.83926 $l=0.0110 $w=0.0120 $lvl=17 $llx=0.0960 $lly=0.3060 $urx=0.1070 $ury=0.3180 $dir=0
R3_369 wl_out_b:175 wl_out_b:159 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.3060 $urx=0.0700 $ury=0.3180
R3_370 wl_out_b:175 wl_out_b:67 11.1915 $l=0.0180 $w=0.0120 $lvl=17 $llx=0.0450 $lly=0.3060 $urx=0.0630 $ury=0.3180 $dir=0
R3_371 wl_out_b:165 wl_out_b:60 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.5380 $urx=0.0700 $ury=0.5520 $dir=1
R3_372 wl_out_b:165 wl_out_b:689 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.5520 $urx=0.0700 $ury=0.5660 $dir=1
R3_373 wl_out_b:165 wl_out_b:149 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.5460 $urx=0.0700 $ury=0.5580
R3_374 wl_out_b:159 wl_out_b:57 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2980 $urx=0.0700 $ury=0.3120 $dir=1
R3_375 wl_out_b:159 wl_out_b:688 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3120 $urx=0.0700 $ury=0.3260 $dir=1
R3_376 wl_out_b:159 wl_out_b:147 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.3060 $urx=0.0700 $ury=0.3180
R3_377 wl_out_b:149 wl_out_b:52 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0465 $lly=0.5460 $urx=0.0630 $ury=0.5580 $dir=0
R3_378 wl_out_b:149 wl_out_b:687 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.5460 $urx=0.0795 $ury=0.5580 $dir=0
R3_379 wl_out_b:147 wl_out_b:51 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0465 $lly=0.3060 $urx=0.0630 $ury=0.3180 $dir=0
R3_380 wl_out_b:147 wl_out_b:686 10.2589 $l=0.0165 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.3060 $urx=0.0795 $ury=0.3180 $dir=0

*|NET wl_in 0.000229481PF
*|I (wl_in:F10 MM3 GATE I 0 0.0840 0.5340) // $llx=0.0840 $lly=0.5340 $urx=0.0840 $ury=0.5340 $lvl=8
*|I (wl_in:F55 MM2 GATE I 0 0.0840 0.4740) // $llx=0.0840 $lly=0.4740 $urx=0.0840 $ury=0.4740 $lvl=9
*|I (wl_in:F13 MM2@4 GATE I 0 0.0840 0.3900) // $llx=0.0840 $lly=0.3900 $urx=0.0840 $ury=0.3900 $lvl=9
*|I (wl_in:F34 MM3@4 GATE I 0 0.0840 0.3300) // $llx=0.0840 $lly=0.3300 $urx=0.0840 $ury=0.3300 $lvl=8
*|I (wl_in:F37 MM1 GATE I 0 0.0840 0.2460) // $llx=0.0840 $lly=0.2460 $urx=0.0840 $ury=0.2460 $lvl=8
*|I (wl_in:F16 MM0 GATE I 0 0.0840 0.1860) // $llx=0.0840 $lly=0.1860 $urx=0.0840 $ury=0.1860 $lvl=9
*|I (wl_in:F19 MM0@4 GATE I 0 0.0840 0.1020) // $llx=0.0840 $lly=0.1020 $urx=0.0840 $ury=0.1020 $lvl=9
*|I (wl_in:F40 MM1@4 GATE I 0 0.0840 0.0420) // $llx=0.0840 $lly=0.0420 $urx=0.0840 $ury=0.0420 $lvl=8
*|I (wl_in:F43 MM3@3 GATE I 0 0.0420 0.5340) // $llx=0.0420 $lly=0.5340 $urx=0.0420 $ury=0.5340 $lvl=8
*|I (wl_in:F22 MM2@3 GATE I 0 0.0420 0.4740) // $llx=0.0420 $lly=0.4740 $urx=0.0420 $ury=0.4740 $lvl=9
*|I (wl_in:F25 MM2@2 GATE I 0 0.0420 0.3900) // $llx=0.0420 $lly=0.3900 $urx=0.0420 $ury=0.3900 $lvl=9
*|I (wl_in:F46 MM3@2 GATE I 0 0.0420 0.3300) // $llx=0.0420 $lly=0.3300 $urx=0.0420 $ury=0.3300 $lvl=8
*|I (wl_in:F49 MM1@3 GATE I 0 0.0420 0.2460) // $llx=0.0420 $lly=0.2460 $urx=0.0420 $ury=0.2460 $lvl=8
*|I (wl_in:F28 MM0@3 GATE I 0 0.0420 0.1860) // $llx=0.0420 $lly=0.1860 $urx=0.0420 $ury=0.1860 $lvl=9
*|I (wl_in:F31 MM0@2 GATE I 0 0.0420 0.1020) // $llx=0.0420 $lly=0.1020 $urx=0.0420 $ury=0.1020 $lvl=9
*|I (wl_in:F52 MM1@2 GATE I 0 0.0420 0.0420) // $llx=0.0420 $lly=0.0420 $urx=0.0420 $ury=0.0420 $lvl=8
*|P (wl_in_1 B 0 0.0630 0.3380) // $llx=0.0630 $lly=0.3380 $urx=0.0630 $ury=0.3380 $lvl=20
*|P (wl_in B 0 0.0560 0.3310) // $llx=0.0560 $lly=0.3310 $urx=0.0560 $ury=0.3310 $lvl=20
Rxwl_in wl_in wl_in:F6 0.001
Rxwl_in_1 wl_in_1 wl_in:F67 0.001
C1_244 wl_in:317 wl_out_b:668 2.23678e-18
C1_245 wl_in:317 wl_out_b:79 3.8398e-21
C1_246 wl_in:317 wl_out_b:52 7.26837e-19
C1_247 wl_in:302 wl_out_b:645 2.29036e-18
C1_248 wl_in:302 wl_out_b:79 2.39987e-21
C1_249 wl_in:287 wl_out_t:602 2.23678e-18
C1_250 wl_in:287 wl_out_t:78 3.8398e-21
C1_251 wl_in:287 wl_out_t:50 7.26837e-19
C1_252 wl_in:272 wl_out_t:579 2.29036e-18
C1_253 wl_in:272 wl_out_t:78 1.19994e-21
C1_254 wl_in:257 vss:381 2.19615e-18
C1_255 wl_in:257 wl_out_b:52 7.26837e-19
C1_256 wl_in:242 vdd:488 2.2695e-18
C1_257 wl_in:227 vss:357 2.19615e-18
C1_258 wl_in:227 wl_out_t:50 7.26837e-19
C1_259 wl_in:212 vdd:464 2.2695e-18
C1_260 wl_in:73 wl_out_t:56 5.32402e-20
C1_261 wl_in:73 wl_out_b:57 5.32402e-20
C1_262 wl_in:73 wl_out_t:65 1.77213e-19
C1_263 wl_in:73 wl_out_t:66 1.85607e-18
C1_264 wl_in:73 wl_out_b:67 1.85607e-18
C1_265 wl_in:73 wl_out_b:68 1.77213e-19
C1_266 wl_in:73 wl_out_t:70 2.22055e-18
C1_267 wl_in:73 wl_out_b:72 2.22055e-18
C1_268 wl_in:73 wl_out_t:78 1.24442e-17
C1_269 wl_in:73 wl_out_b:79 1.24442e-17
C1_270 wl_in:73 vdd:83 1.32355e-20
C1_271 wl_in:73 vdd:87 1.32355e-20
Cg1_272 wl_in:73 0 6.35695e-18
C1_273 wl_in:59 wl_out_b:60 1.52056e-18
C1_274 wl_in:59 vss:381 1.6903e-20
C1_275 wl_in:59 wl_out_b:68 1.90707e-19
C1_276 wl_in:59 vdd:547 5.07091e-20
C1_277 wl_in:59 vdd:500 2.07062e-19
C1_278 wl_in:59 wl_out_b:79 4.4211e-19
C1_279 wl_in:59 wl_out_b:666 2.94666e-19
C1_280 wl_in:59 wl_out_b:668 1.14527e-19
C1_281 wl_in:59 vdd:87 1.50874e-21
C1_282 wl_in:59 wl_out_b:678 4.17125e-36
C1_283 wl_in:59 wl_out_b:52 1.01743e-19
Cg1_284 wl_in:59 0 8.07808e-19
C1_285 wl_in:64 wl_out_b:68 2.36096e-19
C1_286 wl_in:64 wl_out_b:72 5.34685e-20
C1_287 wl_in:64 wl_out_b:79 9.79095e-19
C1_288 wl_in:64 wl_out_b:67 2.27593e-21
C1_289 wl_in:64 wl_out_b:60 3.72086e-20
Cg1_290 wl_in:64 0 5.61189e-19
C1_291 wl_in:63 wl_out_b:68 2.48549e-21
C1_292 wl_in:63 wl_out_b:79 9.82979e-19
C1_293 wl_in:63 wl_out_b:72 7.26737e-21
C1_294 wl_in:63 vdd:535 9.84853e-21
C1_295 wl_in:63 wl_out_b:67 1.98738e-19
C1_296 wl_in:63 wl_out_t:66 8.71411e-22
C1_297 wl_in:63 wl_out_b:57 6.06669e-20
Cg1_298 wl_in:63 0 5.76721e-19
C1_299 wl_in:55 wl_out_t:56 1.51905e-18
C1_300 wl_in:55 wl_out_b:57 5.56735e-21
C1_301 wl_in:55 wl_out_t:66 1.93182e-19
C1_302 wl_in:55 wl_out_t:600 2.02192e-19
C1_303 wl_in:55 wl_out_t:602 1.87084e-19
C1_304 wl_in:55 wl_out_t:78 4.41978e-19
C1_305 wl_in:55 wl_out_t:612 4.17125e-36
C1_306 wl_in:55 vdd:83 1.50874e-21
C1_307 wl_in:55 vss:357 1.6903e-20
C1_308 wl_in:55 vdd:523 5.07091e-20
C1_309 wl_in:55 wl_out_t:50 1.02493e-19
C1_310 wl_in:55 vdd:476 2.07062e-19
Cg1_311 wl_in:55 0 8.03037e-19
C1_312 wl_in:62 wl_out_t:66 2.00624e-19
C1_313 wl_in:62 wl_out_t:78 9.82979e-19
C1_314 wl_in:62 wl_out_t:70 7.26737e-21
C1_315 wl_in:62 wl_out_b:67 8.71411e-22
C1_316 wl_in:62 wl_out_t:65 2.48549e-21
C1_317 wl_in:62 wl_out_t:56 6.06669e-20
Cg1_318 wl_in:62 0 5.76721e-19
C1_319 wl_in:61 wl_out_t:66 2.27593e-21
C1_320 wl_in:61 wl_out_t:70 5.34685e-20
C1_321 wl_in:61 wl_out_t:78 9.79095e-19
C1_322 wl_in:61 vdd:511 9.84853e-21
C1_323 wl_in:61 wl_out_t:65 2.34211e-19
C1_324 wl_in:61 wl_out_t:53 3.72086e-20
Cg1_325 wl_in:61 0 5.61189e-19
C1_326 wl_in:58 wl_out_t:56 5.56735e-21
C1_327 wl_in:58 wl_out_b:57 1.51905e-18
C1_328 wl_in:58 vdd:535 2.32417e-20
C1_329 wl_in:58 wl_out_b:643 4.17125e-36
C1_330 wl_in:58 wl_out_b:645 1.90644e-19
C1_331 wl_in:58 vdd:488 2.07062e-19
C1_332 wl_in:58 wl_out_b:67 1.93182e-19
C1_333 wl_in:58 wl_out_b:655 1.97589e-19
C1_334 wl_in:58 wl_out_b:79 4.41978e-19
C1_335 wl_in:58 vdd:87 1.50874e-21
C1_336 wl_in:58 vss:369 1.6903e-20
C1_337 wl_in:58 wl_out_b:51 1.02493e-19
Cg1_338 wl_in:58 0 8.02949e-19
C1_339 wl_in:54 wl_out_t:53 1.52056e-18
C1_340 wl_in:54 wl_out_t:589 1.13329e-19
C1_341 wl_in:54 wl_out_t:65 1.90707e-19
C1_342 wl_in:54 wl_out_t:78 4.41978e-19
C1_343 wl_in:54 vss:345 1.6903e-20
C1_344 wl_in:54 vdd:83 1.50874e-21
C1_345 wl_in:54 vdd:511 2.32417e-20
C1_346 wl_in:54 vdd:464 2.07062e-19
C1_347 wl_in:54 wl_out_t:577 4.17125e-36
C1_348 wl_in:54 wl_out_t:579 2.45818e-19
C1_349 wl_in:54 wl_out_t:49 1.01743e-19
Cg1_350 wl_in:54 0 8.01587e-19
C1_351 wl_in:311 wl_out_b:79 2.39987e-21
C1_352 wl_in:311 wl_out_b:668 2.29036e-18
C1_353 wl_in:296 wl_out_b:51 7.26837e-19
C1_354 wl_in:296 wl_out_b:79 3.8398e-21
C1_355 wl_in:296 wl_out_b:645 2.23678e-18
C1_356 wl_in:281 wl_out_t:78 2.39987e-21
C1_357 wl_in:281 wl_out_t:602 2.29036e-18
C1_358 wl_in:266 wl_out_t:49 7.26837e-19
C1_359 wl_in:266 wl_out_t:78 3.8398e-21
C1_360 wl_in:266 wl_out_t:579 2.23678e-18
C1_361 wl_in:251 vdd:500 2.2695e-18
C1_362 wl_in:48 vss:426 5.92439e-19
C1_363 wl_in:48 vdd:533 5.74963e-20
C1_364 wl_in:48 wl_out_b:60 1.28359e-19
C1_365 wl_in:48 vss:379 5.88894e-19
C1_366 wl_in:48 wl_out_b:645 2.45307e-20
C1_367 wl_in:48 vss:381 6.06928e-20
C1_368 wl_in:48 wl_out_b:67 1.44656e-20
C1_369 wl_in:48 vdd:545 6.25273e-19
C1_370 wl_in:48 wl_out_b:68 1.35287e-19
C1_371 wl_in:48 vdd:547 1.57549e-19
C1_372 wl_in:48 wl_out_b:655 8.60425e-20
C1_373 wl_in:48 vdd:498 6.70572e-19
C1_374 wl_in:48 vdd:500 2.18241e-19
C1_375 wl_in:48 wl_out_b:79 1.39481e-20
C1_376 wl_in:48 wl_out_b:666 4.11273e-19
C1_377 wl_in:48 wl_out_b:668 1.51263e-18
C1_378 wl_in:48 wl_out_b:678 2.22491e-19
C1_379 wl_in:48 wl_out_b:51 1.88872e-21
C1_380 wl_in:48 wl_out_b:52 1.02932e-18
Cg1_381 wl_in:48 0 3.70628e-19
C1_382 wl_in:236 wl_out_b:51 7.26837e-19
C1_383 wl_in:236 vss:369 2.19615e-18
C1_384 wl_in:47 vdd:533 5.3455e-19
C1_385 wl_in:47 wl_out_b:57 1.28359e-19
C1_386 wl_in:47 wl_out_b:643 3.24269e-19
C1_387 wl_in:47 wl_out_b:645 1.51263e-18
C1_388 wl_in:47 vdd:486 5.5365e-19
C1_389 wl_in:47 vdd:488 6.06928e-20
C1_390 wl_in:47 wl_out_t:66 2.74231e-20
C1_391 wl_in:47 wl_out_b:67 1.2934e-19
C1_392 wl_in:47 vdd:545 3.96439e-20
C1_393 wl_in:47 wl_out_b:68 1.44656e-20
C1_394 wl_in:47 wl_out_b:655 2.80682e-19
C1_395 wl_in:47 wl_out_b:79 1.39481e-20
C1_396 wl_in:47 wl_out_b:666 5.45104e-20
C1_397 wl_in:47 vss:402 5.74963e-20
C1_398 wl_in:47 vss:414 6.25273e-19
C1_399 wl_in:47 vss:416 1.57549e-19
C1_400 wl_in:47 vss:367 6.70794e-19
C1_401 wl_in:47 wl_out_t:50 1.17732e-20
C1_402 wl_in:47 wl_out_b:51 1.02545e-18
C1_403 wl_in:47 vss:369 2.18241e-19
C1_404 wl_in:47 wl_out_b:52 1.88872e-21
Cg1_405 wl_in:47 0 3.25584e-19
C1_406 wl_in:221 vdd:476 2.2695e-18
C1_407 wl_in:46 wl_out_t:56 1.28359e-19
C1_408 wl_in:46 wl_out_t:589 8.60425e-20
C1_409 wl_in:46 wl_out_t:65 1.44656e-20
C1_410 wl_in:46 wl_out_t:66 1.0964e-19
C1_411 wl_in:46 wl_out_b:67 2.74231e-20
C1_412 wl_in:46 wl_out_t:600 4.11273e-19
C1_413 wl_in:46 wl_out_t:602 1.51263e-18
C1_414 wl_in:46 wl_out_t:78 1.39481e-20
C1_415 wl_in:46 wl_out_t:612 2.22491e-19
C1_416 wl_in:46 vss:402 5.3455e-19
C1_417 wl_in:46 vdd:509 5.74963e-20
C1_418 wl_in:46 vss:355 5.5365e-19
C1_419 wl_in:46 vss:357 6.06928e-20
C1_420 wl_in:46 vss:414 3.96439e-20
C1_421 wl_in:46 vdd:521 6.25273e-19
C1_422 wl_in:46 vdd:523 1.57549e-19
C1_423 wl_in:46 wl_out_t:49 1.88872e-21
C1_424 wl_in:46 wl_out_t:579 2.45307e-20
C1_425 wl_in:46 wl_out_t:50 1.02545e-18
C1_426 wl_in:46 vdd:474 6.70794e-19
C1_427 wl_in:46 wl_out_b:51 1.17732e-20
C1_428 wl_in:46 vdd:476 2.18241e-19
Cg1_429 wl_in:46 0 3.25584e-19
C1_430 wl_in:206 wl_out_t:49 7.26837e-19
C1_431 wl_in:206 vss:345 2.19615e-18
C1_432 wl_in:45 wl_out_t:53 1.28359e-19
C1_433 wl_in:45 wl_out_t:589 2.80682e-19
C1_434 wl_in:45 wl_out_t:65 1.54987e-19
C1_435 wl_in:45 wl_out_t:66 1.44656e-20
C1_436 wl_in:45 wl_out_t:600 5.45104e-20
C1_437 wl_in:45 vss:390 7.09583e-19
C1_438 wl_in:45 vss:392 1.57549e-19
C1_439 wl_in:45 vss:343 7.06038e-19
C1_440 wl_in:45 wl_out_t:78 1.39481e-20
C1_441 wl_in:45 vss:345 2.18241e-19
C1_442 wl_in:45 vdd:509 5.3455e-19
C1_443 wl_in:45 vdd:462 5.53428e-19
C1_444 wl_in:45 vdd:464 6.06928e-20
C1_445 wl_in:45 vdd:521 3.96439e-20
C1_446 wl_in:45 wl_out_t:577 3.24269e-19
C1_447 wl_in:45 wl_out_t:49 1.02932e-18
C1_448 wl_in:45 wl_out_t:579 1.51263e-18
C1_449 wl_in:45 wl_out_t:50 1.88872e-21
Cg1_450 wl_in:45 0 3.70628e-19
C1_451 wl_in:314 vdd:87 2.02892e-19
C1_452 wl_in:314 vss:89 2.02892e-19
C1_453 wl_in:314 wl_out_b:668 2.89101e-18
Cg1_454 wl_in:314 0 5.39283e-19
C1_455 wl_in:320 vss:89 1.63524e-18
C1_456 wl_in:320 wl_out_b:52 1.16385e-18
C1_457 wl_in:320 wl_out_b:60 3.61539e-21
C1_458 wl_in:320 vss:381 4.03344e-20
C1_459 wl_in:320 vss:428 1.84124e-18
C1_460 wl_in:320 wl_out_b:668 7.769e-19
Cg1_461 wl_in:320 0 3.90651e-19
C1_462 wl_in:308 vdd:87 9.49901e-19
C1_463 wl_in:308 wl_out_b:79 2.79985e-21
C1_464 wl_in:308 vdd:500 5.09866e-20
C1_465 wl_in:308 vdd:547 1.93353e-18
C1_466 wl_in:308 wl_out_b:668 4.62796e-19
C1_467 wl_in:299 vss:85 2.02892e-19
C1_468 wl_in:299 vdd:87 2.02892e-19
C1_469 wl_in:299 wl_out_b:645 2.89101e-18
Cg1_470 wl_in:299 0 5.39283e-19
C1_471 wl_in:305 vdd:87 9.49901e-19
C1_472 wl_in:305 wl_out_b:79 3.43982e-21
C1_473 wl_in:305 vdd:488 5.09866e-20
C1_474 wl_in:305 vdd:535 1.93854e-18
C1_475 wl_in:305 wl_out_b:645 4.62796e-19
C1_476 wl_in:293 vss:85 9.49662e-19
C1_477 wl_in:293 wl_out_b:51 9.89011e-19
C1_478 wl_in:293 wl_out_b:57 3.61539e-21
C1_479 wl_in:293 wl_out_t:50 5.32392e-20
C1_480 wl_in:293 vss:369 4.03344e-20
C1_481 wl_in:293 vss:416 1.84124e-18
C1_482 wl_in:293 wl_out_b:645 7.769e-19
C1_483 wl_in:284 vdd:83 2.02892e-19
C1_484 wl_in:284 vss:85 2.02892e-19
C1_485 wl_in:284 wl_out_t:602 2.89101e-18
Cg1_486 wl_in:284 0 5.39283e-19
C1_487 wl_in:290 vss:85 9.49662e-19
C1_488 wl_in:290 wl_out_t:50 9.89011e-19
C1_489 wl_in:290 wl_out_t:56 3.61539e-21
C1_490 wl_in:290 wl_out_b:51 5.32392e-20
C1_491 wl_in:290 vss:357 4.03344e-20
C1_492 wl_in:290 vss:404 1.84124e-18
C1_493 wl_in:290 wl_out_t:602 7.769e-19
C1_494 wl_in:278 vdd:83 9.49901e-19
C1_495 wl_in:278 wl_out_t:78 2.79985e-21
C1_496 wl_in:278 vdd:476 5.09866e-20
C1_497 wl_in:278 vdd:523 1.93353e-18
C1_498 wl_in:278 wl_out_t:602 4.62796e-19
C1_499 wl_in:269 vss:81 2.02892e-19
C1_500 wl_in:269 vdd:83 2.02892e-19
C1_501 wl_in:269 wl_out_t:579 2.89101e-18
Cg1_502 wl_in:269 0 5.39283e-19
C1_503 wl_in:275 vdd:83 9.49901e-19
C1_504 wl_in:275 wl_out_t:78 3.43982e-21
C1_505 wl_in:275 vdd:464 5.09866e-20
C1_506 wl_in:275 vdd:511 1.93854e-18
C1_507 wl_in:275 wl_out_t:579 4.62796e-19
C1_508 wl_in:263 vss:81 1.63524e-18
C1_509 wl_in:263 wl_out_t:49 1.16385e-18
C1_510 wl_in:263 wl_out_t:53 3.61539e-21
C1_511 wl_in:263 vss:345 4.03344e-20
C1_512 wl_in:263 vss:392 1.84124e-18
C1_513 wl_in:263 wl_out_t:579 7.769e-19
Cg1_514 wl_in:263 0 3.90651e-19
C1_515 wl_in:254 vdd:87 2.02892e-19
C1_516 wl_in:254 vss:89 2.02892e-19
C1_517 wl_in:254 vss:381 3.52147e-19
C1_518 wl_in:254 vdd:500 3.52147e-19
C1_519 wl_in:254 wl_out_b:668 1.50584e-18
Cg1_520 wl_in:254 0 5.39283e-19
C1_521 wl_in:260 vss:89 1.63524e-18
C1_522 wl_in:260 wl_out_b:52 1.16385e-18
C1_523 wl_in:260 wl_out_b:60 3.61539e-21
C1_524 wl_in:260 vss:381 2.55465e-18
C1_525 wl_in:260 vss:428 4.03344e-20
Cg1_526 wl_in:260 0 3.90651e-19
C1_527 wl_in:248 vdd:87 9.49901e-19
C1_528 wl_in:248 vdd:500 2.69583e-18
C1_529 wl_in:248 vdd:547 5.09866e-20
C1_530 wl_in:239 vss:85 2.02892e-19
C1_531 wl_in:239 vdd:87 2.02892e-19
C1_532 wl_in:239 vss:369 3.52147e-19
C1_533 wl_in:239 vdd:488 3.52147e-19
C1_534 wl_in:239 wl_out_b:645 1.50584e-18
Cg1_535 wl_in:239 0 5.39283e-19
C1_536 wl_in:245 vdd:87 9.49901e-19
C1_537 wl_in:245 vdd:488 2.69583e-18
C1_538 wl_in:245 vdd:535 5.09866e-20
C1_539 wl_in:233 vss:85 9.49662e-19
C1_540 wl_in:233 wl_out_b:51 9.89011e-19
C1_541 wl_in:233 wl_out_b:57 3.61539e-21
C1_542 wl_in:233 wl_out_t:50 5.32392e-20
C1_543 wl_in:233 vss:369 2.55465e-18
C1_544 wl_in:233 vss:416 4.03344e-20
C1_545 wl_in:224 vdd:83 2.02892e-19
C1_546 wl_in:224 vss:85 2.02892e-19
C1_547 wl_in:224 vss:357 3.52147e-19
C1_548 wl_in:224 vdd:476 3.52147e-19
C1_549 wl_in:224 wl_out_t:602 1.50584e-18
Cg1_550 wl_in:224 0 5.39283e-19
C1_551 wl_in:230 vss:85 9.49662e-19
C1_552 wl_in:230 wl_out_t:50 9.89011e-19
C1_553 wl_in:230 wl_out_t:56 3.61539e-21
C1_554 wl_in:230 wl_out_b:51 5.32392e-20
C1_555 wl_in:230 vss:357 2.55465e-18
C1_556 wl_in:230 vss:404 4.03344e-20
C1_557 wl_in:218 vdd:83 9.49901e-19
C1_558 wl_in:218 vdd:476 2.69583e-18
C1_559 wl_in:218 vdd:523 5.09866e-20
C1_560 wl_in:209 vss:81 2.02892e-19
C1_561 wl_in:209 vdd:83 2.02892e-19
C1_562 wl_in:209 vss:345 3.52147e-19
C1_563 wl_in:209 vdd:464 3.52147e-19
C1_564 wl_in:209 wl_out_t:579 1.50584e-18
Cg1_565 wl_in:209 0 5.39283e-19
C1_566 wl_in:215 vdd:83 9.49901e-19
C1_567 wl_in:215 vdd:464 2.69583e-18
C1_568 wl_in:215 vdd:511 5.09866e-20
C1_569 wl_in:203 vss:81 1.63524e-18
C1_570 wl_in:203 wl_out_t:49 1.16385e-18
C1_571 wl_in:203 wl_out_t:53 3.61539e-21
C1_572 wl_in:203 vss:345 2.55465e-18
C1_573 wl_in:203 vss:392 4.03344e-20
Cg1_574 wl_in:203 0 3.90651e-19
R1_381 wl_in:F10 wl_in:317 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.5340 $urx=0.0915 $ury=0.5490 $dir=1
R1_382 wl_in:F10 wl_in:315 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.5190 $urx=0.0915 $ury=0.5340 $dir=1
R1_383 wl_in:317 wl_in:315 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.5190 $urx=25.0840 $ury=0.5490
R1_384 wl_in:317 wl_in:321 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.5490 $urx=0.0915 $ury=0.5710 $dir=1
R1_385 wl_in:F55 wl_in:310 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.4590 $urx=0.0915 $ury=0.4740 $dir=1
R1_386 wl_in:F55 wl_in:311 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.4740 $urx=0.0915 $ury=0.4890 $dir=1
R1_387 wl_in:310 wl_in:311 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.4590 $urx=25.0840 $ury=0.4890
R1_388 wl_in:310 wl_in:748 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.4370 $urx=0.0915 $ury=0.4590 $dir=1
R1_389 wl_in:F13 wl_in:302 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.3900 $urx=0.0915 $ury=0.4050 $dir=1
R1_390 wl_in:F13 wl_in:301 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.3750 $urx=0.0915 $ury=0.3900 $dir=1
R1_391 wl_in:302 wl_in:301 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.3750 $urx=25.0840 $ury=0.4050
R1_392 wl_in:302 wl_in:307 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.4050 $urx=0.0915 $ury=0.4270 $dir=1
R1_393 wl_in:F34 wl_in:294 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.3150 $urx=0.0915 $ury=0.3300 $dir=1
R1_394 wl_in:F34 wl_in:296 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.3300 $urx=0.0915 $ury=0.3450 $dir=1
R1_395 wl_in:294 wl_in:296 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.3150 $urx=25.0840 $ury=0.3450
R1_396 wl_in:294 wl_in:744 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2930 $urx=0.0915 $ury=0.3150 $dir=1
R1_397 wl_in:F37 wl_in:287 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.2460 $urx=0.0915 $ury=0.2610 $dir=1
R1_398 wl_in:F37 wl_in:285 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2460 $dir=1
R1_399 wl_in:287 wl_in:285 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.2310 $urx=25.0840 $ury=0.2610
R1_400 wl_in:287 wl_in:291 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2610 $urx=0.0915 $ury=0.2830 $dir=1
R1_401 wl_in:F16 wl_in:280 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1710 $urx=0.0915 $ury=0.1860 $dir=1
R1_402 wl_in:F16 wl_in:281 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1860 $urx=0.0915 $ury=0.2010 $dir=1
R1_403 wl_in:280 wl_in:281 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.1710 $urx=25.0840 $ury=0.2010
R1_404 wl_in:280 wl_in:742 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1490 $urx=0.0915 $ury=0.1710 $dir=1
R1_405 wl_in:F19 wl_in:272 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1020 $urx=0.0915 $ury=0.1170 $dir=1
R1_406 wl_in:F19 wl_in:271 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.1020 $dir=1
R1_407 wl_in:272 wl_in:271 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.0870 $urx=25.0840 $ury=0.1170
R1_408 wl_in:272 wl_in:277 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1170 $urx=0.0915 $ury=0.1390 $dir=1
R1_409 wl_in:F40 wl_in:264 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0270 $urx=0.0915 $ury=0.0420 $dir=1
R1_410 wl_in:F40 wl_in:266 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0420 $urx=0.0915 $ury=0.0570 $dir=1
R1_411 wl_in:264 wl_in:266 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.0270 $urx=25.0840 $ury=0.0570
R1_412 wl_in:264 wl_in:738 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0270 $dir=1
R1_413 wl_in:F43 wl_in:257 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.5340 $urx=0.0495 $ury=0.5490 $dir=1
R1_414 wl_in:F43 wl_in:255 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.5190 $urx=0.0495 $ury=0.5340 $dir=1
R1_415 wl_in:257 wl_in:255 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.5190 $urx=25.0420 $ury=0.5490
R1_416 wl_in:257 wl_in:261 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.5490 $urx=0.0495 $ury=0.5710 $dir=1
R1_417 wl_in:F22 wl_in:250 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.4590 $urx=0.0495 $ury=0.4740 $dir=1
R1_418 wl_in:F22 wl_in:251 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.4740 $urx=0.0495 $ury=0.4890 $dir=1
R1_419 wl_in:250 wl_in:251 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.4590 $urx=25.0420 $ury=0.4890
R1_420 wl_in:250 wl_in:736 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.4370 $urx=0.0495 $ury=0.4590 $dir=1
R1_421 wl_in:F25 wl_in:242 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.3900 $urx=0.0495 $ury=0.4050 $dir=1
R1_422 wl_in:F25 wl_in:241 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.3750 $urx=0.0495 $ury=0.3900 $dir=1
R1_423 wl_in:242 wl_in:241 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.3750 $urx=25.0420 $ury=0.4050
R1_424 wl_in:242 wl_in:247 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.4050 $urx=0.0495 $ury=0.4270 $dir=1
R1_425 wl_in:F46 wl_in:234 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.3150 $urx=0.0495 $ury=0.3300 $dir=1
R1_426 wl_in:F46 wl_in:236 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.3300 $urx=0.0495 $ury=0.3450 $dir=1
R1_427 wl_in:234 wl_in:236 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.3150 $urx=25.0420 $ury=0.3450
R1_428 wl_in:234 wl_in:732 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2930 $urx=0.0495 $ury=0.3150 $dir=1
R1_429 wl_in:F49 wl_in:227 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.2460 $urx=0.0495 $ury=0.2610 $dir=1
R1_430 wl_in:F49 wl_in:225 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.2310 $urx=0.0495 $ury=0.2460 $dir=1
R1_431 wl_in:227 wl_in:225 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.2310 $urx=25.0420 $ury=0.2610
R1_432 wl_in:227 wl_in:231 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2610 $urx=0.0495 $ury=0.2830 $dir=1
R1_433 wl_in:F28 wl_in:220 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1710 $urx=0.0495 $ury=0.1860 $dir=1
R1_434 wl_in:F28 wl_in:221 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1860 $urx=0.0495 $ury=0.2010 $dir=1
R1_435 wl_in:220 wl_in:221 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.1710 $urx=25.0420 $ury=0.2010
R1_436 wl_in:220 wl_in:730 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1710 $dir=1
R1_437 wl_in:F31 wl_in:212 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1020 $urx=0.0495 $ury=0.1170 $dir=1
R1_438 wl_in:F31 wl_in:211 2.31884 $l=0.0150 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1020 $dir=1
R1_439 wl_in:212 wl_in:211 -6.95652 $l=0.0300 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.0870 $urx=25.0420 $ury=0.1170
R1_440 wl_in:212 wl_in:217 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1170 $urx=0.0495 $ury=0.1390 $dir=1
R1_441 wl_in:F52 wl_in:204 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0270 $urx=0.0495 $ury=0.0420 $dir=1
R1_442 wl_in:F52 wl_in:206 2.31884 $l=0.0150 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0420 $urx=0.0495 $ury=0.0570 $dir=1
R1_443 wl_in:204 wl_in:206 -6.95652 $l=0.0300 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.0270 $urx=25.0420 $ury=0.0570
R1_444 wl_in:204 wl_in:726 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0270 $dir=1
R1_445 wl_in:F67 wl_in:76 0.001 $l=0 $w=10.0000 $lvl=19
R1_446 wl_in:F67 wl_in:F6 3.06251 $l=0.0070 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.3310 $urx=0.0700 $ury=0.3380 $dir=1
R1_447 wl_in:F67 wl_in:191 28.6563 $l=0.0655 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.3380 $urx=0.0700 $ury=0.4035 $dir=1
R1_448 wl_in:F6 wl_in:189 69.3439 $l=0.1585 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.1725 $urx=0.0700 $ury=0.3310 $dir=1
R1_449 wl_in:F6 wl_in:74 0.001 $l=0 $w=10.0000 $lvl=19
R1_450 wl_in:189 wl_in:187 24.9375 $l=0.0570 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.1155 $urx=0.0700 $ury=0.1725 $dir=1
R1_451 wl_in:189 wl_in:171 54.9899 $a=0.00016800 $lvl=39 $llx=0.0560 $lly=0.1665 $urx=0.0700 $ury=0.1785
R1_452 wl_in:191 wl_in:193 24.9375 $l=0.0570 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.4035 $urx=0.0700 $ury=0.4605 $dir=1
R1_453 wl_in:191 wl_in:177 54.9899 $a=0.00016800 $lvl=39 $llx=0.0560 $lly=0.3975 $urx=0.0700 $ury=0.4095
R1_454 wl_in:193 wl_in:724 26.9063 $l=0.0615 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.4605 $urx=0.0700 $ury=0.5220 $dir=1
R1_455 wl_in:193 wl_in:179 54.9899 $a=0.00016800 $lvl=39 $llx=0.0560 $lly=0.4545 $urx=0.0700 $ury=0.4665
R1_456 wl_in:187 wl_in:73 26.9063 $l=0.0615 $w=0.0140 $lvl=19 $llx=0.0560 $lly=0.0540 $urx=0.0700 $ury=0.1155 $dir=1
R1_457 wl_in:187 wl_in:169 54.9899 $a=0.00016800 $lvl=39 $llx=0.0560 $lly=0.1095 $urx=0.0700 $ury=0.1215
R1_458 wl_in:179 wl_in:180 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.4545 $urx=0.0700 $ury=0.4665
R1_459 wl_in:179 wl_in:64 11.8133 $l=0.0190 $w=0.0120 $lvl=17 $llx=0.0440 $lly=0.4545 $urx=0.0630 $ury=0.4665 $dir=0
R1_460 wl_in:179 wl_in:723 10.5698 $l=0.0170 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.4545 $urx=0.0800 $ury=0.4665 $dir=0
R1_461 wl_in:180 wl_in:59 5.90626 $l=0.0135 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.4470 $urx=0.0700 $ury=0.4605 $dir=1
R1_462 wl_in:180 wl_in:163 19.0313 $l=0.0435 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.4605 $urx=0.0700 $ury=0.5040 $dir=1
R1_463 wl_in:177 wl_in:178 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.3975 $urx=0.0700 $ury=0.4095
R1_464 wl_in:177 wl_in:63 11.8133 $l=0.0190 $w=0.0120 $lvl=17 $llx=0.0440 $lly=0.3975 $urx=0.0630 $ury=0.4095 $dir=0
R1_465 wl_in:177 wl_in:722 10.5698 $l=0.0170 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.3975 $urx=0.0800 $ury=0.4095 $dir=0
R1_466 wl_in:178 wl_in:718 5.90626 $l=0.0135 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.4035 $urx=0.0700 $ury=0.4170 $dir=1
R1_467 wl_in:178 wl_in:161 19.0313 $l=0.0435 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3600 $urx=0.0700 $ury=0.4035 $dir=1
R1_468 wl_in:171 wl_in:172 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.1665 $urx=0.0700 $ury=0.1785
R1_469 wl_in:171 wl_in:62 11.8133 $l=0.0190 $w=0.0120 $lvl=17 $llx=0.0440 $lly=0.1665 $urx=0.0630 $ury=0.1785 $dir=0
R1_470 wl_in:171 wl_in:721 10.5698 $l=0.0170 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.1665 $urx=0.0800 $ury=0.1785 $dir=0
R1_471 wl_in:172 wl_in:55 5.90626 $l=0.0135 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.1590 $urx=0.0700 $ury=0.1725 $dir=1
R1_472 wl_in:172 wl_in:155 19.0313 $l=0.0435 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.1725 $urx=0.0700 $ury=0.2160 $dir=1
R1_473 wl_in:169 wl_in:170 54.9899 $a=0.00016800 $lvl=38 $llx=0.0560 $lly=0.1095 $urx=0.0700 $ury=0.1215
R1_474 wl_in:169 wl_in:61 11.8133 $l=0.0190 $w=0.0120 $lvl=17 $llx=0.0440 $lly=0.1095 $urx=0.0630 $ury=0.1215 $dir=0
R1_475 wl_in:169 wl_in:720 10.5698 $l=0.0170 $w=0.0120 $lvl=17 $llx=0.0630 $lly=0.1095 $urx=0.0800 $ury=0.1215 $dir=0
R1_476 wl_in:170 wl_in:716 5.90626 $l=0.0135 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.1155 $urx=0.0700 $ury=0.1290 $dir=1
R1_477 wl_in:170 wl_in:153 19.0313 $l=0.0435 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.0720 $urx=0.0700 $ury=0.1155 $dir=1
R1_478 wl_in:163 wl_in:164 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.4980 $urx=0.0700 $ury=0.5100
R1_479 wl_in:163 wl_in:719 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.5040 $urx=0.0700 $ury=0.5140 $dir=1
R1_480 wl_in:164 wl_in:141 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.4980 $urx=0.0840 $ury=0.5100 $dir=0
R1_481 wl_in:164 wl_in:133 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.4980 $urx=0.0630 $ury=0.5100 $dir=0
R1_482 wl_in:161 wl_in:162 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.3540 $urx=0.0700 $ury=0.3660
R1_483 wl_in:161 wl_in:58 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.3500 $urx=0.0700 $ury=0.3600 $dir=1
R1_484 wl_in:162 wl_in:139 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.3540 $urx=0.0840 $ury=0.3660 $dir=0
R1_485 wl_in:162 wl_in:131 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.3540 $urx=0.0630 $ury=0.3660 $dir=0
R1_486 wl_in:155 wl_in:156 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.2100 $urx=0.0700 $ury=0.2220
R1_487 wl_in:155 wl_in:717 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.2160 $urx=0.0700 $ury=0.2260 $dir=1
R1_488 wl_in:156 wl_in:137 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.2100 $urx=0.0840 $ury=0.2220 $dir=0
R1_489 wl_in:156 wl_in:129 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.2100 $urx=0.0630 $ury=0.2220 $dir=0
R1_490 wl_in:153 wl_in:154 54.9899 $a=0.00016800 $lvl=37 $llx=0.0560 $lly=0.0660 $urx=0.0700 $ury=0.0780
R1_491 wl_in:153 wl_in:54 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0560 $lly=0.0620 $urx=0.0700 $ury=0.0720 $dir=1
R1_492 wl_in:154 wl_in:135 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.0660 $urx=0.0840 $ury=0.0780 $dir=0
R1_493 wl_in:154 wl_in:127 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.0660 $urx=0.0630 $ury=0.0780 $dir=0
R1_494 wl_in:141 wl_in:142 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.4980 $urx=0.0915 $ury=0.5100
R1_495 wl_in:141 wl_in:715 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.4980 $urx=0.0960 $ury=0.5100 $dir=0
R1_496 wl_in:142 wl_in:312 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.4890 $urx=0.0915 $ury=0.5040 $dir=1
R1_497 wl_in:142 wl_in:313 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.4890 $urx=0.0915 $ury=0.5040 $dir=1
R1_498 wl_in:142 wl_in:315 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.5040 $urx=0.0915 $ury=0.5190 $dir=1
R1_499 wl_in:142 wl_in:311 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.4890 $urx=0.0915 $ury=0.5040 $dir=1
R1_500 wl_in:142 wl_in:316 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.5040 $urx=0.0915 $ury=0.5190 $dir=1
R1_501 wl_in:142 wl_in:314 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.5040 $urx=0.0915 $ury=0.5190 $dir=1
R1_502 wl_in:312 wl_in:308 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.4590 $urx=0.0915 $ury=0.4890 $dir=1
R1_503 wl_in:313 wl_in:309 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.4590 $urx=0.0915 $ury=0.4890 $dir=1
R1_504 wl_in:139 wl_in:140 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.3540 $urx=0.0915 $ury=0.3660
R1_505 wl_in:139 wl_in:714 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.3540 $urx=0.0960 $ury=0.3660 $dir=0
R1_506 wl_in:140 wl_in:297 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3450 $urx=0.0915 $ury=0.3600 $dir=1
R1_507 wl_in:140 wl_in:296 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3450 $urx=0.0915 $ury=0.3600 $dir=1
R1_508 wl_in:140 wl_in:298 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3450 $urx=0.0915 $ury=0.3600 $dir=1
R1_509 wl_in:140 wl_in:301 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3600 $urx=0.0915 $ury=0.3750 $dir=1
R1_510 wl_in:140 wl_in:300 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3600 $urx=0.0915 $ury=0.3750 $dir=1
R1_511 wl_in:140 wl_in:299 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3600 $urx=0.0915 $ury=0.3750 $dir=1
R1_512 wl_in:297 wl_in:293 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3150 $urx=0.0915 $ury=0.3450 $dir=1
R1_513 wl_in:298 wl_in:295 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.3150 $urx=0.0915 $ury=0.3450 $dir=1
R1_514 wl_in:137 wl_in:138 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.2100 $urx=0.0915 $ury=0.2220
R1_515 wl_in:137 wl_in:713 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.2100 $urx=0.0960 $ury=0.2220 $dir=0
R1_516 wl_in:138 wl_in:282 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2160 $dir=1
R1_517 wl_in:138 wl_in:283 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2160 $dir=1
R1_518 wl_in:138 wl_in:285 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2160 $urx=0.0915 $ury=0.2310 $dir=1
R1_519 wl_in:138 wl_in:281 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2160 $dir=1
R1_520 wl_in:138 wl_in:286 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2160 $urx=0.0915 $ury=0.2310 $dir=1
R1_521 wl_in:138 wl_in:284 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2160 $urx=0.0915 $ury=0.2310 $dir=1
R1_522 wl_in:282 wl_in:278 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1710 $urx=0.0915 $ury=0.2010 $dir=1
R1_523 wl_in:283 wl_in:279 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1710 $urx=0.0915 $ury=0.2010 $dir=1
R1_524 wl_in:135 wl_in:136 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.0660 $urx=0.0915 $ury=0.0780
R1_525 wl_in:135 wl_in:712 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.0660 $urx=0.0960 $ury=0.0780 $dir=0
R1_526 wl_in:136 wl_in:267 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0720 $dir=1
R1_527 wl_in:136 wl_in:266 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0720 $dir=1
R1_528 wl_in:136 wl_in:268 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0720 $dir=1
R1_529 wl_in:136 wl_in:271 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.0870 $dir=1
R1_530 wl_in:136 wl_in:270 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.0870 $dir=1
R1_531 wl_in:136 wl_in:269 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0720 $urx=0.0915 $ury=0.0870 $dir=1
R1_532 wl_in:267 wl_in:263 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0270 $urx=0.0915 $ury=0.0570 $dir=1
R1_533 wl_in:268 wl_in:265 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0270 $urx=0.0915 $ury=0.0570 $dir=1
R1_534 wl_in:133 wl_in:134 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.4980 $urx=0.0495 $ury=0.5100
R1_535 wl_in:133 wl_in:48 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0300 $lly=0.4980 $urx=0.0420 $ury=0.5100 $dir=0
R1_536 wl_in:134 wl_in:252 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.4890 $urx=0.0495 $ury=0.5040 $dir=1
R1_537 wl_in:134 wl_in:253 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.4890 $urx=0.0495 $ury=0.5040 $dir=1
R1_538 wl_in:134 wl_in:255 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.5040 $urx=0.0495 $ury=0.5190 $dir=1
R1_539 wl_in:134 wl_in:251 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.4890 $urx=0.0495 $ury=0.5040 $dir=1
R1_540 wl_in:134 wl_in:256 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.5040 $urx=0.0495 $ury=0.5190 $dir=1
R1_541 wl_in:134 wl_in:254 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.5040 $urx=0.0495 $ury=0.5190 $dir=1
R1_542 wl_in:252 wl_in:248 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.4590 $urx=0.0495 $ury=0.4890 $dir=1
R1_543 wl_in:253 wl_in:249 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.4590 $urx=0.0495 $ury=0.4890 $dir=1
R1_544 wl_in:131 wl_in:132 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.3540 $urx=0.0495 $ury=0.3660
R1_545 wl_in:131 wl_in:47 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0300 $lly=0.3540 $urx=0.0420 $ury=0.3660 $dir=0
R1_546 wl_in:132 wl_in:237 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3450 $urx=0.0495 $ury=0.3600 $dir=1
R1_547 wl_in:132 wl_in:236 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3450 $urx=0.0495 $ury=0.3600 $dir=1
R1_548 wl_in:132 wl_in:238 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3450 $urx=0.0495 $ury=0.3600 $dir=1
R1_549 wl_in:132 wl_in:241 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3600 $urx=0.0495 $ury=0.3750 $dir=1
R1_550 wl_in:132 wl_in:240 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3600 $urx=0.0495 $ury=0.3750 $dir=1
R1_551 wl_in:132 wl_in:239 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3600 $urx=0.0495 $ury=0.3750 $dir=1
R1_552 wl_in:237 wl_in:233 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3150 $urx=0.0495 $ury=0.3450 $dir=1
R1_553 wl_in:238 wl_in:235 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.3150 $urx=0.0495 $ury=0.3450 $dir=1
R1_554 wl_in:129 wl_in:130 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.2100 $urx=0.0495 $ury=0.2220
R1_555 wl_in:129 wl_in:46 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0300 $lly=0.2100 $urx=0.0420 $ury=0.2220 $dir=0
R1_556 wl_in:130 wl_in:222 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2160 $dir=1
R1_557 wl_in:130 wl_in:223 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2160 $dir=1
R1_558 wl_in:130 wl_in:225 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2160 $urx=0.0495 $ury=0.2310 $dir=1
R1_559 wl_in:130 wl_in:221 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2160 $dir=1
R1_560 wl_in:130 wl_in:226 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2160 $urx=0.0495 $ury=0.2310 $dir=1
R1_561 wl_in:130 wl_in:224 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2160 $urx=0.0495 $ury=0.2310 $dir=1
R1_562 wl_in:222 wl_in:218 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1710 $urx=0.0495 $ury=0.2010 $dir=1
R1_563 wl_in:223 wl_in:219 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1710 $urx=0.0495 $ury=0.2010 $dir=1
R1_564 wl_in:127 wl_in:128 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.0660 $urx=0.0495 $ury=0.0780
R1_565 wl_in:127 wl_in:45 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0300 $lly=0.0660 $urx=0.0420 $ury=0.0780 $dir=0
R1_566 wl_in:128 wl_in:207 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.0720 $dir=1
R1_567 wl_in:128 wl_in:206 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.0720 $dir=1
R1_568 wl_in:128 wl_in:208 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.0720 $dir=1
R1_569 wl_in:128 wl_in:211 6.95652 $l=0.0150 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.0870 $dir=1
R1_570 wl_in:128 wl_in:210 6.95652 $l=0.0150 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.0870 $dir=1
R1_571 wl_in:128 wl_in:209 6.95652 $l=0.0150 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0720 $urx=0.0495 $ury=0.0870 $dir=1
R1_572 wl_in:207 wl_in:203 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0270 $urx=0.0495 $ury=0.0570 $dir=1
R1_573 wl_in:208 wl_in:205 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0270 $urx=0.0495 $ury=0.0570 $dir=1
R1_574 wl_in:316 wl_in:319 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.5190 $urx=0.0915 $ury=0.5490 $dir=1
R1_575 wl_in:319 wl_in:322 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.5490 $urx=0.0915 $ury=0.5710 $dir=1
R1_576 wl_in:314 wl_in:318 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.5190 $urx=0.0915 $ury=0.5490 $dir=1
R1_577 wl_in:318 wl_in:320 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.5490 $urx=0.0915 $ury=0.5710 $dir=1
R1_578 wl_in:309 wl_in:747 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.4370 $urx=0.0915 $ury=0.4590 $dir=1
R1_579 wl_in:308 wl_in:746 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.4370 $urx=0.0915 $ury=0.4590 $dir=1
R1_580 wl_in:300 wl_in:304 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.3750 $urx=0.0915 $ury=0.4050 $dir=1
R1_581 wl_in:304 wl_in:306 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.4050 $urx=0.0915 $ury=0.4270 $dir=1
R1_582 wl_in:299 wl_in:303 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.3750 $urx=0.0915 $ury=0.4050 $dir=1
R1_583 wl_in:303 wl_in:305 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.4050 $urx=0.0915 $ury=0.4270 $dir=1
R1_584 wl_in:295 wl_in:745 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2930 $urx=0.0915 $ury=0.3150 $dir=1
R1_585 wl_in:293 wl_in:743 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2930 $urx=0.0915 $ury=0.3150 $dir=1
R1_586 wl_in:286 wl_in:289 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2610 $dir=1
R1_587 wl_in:289 wl_in:292 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2610 $urx=0.0915 $ury=0.2830 $dir=1
R1_588 wl_in:284 wl_in:288 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2610 $dir=1
R1_589 wl_in:288 wl_in:290 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2610 $urx=0.0915 $ury=0.2830 $dir=1
R1_590 wl_in:279 wl_in:741 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1490 $urx=0.0915 $ury=0.1710 $dir=1
R1_591 wl_in:278 wl_in:740 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1490 $urx=0.0915 $ury=0.1710 $dir=1
R1_592 wl_in:270 wl_in:274 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.1170 $dir=1
R1_593 wl_in:274 wl_in:276 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1170 $urx=0.0915 $ury=0.1390 $dir=1
R1_594 wl_in:269 wl_in:273 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.1170 $dir=1
R1_595 wl_in:273 wl_in:275 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1170 $urx=0.0915 $ury=0.1390 $dir=1
R1_596 wl_in:265 wl_in:739 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0270 $dir=1
R1_597 wl_in:263 wl_in:737 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0270 $dir=1
R1_598 wl_in:256 wl_in:259 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.5190 $urx=0.0495 $ury=0.5490 $dir=1
R1_599 wl_in:259 wl_in:262 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.5490 $urx=0.0495 $ury=0.5710 $dir=1
R1_600 wl_in:254 wl_in:258 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.5190 $urx=0.0495 $ury=0.5490 $dir=1
R1_601 wl_in:258 wl_in:260 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.5490 $urx=0.0495 $ury=0.5710 $dir=1
R1_602 wl_in:249 wl_in:735 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.4370 $urx=0.0495 $ury=0.4590 $dir=1
R1_603 wl_in:248 wl_in:734 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.4370 $urx=0.0495 $ury=0.4590 $dir=1
R1_604 wl_in:240 wl_in:244 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.3750 $urx=0.0495 $ury=0.4050 $dir=1
R1_605 wl_in:244 wl_in:246 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.4050 $urx=0.0495 $ury=0.4270 $dir=1
R1_606 wl_in:239 wl_in:243 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.3750 $urx=0.0495 $ury=0.4050 $dir=1
R1_607 wl_in:243 wl_in:245 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.4050 $urx=0.0495 $ury=0.4270 $dir=1
R1_608 wl_in:235 wl_in:733 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2930 $urx=0.0495 $ury=0.3150 $dir=1
R1_609 wl_in:233 wl_in:731 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2930 $urx=0.0495 $ury=0.3150 $dir=1
R1_610 wl_in:226 wl_in:229 13.913 $l=0.0300 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2310 $urx=0.0495 $ury=0.2610 $dir=1
R1_611 wl_in:229 wl_in:232 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2610 $urx=0.0495 $ury=0.2830 $dir=1
R1_612 wl_in:224 wl_in:228 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2310 $urx=0.0495 $ury=0.2610 $dir=1
R1_613 wl_in:228 wl_in:230 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2610 $urx=0.0495 $ury=0.2830 $dir=1
R1_614 wl_in:219 wl_in:729 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1710 $dir=1
R1_615 wl_in:218 wl_in:728 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1710 $dir=1
R1_616 wl_in:210 wl_in:214 13.913 $l=0.0300 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1170 $dir=1
R1_617 wl_in:214 wl_in:216 10.2029 $l=0.0220 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1170 $urx=0.0495 $ury=0.1390 $dir=1
R1_618 wl_in:209 wl_in:213 13.913 $l=0.0300 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1170 $dir=1
R1_619 wl_in:213 wl_in:215 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1170 $urx=0.0495 $ury=0.1390 $dir=1
R1_620 wl_in:205 wl_in:727 10.2029 $l=0.0220 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0270 $dir=1
R1_621 wl_in:203 wl_in:725 10.2029 $l=0.0220 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0270 $dir=1

*
* Instance Section
*
MMM0 wl_out_t:F17 wl_in:F16 vdd:F15 pmos_rvt l=0.015u wgaa=3e-08
MMM0@2 wl_out_t:F30 wl_in:F31 vdd:F32 pmos_rvt l=0.015u wgaa=3e-08
MMM0@3 wl_out_t:F27 wl_in:F28 vdd:F29 pmos_rvt l=0.015u wgaa=3e-08
MMM0@4 wl_out_t:F20 wl_in:F19 vdd:F18 pmos_rvt l=0.015u wgaa=3e-08
MMM1 wl_out_t:F38 wl_in:F37 vss:F36 nmos_rvt l=0.015u wgaa=3e-08
MMM1@2 wl_out_t:F51 wl_in:F52 vss:F53 nmos_rvt l=0.015u wgaa=3e-08
MMM1@3 wl_out_t:F48 wl_in:F49 vss:F50 nmos_rvt l=0.015u wgaa=3e-08
MMM1@4 wl_out_t:F41 wl_in:F40 vss:F39 nmos_rvt l=0.015u wgaa=3e-08
MMM2 wl_out_b:F56 wl_in:F55 vdd:F54 pmos_rvt l=0.015u wgaa=3e-08
MMM2@2 wl_out_b:F24 wl_in:F25 vdd:F26 pmos_rvt l=0.015u wgaa=3e-08
MMM2@3 wl_out_b:F21 wl_in:F22 vdd:F23 pmos_rvt l=0.015u wgaa=3e-08
MMM2@4 wl_out_b:F14 wl_in:F13 vdd:F12 pmos_rvt l=0.015u wgaa=3e-08
MMM3 wl_out_b:F11 wl_in:F10 vss:F9 nmos_rvt l=0.015u wgaa=3e-08
MMM3@2 wl_out_b:F45 wl_in:F46 vss:F47 nmos_rvt l=0.015u wgaa=3e-08
MMM3@3 wl_out_b:F42 wl_in:F43 vss:F44 nmos_rvt l=0.015u wgaa=3e-08
MMM3@4 wl_out_b:F35 wl_in:F34 vss:F33 nmos_rvt l=0.015u wgaa=3e-08

.ENDS

