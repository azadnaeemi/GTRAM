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
*|DESIGN sram_prech_ymux_v2
*|DATE "Tue Sep 24 00:14:03 2024"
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

.SUBCKT sram_prech_ymux_v2 bln yseln blprechn bl san sa ysel vdd vss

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


*|NET vdd 0.000155195PF
*|P (vdd_1 B 0 0.0395 0.1440) // $llx=0.0395 $lly=0.1440 $urx=0.0395 $ury=0.1440 $lvl=33
*|P (vdd B 0 0.0235 0.1280) // $llx=0.0235 $lly=0.1280 $urx=0.0235 $ury=0.1280 $lvl=33
*|I (vdd:F32 MM0 SRC B 0 0.0345 0.1905) // $llx=0.0345 $lly=0.1905 $urx=0.0345 $ury=0.1905 $lvl=6
*|I (vdd:F35 MM1 SRC B 0 0.0345 0.0975) // $llx=0.0345 $lly=0.0975 $urx=0.0345 $ury=0.0975 $lvl=6
Rxvdd vdd vdd:F9 0.001
Rxvdd_1 vdd_1 vdd:F43 0.001
Cg8_1 vdd:180 0 3.31186e-18
Cg8_2 vdd:169 0 4.65856e-18
Cg8_3 vdd:167 0 2.47332e-18
Cg8_4 vdd:F9 0 9.89748e-17
R8_1 vdd:182 vdd:183 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1905 $urx=0.0314 $ury=0.2035 $dir=1
R8_2 vdd:182 vdd:178 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0075 $lly=0.1958 $urx=0.0210 $ury=0.2010 $dir=0
R8_3 vdd:182 vdd:F32 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0210 $lly=0.1958 $urx=0.0345 $ury=0.2010 $dir=0
R8_4 vdd:183 vdd:180 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1800 $urx=0.0314 $ury=0.1905 $dir=1
R8_5 vdd:183 vdd:177 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0075 $lly=0.1853 $urx=0.0210 $ury=0.1957 $dir=0
R8_6 vdd:183 vdd:F32 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0210 $lly=0.1853 $urx=0.0345 $ury=0.1957 $dir=0
R8_7 vdd:180 vdd:61 38.75 $l=0.0465 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1335 $urx=0.0285 $ury=0.1800 $dir=1
R8_8 vdd:180 vdd:F32 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0210 $lly=0.1800 $urx=0.0345 $ury=0.1853 $dir=0
R8_9 vdd:180 vdd:176 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0075 $lly=0.1800 $urx=0.0210 $ury=0.1853 $dir=0
R8_10 vdd:177 vdd:178 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1905 $urx=0.0105 $ury=0.2010 $dir=1
R8_11 vdd:177 vdd:176 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1800 $urx=0.0105 $ury=0.1905 $dir=1
R8_12 vdd:169 vdd:165 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0075 $lly=0.1028 $urx=0.0210 $ury=0.1080 $dir=0
R8_13 vdd:169 vdd:61 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0135 $lly=0.1080 $urx=0.0285 $ury=0.1335 $dir=1
R8_14 vdd:169 vdd:170 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.0975 $urx=0.0314 $ury=0.1080 $dir=1
R8_15 vdd:169 vdd:F35 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0210 $lly=0.1028 $urx=0.0345 $ury=0.1080 $dir=0
R8_16 vdd:170 vdd:167 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.0845 $urx=0.0314 $ury=0.0975 $dir=1
R8_17 vdd:170 vdd:164 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0075 $lly=0.0923 $urx=0.0210 $ury=0.1027 $dir=0
R8_18 vdd:170 vdd:F35 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0210 $lly=0.0923 $urx=0.0345 $ury=0.1027 $dir=0
R8_19 vdd:167 vdd:F35 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0210 $lly=0.0870 $urx=0.0345 $ury=0.0923 $dir=0
R8_20 vdd:167 vdd:163 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0075 $lly=0.0870 $urx=0.0210 $ury=0.0923 $dir=0
R8_21 vdd:164 vdd:165 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.0975 $urx=0.0105 $ury=0.1080 $dir=1
R8_22 vdd:164 vdd:163 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.0870 $urx=0.0105 $ury=0.0975 $dir=1
R8_23 vdd:61 vdd:62 32 $a=0.00016500 $lvl=34 $llx=0.0135 $lly=0.1280 $urx=0.0285 $ury=0.1390
R8_24 vdd:F43 vdd:186 2.10249 $l=0.0865 $w=0.0320 $lvl=32 $llx=0.0395 $lly=0.1280 $urx=0.1260 $ury=0.1600 $dir=0
R8_25 vdd:F43 vdd:58 0.001 $l=0 $w=10.0000 $lvl=32
R8_26 vdd:F43 vdd:F9 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0235 $lly=0.1280 $urx=0.0395 $ury=0.1600 $dir=0
R8_27 vdd:F9 vdd:55 0.001 $l=0 $w=10.0000 $lvl=32
R8_28 vdd:F9 vdd:62 0.001 $l=0.0060 $w=10.0000 $lvl=32

*|NET bln 3.5629e-05PF
*|P (bln_1 B 0 0.0165 0.0520) // $llx=0.0165 $lly=0.0520 $urx=0.0165 $ury=0.0520 $lvl=18
*|P (bln B 0 0.0095 0.0450) // $llx=0.0095 $lly=0.0450 $urx=0.0095 $ury=0.0450 $lvl=18
*|I (bln:F29 MM3 SRC B 0 0.0765 0.0975) // $llx=0.0765 $lly=0.0975 $urx=0.0765 $ury=0.0975 $lvl=6
*|I (bln:F33 MM1 DRN B 0 0.0495 0.0975) // $llx=0.0495 $lly=0.0975 $urx=0.0495 $ury=0.0975 $lvl=6
*|I (bln:F23 MM5 DRN B 0 0.0765 0.0465) // $llx=0.0765 $lly=0.0465 $urx=0.0765 $ury=0.0465 $lvl=5
Rxbln bln bln:F5 0.001
Rxbln_1 bln_1 bln:F39 0.001
C1_5 bln:214 vdd:F9 3.24647e-19
C1_6 bln:214 vdd:169 4.5094e-20
C1_7 bln:202 vdd:F9 8.67615e-19
Cg1_8 bln:202 0 1.1193e-19
C1_9 bln:200 vdd:F9 5.23517e-20
Cg1_10 bln:200 0 2.0907e-18
Cg1_11 bln:31 0 1.39727e-18
C1_12 bln:16 vdd:167 1.78472e-19
C1_13 bln:16 vdd:169 1.01184e-19
Cg1_14 bln:16 0 3.05632e-18
Cg1_15 bln:24 0 7.38362e-19
R1_29 bln:216 bln:217 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.0975 $urx=0.0734 $ury=0.1105 $dir=1
R1_30 bln:216 bln:F29 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0630 $lly=0.1028 $urx=0.0765 $ury=0.1080 $dir=0
R1_31 bln:216 bln:F33 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0495 $lly=0.1028 $urx=0.0630 $ury=0.1080 $dir=0
R1_32 bln:217 bln:214 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.0870 $urx=0.0734 $ury=0.0975 $dir=1
R1_33 bln:217 bln:F29 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0630 $lly=0.0923 $urx=0.0765 $ury=0.1027 $dir=0
R1_34 bln:217 bln:F33 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0495 $lly=0.0923 $urx=0.0630 $ury=0.1027 $dir=0
R1_35 bln:214 bln:F33 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0495 $lly=0.0870 $urx=0.0630 $ury=0.0923 $dir=0
R1_36 bln:214 bln:F29 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0630 $lly=0.0870 $urx=0.0765 $ury=0.0923 $dir=0
R1_37 bln:214 bln:202 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0570 $urx=0.0705 $ury=0.0870 $dir=1
R1_38 bln:202 bln:72 4.28571 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0480 $urx=0.0734 $ury=0.0570 $dir=1
R1_39 bln:202 bln:197 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0495 $lly=0.0524 $urx=0.0630 $ury=0.0569 $dir=0
R1_40 bln:202 bln:F23 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0630 $lly=0.0524 $urx=0.0765 $ury=0.0569 $dir=0
R1_41 bln:200 bln:72 5.32683 $l=0.0120 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0335 $urx=0.0734 $ury=0.0480 $dir=1
R1_42 bln:200 bln:194 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0495 $lly=0.0360 $urx=0.0630 $ury=0.0413 $dir=0
R1_43 bln:200 bln:F23 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0630 $lly=0.0360 $urx=0.0765 $ury=0.0413 $dir=0
R1_44 bln:72 bln:195 22.3333 $l=0.0135 $w=0.0060 $lvl=5 $llx=0.0495 $lly=0.0413 $urx=0.0630 $ury=0.0473 $dir=0
R1_45 bln:72 bln:196 18.6538 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0495 $lly=0.0473 $urx=0.0630 $ury=0.0525 $dir=0
R1_46 bln:72 bln:F23 12.0536 $l=0.0135 $w=0.0112 $lvl=5 $llx=0.0630 $lly=0.0413 $urx=0.0765 $ury=0.0525 $dir=0
R1_47 bln:72 bln:71 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.0420 $urx=0.0695 $ury=0.0540
R1_48 bln:196 bln:195 5 $l=0.0015 $w=0.0030 $lvl=5 $llx=0.0495 $lly=0.0465 $urx=0.0525 $ury=0.0480 $dir=1
R1_49 bln:196 bln:197 30 $l=0.0090 $w=0.0030 $lvl=5 $llx=0.0495 $lly=0.0480 $urx=0.0525 $ury=0.0570 $dir=1
R1_50 bln:195 bln:194 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0495 $lly=0.0360 $urx=0.0525 $ury=0.0465 $dir=1
R1_51 bln:F39 bln:38 0.001 $l=0 $w=10.0000 $lvl=17
R1_52 bln:F39 bln:F5 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0095 $lly=0.0450 $urx=0.0165 $ury=0.0590 $dir=0
R1_53 bln:F39 bln:95 1.59879 $l=0.0030 $w=0.0140 $lvl=17 $llx=0.0165 $lly=0.0450 $urx=0.0195 $ury=0.0590 $dir=0
R1_54 bln:31 bln:F5 5.06283 $l=0.0095 $w=0.0140 $lvl=17 $llx=0.0000 $lly=0.0450 $urx=0.0095 $ury=0.0590 $dir=0
R1_55 bln:F5 bln:34 0.001 $l=0 $w=10.0000 $lvl=17
R1_56 bln:95 bln:96 47.1342 $a=0.00019600 $lvl=38 $llx=0.0125 $lly=0.0450 $urx=0.0265 $ury=0.0590
R1_57 bln:95 bln:222 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.0195 $lly=0.0450 $urx=0.0305 $ury=0.0590 $dir=0
R1_58 bln:96 bln:221 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.0520 $urx=0.0265 $ury=0.0630 $dir=1
R1_59 bln:96 bln:79 1.75 $l=0.0040 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.0480 $urx=0.0265 $ury=0.0520 $dir=1
R1_60 bln:79 bln:80 54.9899 $a=0.00016800 $lvl=37 $llx=0.0125 $lly=0.0420 $urx=0.0265 $ury=0.0540
R1_61 bln:79 bln:24 5.68751 $l=0.0130 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.0350 $urx=0.0265 $ury=0.0480 $dir=1
R1_62 bln:80 bln:16 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.0420 $urx=0.0195 $ury=0.0540 $dir=0
R1_63 bln:80 bln:71 27.0462 $l=0.0435 $w=0.0120 $lvl=13 $llx=0.0195 $lly=0.0420 $urx=0.0630 $ury=0.0540 $dir=0
R1_64 bln:71 bln:220 9.63715 $l=0.0155 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.0420 $urx=0.0785 $ury=0.0540 $dir=0

*|NET bl 3.61039e-05PF
*|P (bl_1 B 0 0.0160 0.2360) // $llx=0.0160 $lly=0.2360 $urx=0.0160 $ury=0.2360 $lvl=18
*|P (bl B 0 0.0090 0.2290) // $llx=0.0090 $lly=0.2290 $urx=0.0090 $ury=0.2290 $lvl=18
*|I (bl:F20 MM4 DRN B 0 0.0765 0.2415) // $llx=0.0765 $lly=0.2415 $urx=0.0765 $ury=0.2415 $lvl=5
*|I (bl:F26 MM2 SRC B 0 0.0765 0.1905) // $llx=0.0765 $lly=0.1905 $urx=0.0765 $ury=0.1905 $lvl=6
*|I (bl:F30 MM0 DRN B 0 0.0495 0.1905) // $llx=0.0495 $lly=0.1905 $urx=0.0495 $ury=0.1905 $lvl=6
Rxbl bl bl:F4 0.001
Rxbl_1 bl_1 bl:F38 0.001
C4_16 bl:248 bln:214 8.07967e-21
C4_17 bl:248 vdd:F9 3.17996e-20
Cg4_18 bl:248 0 1.78862e-18
C4_19 bl:235 bln:214 3.63887e-19
C4_20 bl:235 vdd:F9 7.38377e-19
C4_21 bl:235 bln:200 3.03588e-21
C4_22 bl:235 bln:202 4.82426e-19
Cg4_23 bl:235 0 6.78473e-19
C4_24 bl:233 bln:214 1.01117e-18
C4_25 bl:233 vdd:F9 2.92822e-19
C4_26 bl:233 vdd:169 4.50692e-20
C4_27 bl:233 bln:200 8.07967e-21
C4_28 bl:233 bln:202 3.57016e-20
Cg4_29 bl:32 0 1.38526e-18
Cg4_30 bl:27 0 7.59084e-19
C4_31 bl:19 vdd:169 8.36816e-20
C4_32 bl:19 vdd:180 1.71723e-19
Cg4_33 bl:19 0 3.22096e-18
R4_65 bl:250 bl:74 5.32683 $l=0.0120 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.2400 $urx=0.0734 $ury=0.2545 $dir=1
R4_66 bl:250 bl:245 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0495 $lly=0.2468 $urx=0.0630 $ury=0.2520 $dir=0
R4_67 bl:250 bl:F20 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0630 $lly=0.2468 $urx=0.0765 $ury=0.2520 $dir=0
R4_68 bl:248 bl:74 4.28571 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.2310 $urx=0.0734 $ury=0.2400 $dir=1
R4_69 bl:248 bl:235 25 $l=0.0300 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2010 $urx=0.0705 $ury=0.2310 $dir=1
R4_70 bl:248 bl:F20 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0630 $lly=0.2310 $urx=0.0765 $ury=0.2355 $dir=0
R4_71 bl:248 bl:242 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0495 $lly=0.2310 $urx=0.0630 $ury=0.2355 $dir=0
R4_72 bl:244 bl:74 22.3333 $l=0.0135 $w=0.0060 $lvl=5 $llx=0.0495 $lly=0.2408 $urx=0.0630 $ury=0.2468 $dir=0
R4_73 bl:244 bl:243 5 $l=0.0015 $w=0.0030 $lvl=5 $llx=0.0495 $lly=0.2400 $urx=0.0525 $ury=0.2415 $dir=1
R4_74 bl:244 bl:245 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0495 $lly=0.2415 $urx=0.0525 $ury=0.2520 $dir=1
R4_75 bl:74 bl:243 18.3019 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0495 $lly=0.2355 $urx=0.0630 $ury=0.2408 $dir=0
R4_76 bl:74 bl:F20 11.9469 $l=0.0135 $w=0.0113 $lvl=5 $llx=0.0630 $lly=0.2355 $urx=0.0765 $ury=0.2468 $dir=0
R4_77 bl:74 bl:73 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.2340 $urx=0.0695 $ury=0.2460
R4_78 bl:243 bl:242 30 $l=0.0090 $w=0.0030 $lvl=5 $llx=0.0495 $lly=0.2310 $urx=0.0525 $ury=0.2400 $dir=1
R4_79 bl:235 bl:236 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1905 $urx=0.0734 $ury=0.2010 $dir=1
R4_80 bl:235 bl:F30 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0495 $lly=0.1958 $urx=0.0630 $ury=0.2010 $dir=0
R4_81 bl:235 bl:F26 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0630 $lly=0.1958 $urx=0.0765 $ury=0.2010 $dir=0
R4_82 bl:236 bl:233 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1775 $urx=0.0734 $ury=0.1905 $dir=1
R4_83 bl:236 bl:F26 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0630 $lly=0.1853 $urx=0.0765 $ury=0.1957 $dir=0
R4_84 bl:236 bl:F30 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0495 $lly=0.1853 $urx=0.0630 $ury=0.1957 $dir=0
R4_85 bl:233 bl:F30 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0495 $lly=0.1800 $urx=0.0630 $ury=0.1853 $dir=0
R4_86 bl:233 bl:F26 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0630 $lly=0.1800 $urx=0.0765 $ury=0.1853 $dir=0
R4_87 bl:F38 bl:37 0.001 $l=0 $w=10.0000 $lvl=17
R4_88 bl:F38 bl:F4 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0090 $lly=0.2290 $urx=0.0160 $ury=0.2430 $dir=0
R4_89 bl:F38 bl:101 1.86525 $l=0.0035 $w=0.0140 $lvl=17 $llx=0.0160 $lly=0.2290 $urx=0.0195 $ury=0.2430 $dir=0
R4_90 bl:32 bl:F4 4.79637 $l=0.0090 $w=0.0140 $lvl=17 $llx=0.0000 $lly=0.2290 $urx=0.0090 $ury=0.2430 $dir=0
R4_91 bl:F4 bl:33 0.001 $l=0 $w=10.0000 $lvl=17
R4_92 bl:101 bl:102 47.1342 $a=0.00019600 $lvl=38 $llx=0.0125 $lly=0.2290 $urx=0.0265 $ury=0.2430
R4_93 bl:101 bl:258 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.0195 $lly=0.2290 $urx=0.0305 $ury=0.2430 $dir=0
R4_94 bl:102 bl:27 5.03126 $l=0.0115 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.2245 $urx=0.0265 $ury=0.2360 $dir=1
R4_95 bl:102 bl:85 1.75 $l=0.0040 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.2360 $urx=0.0265 $ury=0.2400 $dir=1
R4_96 bl:85 bl:86 54.9899 $a=0.00016800 $lvl=37 $llx=0.0125 $lly=0.2340 $urx=0.0265 $ury=0.2460
R4_97 bl:85 bl:257 6.56251 $l=0.0150 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.2400 $urx=0.0265 $ury=0.2550 $dir=1
R4_98 bl:86 bl:19 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.2340 $urx=0.0195 $ury=0.2460 $dir=0
R4_99 bl:86 bl:73 27.0462 $l=0.0435 $w=0.0120 $lvl=13 $llx=0.0195 $lly=0.2340 $urx=0.0630 $ury=0.2460 $dir=0
R4_100 bl:73 bl:256 9.63715 $l=0.0155 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.2340 $urx=0.0785 $ury=0.2460 $dir=0

*|NET san 4.45269e-05PF
*|P (san_1 B 0 0.1100 0.0800) // $llx=0.1100 $lly=0.0800 $urx=0.1100 $ury=0.0800 $lvl=18
*|P (san B 0 0.1030 0.0730) // $llx=0.1030 $lly=0.0730 $urx=0.1030 $ury=0.0730 $lvl=18
*|I (san:F27 MM3 DRN B 0 0.0915 0.0975) // $llx=0.0915 $lly=0.0975 $urx=0.0915 $ury=0.0975 $lvl=6
*|I (san:F21 MM5 SRC B 0 0.0915 0.0465) // $llx=0.0915 $lly=0.0465 $urx=0.0915 $ury=0.0465 $lvl=5
Rxsan san san:F8 0.001
Rxsan_1 san_1 san:F42 0.001
C5_34 san:281 vdd:F9 3.26336e-18
C5_35 san:281 bln:202 2.28974e-20
Cg5_36 san:281 0 9.78782e-19
C5_37 san:270 vdd:F9 1.27825e-18
C5_38 san:270 bln:202 1.46967e-18
Cg5_39 san:270 0 3.65277e-18
C5_40 san:268 bln:202 1.22757e-20
C5_41 san:268 vdd:F9 6.63883e-20
Cg5_42 san:268 0 1.31186e-18
C5_43 san:43 bln:16 2.13806e-20
C5_44 san:43 bln:24 1.45987e-19
Cg5_45 san:43 0 1.79075e-18
C5_46 san:20 bln:214 3.92581e-19
C5_47 san:20 vdd:169 2.91161e-20
C5_48 san:20 bln:16 2.69772e-18
C5_49 san:20 bln:24 6.74623e-20
C5_50 san:20 bln:200 3.18088e-19
C5_51 san:20 bln:202 1.19609e-18
Cg5_52 san:20 0 3.09132e-19
C5_53 san:28 bln:214 6.81672e-20
C5_54 san:28 vdd:169 1.44416e-20
C5_55 san:28 bln:16 4.48538e-19
C5_56 san:28 bln:24 5.34328e-19
C5_57 san:28 bln:31 3.21015e-19
C5_58 san:28 bln:202 4.78943e-20
Cg5_59 san:28 0 3.9196e-19
R5_101 san:284 san:286 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1050 $lly=0.0923 $urx=0.1185 $ury=0.1027 $dir=0
R5_102 san:284 san:283 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.0975 $urx=0.1154 $ury=0.1105 $dir=1
R5_103 san:284 san:281 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.0870 $urx=0.1154 $ury=0.0975 $dir=1
R5_104 san:284 san:F27 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0915 $lly=0.0923 $urx=0.1050 $ury=0.1027 $dir=0
R5_105 san:286 san:287 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.0975 $urx=0.1185 $ury=0.1080 $dir=1
R5_106 san:286 san:285 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.0870 $urx=0.1185 $ury=0.0975 $dir=1
R5_107 san:283 san:287 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1050 $lly=0.1028 $urx=0.1185 $ury=0.1080 $dir=0
R5_108 san:283 san:F27 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0915 $lly=0.1028 $urx=0.1050 $ury=0.1080 $dir=0
R5_109 san:281 san:285 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1050 $lly=0.0870 $urx=0.1185 $ury=0.0923 $dir=0
R5_110 san:281 san:76 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0720 $urx=0.1125 $ury=0.0870 $dir=1
R5_111 san:281 san:F27 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0915 $lly=0.0870 $urx=0.1050 $ury=0.0923 $dir=0
R5_112 san:271 san:273 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1050 $lly=0.0413 $urx=0.1185 $ury=0.0517 $dir=0
R5_113 san:271 san:270 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0465 $urx=0.1154 $ury=0.0570 $dir=1
R5_114 san:271 san:268 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0335 $urx=0.1154 $ury=0.0465 $dir=1
R5_115 san:271 san:F21 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0915 $lly=0.0413 $urx=0.1050 $ury=0.0517 $dir=0
R5_116 san:273 san:274 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.0465 $urx=0.1185 $ury=0.0570 $dir=1
R5_117 san:273 san:272 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.0360 $urx=0.1185 $ury=0.0465 $dir=1
R5_118 san:270 san:274 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1050 $lly=0.0518 $urx=0.1185 $ury=0.0570 $dir=0
R5_119 san:270 san:76 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0570 $urx=0.1125 $ury=0.0720 $dir=1
R5_120 san:270 san:F21 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0915 $lly=0.0518 $urx=0.1050 $ury=0.0570 $dir=0
R5_121 san:268 san:272 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1050 $lly=0.0360 $urx=0.1185 $ury=0.0413 $dir=0
R5_122 san:268 san:F21 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0915 $lly=0.0360 $urx=0.1050 $ury=0.0413 $dir=0
R5_123 san:76 san:75 36.86 $a=0.00015600 $lvl=36 $llx=0.0985 $lly=0.0660 $urx=0.1115 $ury=0.0780
R5_124 san:F42 san:290 8.52688 $l=0.0160 $w=0.0140 $lvl=17 $llx=0.1100 $lly=0.0730 $urx=0.1260 $ury=0.0870 $dir=0
R5_125 san:F42 san:50 0.001 $l=0 $w=10.0000 $lvl=17
R5_126 san:F42 san:F8 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.1030 $lly=0.0730 $urx=0.1100 $ury=0.0870 $dir=0
R5_127 san:F8 san:48 0.001 $l=0 $w=10.0000 $lvl=17
R5_128 san:F8 san:103 11.9909 $l=0.0225 $w=0.0140 $lvl=17 $llx=0.0805 $lly=0.0730 $urx=0.1030 $ury=0.0870 $dir=0
R5_129 san:103 san:104 47.1342 $a=0.00019600 $lvl=38 $llx=0.0735 $lly=0.0730 $urx=0.0875 $ury=0.0870
R5_130 san:103 san:43 9.0598 $l=0.0170 $w=0.0140 $lvl=17 $llx=0.0635 $lly=0.0730 $urx=0.0805 $ury=0.0870 $dir=0
R5_131 san:104 san:289 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.0735 $lly=0.0800 $urx=0.0875 $ury=0.0910 $dir=1
R5_132 san:104 san:87 3.50001 $l=0.0080 $w=0.0140 $lvl=15 $llx=0.0735 $lly=0.0720 $urx=0.0875 $ury=0.0800 $dir=1
R5_133 san:87 san:88 54.9899 $a=0.00016800 $lvl=37 $llx=0.0735 $lly=0.0660 $urx=0.0875 $ury=0.0780
R5_134 san:87 san:28 6.12501 $l=0.0140 $w=0.0140 $lvl=15 $llx=0.0735 $lly=0.0580 $urx=0.0875 $ury=0.0720 $dir=1
R5_135 san:88 san:20 13.3677 $l=0.0215 $w=0.0120 $lvl=13 $llx=0.0590 $lly=0.0660 $urx=0.0805 $ury=0.0780 $dir=0
R5_136 san:88 san:75 15.2329 $l=0.0245 $w=0.0120 $lvl=13 $llx=0.0805 $lly=0.0660 $urx=0.1050 $ury=0.0780 $dir=0
R5_137 san:75 san:288 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.0660 $urx=0.1175 $ury=0.0780 $dir=0

*|NET sa 4.50274e-05PF
*|P (sa_1 B 0 0.1130 0.2080) // $llx=0.1130 $lly=0.2080 $urx=0.1130 $ury=0.2080 $lvl=18
*|P (sa B 0 0.1060 0.2010) // $llx=0.1060 $lly=0.2010 $urx=0.1060 $ury=0.2010 $lvl=18
*|I (sa:F18 MM4 SRC B 0 0.0915 0.2415) // $llx=0.0915 $lly=0.2415 $urx=0.0915 $ury=0.2415 $lvl=5
*|I (sa:F24 MM2 DRN B 0 0.0915 0.1905) // $llx=0.0915 $lly=0.1905 $urx=0.0915 $ury=0.1905 $lvl=6
Rxsa sa sa:F7 0.001
Rxsa_1 sa_1 sa:F41 0.001
C6_60 sa:313 san:281 1.17523e-20
C6_61 sa:313 bl:235 1.22757e-20
C6_62 sa:313 vdd:F9 4.52006e-20
Cg6_63 sa:313 0 1.45365e-18
C6_64 sa:302 san:268 2.95969e-21
C6_65 sa:302 san:270 4.94157e-19
C6_66 sa:302 vdd:F9 1.1286e-18
C6_67 sa:302 san:281 3.71359e-19
C6_68 sa:302 bl:235 1.46997e-18
Cg6_69 sa:302 0 3.87413e-18
C6_70 sa:300 san:268 1.17523e-20
C6_71 sa:300 san:270 3.56969e-20
C6_72 sa:300 vdd:F9 3.23155e-18
C6_73 sa:300 san:281 1.50668e-18
C6_74 sa:300 san:20 4.04811e-20
C6_75 sa:300 bl:235 2.28692e-20
Cg6_76 sa:300 0 1.22792e-18
C6_77 sa:29 vdd:169 1.63137e-20
C6_78 sa:29 bl:19 5.31146e-19
C6_79 sa:29 bl:233 1.11503e-19
C6_80 sa:29 bl:235 5.41028e-20
C6_81 sa:29 bl:27 5.81204e-19
C6_82 sa:29 san:28 1.57213e-19
C6_83 sa:29 bl:32 3.27231e-19
Cg6_84 sa:29 0 1.44888e-18
C6_85 sa:44 san:43 1.16036e-19
C6_86 sa:44 bl:27 1.50549e-19
C6_87 sa:44 bl:19 2.1763e-20
Cg6_88 sa:44 0 1.98411e-18
C6_89 sa:21 san:270 8.94591e-21
C6_90 sa:21 vdd:169 2.87522e-20
C6_91 sa:21 san:281 4.9801e-20
C6_92 sa:21 bl:19 2.67603e-18
C6_93 sa:21 san:20 3.07755e-20
C6_94 sa:21 bl:233 5.09906e-19
C6_95 sa:21 bl:235 1.19373e-18
C6_96 sa:21 bl:27 7.15923e-20
C6_97 sa:21 bl:248 1.5449e-19
Cg6_98 sa:21 0 1.2503e-18
R6_138 sa:316 sa:318 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1050 $lly=0.2363 $urx=0.1185 $ury=0.2467 $dir=0
R6_139 sa:316 sa:315 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.2415 $urx=0.1154 $ury=0.2545 $dir=1
R6_140 sa:316 sa:313 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.2310 $urx=0.1154 $ury=0.2415 $dir=1
R6_141 sa:316 sa:F18 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0915 $lly=0.2363 $urx=0.1050 $ury=0.2467 $dir=0
R6_142 sa:318 sa:319 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.2415 $urx=0.1185 $ury=0.2520 $dir=1
R6_143 sa:318 sa:317 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1155 $lly=0.2310 $urx=0.1185 $ury=0.2415 $dir=1
R6_144 sa:315 sa:319 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1050 $lly=0.2468 $urx=0.1185 $ury=0.2520 $dir=0
R6_145 sa:315 sa:F18 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0915 $lly=0.2468 $urx=0.1050 $ury=0.2520 $dir=0
R6_146 sa:313 sa:317 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1050 $lly=0.2310 $urx=0.1185 $ury=0.2363 $dir=0
R6_147 sa:313 sa:78 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2160 $urx=0.1125 $ury=0.2310 $dir=1
R6_148 sa:313 sa:F18 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0915 $lly=0.2310 $urx=0.1050 $ury=0.2363 $dir=0
R6_149 sa:303 sa:305 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1050 $lly=0.1853 $urx=0.1185 $ury=0.1957 $dir=0
R6_150 sa:303 sa:302 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1905 $urx=0.1154 $ury=0.2010 $dir=1
R6_151 sa:303 sa:300 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1775 $urx=0.1154 $ury=0.1905 $dir=1
R6_152 sa:303 sa:F24 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0915 $lly=0.1853 $urx=0.1050 $ury=0.1957 $dir=0
R6_153 sa:305 sa:306 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.1905 $urx=0.1185 $ury=0.2010 $dir=1
R6_154 sa:305 sa:304 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1155 $lly=0.1800 $urx=0.1185 $ury=0.1905 $dir=1
R6_155 sa:302 sa:78 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.2010 $urx=0.1125 $ury=0.2160 $dir=1
R6_156 sa:302 sa:306 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1050 $lly=0.1958 $urx=0.1185 $ury=0.2010 $dir=0
R6_157 sa:302 sa:F24 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0915 $lly=0.1958 $urx=0.1050 $ury=0.2010 $dir=0
R6_158 sa:300 sa:304 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1050 $lly=0.1800 $urx=0.1185 $ury=0.1853 $dir=0
R6_159 sa:300 sa:F24 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0915 $lly=0.1800 $urx=0.1050 $ury=0.1853 $dir=0
R6_160 sa:78 sa:77 36.86 $a=0.00015600 $lvl=36 $llx=0.0985 $lly=0.2100 $urx=0.1115 $ury=0.2220
R6_161 sa:F41 sa:322 6.92809 $l=0.0130 $w=0.0140 $lvl=17 $llx=0.1130 $lly=0.2010 $urx=0.1260 $ury=0.2150 $dir=0
R6_162 sa:F41 sa:51 0.001 $l=0 $w=10.0000 $lvl=17
R6_163 sa:F41 sa:F7 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.1060 $lly=0.2010 $urx=0.1130 $ury=0.2150 $dir=0
R6_164 sa:F7 sa:49 0.001 $l=0 $w=10.0000 $lvl=17
R6_165 sa:F7 sa:105 13.5897 $l=0.0255 $w=0.0140 $lvl=17 $llx=0.0805 $lly=0.2010 $urx=0.1060 $ury=0.2150 $dir=0
R6_166 sa:105 sa:106 47.1342 $a=0.00019600 $lvl=38 $llx=0.0735 $lly=0.2010 $urx=0.0875 $ury=0.2150
R6_167 sa:105 sa:44 9.0598 $l=0.0170 $w=0.0140 $lvl=17 $llx=0.0635 $lly=0.2010 $urx=0.0805 $ury=0.2150 $dir=0
R6_168 sa:106 sa:29 8.53127 $l=0.0195 $w=0.0140 $lvl=15 $llx=0.0735 $lly=0.1885 $urx=0.0875 $ury=0.2080 $dir=1
R6_169 sa:106 sa:89 3.50001 $l=0.0080 $w=0.0140 $lvl=15 $llx=0.0735 $lly=0.2080 $urx=0.0875 $ury=0.2160 $dir=1
R6_170 sa:89 sa:90 54.9899 $a=0.00016800 $lvl=37 $llx=0.0735 $lly=0.2100 $urx=0.0875 $ury=0.2220
R6_171 sa:89 sa:321 7.21876 $l=0.0165 $w=0.0140 $lvl=15 $llx=0.0735 $lly=0.2160 $urx=0.0875 $ury=0.2325 $dir=1
R6_172 sa:90 sa:21 13.0568 $l=0.0210 $w=0.0120 $lvl=13 $llx=0.0595 $lly=0.2100 $urx=0.0805 $ury=0.2220 $dir=0
R6_173 sa:90 sa:77 15.2329 $l=0.0245 $w=0.0120 $lvl=13 $llx=0.0805 $lly=0.2100 $urx=0.1050 $ury=0.2220 $dir=0
R6_174 sa:77 sa:320 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1050 $lly=0.2100 $urx=0.1175 $ury=0.2220 $dir=0

*|NET yseln 4.73375e-05PF
*|I (yseln:F25 MM2 GATE I 3.15e-19 0.0840 0.1905) // $llx=0.0840 $lly=0.1905 $urx=0.0840 $ury=0.1905 $lvl=9
*|I (yseln:F28 MM3 GATE I 3.15e-19 0.0840 0.0975) // $llx=0.0840 $lly=0.0975 $urx=0.0840 $ury=0.0975 $lvl=9
*|P (yseln_1 B 0 0.0330 0.1130) // $llx=0.0330 $lly=0.1130 $urx=0.0330 $ury=0.1130 $lvl=18
*|P (yseln B 0 0.0260 0.1060) // $llx=0.0260 $lly=0.1060 $urx=0.0260 $ury=0.1060 $lvl=18
Rxyseln yseln yseln:F12 0.001
Rxyseln_1 yseln_1 yseln:F48 0.001
C2_99 yseln:142 bl:235 1.59392e-18
C2_100 yseln:142 vdd:F9 3.09717e-19
Cg2_101 yseln:142 0 9.22885e-20
C2_102 yseln:25 vdd:F9 2.15535e-22
C2_103 yseln:25 vdd:167 1.57735e-19
C2_104 yseln:25 vdd:169 8.2179e-20
C2_105 yseln:25 bln:16 1.27059e-19
C2_106 yseln:25 bln:24 9.31198e-19
C2_107 yseln:25 bl:27 2.23694e-21
C2_108 yseln:25 san:28 3.32021e-19
C2_109 yseln:25 bln:31 2.26084e-19
C2_110 yseln:25 san:43 8.39742e-20
Cg2_111 yseln:25 0 5.14955e-19
C2_112 yseln:35 bln:16 4.74846e-20
C2_113 yseln:35 san:20 6.93191e-20
C2_114 yseln:35 bln:24 1.88408e-19
C2_115 yseln:35 bln:31 9.30432e-19
C2_116 yseln:35 bl:32 9.07194e-20
C2_117 yseln:35 san:43 8.63469e-19
Cg2_118 yseln:35 0 1.02066e-18
C2_119 yseln:17 bln:214 4.47419e-19
C2_120 yseln:17 san:270 1.42724e-19
C2_121 yseln:17 vdd:167 8.33415e-19
C2_122 yseln:17 vdd:169 1.37103e-18
C2_123 yseln:17 san:281 6.64066e-19
C2_124 yseln:17 bln:16 4.79318e-19
C2_125 yseln:17 bl:19 4.94127e-21
C2_126 yseln:17 san:20 1.18805e-18
C2_127 yseln:17 vdd:180 6.53076e-20
C2_128 yseln:17 bl:233 7.65136e-20
C2_129 yseln:17 bl:235 8.95435e-20
C2_130 yseln:17 bln:24 1.02597e-19
C2_131 yseln:17 san:28 2.31508e-19
C2_132 yseln:17 bln:202 5.50571e-19
Cg2_133 yseln:17 0 5.28356e-19
C2_134 yseln:139 vdd:F9 3.2022e-18
C2_135 yseln:139 vdd:169 4.45314e-20
C2_136 yseln:139 bl:235 3.7779e-19
C2_137 yseln:139 bln:202 3.46293e-19
Cg2_138 yseln:139 0 2.68678e-18
C2_139 yseln:136 vdd:F9 3.09717e-19
C2_140 yseln:136 san:28 2.98113e-20
C2_141 yseln:136 bln:202 1.55608e-18
C2_142 yseln:145 bl:235 7.08649e-19
Cg2_143 yseln:145 0 3.33999e-19
C2_144 yseln:138 san:20 3.42479e-19
C2_145 yseln:138 bln:202 7.08533e-19
R2_175 yseln:F25 yseln:142 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1905 $urx=0.0915 $ury=0.2010 $dir=1
R2_176 yseln:F25 yseln:141 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.1905 $dir=1
R2_177 yseln:142 yseln:141 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.1800 $urx=25.0840 $ury=0.2010
R2_178 yseln:142 yseln:147 4.63768 $l=0.0100 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2110 $dir=1
R2_179 yseln:F28 yseln:135 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.0870 $urx=0.0915 $ury=0.0975 $dir=1
R2_180 yseln:F28 yseln:136 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.0975 $urx=0.0915 $ury=0.1080 $dir=1
R2_181 yseln:135 yseln:136 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.0870 $urx=25.0840 $ury=0.1080
R2_182 yseln:135 yseln:330 4.63768 $l=0.0100 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0770 $urx=0.0915 $ury=0.0870 $dir=1
R2_183 yseln:F48 yseln:329 13.5897 $l=0.0255 $w=0.0140 $lvl=17 $llx=0.0330 $lly=0.1060 $urx=0.0585 $ury=0.1200 $dir=0
R2_184 yseln:F48 yseln:42 0.001 $l=0 $w=10.0000 $lvl=17
R2_185 yseln:F48 yseln:F12 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0260 $lly=0.1060 $urx=0.0330 $ury=0.1200 $dir=0
R2_186 yseln:F12 yseln:40 0.001 $l=0 $w=10.0000 $lvl=17
R2_187 yseln:F12 yseln:97 3.46404 $l=0.0065 $w=0.0140 $lvl=17 $llx=0.0195 $lly=0.1060 $urx=0.0260 $ury=0.1200 $dir=0
R2_188 yseln:97 yseln:98 47.1342 $a=0.00019600 $lvl=38 $llx=0.0125 $lly=0.1060 $urx=0.0265 $ury=0.1200
R2_189 yseln:97 yseln:35 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.0085 $lly=0.1060 $urx=0.0195 $ury=0.1200 $dir=0
R2_190 yseln:98 yseln:25 5.68751 $l=0.0130 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.1000 $urx=0.0265 $ury=0.1130 $dir=1
R2_191 yseln:98 yseln:81 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.1130 $urx=0.0265 $ury=0.1200 $dir=1
R2_192 yseln:81 yseln:82 54.9899 $a=0.00016800 $lvl=37 $llx=0.0125 $lly=0.1140 $urx=0.0265 $ury=0.1260
R2_193 yseln:81 yseln:328 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.1200 $urx=0.0265 $ury=0.1300 $dir=1
R2_194 yseln:82 yseln:17 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.1140 $urx=0.0195 $ury=0.1260 $dir=0
R2_195 yseln:82 yseln:67 40.103 $l=0.0645 $w=0.0120 $lvl=13 $llx=0.0195 $lly=0.1140 $urx=0.0840 $ury=0.1260 $dir=0
R2_196 yseln:67 yseln:68 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.1140 $urx=0.0915 $ury=0.1260
R2_197 yseln:67 yseln:327 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.1140 $urx=0.0960 $ury=0.1260 $dir=0
R2_198 yseln:68 yseln:139 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1080 $urx=0.0915 $ury=0.1200 $dir=1
R2_199 yseln:68 yseln:144 27.8261 $l=0.0600 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1200 $urx=0.0915 $ury=0.1800 $dir=1
R2_200 yseln:68 yseln:140 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1080 $urx=0.0915 $ury=0.1200 $dir=1
R2_201 yseln:68 yseln:143 27.8261 $l=0.0600 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1200 $urx=0.0915 $ury=0.1800 $dir=1
R2_202 yseln:68 yseln:136 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1080 $urx=0.0915 $ury=0.1200 $dir=1
R2_203 yseln:68 yseln:141 27.8261 $l=0.0600 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.1200 $urx=0.0915 $ury=0.1800 $dir=1
R2_204 yseln:139 yseln:138 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0820 $urx=0.0915 $ury=0.1080 $dir=1
R2_205 yseln:144 yseln:145 12.058 $l=0.0260 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.2060 $dir=1
R2_206 yseln:140 yseln:137 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0820 $urx=0.0915 $ury=0.1080 $dir=1
R2_207 yseln:143 yseln:146 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.2060 $dir=1

*|NET blprechn 4.88881e-05PF
*|I (blprechn:F31 MM0 GATE I 3.15e-19 0.0420 0.1905) // $llx=0.0420 $lly=0.1905 $urx=0.0420 $ury=0.1905 $lvl=9
*|I (blprechn:F34 MM1 GATE I 3.15e-19 0.0420 0.0975) // $llx=0.0420 $lly=0.0975 $urx=0.0420 $ury=0.0975 $lvl=9
*|P (blprechn_1 B 0 0.0285 0.1750) // $llx=0.0285 $lly=0.1750 $urx=0.0285 $ury=0.1750 $lvl=18
*|P (blprechn B 0 0.0215 0.1680) // $llx=0.0215 $lly=0.1680 $urx=0.0215 $ury=0.1680 $lvl=18
Rxblprechn blprechn blprechn:F6 0.001
Rxblprechn_1 blprechn_1 blprechn:F40 0.001
C3_146 blprechn:118 vdd:F9 3.09717e-19
C3_147 blprechn:118 vdd:169 1.54101e-18
C3_148 blprechn:36 bl:32 9.29776e-19
C3_149 blprechn:36 bln:31 9.07194e-20
C3_150 blprechn:36 bl:27 1.84232e-19
C3_151 blprechn:36 yseln:25 1.85764e-19
C3_152 blprechn:36 yseln:35 1.13953e-18
C3_153 blprechn:36 bl:19 9.6889e-20
C3_154 blprechn:36 yseln:17 2.1425e-20
Cg3_155 blprechn:36 0 1.53011e-18
C3_156 blprechn:18 bln:214 4.92395e-20
C3_157 blprechn:18 vdd:167 6.53076e-20
C3_158 blprechn:18 vdd:169 1.37102e-18
C3_159 blprechn:18 bln:16 4.35527e-21
C3_160 blprechn:18 yseln:17 1.40231e-18
C3_161 blprechn:18 bl:19 5.32207e-19
C3_162 blprechn:18 bl:233 5.3392e-19
C3_163 blprechn:18 vdd:180 6.12082e-19
C3_164 blprechn:18 yseln:25 1.06069e-19
C3_165 blprechn:18 bl:27 9.18793e-20
C3_166 blprechn:18 yseln:139 2.91016e-19
C3_167 blprechn:18 yseln:35 4.07354e-20
Cg3_168 blprechn:18 0 7.59882e-19
C3_169 blprechn:26 vdd:F9 2.15535e-22
C3_170 blprechn:26 vdd:169 8.27544e-20
C3_171 blprechn:26 yseln:17 1.18459e-19
C3_172 blprechn:26 bl:19 1.26818e-19
C3_173 blprechn:26 vdd:180 1.57814e-19
C3_174 blprechn:26 bln:24 2.20258e-21
C3_175 blprechn:26 yseln:25 1.18249e-18
C3_176 blprechn:26 bl:27 9.50761e-19
C3_177 blprechn:26 bl:32 2.23087e-19
C3_178 blprechn:26 yseln:139 8.17055e-21
C3_179 blprechn:26 yseln:35 1.92762e-19
Cg3_180 blprechn:26 0 1.61937e-18
C3_181 blprechn:112 vdd:F9 3.09717e-19
C3_182 blprechn:112 yseln:17 2.80041e-19
C3_183 blprechn:112 vdd:169 1.54083e-18
C3_184 blprechn:115 vdd:F9 2.26797e-18
C3_185 blprechn:115 yseln:17 1.13089e-18
C3_186 blprechn:115 yseln:139 8.30001e-18
C3_187 blprechn:115 yseln:25 1.28822e-20
C3_188 blprechn:115 vdd:169 9.1421e-18
Cg3_189 blprechn:115 0 1.00589e-18
C3_190 blprechn:121 vdd:F9 2.01972e-19
C3_191 blprechn:121 bl:19 1.21273e-19
C3_192 blprechn:121 vdd:169 3.64811e-19
C3_193 blprechn:121 bl:235 1.50584e-18
C3_194 blprechn:121 bl:248 5.94613e-19
Cg3_195 blprechn:121 0 1.34357e-18
C3_196 blprechn:109 vdd:F9 2.01964e-19
C3_197 blprechn:109 vdd:169 3.64521e-19
C3_198 blprechn:109 bln:16 2.00237e-19
C3_199 blprechn:109 bln:200 5.95603e-19
C3_200 blprechn:109 bln:202 1.50513e-18
Cg3_201 blprechn:109 0 1.34417e-18
R3_208 blprechn:F31 blprechn:118 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1905 $urx=0.0495 $ury=0.2010 $dir=1
R3_209 blprechn:F31 blprechn:117 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.1905 $dir=1
R3_210 blprechn:118 blprechn:117 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.1800 $urx=25.0420 $ury=0.2010
R3_211 blprechn:118 blprechn:123 11.8261 $l=0.0255 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2265 $dir=1
R3_212 blprechn:F34 blprechn:111 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.0975 $dir=1
R3_213 blprechn:F34 blprechn:112 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.0975 $urx=0.0495 $ury=0.1080 $dir=1
R3_214 blprechn:111 blprechn:112 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.0870 $urx=25.0420 $ury=0.1080
R3_215 blprechn:111 blprechn:340 11.8261 $l=0.0255 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0615 $urx=0.0495 $ury=0.0870 $dir=1
R3_216 blprechn:F40 blprechn:337 9.0598 $l=0.0170 $w=0.0140 $lvl=17 $llx=0.0285 $lly=0.1680 $urx=0.0455 $ury=0.1820 $dir=0
R3_217 blprechn:F40 blprechn:41 0.001 $l=0 $w=10.0000 $lvl=17
R3_218 blprechn:F40 blprechn:F6 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0215 $lly=0.1680 $urx=0.0285 $ury=0.1820 $dir=0
R3_219 blprechn:F6 blprechn:36 6.92809 $l=0.0130 $w=0.0140 $lvl=17 $llx=0.0085 $lly=0.1680 $urx=0.0215 $ury=0.1820 $dir=0
R3_220 blprechn:F6 blprechn:39 0.001 $l=0 $w=10.0000 $lvl=17
R3_221 blprechn:F6 blprechn:99 0.001 $l=0.0073 $w=10.0000 $lvl=17
R3_222 blprechn:99 blprechn:100 47.1342 $a=0.00019600 $lvl=38 $llx=0.0125 $lly=0.1680 $urx=0.0265 $ury=0.1820
R3_223 blprechn:100 blprechn:336 5.68751 $l=0.0130 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.1750 $urx=0.0265 $ury=0.1880 $dir=1
R3_224 blprechn:100 blprechn:83 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.1680 $urx=0.0265 $ury=0.1750 $dir=1
R3_225 blprechn:83 blprechn:84 54.9899 $a=0.00016800 $lvl=37 $llx=0.0125 $lly=0.1620 $urx=0.0265 $ury=0.1740
R3_226 blprechn:83 blprechn:26 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0125 $lly=0.1580 $urx=0.0265 $ury=0.1680 $dir=1
R3_227 blprechn:84 blprechn:18 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.1620 $urx=0.0195 $ury=0.1740 $dir=0
R3_228 blprechn:84 blprechn:63 13.9894 $l=0.0225 $w=0.0120 $lvl=13 $llx=0.0195 $lly=0.1620 $urx=0.0420 $ury=0.1740 $dir=0
R3_229 blprechn:63 blprechn:64 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.1620 $urx=0.0495 $ury=0.1740
R3_230 blprechn:63 blprechn:335 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.1620 $urx=0.0540 $ury=0.1740 $dir=0
R3_231 blprechn:64 blprechn:114 27.8261 $l=0.0600 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1080 $urx=0.0495 $ury=0.1680 $dir=1
R3_232 blprechn:64 blprechn:113 27.8261 $l=0.0600 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1080 $urx=0.0495 $ury=0.1680 $dir=1
R3_233 blprechn:64 blprechn:112 27.8261 $l=0.0600 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1080 $urx=0.0495 $ury=0.1680 $dir=1
R3_234 blprechn:64 blprechn:117 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1680 $urx=0.0495 $ury=0.1800 $dir=1
R3_235 blprechn:64 blprechn:115 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1680 $urx=0.0495 $ury=0.1800 $dir=1
R3_236 blprechn:64 blprechn:116 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1680 $urx=0.0495 $ury=0.1800 $dir=1
R3_237 blprechn:114 blprechn:109 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1080 $dir=1
R3_238 blprechn:113 blprechn:110 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0870 $urx=0.0495 $ury=0.1080 $dir=1
R3_239 blprechn:115 blprechn:120 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.2010 $dir=1
R3_240 blprechn:120 blprechn:121 11.8261 $l=0.0255 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2265 $dir=1
R3_241 blprechn:116 blprechn:119 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.2010 $dir=1
R3_242 blprechn:119 blprechn:122 11.8261 $l=0.0255 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2265 $dir=1
R3_243 blprechn:109 blprechn:338 11.8261 $l=0.0255 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0615 $urx=0.0495 $ury=0.0870 $dir=1
R3_244 blprechn:110 blprechn:339 11.8261 $l=0.0255 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0615 $urx=0.0495 $ury=0.0870 $dir=1

*|NET ysel 5.85079e-05PF
*|I (ysel:F19 MM4 GATE I 3.15e-19 0.0840 0.2415) // $llx=0.0840 $lly=0.2415 $urx=0.0840 $ury=0.2415 $lvl=8
*|I (ysel:F22 MM5 GATE I 3.15e-19 0.0840 0.0465) // $llx=0.0840 $lly=0.0465 $urx=0.0840 $ury=0.0465 $lvl=8
*|P (ysel_1 B 0 0.0875 0.1440) // $llx=0.0875 $lly=0.1440 $urx=0.0875 $ury=0.1440 $lvl=18
*|P (ysel B 0 0.0805 0.1370) // $llx=0.0805 $lly=0.1370 $urx=0.0805 $ury=0.1370 $lvl=18
Rxysel ysel ysel:F11 0.001
Rxysel_1 ysel_1 ysel:F47 0.001
C7_202 ysel:127 bln:202 1.57802e-18
C7_203 ysel:127 bln:16 8.52386e-19
C7_204 ysel:127 yseln:138 1.09077e-21
C7_205 ysel:45 sa:29 2.33766e-19
C7_206 ysel:45 sa:44 1.36677e-18
C7_207 ysel:45 san:43 1.11162e-18
C7_208 ysel:45 yseln:25 1.38434e-19
C7_209 ysel:45 yseln:35 7.42175e-19
C7_210 ysel:45 san:28 1.88798e-19
C7_211 ysel:45 yseln:17 7.55033e-21
C7_212 ysel:45 yseln:139 2.2393e-20
Cg7_213 ysel:45 0 1.0814e-18
C7_214 ysel:30 san:268 2.58538e-20
C7_215 ysel:30 san:270 1.75615e-19
C7_216 ysel:30 san:281 1.51766e-19
C7_217 ysel:30 bln:16 1.18899e-19
C7_218 ysel:30 yseln:17 1.08004e-18
C7_219 ysel:30 bl:19 4.81009e-20
C7_220 ysel:30 san:20 1.43863e-18
C7_221 ysel:30 sa:21 1.50598e-18
C7_222 ysel:30 bln:24 2.41648e-19
C7_223 ysel:30 yseln:25 2.8447e-19
C7_224 ysel:30 bl:27 2.48125e-19
C7_225 ysel:30 san:28 3.49217e-18
C7_226 ysel:30 sa:29 4.17616e-18
C7_227 ysel:30 bln:31 4.4886e-20
C7_228 ysel:30 bl:32 4.33242e-20
C7_229 ysel:30 yseln:139 2.23138e-19
C7_230 ysel:30 yseln:35 3.34818e-19
C7_231 ysel:30 sa:300 1.59649e-19
C7_232 ysel:30 sa:302 2.50484e-19
C7_233 ysel:30 san:43 1.98703e-18
C7_234 ysel:30 sa:44 1.98742e-18
C7_235 ysel:30 sa:313 2.58538e-20
Cg7_236 ysel:30 0 3.05985e-18
C7_237 ysel:154 bl:19 1.25543e-19
C7_238 ysel:154 bl:235 3.5409e-19
Cg7_239 ysel:154 0 2.51121e-18
C7_240 ysel:151 bl:19 8.23527e-19
C7_241 ysel:151 bl:235 1.57802e-18
C7_242 ysel:151 yseln:145 1.09077e-21
C7_243 ysel:23 yseln:17 6.63121e-22
C7_244 ysel:23 bl:19 1.76688e-18
C7_245 ysel:23 san:20 3.88211e-22
C7_246 ysel:23 sa:21 7.89089e-19
C7_247 ysel:23 bl:235 1.22042e-19
C7_248 ysel:23 bl:27 6.2629e-20
C7_249 ysel:23 sa:29 5.41888e-20
C7_250 ysel:23 bl:248 2.53406e-19
C7_251 ysel:23 sa:302 6.85968e-19
C7_252 ysel:23 sa:313 9.94494e-19
Cg7_253 ysel:23 0 1.7148e-19
C7_254 ysel:22 san:268 8.40547e-19
C7_255 ysel:22 san:270 4.8872e-19
C7_256 ysel:22 bln:16 1.8084e-18
C7_257 ysel:22 yseln:17 3.47688e-20
C7_258 ysel:22 san:20 7.80352e-19
C7_259 ysel:22 sa:21 3.88211e-22
C7_260 ysel:22 bln:24 5.34108e-20
C7_261 ysel:22 san:28 5.05547e-20
C7_262 ysel:22 bln:200 1.15998e-19
C7_263 ysel:22 bln:202 1.54983e-20
Cg7_264 ysel:22 0 1.76088e-19
C7_265 ysel:153 yseln:142 1.09077e-21
C7_266 ysel:153 sa:21 2.43088e-19
C7_267 ysel:153 bl:235 7.08237e-19
C7_268 ysel:153 yseln:145 2.48289e-18
C7_269 ysel:129 yseln:136 1.09077e-21
C7_270 ysel:129 san:20 2.43786e-19
C7_271 ysel:129 bln:16 9.52223e-20
C7_272 ysel:129 yseln:138 2.48289e-18
C7_273 ysel:129 bln:202 7.08225e-19
C7_274 ysel:124 bln:16 1.52421e-35
C7_275 ysel:124 bln:202 3.5409e-19
Cg7_276 ysel:124 0 2.08418e-18
R7_245 ysel:F19 ysel:150 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.2310 $urx=0.0915 $ury=0.2415 $dir=1
R7_246 ysel:F19 ysel:151 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.2415 $urx=0.0915 $ury=0.2520 $dir=1
R7_247 ysel:150 ysel:151 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.2310 $urx=25.0840 $ury=0.2520
R7_248 ysel:150 ysel:352 4.63768 $l=0.0100 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2210 $urx=0.0915 $ury=0.2310 $dir=1
R7_249 ysel:F22 ysel:127 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0465 $urx=0.0915 $ury=0.0570 $dir=1
R7_250 ysel:F22 ysel:126 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0465 $dir=1
R7_251 ysel:127 ysel:126 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.0360 $urx=25.0840 $ury=0.0570
R7_252 ysel:127 ysel:132 4.63768 $l=0.0100 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0670 $dir=1
R7_253 ysel:F47 ysel:47 0.001 $l=0 $w=10.0000 $lvl=17
R7_254 ysel:F47 ysel:F11 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.0805 $lly=0.1370 $urx=0.0875 $ury=0.1510 $dir=0
R7_255 ysel:F47 ysel:107 10.1257 $l=0.0190 $w=0.0140 $lvl=17 $llx=0.0875 $lly=0.1370 $urx=0.1065 $ury=0.1510 $dir=0
R7_256 ysel:F11 ysel:45 6.92809 $l=0.0130 $w=0.0140 $lvl=17 $llx=0.0675 $lly=0.1370 $urx=0.0805 $ury=0.1510 $dir=0
R7_257 ysel:F11 ysel:46 0.001 $l=0 $w=10.0000 $lvl=17
R7_258 ysel:107 ysel:108 47.1342 $a=0.00019600 $lvl=38 $llx=0.0995 $lly=0.1370 $urx=0.1135 $ury=0.1510
R7_259 ysel:107 ysel:348 5.86223 $l=0.0110 $w=0.0140 $lvl=17 $llx=0.1065 $lly=0.1370 $urx=0.1175 $ury=0.1510 $dir=0
R7_260 ysel:108 ysel:93 52.5001 $l=0.1200 $w=0.0140 $lvl=15 $llx=0.0995 $lly=0.1440 $urx=0.1135 $ury=0.2640 $dir=1
R7_261 ysel:108 ysel:91 52.5001 $l=0.1200 $w=0.0140 $lvl=15 $llx=0.0995 $lly=0.0240 $urx=0.1135 $ury=0.1440 $dir=1
R7_262 ysel:93 ysel:94 54.9899 $a=0.00016800 $lvl=37 $llx=0.0995 $lly=0.2580 $urx=0.1135 $ury=0.2700
R7_263 ysel:93 ysel:347 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0995 $lly=0.2640 $urx=0.1135 $ury=0.2740 $dir=1
R7_264 ysel:94 ysel:346 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.1065 $lly=0.2580 $urx=0.1175 $ury=0.2700 $dir=0
R7_265 ysel:94 ysel:69 13.9894 $l=0.0225 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.2580 $urx=0.1065 $ury=0.2700 $dir=0
R7_266 ysel:91 ysel:92 54.9899 $a=0.00016800 $lvl=37 $llx=0.0995 $lly=0.0180 $urx=0.1135 $ury=0.0300
R7_267 ysel:91 ysel:30 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0995 $lly=0.0140 $urx=0.1135 $ury=0.0240 $dir=1
R7_268 ysel:92 ysel:345 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.1065 $lly=0.0180 $urx=0.1175 $ury=0.0300 $dir=0
R7_269 ysel:92 ysel:65 13.9894 $l=0.0225 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.0180 $urx=0.1065 $ury=0.0300 $dir=0
R7_270 ysel:69 ysel:70 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.2580 $urx=0.0915 $ury=0.2700
R7_271 ysel:69 ysel:23 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0730 $lly=0.2580 $urx=0.0840 $ury=0.2700 $dir=0
R7_272 ysel:70 ysel:154 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2520 $urx=0.0915 $ury=0.2640 $dir=1
R7_273 ysel:70 ysel:353 11.1304 $l=0.0240 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2640 $urx=0.0915 $ury=0.2880 $dir=1
R7_274 ysel:70 ysel:155 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2520 $urx=0.0915 $ury=0.2640 $dir=1
R7_275 ysel:70 ysel:354 11.1304 $l=0.0240 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2640 $urx=0.0915 $ury=0.2880 $dir=1
R7_276 ysel:70 ysel:151 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2520 $urx=0.0915 $ury=0.2640 $dir=1
R7_277 ysel:70 ysel:156 11.1304 $l=0.0240 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2640 $urx=0.0915 $ury=0.2880 $dir=1
R7_278 ysel:154 ysel:153 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2260 $urx=0.0915 $ury=0.2520 $dir=1
R7_279 ysel:155 ysel:152 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2260 $urx=0.0915 $ury=0.2520 $dir=1
R7_280 ysel:65 ysel:66 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.0180 $urx=0.0915 $ury=0.0300
R7_281 ysel:65 ysel:22 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0730 $lly=0.0180 $urx=0.0840 $ury=0.0300 $dir=0
R7_282 ysel:66 ysel:349 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0240 $dir=1
R7_283 ysel:66 ysel:350 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0240 $dir=1
R7_284 ysel:66 ysel:351 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0240 $dir=1
R7_285 ysel:66 ysel:126 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0240 $urx=0.0915 $ury=0.0360 $dir=1
R7_286 ysel:66 ysel:124 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0240 $urx=0.0915 $ury=0.0360 $dir=1
R7_287 ysel:66 ysel:125 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0240 $urx=0.0915 $ury=0.0360 $dir=1
R7_288 ysel:129 ysel:124 12.058 $l=0.0260 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0620 $dir=1
R7_289 ysel:125 ysel:128 12.058 $l=0.0260 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0620 $dir=1

*|NET ln_vss 0.000285277PF
*|P (ln_vss_2 B 0 0.0495 0.2880) // $llx=0.0495 $lly=0.2880 $urx=0.0495 $ury=0.2880 $lvl=33
*|P (ln_vss B 0 0.0335 0.2720) // $llx=0.0335 $lly=0.2720 $urx=0.0335 $ury=0.2720 $lvl=33
*|P (ln_vss_3 B 0 0.0550 0.0000) // $llx=0.0550 $lly=0.0000 $urx=0.0550 $ury=0.0000 $lvl=33
*|P (ln_vss_1 B 0 0.0390 -0.0160) // $llx=0.0390 $lly=-0.0160 $urx=0.0390 $ury=-0.0160 $lvl=33
Rxln_vss_1 ln_vss_1 ln_vss:F44 0.001
Rxln_vss_3 ln_vss_3 ln_vss:F46 0.001
Rxln_vss ln_vss ln_vss:F10 0.001
Rxln_vss_2 ln_vss_2 ln_vss:F45 0.001
C9_277 ln_vss:54 vdd:F9 4.32938e-18
C9_278 ln_vss:54 vdd:169 1.49816e-20
C9_279 ln_vss:54 vdd:180 5.26128e-20
C9_280 ln_vss:54 bl:233 5.28036e-20
C9_281 ln_vss:54 bl:235 1.0973e-18
C9_282 ln_vss:54 ysel:30 3.01749e-21
C9_283 ln_vss:54 sa:300 6.93685e-20
C9_284 ln_vss:54 bl:248 9.87633e-19
C9_285 ln_vss:54 sa:302 1.4926e-18
C9_286 ln_vss:54 sa:313 4.57679e-18
C9_287 ln_vss:54 ysel:154 3.20788e-18
Cg9_288 ln_vss:54 0 1.26982e-16
C9_289 ln_vss:52 bln:214 3.10754e-20
C9_290 ln_vss:52 san:268 4.53347e-18
C9_291 ln_vss:52 san:270 1.33524e-18
C9_292 ln_vss:52 vdd:F9 4.40337e-18
C9_293 ln_vss:52 vdd:167 3.12833e-20
C9_294 ln_vss:52 san:281 4.6462e-20
C9_295 ln_vss:52 ysel:124 2.80146e-18
C9_296 ln_vss:52 ysel:30 3.01749e-21
C9_297 ln_vss:52 bln:200 9.5018e-19
C9_298 ln_vss:52 bln:202 9.31712e-19
Cg9_299 ln_vss:52 0 1.27343e-16
R9_290 ln_vss:F45 ln_vss:360 1.85942 $l=0.0765 $w=0.0320 $lvl=32 $llx=0.0495 $lly=0.2720 $urx=0.1260 $ury=0.3040 $dir=0
R9_291 ln_vss:F45 ln_vss:59 0.001 $l=0 $w=10.0000 $lvl=32
R9_292 ln_vss:F45 ln_vss:F10 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0335 $lly=0.2720 $urx=0.0495 $ury=0.3040 $dir=0
R9_293 ln_vss:F10 ln_vss:54 0.814258 $l=0.0335 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.2720 $urx=0.0335 $ury=0.3040 $dir=0
R9_294 ln_vss:F10 ln_vss:56 0.001 $l=0 $w=10.0000 $lvl=32
R9_295 ln_vss:56 ln_vss:60 0.01 $l=0.2728 $w=100.0000 $lvl=0
R9_296 ln_vss:F46 ln_vss:359 1.72574 $l=0.0710 $w=0.0320 $lvl=32 $llx=0.0550 $lly=-0.0160 $urx=0.1260 $ury=0.0160 $dir=0
R9_297 ln_vss:F46 ln_vss:60 0.001 $l=0 $w=10.0000 $lvl=32
R9_298 ln_vss:F46 ln_vss:F44 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.0390 $lly=-0.0160 $urx=0.0550 $ury=0.0160 $dir=0
R9_299 ln_vss:F44 ln_vss:52 0.947942 $l=0.0390 $w=0.0320 $lvl=32 $llx=0.0000 $lly=-0.0160 $urx=0.0390 $ury=0.0160 $dir=0
R9_300 ln_vss:F44 ln_vss:57 0.001 $l=0 $w=10.0000 $lvl=32

*
* Instance Section
*
MMM0 bl:F30 blprechn:F31 vdd:F32 pmos_rvt wgaa=0.021u
MMM1 bln:F33 blprechn:F34 vdd:F35 pmos_rvt wgaa=0.021u
MMM2 sa:F24 yseln:F25 bl:F26 pmos_rvt wgaa=0.021u
MMM3 san:F27 yseln:F28 bln:F29 pmos_rvt wgaa=0.021u
MMM4 bl:F20 ysel:F19 sa:F18 nmos_rvt wgaa=0.021u
MMM5 bln:F23 ysel:F22 san:F21 nmos_rvt wgaa=0.021u

.ENDS

