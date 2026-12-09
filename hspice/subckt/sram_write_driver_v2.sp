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
*|DESIGN sram_write_driver_v2
*|DATE "Tue Sep 24 00:15:05 2024"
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

.SUBCKT sram_write_driver_v2 wd wrena wrenan san sa vss vdd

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


*|NET san 4.85275e-05PF
*|P (san_1 B 0 0.0210 0.0470) // $llx=0.0210 $lly=0.0470 $urx=0.0210 $ury=0.0470 $lvl=16
*|P (san B 0 0.0140 0.0400) // $llx=0.0140 $lly=0.0400 $urx=0.0140 $ury=0.0400 $lvl=16
*|I (san:F29 MM10 SRC B 0 0.0345 0.1905) // $llx=0.0345 $lly=0.1905 $urx=0.0345 $ury=0.1905 $lvl=6
*|I (san:F47 MM11 SRC B 0 0.0345 0.0465) // $llx=0.0345 $lly=0.0465 $urx=0.0345 $ury=0.0465 $lvl=5
Rxsan san san:F5 0.001
Rxsan_1 san_1 san:F57 0.001
Cg4_1 san:313 0 2.56367e-19
Cg4_2 san:311 0 2.49669e-19
Cg4_3 san:297 0 1.43043e-19
Cg4_4 san:295 0 9.85497e-20
Cg4_5 san:54 0 2.33102e-18
Cg4_6 san:38 0 5.44773e-19
Cg4_7 san:37 0 3.91583e-19
R4_1 san:313 san:115 4.60512 $l=0.0090 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1920 $urx=0.0314 $ury=0.2035 $dir=1
R4_2 san:313 san:F29 30 $l=0.0135 $w=0.0045 $lvl=6 $llx=0.0210 $lly=0.1964 $urx=0.0345 $ury=0.2009 $dir=0
R4_3 san:313 san:308 30 $l=0.0135 $w=0.0045 $lvl=6 $llx=0.0075 $lly=0.1964 $urx=0.0210 $ury=0.2009 $dir=0
R4_4 san:311 san:115 5.32683 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.0104 $lly=0.1775 $urx=0.0314 $ury=0.1920 $dir=1
R4_5 san:311 san:F29 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0210 $lly=0.1800 $urx=0.0345 $ury=0.1853 $dir=0
R4_6 san:311 san:305 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0075 $lly=0.1800 $urx=0.0210 $ury=0.1853 $dir=0
R4_7 san:115 san:306 22.3333 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.0075 $lly=0.1853 $urx=0.0210 $ury=0.1913 $dir=0
R4_8 san:115 san:307 18.6538 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0075 $lly=0.1913 $urx=0.0210 $ury=0.1965 $dir=0
R4_9 san:115 san:F29 12.0536 $l=0.0135 $w=0.0112 $lvl=6 $llx=0.0210 $lly=0.1853 $urx=0.0345 $ury=0.1965 $dir=0
R4_10 san:115 san:114 36.86 $a=0.00015600 $lvl=36 $llx=0.0145 $lly=0.1860 $urx=0.0275 $ury=0.1980
R4_11 san:307 san:306 5 $l=0.0015 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1905 $urx=0.0105 $ury=0.1920 $dir=1
R4_12 san:307 san:308 30 $l=0.0090 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1920 $urx=0.0105 $ury=0.2010 $dir=1
R4_13 san:306 san:305 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.0075 $lly=0.1800 $urx=0.0105 $ury=0.1905 $dir=1
R4_14 san:297 san:113 4.60512 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0480 $urx=0.0314 $ury=0.0595 $dir=1
R4_15 san:297 san:F47 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0210 $lly=0.0524 $urx=0.0345 $ury=0.0569 $dir=0
R4_16 san:297 san:292 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.0075 $lly=0.0524 $urx=0.0210 $ury=0.0569 $dir=0
R4_17 san:295 san:113 5.32683 $l=0.0120 $w=0.0210 $lvl=5 $llx=0.0104 $lly=0.0335 $urx=0.0314 $ury=0.0480 $dir=1
R4_18 san:295 san:F47 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0210 $lly=0.0360 $urx=0.0345 $ury=0.0413 $dir=0
R4_19 san:295 san:289 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0075 $lly=0.0360 $urx=0.0210 $ury=0.0413 $dir=0
R4_20 san:113 san:290 22.3333 $l=0.0135 $w=0.0060 $lvl=5 $llx=0.0075 $lly=0.0413 $urx=0.0210 $ury=0.0473 $dir=0
R4_21 san:113 san:291 18.6538 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0075 $lly=0.0473 $urx=0.0210 $ury=0.0525 $dir=0
R4_22 san:113 san:F47 12.0536 $l=0.0135 $w=0.0112 $lvl=5 $llx=0.0210 $lly=0.0413 $urx=0.0345 $ury=0.0525 $dir=0
R4_23 san:113 san:112 36.86 $a=0.00015600 $lvl=36 $llx=0.0145 $lly=0.0420 $urx=0.0275 $ury=0.0540
R4_24 san:291 san:290 5 $l=0.0015 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0465 $urx=0.0105 $ury=0.0480 $dir=1
R4_25 san:291 san:292 30 $l=0.0090 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0480 $urx=0.0105 $ury=0.0570 $dir=1
R4_26 san:290 san:289 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.0075 $lly=0.0360 $urx=0.0105 $ury=0.0465 $dir=1
R4_27 san:F57 san:142 63.4376 $l=0.1450 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.0470 $urx=0.0280 $ury=0.1920 $dir=1
R4_28 san:F57 san:56 0.001 $l=0 $w=10.0000 $lvl=15
R4_29 san:F57 san:F5 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.0400 $urx=0.0280 $ury=0.0470 $dir=1
R4_30 san:F57 san:140 0.001 $l=0.0010 $w=10.0000 $lvl=16
R4_31 san:142 san:321 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.1920 $urx=0.0280 $ury=0.2020 $dir=1
R4_32 san:142 san:114 54.9899 $a=0.00016800 $lvl=37 $llx=0.0140 $lly=0.1860 $urx=0.0280 $ury=0.1980
R4_33 san:54 san:F5 14.2188 $l=0.0325 $w=0.0140 $lvl=15 $llx=0.0140 $lly=0.0075 $urx=0.0280 $ury=0.0400 $dir=1
R4_34 san:F5 san:55 0.001 $l=0 $w=10.0000 $lvl=15
R4_35 san:114 san:38 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.1860 $urx=0.0210 $ury=0.1980 $dir=0
R4_36 san:114 san:320 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.1860 $urx=0.0335 $ury=0.1980 $dir=0
R4_37 san:112 san:140 54.9899 $a=0.00016800 $lvl=37 $llx=0.0140 $lly=0.0420 $urx=0.0280 $ury=0.0540
R4_38 san:112 san:37 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0085 $lly=0.0420 $urx=0.0210 $ury=0.0540 $dir=0
R4_39 san:112 san:319 15.2329 $l=0.0245 $w=0.0120 $lvl=13 $llx=0.0210 $lly=0.0420 $urx=0.0455 $ury=0.0540 $dir=0

*|NET net36 0.000202822PF
*|I (net36:F22 MM3 GATE I 3.15e-19 0.1260 0.1905) // $llx=0.1260 $lly=0.1905 $urx=0.1260 $ury=0.1905 $lvl=9
*|I (net36:F40 MM4 GATE I 3.15e-19 0.1260 0.0465) // $llx=0.1260 $lly=0.0465 $urx=0.1260 $ury=0.0465 $lvl=8
*|I (net36:F35 MM0 DRN B 0 0.2445 0.0465) // $llx=0.2445 $lly=0.0465 $urx=0.2445 $ury=0.0465 $lvl=5
*|I (net36:F26 MM7 DRN B 0 0.0765 0.1905) // $llx=0.0765 $lly=0.1905 $urx=0.0765 $ury=0.1905 $lvl=6
*|I (net36:F27 MM10 DRN B 0 0.0495 0.1905) // $llx=0.0495 $lly=0.1905 $urx=0.0495 $ury=0.1905 $lvl=6
*|I (net36:F44 MM9 DRN B 0 0.0765 0.0465) // $llx=0.0765 $lly=0.0465 $urx=0.0765 $ury=0.0465 $lvl=5
*|I (net36:F45 MM11 DRN B 0 0.0495 0.0465) // $llx=0.0495 $lly=0.0465 $urx=0.0495 $ury=0.0465 $lvl=5
Cg10_8 net36:359 0 7.47478e-19
Cg10_9 net36:357 0 8.75842e-19
Cg10_10 net36:347 0 5.03217e-19
C10_11 net36:345 san:313 1.06047e-20
Cg10_12 net36:345 0 1.3094e-19
Cg10_13 net36:336 0 3.56889e-19
C10_14 net36:334 san:297 1.06203e-20
Cg10_15 net36:334 0 1.2695e-19
Cg10_16 net36:64 0 3.06595e-18
C10_17 net36:43 san:54 1.7397e-19
C10_18 net36:43 san:38 1.17362e-18
C10_19 net36:43 san:311 6.65283e-20
C10_20 net36:43 san:313 6.58796e-20
C10_21 net36:42 san:54 4.42479e-19
C10_22 net36:42 san:37 5.27474e-22
C10_23 net36:42 san:38 1.16587e-18
C10_24 net36:42 san:313 5.43196e-20
Cg10_25 net36:42 0 3.25638e-19
C10_26 net36:41 san:54 7.32608e-19
C10_27 net36:41 san:295 1.38463e-19
C10_28 net36:41 san:297 1.08561e-19
C10_29 net36:41 san:37 2.28877e-18
C10_30 net36:41 san:38 7.92731e-21
C10_31 net36:41 san:311 2.40679e-20
C10_32 net36:57 san:54 1.01977e-17
C10_33 net36:57 san:37 4.28944e-19
C10_34 net36:57 san:38 3.40936e-19
Cg10_35 net36:57 0 7.53508e-19
Cg10_36 net36:50 0 2.60417e-20
Cg10_37 net36:223 0 2.47211e-18
Cg10_38 net36:229 0 1.57189e-18
Cg10_39 net36:217 0 6.82916e-19
R10_40 net36:359 net36:129 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.0570 $urx=0.2385 $ury=0.0720 $dir=1
R10_41 net36:359 net36:F35 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2310 $lly=0.0518 $urx=0.2445 $ury=0.0570 $dir=0
R10_42 net36:359 net36:355 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2175 $lly=0.0518 $urx=0.2310 $ury=0.0570 $dir=0
R10_43 net36:359 net36:360 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0465 $urx=0.2414 $ury=0.0570 $dir=1
R10_44 net36:360 net36:357 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2204 $lly=0.0335 $urx=0.2414 $ury=0.0465 $dir=1
R10_45 net36:360 net36:354 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2175 $lly=0.0413 $urx=0.2310 $ury=0.0517 $dir=0
R10_46 net36:360 net36:F35 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2310 $lly=0.0413 $urx=0.2445 $ury=0.0517 $dir=0
R10_47 net36:357 net36:F35 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2310 $lly=0.0360 $urx=0.2445 $ury=0.0413 $dir=0
R10_48 net36:357 net36:353 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2175 $lly=0.0360 $urx=0.2310 $ury=0.0413 $dir=0
R10_49 net36:354 net36:355 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2175 $lly=0.0465 $urx=0.2205 $ury=0.0570 $dir=1
R10_50 net36:354 net36:353 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2175 $lly=0.0360 $urx=0.2205 $ury=0.0465 $dir=1
R10_51 net36:129 net36:128 36.86 $a=0.00015600 $lvl=36 $llx=0.2245 $lly=0.0660 $urx=0.2375 $ury=0.0780
R10_52 net36:129 net36:365 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.2235 $lly=0.0720 $urx=0.2385 $ury=0.0780 $dir=1
R10_53 net36:347 net36:119 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2010 $urx=0.0705 $ury=0.2160 $dir=1
R10_54 net36:347 net36:348 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1905 $urx=0.0734 $ury=0.2010 $dir=1
R10_55 net36:347 net36:F27 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0495 $lly=0.1958 $urx=0.0630 $ury=0.2010 $dir=0
R10_56 net36:347 net36:F26 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0630 $lly=0.1958 $urx=0.0765 $ury=0.2010 $dir=0
R10_57 net36:348 net36:345 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0524 $lly=0.1775 $urx=0.0734 $ury=0.1905 $dir=1
R10_58 net36:348 net36:F26 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0630 $lly=0.1853 $urx=0.0765 $ury=0.1957 $dir=0
R10_59 net36:348 net36:F27 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0495 $lly=0.1853 $urx=0.0630 $ury=0.1957 $dir=0
R10_60 net36:345 net36:F26 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0630 $lly=0.1800 $urx=0.0765 $ury=0.1853 $dir=0
R10_61 net36:345 net36:F27 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0495 $lly=0.1800 $urx=0.0630 $ury=0.1853 $dir=0
R10_62 net36:119 net36:118 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.2100 $urx=0.0695 $ury=0.2220
R10_63 net36:119 net36:364 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.2160 $urx=0.0705 $ury=0.2220 $dir=1
R10_64 net36:336 net36:117 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0570 $urx=0.0705 $ury=0.0720 $dir=1
R10_65 net36:336 net36:337 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0465 $urx=0.0734 $ury=0.0570 $dir=1
R10_66 net36:336 net36:F45 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0495 $lly=0.0518 $urx=0.0630 $ury=0.0570 $dir=0
R10_67 net36:336 net36:F44 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0630 $lly=0.0518 $urx=0.0765 $ury=0.0570 $dir=0
R10_68 net36:337 net36:334 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0524 $lly=0.0335 $urx=0.0734 $ury=0.0465 $dir=1
R10_69 net36:337 net36:F44 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0630 $lly=0.0413 $urx=0.0765 $ury=0.0517 $dir=0
R10_70 net36:337 net36:F45 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0495 $lly=0.0413 $urx=0.0630 $ury=0.0517 $dir=0
R10_71 net36:334 net36:F44 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0630 $lly=0.0360 $urx=0.0765 $ury=0.0413 $dir=0
R10_72 net36:334 net36:F45 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0495 $lly=0.0360 $urx=0.0630 $ury=0.0413 $dir=0
R10_73 net36:117 net36:116 36.86 $a=0.00015600 $lvl=36 $llx=0.0565 $lly=0.0660 $urx=0.0695 $ury=0.0780
R10_74 net36:117 net36:363 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.0555 $lly=0.0720 $urx=0.0705 $ury=0.0780 $dir=1
R10_75 net36:226 net36:225 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.8740 $lly=0.1800 $urx=25.1260 $ury=0.2010
R10_76 net36:226 net36:F22 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.1905 $urx=0.1335 $ury=0.2010 $dir=1
R10_77 net36:226 net36:231 38.029 $l=0.0820 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.2010 $urx=0.1335 $ury=0.2830 $dir=1
R10_78 net36:F22 net36:225 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1185 $lly=0.1800 $urx=0.1335 $ury=0.1905 $dir=1
R10_79 net36:F40 net36:218 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.0360 $urx=0.1335 $ury=0.0465 $dir=1
R10_80 net36:F40 net36:220 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1185 $lly=0.0465 $urx=0.1335 $ury=0.0570 $dir=1
R10_81 net36:218 net36:220 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8740 $lly=0.0360 $urx=25.1260 $ury=0.0570
R10_82 net36:218 net36:373 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0360 $dir=1
R10_83 net36:168 net36:169 54.9899 $a=0.00016800 $lvl=37 $llx=0.2240 $lly=0.1620 $urx=0.2380 $ury=0.1740
R10_84 net36:168 net36:166 42.0001 $l=0.0960 $w=0.0140 $lvl=15 $llx=0.2240 $lly=0.0720 $urx=0.2380 $ury=0.1680 $dir=1
R10_85 net36:168 net36:371 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.2240 $lly=0.1680 $urx=0.2380 $ury=0.1780 $dir=1
R10_86 net36:169 net36:367 10.5698 $l=0.0170 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.1620 $urx=0.2480 $ury=0.1740 $dir=0
R10_87 net36:169 net36:100 65.2839 $l=0.1050 $w=0.0120 $lvl=13 $llx=0.1260 $lly=0.1620 $urx=0.2310 $ury=0.1740 $dir=0
R10_88 net36:166 net36:64 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.2240 $lly=0.0620 $urx=0.2380 $ury=0.0720 $dir=1
R10_89 net36:166 net36:128 54.9899 $a=0.00016800 $lvl=37 $llx=0.2240 $lly=0.0660 $urx=0.2380 $ury=0.0780
R10_90 net36:148 net36:149 54.9899 $a=0.00016800 $lvl=37 $llx=0.0420 $lly=0.2100 $urx=0.0560 $ury=0.2220
R10_91 net36:148 net36:370 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0420 $lly=0.2160 $urx=0.0560 $ury=0.2260 $dir=1
R10_92 net36:148 net36:146 21 $l=0.0480 $w=0.0140 $lvl=15 $llx=0.0420 $lly=0.1680 $urx=0.0560 $ury=0.2160 $dir=1
R10_93 net36:149 net36:43 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0380 $lly=0.2100 $urx=0.0490 $ury=0.2220 $dir=0
R10_94 net36:149 net36:118 8.70452 $l=0.0140 $w=0.0120 $lvl=13 $llx=0.0490 $lly=0.2100 $urx=0.0630 $ury=0.2220 $dir=0
R10_95 net36:146 net36:147 54.9899 $a=0.00016800 $lvl=37 $llx=0.0420 $lly=0.1620 $urx=0.0560 $ury=0.1740
R10_96 net36:146 net36:144 42.0001 $l=0.0960 $w=0.0140 $lvl=15 $llx=0.0420 $lly=0.0720 $urx=0.0560 $ury=0.1680 $dir=1
R10_97 net36:147 net36:42 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.0380 $lly=0.1620 $urx=0.0490 $ury=0.1740 $dir=0
R10_98 net36:147 net36:100 47.8749 $l=0.0770 $w=0.0120 $lvl=13 $llx=0.0490 $lly=0.1620 $urx=0.1260 $ury=0.1740 $dir=0
R10_99 net36:144 net36:145 54.9899 $a=0.00016800 $lvl=37 $llx=0.0420 $lly=0.0660 $urx=0.0560 $ury=0.0780
R10_100 net36:144 net36:57 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0420 $lly=0.0620 $urx=0.0560 $ury=0.0720 $dir=1
R10_101 net36:145 net36:41 9.94802 $l=0.0160 $w=0.0120 $lvl=13 $llx=0.0330 $lly=0.0660 $urx=0.0490 $ury=0.0780 $dir=0
R10_102 net36:145 net36:116 8.70452 $l=0.0140 $w=0.0120 $lvl=13 $llx=0.0490 $lly=0.0660 $urx=0.0630 $ury=0.0780 $dir=0
R10_103 net36:128 net36:50 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2185 $lly=0.0660 $urx=0.2310 $ury=0.0780 $dir=0
R10_104 net36:128 net36:369 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2310 $lly=0.0660 $urx=0.2435 $ury=0.0780 $dir=0
R10_105 net36:118 net36:368 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.2100 $urx=0.0755 $ury=0.2220 $dir=0
R10_106 net36:116 net36:366 16.1655 $l=0.0260 $w=0.0120 $lvl=13 $llx=0.0630 $lly=0.0660 $urx=0.0890 $ury=0.0780 $dir=0
R10_107 net36:100 net36:101 31.94 $a=0.00018000 $lvl=35 $llx=0.1185 $lly=0.1620 $urx=0.1335 $ury=0.1740
R10_108 net36:101 net36:221 51.4783 $l=0.1110 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0570 $urx=0.1335 $ury=0.1680 $dir=1
R10_109 net36:101 net36:220 51.4783 $l=0.1110 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.0570 $urx=0.1335 $ury=0.1680 $dir=1
R10_110 net36:101 net36:222 51.4783 $l=0.1110 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0570 $urx=0.1335 $ury=0.1680 $dir=1
R10_111 net36:101 net36:225 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.1680 $urx=0.1335 $ury=0.1800 $dir=1
R10_112 net36:101 net36:224 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.1680 $urx=0.1335 $ury=0.1800 $dir=1
R10_113 net36:101 net36:223 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1680 $urx=0.1335 $ury=0.1800 $dir=1
R10_114 net36:221 net36:217 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0360 $urx=0.1335 $ury=0.0570 $dir=1
R10_115 net36:222 net36:219 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0360 $urx=0.1335 $ury=0.0570 $dir=1
R10_116 net36:224 net36:228 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.1800 $urx=0.1335 $ury=0.2010 $dir=1
R10_117 net36:228 net36:230 38.029 $l=0.0820 $w=0.0150 $lvl=10 $llx=0.1185 $lly=0.2010 $urx=0.1335 $ury=0.2830 $dir=1
R10_118 net36:223 net36:227 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.1800 $urx=0.1335 $ury=0.2010 $dir=1
R10_119 net36:227 net36:229 38.029 $l=0.0820 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.2010 $urx=0.1335 $ury=0.2830 $dir=1
R10_120 net36:219 net36:374 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0360 $dir=1
R10_121 net36:217 net36:372 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1185 $lly=0.0050 $urx=0.1335 $ury=0.0360 $dir=1

*|NET vss 0.000611759PF
*|P (vss_3 B 0 0.1850 0.2880) // $llx=0.1850 $lly=0.2880 $urx=0.1850 $ury=0.2880 $lvl=33
*|P (vss_1 B 0 0.1690 0.2720) // $llx=0.1690 $lly=0.2720 $urx=0.1690 $ury=0.2720 $lvl=33
*|P (vss_2 B 0 0.1800 0.0000) // $llx=0.1800 $lly=0.0000 $urx=0.1800 $ury=0.0000 $lvl=33
*|P (vss B 0 0.1640 -0.0160) // $llx=0.1640 $lly=-0.0160 $urx=0.1640 $ury=-0.0160 $lvl=33
*|I (vss:F30 MM8 SRC B 0 0.3435 0.0465) // $llx=0.3435 $lly=0.0465 $urx=0.3435 $ury=0.0465 $lvl=5
*|I (vss:F41 MM4 SRC B 0 0.1185 0.0465) // $llx=0.1185 $lly=0.0465 $urx=0.1185 $ury=0.0465 $lvl=5
*|I (vss:F42 MM9 SRC B 0 0.0915 0.0465) // $llx=0.0915 $lly=0.0465 $urx=0.0915 $ury=0.0465 $lvl=5
Rxvss vss vss:F7 0.001
Rxvss_2 vss_2 vss:F60 0.001
Rxvss_1 vss_1 vss:F59 0.001
Rxvss_3 vss_3 vss:F61 0.001
Cg6_40 vss:398 0 1.21167e-19
C6_41 vss:389 net36:217 3.71822e-18
C6_42 vss:389 net36:220 1.49449e-18
C6_43 vss:389 net36:223 3.48959e-19
C6_44 vss:389 net36:41 4.60815e-20
Cg6_45 vss:389 0 2.39638e-19
C6_46 vss:387 net36:336 1.19402e-20
C6_47 vss:387 net36:41 1.9868e-19
Cg6_48 vss:387 0 1.92643e-20
C6_49 vss:79 net36:229 2.46925e-18
C6_50 vss:79 net36:345 4.21211e-19
C6_51 vss:79 net36:347 7.24652e-19
C6_52 vss:79 san:311 2.85989e-18
C6_53 vss:79 san:313 4.27162e-19
Cg6_54 vss:79 0 2.49124e-16
C6_55 vss:77 san:54 1.28243e-20
C6_56 vss:77 net36:217 1.52502e-18
C6_57 vss:77 net36:223 1.02477e-19
C6_58 vss:77 net36:334 6.58518e-19
C6_59 vss:77 net36:336 9.10081e-19
C6_60 vss:77 san:295 4.28385e-18
C6_61 vss:77 san:297 7.61901e-19
C6_62 vss:77 net36:357 9.5018e-19
C6_63 vss:77 net36:359 9.62162e-19
Cg6_64 vss:77 0 2.46326e-16
R6_122 vss:401 vss:403 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.3570 $lly=0.0413 $urx=0.3705 $ury=0.0517 $dir=0
R6_123 vss:401 vss:400 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.3464 $lly=0.0465 $urx=0.3674 $ury=0.0595 $dir=1
R6_124 vss:401 vss:398 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.3464 $lly=0.0360 $urx=0.3674 $ury=0.0465 $dir=1
R6_125 vss:401 vss:F30 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.3435 $lly=0.0413 $urx=0.3570 $ury=0.0517 $dir=0
R6_126 vss:403 vss:404 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.3675 $lly=0.0465 $urx=0.3705 $ury=0.0570 $dir=1
R6_127 vss:403 vss:402 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.3675 $lly=0.0360 $urx=0.3705 $ury=0.0465 $dir=1
R6_128 vss:400 vss:404 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.3570 $lly=0.0518 $urx=0.3705 $ury=0.0570 $dir=0
R6_129 vss:400 vss:F30 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.3435 $lly=0.0518 $urx=0.3570 $ury=0.0570 $dir=0
R6_130 vss:398 vss:402 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.3570 $lly=0.0360 $urx=0.3705 $ury=0.0413 $dir=0
R6_131 vss:398 vss:90 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.0105 $urx=0.3645 $ury=0.0360 $dir=1
R6_132 vss:398 vss:F30 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.3435 $lly=0.0360 $urx=0.3570 $ury=0.0413 $dir=0
R6_133 vss:389 vss:390 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0465 $urx=0.1154 $ury=0.0595 $dir=1
R6_134 vss:389 vss:F42 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.0915 $lly=0.0518 $urx=0.1050 $ury=0.0570 $dir=0
R6_135 vss:389 vss:F41 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1050 $lly=0.0518 $urx=0.1185 $ury=0.0570 $dir=0
R6_136 vss:389 vss:82 0.01 $l=0.2243 $w=100.0000 $lvl=0
R6_137 vss:390 vss:387 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.0944 $lly=0.0360 $urx=0.1154 $ury=0.0465 $dir=1
R6_138 vss:390 vss:F41 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1050 $lly=0.0413 $urx=0.1185 $ury=0.0517 $dir=0
R6_139 vss:390 vss:F42 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.0915 $lly=0.0413 $urx=0.1050 $ury=0.0517 $dir=0
R6_140 vss:387 vss:F42 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.0915 $lly=0.0360 $urx=0.1050 $ury=0.0413 $dir=0
R6_141 vss:387 vss:F41 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1050 $lly=0.0360 $urx=0.1185 $ury=0.0413 $dir=0
R6_142 vss:387 vss:86 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0105 $urx=0.1125 $ury=0.0360 $dir=1
R6_143 vss:F61 vss:408 6.73282 $l=0.2770 $w=0.0320 $lvl=32 $llx=0.1850 $lly=0.2720 $urx=0.4620 $ury=0.3040 $dir=0
R6_144 vss:F61 vss:85 0.001 $l=0 $w=10.0000 $lvl=32
R6_145 vss:F61 vss:F59 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1690 $lly=0.2720 $urx=0.1850 $ury=0.3040 $dir=0
R6_146 vss:79 vss:F59 4.10775 $l=0.1690 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.2720 $urx=0.1690 $ury=0.3040 $dir=0
R6_147 vss:F59 vss:82 0.001 $l=0 $w=10.0000 $lvl=32
R6_148 vss:F60 vss:91 4.3022 $l=0.1770 $w=0.0320 $lvl=32 $llx=0.1800 $lly=-0.0160 $urx=0.3570 $ury=0.0160 $dir=0
R6_149 vss:F60 vss:83 0.001 $l=0 $w=10.0000 $lvl=32
R6_150 vss:F60 vss:F7 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1640 $lly=-0.0160 $urx=0.1800 $ury=0.0160 $dir=0
R6_151 vss:91 vss:90 32 $a=0.00016500 $lvl=34 $llx=0.3495 $lly=0.0050 $urx=0.3645 $ury=0.0160
R6_152 vss:91 vss:407 2.55215 $l=0.1050 $w=0.0320 $lvl=32 $llx=0.3570 $lly=-0.0160 $urx=0.4620 $ury=0.0160 $dir=0
R6_153 vss:F7 vss:87 1.43407 $l=0.0590 $w=0.0320 $lvl=32 $llx=0.1050 $lly=-0.0160 $urx=0.1640 $ury=0.0160 $dir=0
R6_154 vss:F7 vss:80 0.001 $l=0 $w=10.0000 $lvl=32
R6_155 vss:87 vss:86 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.0050 $urx=0.1125 $ury=0.0160
R6_156 vss:87 vss:77 2.55215 $l=0.1050 $w=0.0320 $lvl=32 $llx=0.0000 $lly=-0.0160 $urx=0.1050 $ury=0.0160 $dir=0
R6_157 vss:90 vss:406 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.0050 $urx=0.3645 $ury=0.0105 $dir=1
R6_158 vss:86 vss:405 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.0050 $urx=0.1125 $ury=0.0105 $dir=1

*|NET vdd 0.000313062PF
*|P (vdd_1 B 0 0.1820 0.1440) // $llx=0.1820 $lly=0.1440 $urx=0.1820 $ury=0.1440 $lvl=33
*|P (vdd B 0 0.1660 0.1280) // $llx=0.1660 $lly=0.1280 $urx=0.1660 $ury=0.1280 $lvl=33
*|I (vdd:F48 MM1 SRC B 0 0.3435 0.1905) // $llx=0.3435 $lly=0.1905 $urx=0.3435 $ury=0.1905 $lvl=6
*|I (vdd:F23 MM3 SRC B 0 0.1185 0.1905) // $llx=0.1185 $lly=0.1905 $urx=0.1185 $ury=0.1905 $lvl=6
*|I (vdd:F24 MM7 SRC B 0 0.0915 0.1905) // $llx=0.0915 $lly=0.1905 $urx=0.0915 $ury=0.1905 $lvl=6
Rxvdd vdd vdd:F6 0.001
Rxvdd_1 vdd_1 vdd:F58 0.001
C7_65 vdd:432 vss:79 5.64599e-19
C7_66 vdd:432 vss:398 2.61404e-19
C7_67 vdd:432 vss:400 3.439e-19
C7_68 vdd:432 net36:42 2.35964e-20
Cg7_69 vdd:432 0 8.58558e-19
C7_70 vdd:430 vss:79 1.24794e-18
C7_71 vdd:430 vss:398 6.54514e-19
C7_72 vdd:430 vss:400 1.59144e-21
Cg7_73 vdd:430 0 8.57213e-19
C7_74 vdd:421 net36:223 3.74923e-18
C7_75 vdd:421 net36:226 1.48561e-18
C7_76 vdd:421 vss:387 2.46434e-19
C7_77 vdd:421 net36:229 3.42195e-19
C7_78 vdd:421 vss:389 3.32529e-19
C7_79 vdd:421 vss:79 3.77786e-19
C7_80 vdd:421 net36:42 1.25186e-18
Cg7_81 vdd:421 0 3.20447e-19
C7_82 vdd:419 vss:387 4.56378e-19
C7_83 vdd:419 vss:389 1.59105e-21
C7_84 vdd:419 vss:79 3.83445e-19
C7_85 vdd:419 net36:347 2.29094e-20
C7_86 vdd:419 net36:42 4.727e-19
Cg7_87 vdd:419 0 1.00059e-19
C7_88 vdd:78 vss:389 2.20941e-19
C7_89 vdd:78 san:295 1.86405e-18
C7_90 vdd:78 san:297 2.72905e-19
C7_91 vdd:78 vss:398 5.4577e-19
C7_92 vdd:78 vss:400 2.19899e-19
C7_93 vdd:78 san:311 2.00474e-18
C7_94 vdd:78 san:313 5.27345e-19
C7_95 vdd:78 net36:220 2.16156e-19
C7_96 vdd:78 net36:223 3.63546e-18
C7_97 vdd:78 net36:226 3.09717e-19
C7_98 vdd:78 net36:229 1.03187e-19
C7_99 vdd:78 net36:334 4.12189e-19
C7_100 vdd:78 net36:336 4.14538e-19
C7_101 vdd:78 net36:345 3.19749e-19
C7_102 vdd:78 san:54 4.82798e-20
C7_103 vdd:78 net36:347 7.07749e-19
C7_104 vdd:78 net36:57 3.04982e-20
C7_105 vdd:78 net36:357 5.00999e-19
C7_106 vdd:78 net36:359 4.64211e-19
C7_107 vdd:78 vss:77 8.67659e-18
C7_108 vdd:78 vss:79 1.07153e-17
C7_109 vdd:78 vss:387 3.96196e-19
Cg7_110 vdd:78 0 2.09881e-16
R7_159 vdd:433 vdd:435 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.3570 $lly=0.1853 $urx=0.3705 $ury=0.1957 $dir=0
R7_160 vdd:433 vdd:432 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.3464 $lly=0.1905 $urx=0.3674 $ury=0.2035 $dir=1
R7_161 vdd:433 vdd:430 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.3464 $lly=0.1800 $urx=0.3674 $ury=0.1905 $dir=1
R7_162 vdd:433 vdd:F48 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.3435 $lly=0.1853 $urx=0.3570 $ury=0.1957 $dir=0
R7_163 vdd:435 vdd:436 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.3675 $lly=0.1905 $urx=0.3705 $ury=0.2010 $dir=1
R7_164 vdd:435 vdd:434 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.3675 $lly=0.1800 $urx=0.3705 $ury=0.1905 $dir=1
R7_165 vdd:432 vdd:436 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.3570 $lly=0.1958 $urx=0.3705 $ury=0.2010 $dir=0
R7_166 vdd:432 vdd:F48 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.3435 $lly=0.1958 $urx=0.3570 $ury=0.2010 $dir=0
R7_167 vdd:430 vdd:434 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.3570 $lly=0.1800 $urx=0.3705 $ury=0.1853 $dir=0
R7_168 vdd:430 vdd:F48 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.3435 $lly=0.1800 $urx=0.3570 $ury=0.1853 $dir=0
R7_169 vdd:430 vdd:92 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.1545 $urx=0.3645 $ury=0.1800 $dir=1
R7_170 vdd:421 vdd:F24 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.0915 $lly=0.1958 $urx=0.1050 $ury=0.2010 $dir=0
R7_171 vdd:421 vdd:F23 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1050 $lly=0.1958 $urx=0.1185 $ury=0.2010 $dir=0
R7_172 vdd:421 vdd:422 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1905 $urx=0.1154 $ury=0.2035 $dir=1
R7_173 vdd:422 vdd:419 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.0944 $lly=0.1800 $urx=0.1154 $ury=0.1905 $dir=1
R7_174 vdd:422 vdd:F23 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1050 $lly=0.1853 $urx=0.1185 $ury=0.1957 $dir=0
R7_175 vdd:422 vdd:F24 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.0915 $lly=0.1853 $urx=0.1050 $ury=0.1957 $dir=0
R7_176 vdd:419 vdd:88 21.25 $l=0.0255 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1545 $urx=0.1125 $ury=0.1800 $dir=1
R7_177 vdd:419 vdd:F24 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.0915 $lly=0.1800 $urx=0.1050 $ury=0.1853 $dir=0
R7_178 vdd:419 vdd:F23 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1050 $lly=0.1800 $urx=0.1185 $ury=0.1853 $dir=0
R7_179 vdd:F58 vdd:93 4.25359 $l=0.1750 $w=0.0320 $lvl=32 $llx=0.1820 $lly=0.1280 $urx=0.3570 $ury=0.1600 $dir=0
R7_180 vdd:F58 vdd:84 0.001 $l=0 $w=10.0000 $lvl=32
R7_181 vdd:F58 vdd:F6 0.388899 $l=0.0160 $w=0.0320 $lvl=32 $llx=0.1660 $lly=0.1280 $urx=0.1820 $ury=0.1600 $dir=0
R7_182 vdd:93 vdd:92 32 $a=0.00016500 $lvl=34 $llx=0.3495 $lly=0.1490 $urx=0.3645 $ury=0.1600
R7_183 vdd:93 vdd:439 2.55215 $l=0.1050 $w=0.0320 $lvl=32 $llx=0.3570 $lly=0.1280 $urx=0.4620 $ury=0.1600 $dir=0
R7_184 vdd:F6 vdd:89 1.48268 $l=0.0610 $w=0.0320 $lvl=32 $llx=0.1050 $lly=0.1280 $urx=0.1660 $ury=0.1600 $dir=0
R7_185 vdd:F6 vdd:81 0.001 $l=0 $w=10.0000 $lvl=32
R7_186 vdd:89 vdd:88 32 $a=0.00016500 $lvl=34 $llx=0.0975 $lly=0.1490 $urx=0.1125 $ury=0.1600
R7_187 vdd:89 vdd:78 2.55215 $l=0.1050 $w=0.0320 $lvl=32 $llx=0.0000 $lly=0.1280 $urx=0.1050 $ury=0.1600 $dir=0
R7_188 vdd:92 vdd:438 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.3495 $lly=0.1490 $urx=0.3645 $ury=0.1545 $dir=1
R7_189 vdd:88 vdd:437 4.58333 $l=0.0055 $w=0.0150 $lvl=12 $llx=0.0975 $lly=0.1490 $urx=0.1125 $ury=0.1545 $dir=1

*|NET net30 0.000204445PF
*|I (net30:F25 MM7 GATE I 3.15e-19 0.0840 0.1905) // $llx=0.0840 $lly=0.1905 $urx=0.0840 $ury=0.1905 $lvl=9
*|I (net30:F43 MM9 GATE I 3.15e-19 0.0840 0.0465) // $llx=0.0840 $lly=0.0465 $urx=0.0840 $ury=0.0465 $lvl=8
*|I (net30:F20 MM2 DRN B 0 0.4125 0.0465) // $llx=0.4125 $lly=0.0465 $urx=0.4125 $ury=0.0465 $lvl=5
*|I (net30:F53 MM5 DRN B 0 0.1605 0.1905) // $llx=0.1605 $lly=0.1905 $urx=0.1605 $ury=0.1905 $lvl=6
*|I (net30:F21 MM3 DRN B 0 0.1335 0.1905) // $llx=0.1335 $lly=0.1905 $urx=0.1335 $ury=0.1905 $lvl=6
*|I (net30:F38 MM6 DRN B 0 0.1605 0.0465) // $llx=0.1605 $lly=0.0465 $urx=0.1605 $ury=0.0465 $lvl=5
*|I (net30:F39 MM4 DRN B 0 0.1335 0.0465) // $llx=0.1335 $lly=0.0465 $urx=0.1335 $ury=0.0465 $lvl=5
C11_111 net30:477 vss:77 9.63939e-19
C11_112 net30:477 vdd:78 1.3546e-18
C11_113 net30:477 vss:79 1.19774e-19
C11_114 net30:477 vss:398 1.0998e-19
C11_115 net30:477 vss:400 3.99063e-20
C11_116 net30:475 vss:400 2.6235e-18
C11_117 net30:475 vss:398 1.71084e-18
C11_118 net30:475 vss:79 8.93865e-20
C11_119 net30:475 vdd:78 5.03964e-19
C11_120 net30:475 vss:77 9.5018e-19
C11_121 net30:465 net36:229 1.70065e-18
C11_122 net30:465 vdd:78 6.95902e-19
C11_123 net30:465 vss:79 7.30081e-19
C11_124 net30:465 net36:42 4.86834e-19
C11_125 net30:463 vdd:421 4.51393e-20
C11_126 net30:463 vss:79 4.21211e-19
C11_127 net30:463 net36:42 4.06971e-19
C11_128 net30:463 vdd:78 3.19749e-19
C11_129 net30:454 net36:223 1.69912e-18
C11_130 net30:454 vss:77 8.93673e-19
C11_131 net30:454 vdd:78 4.253e-19
C11_132 net30:454 net36:359 7.90374e-21
C11_133 net30:452 vss:389 2.56794e-20
C11_134 net30:452 vdd:78 4.13281e-19
C11_135 net30:452 vss:77 4.76052e-19
C11_136 net30:211 net36:347 1.49407e-18
C11_137 net30:211 net36:42 2.55078e-19
C11_138 net30:211 vdd:78 3.09717e-19
C11_139 net30:60 net36:57 6.23672e-19
C11_140 net30:60 net36:64 2.48658e-19
C11_141 net30:60 net36:223 8.49963e-20
C11_142 net30:60 net36:229 2.09069e-20
C11_143 net30:60 vss:389 1.70618e-20
C11_144 net30:60 net36:41 1.79702e-19
C11_145 net30:60 net36:42 1.05592e-18
C11_146 net30:60 net36:43 6.78158e-20
C11_147 net30:60 vdd:421 2.55708e-20
C11_148 net30:60 net36:50 1.60162e-20
C11_149 net30:47 net36:57 6.61713e-20
C11_150 net30:47 net36:229 8.3485e-19
C11_151 net30:47 net36:42 8.77203e-19
C11_152 net30:47 net36:43 2.55209e-19
C11_153 net30:47 vdd:421 1.00724e-19
C11_154 net30:46 net36:57 1.04323e-19
C11_155 net30:46 net36:223 5.0067e-19
C11_156 net30:46 net36:64 8.18931e-21
C11_157 net30:46 vss:389 6.54646e-20
C11_158 net30:46 net36:41 4.06235e-19
C11_159 net30:46 net36:359 1.48874e-19
C11_160 net30:46 net36:50 6.57471e-19
C11_161 net30:205 net36:41 3.73687e-19
C11_162 net30:205 net36:336 1.49958e-18
C11_163 net30:205 vdd:78 2.16156e-19
C11_164 net30:44 net36:57 5.22593e-19
C11_165 net30:44 net36:220 1.10035e-19
C11_166 net30:44 vdd:432 6.51913e-20
C11_167 net30:44 net36:64 1.23191e-18
C11_168 net30:44 net36:223 1.58903e-18
C11_169 net30:44 net36:334 5.14822e-20
C11_170 net30:44 vss:387 2.70934e-19
C11_171 net30:44 vss:389 3.09436e-19
C11_172 net30:44 net36:345 4.34483e-20
C11_173 net30:44 vss:398 1.02264e-18
C11_174 net30:44 vss:400 4.39371e-19
C11_175 net30:44 net36:357 1.11806e-19
C11_176 net30:44 net36:41 2.50481e-18
C11_177 net30:44 net36:359 2.38321e-19
C11_178 net30:44 net36:42 2.82319e-19
C11_179 net30:44 net36:43 4.1632e-21
C11_180 net30:44 net36:50 2.83065e-18
C11_181 net30:44 vdd:421 9.39235e-20
C11_182 net30:208 net36:57 7.68629e-20
C11_183 net30:208 net36:223 1.27993e-17
C11_184 net30:208 net36:336 2.38073e-18
C11_185 net30:208 vss:77 1.14454e-19
C11_186 net30:208 vdd:78 3.60137e-18
C11_187 net30:208 net36:347 3.42031e-19
C11_188 net30:208 net36:41 9.65302e-19
C11_189 net30:208 net36:42 9.3117e-19
C11_190 net30:208 vdd:421 3.08147e-18
Cg11_191 net30:208 0 7.32605e-19
C11_192 net30:214 net36:57 1.75985e-20
C11_193 net30:214 net36:229 1.12964e-17
C11_194 net30:214 vdd:78 1.13547e-19
C11_195 net30:214 vss:79 2.49056e-18
C11_196 net30:214 net36:347 2.39907e-18
C11_197 net30:214 net36:43 4.38496e-19
Cg11_198 net30:214 0 1.54661e-18
C11_199 net30:202 vss:77 1.53111e-18
C11_200 net30:202 net36:336 3.42031e-19
C11_201 net30:202 vss:389 3.07721e-18
C11_202 net30:202 net36:217 4.99093e-21
Cg11_203 net30:202 0 6.88102e-19
R11_190 net30:477 net30:478 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.3884 $lly=0.0465 $urx=0.4094 $ury=0.0570 $dir=1
R11_191 net30:477 net30:137 32.5 $l=0.0390 $w=0.0150 $lvl=12 $llx=0.3915 $lly=0.0570 $urx=0.4065 $ury=0.0960 $dir=1
R11_192 net30:477 net30:F20 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.3990 $lly=0.0518 $urx=0.4125 $ury=0.0570 $dir=0
R11_193 net30:477 net30:473 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.3855 $lly=0.0518 $urx=0.3990 $ury=0.0570 $dir=0
R11_194 net30:478 net30:475 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.3884 $lly=0.0335 $urx=0.4094 $ury=0.0465 $dir=1
R11_195 net30:478 net30:472 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.3855 $lly=0.0413 $urx=0.3990 $ury=0.0517 $dir=0
R11_196 net30:478 net30:F20 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.3990 $lly=0.0413 $urx=0.4125 $ury=0.0517 $dir=0
R11_197 net30:475 net30:F20 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.3990 $lly=0.0360 $urx=0.4125 $ury=0.0413 $dir=0
R11_198 net30:475 net30:471 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.3855 $lly=0.0360 $urx=0.3990 $ury=0.0413 $dir=0
R11_199 net30:472 net30:473 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.3855 $lly=0.0465 $urx=0.3885 $ury=0.0570 $dir=1
R11_200 net30:472 net30:471 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.3855 $lly=0.0360 $urx=0.3885 $ury=0.0465 $dir=1
R11_201 net30:137 net30:136 36.86 $a=0.00015600 $lvl=36 $llx=0.3925 $lly=0.0900 $urx=0.4055 $ury=0.1020
R11_202 net30:137 net30:483 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.3915 $lly=0.0960 $urx=0.4065 $ury=0.1020 $dir=1
R11_203 net30:465 net30:F53 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1470 $lly=0.1958 $urx=0.1605 $ury=0.2010 $dir=0
R11_204 net30:465 net30:123 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.2010 $urx=0.1545 $ury=0.2160 $dir=1
R11_205 net30:465 net30:466 5 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.1905 $urx=0.1574 $ury=0.2010 $dir=1
R11_206 net30:465 net30:F21 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1335 $lly=0.1958 $urx=0.1470 $ury=0.2010 $dir=0
R11_207 net30:466 net30:463 5.32683 $l=0.0105 $w=0.0210 $lvl=6 $llx=0.1364 $lly=0.1775 $urx=0.1574 $ury=0.1905 $dir=1
R11_208 net30:466 net30:F53 12.7619 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1470 $lly=0.1853 $urx=0.1605 $ury=0.1957 $dir=0
R11_209 net30:466 net30:F21 12.8571 $l=0.0135 $w=0.0105 $lvl=6 $llx=0.1335 $lly=0.1853 $urx=0.1470 $ury=0.1957 $dir=0
R11_210 net30:463 net30:F53 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1470 $lly=0.1800 $urx=0.1605 $ury=0.1853 $dir=0
R11_211 net30:463 net30:F21 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1335 $lly=0.1800 $urx=0.1470 $ury=0.1853 $dir=0
R11_212 net30:123 net30:122 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.2100 $urx=0.1535 $ury=0.2220
R11_213 net30:123 net30:482 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.2160 $urx=0.1545 $ury=0.2220 $dir=1
R11_214 net30:454 net30:121 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.0570 $urx=0.1545 $ury=0.0720 $dir=1
R11_215 net30:454 net30:F39 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1335 $lly=0.0518 $urx=0.1470 $ury=0.0570 $dir=0
R11_216 net30:454 net30:F38 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1470 $lly=0.0518 $urx=0.1605 $ury=0.0570 $dir=0
R11_217 net30:454 net30:455 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0465 $urx=0.1574 $ury=0.0570 $dir=1
R11_218 net30:455 net30:452 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.1364 $lly=0.0335 $urx=0.1574 $ury=0.0465 $dir=1
R11_219 net30:455 net30:F38 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1470 $lly=0.0413 $urx=0.1605 $ury=0.0517 $dir=0
R11_220 net30:455 net30:F39 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.1335 $lly=0.0413 $urx=0.1470 $ury=0.0517 $dir=0
R11_221 net30:452 net30:F38 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1470 $lly=0.0360 $urx=0.1605 $ury=0.0413 $dir=0
R11_222 net30:452 net30:F39 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1335 $lly=0.0360 $urx=0.1470 $ury=0.0413 $dir=0
R11_223 net30:121 net30:120 36.86 $a=0.00015600 $lvl=36 $llx=0.1405 $lly=0.0660 $urx=0.1535 $ury=0.0780
R11_224 net30:121 net30:481 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.1395 $lly=0.0720 $urx=0.1545 $ury=0.0780 $dir=1
R11_225 net30:F25 net30:211 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1905 $urx=0.0915 $ury=0.2010 $dir=1
R11_226 net30:F25 net30:210 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.1905 $dir=1
R11_227 net30:211 net30:210 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9160 $lly=0.1800 $urx=25.0840 $ury=0.2010
R11_228 net30:211 net30:216 38.029 $l=0.0820 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2830 $dir=1
R11_229 net30:F43 net30:203 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0465 $dir=1
R11_230 net30:F43 net30:205 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0765 $lly=0.0465 $urx=0.0915 $ury=0.0570 $dir=1
R11_231 net30:203 net30:205 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9160 $lly=0.0360 $urx=25.0840 $ury=0.0570
R11_232 net30:203 net30:489 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0360 $dir=1
R11_233 net30:160 net30:161 54.9899 $a=0.00016800 $lvl=37 $llx=0.1540 $lly=0.2100 $urx=0.1680 $ury=0.2220
R11_234 net30:160 net30:487 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1540 $lly=0.2160 $urx=0.1680 $ury=0.2260 $dir=1
R11_235 net30:160 net30:158 52.5001 $l=0.1200 $w=0.0140 $lvl=15 $llx=0.1540 $lly=0.0960 $urx=0.1680 $ury=0.2160 $dir=1
R11_236 net30:161 net30:486 6.83926 $l=0.0110 $w=0.0120 $lvl=13 $llx=0.1610 $lly=0.2100 $urx=0.1720 $ury=0.2220 $dir=0
R11_237 net30:161 net30:122 8.70452 $l=0.0140 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.2100 $urx=0.1610 $ury=0.2220 $dir=0
R11_238 net30:158 net30:159 54.9899 $a=0.00016800 $lvl=37 $llx=0.1540 $lly=0.0900 $urx=0.1680 $ury=0.1020
R11_239 net30:158 net30:156 10.5 $l=0.0240 $w=0.0140 $lvl=15 $llx=0.1540 $lly=0.0720 $urx=0.1680 $ury=0.0960 $dir=1
R11_240 net30:159 net30:136 147.977 $l=0.2380 $w=0.0120 $lvl=13 $llx=0.1610 $lly=0.0900 $urx=0.3990 $ury=0.1020 $dir=0
R11_241 net30:159 net30:98 47.8749 $l=0.0770 $w=0.0120 $lvl=13 $llx=0.0840 $lly=0.0900 $urx=0.1610 $ury=0.1020 $dir=0
R11_242 net30:156 net30:157 54.9899 $a=0.00016800 $lvl=37 $llx=0.1540 $lly=0.0660 $urx=0.1680 $ury=0.0780
R11_243 net30:156 net30:60 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1540 $lly=0.0620 $urx=0.1680 $ury=0.0720 $dir=1
R11_244 net30:157 net30:485 15.8547 $l=0.0255 $w=0.0120 $lvl=13 $llx=0.1610 $lly=0.0660 $urx=0.1865 $ury=0.0780 $dir=0
R11_245 net30:157 net30:120 8.70452 $l=0.0140 $w=0.0120 $lvl=13 $llx=0.1470 $lly=0.0660 $urx=0.1610 $ury=0.0780 $dir=0
R11_246 net30:136 net30:484 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3990 $lly=0.0900 $urx=0.4115 $ury=0.1020 $dir=0
R11_247 net30:122 net30:47 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1345 $lly=0.2100 $urx=0.1470 $ury=0.2220 $dir=0
R11_248 net30:120 net30:46 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1345 $lly=0.0660 $urx=0.1470 $ury=0.0780 $dir=0
R11_249 net30:98 net30:99 31.94 $a=0.00018000 $lvl=35 $llx=0.0765 $lly=0.0900 $urx=0.0915 $ury=0.1020
R11_250 net30:98 net30:44 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0720 $lly=0.0900 $urx=0.0840 $ury=0.1020 $dir=0
R11_251 net30:99 net30:206 18.087 $l=0.0390 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0960 $dir=1
R11_252 net30:99 net30:205 18.087 $l=0.0390 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0960 $dir=1
R11_253 net30:99 net30:207 18.087 $l=0.0390 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0570 $urx=0.0915 $ury=0.0960 $dir=1
R11_254 net30:99 net30:210 38.9565 $l=0.0840 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0960 $urx=0.0915 $ury=0.1800 $dir=1
R11_255 net30:99 net30:209 38.9565 $l=0.0840 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.0960 $urx=0.0915 $ury=0.1800 $dir=1
R11_256 net30:99 net30:208 38.9565 $l=0.0840 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0960 $urx=0.0915 $ury=0.1800 $dir=1
R11_257 net30:206 net30:202 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0570 $dir=1
R11_258 net30:207 net30:204 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0360 $urx=0.0915 $ury=0.0570 $dir=1
R11_259 net30:209 net30:213 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.2010 $dir=1
R11_260 net30:213 net30:215 38.029 $l=0.0820 $w=0.0150 $lvl=10 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2830 $dir=1
R11_261 net30:208 net30:212 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.1800 $urx=0.0915 $ury=0.2010 $dir=1
R11_262 net30:212 net30:214 38.029 $l=0.0820 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.2010 $urx=0.0915 $ury=0.2830 $dir=1
R11_263 net30:204 net30:490 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0360 $dir=1
R11_264 net30:202 net30:488 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0765 $lly=0.0050 $urx=0.0915 $ury=0.0360 $dir=1

*|NET sa 5.52017e-05PF
*|P (sa_1 B 0 0.1890 0.0285) // $llx=0.1890 $lly=0.0285 $urx=0.1890 $ury=0.0285 $lvl=16
*|P (sa B 0 0.1820 0.0215) // $llx=0.1820 $lly=0.0215 $urx=0.1820 $ury=0.0215 $lvl=16
*|I (sa:F51 MM5 SRC B 0 0.1755 0.1905) // $llx=0.1755 $lly=0.1905 $urx=0.1755 $ury=0.1905 $lvl=6
*|I (sa:F36 MM6 SRC B 0 0.1755 0.0465) // $llx=0.1755 $lly=0.0465 $urx=0.1755 $ury=0.0465 $lvl=5
Rxsa sa sa:F4 0.001
Rxsa_1 sa_1 sa:F56 0.001
C5_204 sa:518 vdd:78 8.18087e-19
C5_205 sa:518 vss:79 8.17915e-19
C5_206 sa:518 net30:465 4.53188e-20
C5_207 sa:518 net36:42 2.07388e-19
C5_208 sa:518 net30:47 1.43503e-19
Cg5_209 sa:518 0 4.21429e-18
C5_210 sa:520 vss:79 4.27162e-19
C5_211 sa:520 net36:42 3.57245e-19
C5_212 sa:520 net30:47 2.70865e-20
C5_213 sa:520 vdd:78 5.22486e-19
Cg5_214 sa:520 0 2.47342e-18
C5_215 sa:502 vss:77 1.40442e-18
C5_216 sa:502 vdd:78 5.61484e-19
C5_217 sa:502 net30:454 4.53221e-20
C5_218 sa:502 net36:357 1.57353e-18
C5_219 sa:502 net36:359 1.46174e-20
C5_220 sa:502 net30:44 2.80191e-19
C5_221 sa:502 net30:46 4.12235e-19
C5_222 sa:502 net36:50 1.06497e-19
Cg5_223 sa:502 0 3.13787e-19
C5_224 sa:504 vss:77 7.60989e-19
C5_225 sa:504 vdd:78 2.71502e-19
C5_226 sa:504 net36:357 2.15492e-18
C5_227 sa:504 net36:359 1.09053e-20
C5_228 sa:504 net30:44 1.81391e-19
C5_229 sa:504 net30:46 4.81355e-19
C5_230 sa:504 net36:50 2.83913e-20
Cg5_231 sa:504 0 1.40819e-19
C5_232 sa:61 net36:57 3.87375e-20
C5_233 sa:61 net36:217 2.52572e-21
C5_234 sa:61 net30:60 9.68066e-18
C5_235 sa:61 net36:64 4.09945e-18
C5_236 sa:61 vss:77 6.03498e-21
C5_237 sa:61 net36:42 7.64855e-19
C5_238 sa:61 net30:44 1.12273e-18
C5_239 sa:61 net30:46 4.07009e-19
C5_240 sa:61 net30:47 1.44022e-19
C5_241 sa:61 net36:50 1.2983e-19
Cg5_242 sa:61 0 8.01957e-19
C5_243 sa:49 net30:60 3.10967e-19
C5_244 sa:49 net36:64 6.50788e-20
C5_245 sa:49 net30:465 1.75271e-19
C5_246 sa:49 net36:42 2.96189e-18
C5_247 sa:49 net30:47 1.17362e-18
Cg5_248 sa:49 0 8.40936e-19
C5_249 sa:48 net30:60 1.64717e-19
C5_250 sa:48 net36:64 9.8406e-20
C5_251 sa:48 net30:454 1.57738e-19
C5_252 sa:48 net36:357 1.07508e-19
C5_253 sa:48 net30:44 3.44114e-19
C5_254 sa:48 net30:46 2.15626e-18
Cg5_255 sa:48 0 4.43014e-19
R5_265 sa:524 sa:127 22.5 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.1890 $lly=0.1853 $urx=0.2025 $ury=0.1913 $dir=0
R5_266 sa:524 sa:525 5 $l=0.0015 $w=0.0030 $lvl=6 $llx=0.1995 $lly=0.1905 $urx=0.2025 $ury=0.1920 $dir=1
R5_267 sa:524 sa:523 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.1995 $lly=0.1800 $urx=0.2025 $ury=0.1905 $dir=1
R5_268 sa:525 sa:127 25.9615 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.1890 $lly=0.1913 $urx=0.2025 $ury=0.1965 $dir=0
R5_269 sa:525 sa:526 30 $l=0.0090 $w=0.0030 $lvl=6 $llx=0.1995 $lly=0.1920 $urx=0.2025 $ury=0.2010 $dir=1
R5_270 sa:518 sa:F51 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1755 $lly=0.1800 $urx=0.1890 $ury=0.1853 $dir=0
R5_271 sa:518 sa:127 5.32683 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.1784 $lly=0.1775 $urx=0.1994 $ury=0.1920 $dir=1
R5_272 sa:518 sa:523 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.1890 $lly=0.1800 $urx=0.2025 $ury=0.1853 $dir=0
R5_273 sa:127 sa:520 4.60512 $l=0.0090 $w=0.0210 $lvl=6 $llx=0.1784 $lly=0.1920 $urx=0.1994 $ury=0.2035 $dir=1
R5_274 sa:127 sa:F51 10.1642 $l=0.0135 $w=0.0112 $lvl=6 $llx=0.1755 $lly=0.1853 $urx=0.1890 $ury=0.1965 $dir=0
R5_275 sa:127 sa:126 36.86 $a=0.00015600 $lvl=36 $llx=0.1825 $lly=0.1860 $urx=0.1955 $ury=0.1980
R5_276 sa:520 sa:526 30 $l=0.0135 $w=0.0045 $lvl=6 $llx=0.1890 $lly=0.1964 $urx=0.2025 $ury=0.2009 $dir=0
R5_277 sa:520 sa:F51 30 $l=0.0135 $w=0.0045 $lvl=6 $llx=0.1755 $lly=0.1964 $urx=0.1890 $ury=0.2009 $dir=0
R5_278 sa:508 sa:125 22.5 $l=0.0135 $w=0.0060 $lvl=5 $llx=0.1890 $lly=0.0413 $urx=0.2025 $ury=0.0473 $dir=0
R5_279 sa:508 sa:509 5 $l=0.0015 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.0465 $urx=0.2025 $ury=0.0480 $dir=1
R5_280 sa:508 sa:507 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.0360 $urx=0.2025 $ury=0.0465 $dir=1
R5_281 sa:509 sa:125 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.1890 $lly=0.0473 $urx=0.2025 $ury=0.0525 $dir=0
R5_282 sa:509 sa:510 30 $l=0.0090 $w=0.0030 $lvl=5 $llx=0.1995 $lly=0.0480 $urx=0.2025 $ury=0.0570 $dir=1
R5_283 sa:502 sa:125 5.32683 $l=0.0120 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.0335 $urx=0.1994 $ury=0.0480 $dir=1
R5_284 sa:502 sa:507 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1890 $lly=0.0360 $urx=0.2025 $ury=0.0413 $dir=0
R5_285 sa:502 sa:F36 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.1755 $lly=0.0360 $urx=0.1890 $ury=0.0413 $dir=0
R5_286 sa:125 sa:504 4.60512 $l=0.0090 $w=0.0210 $lvl=5 $llx=0.1784 $lly=0.0480 $urx=0.1994 $ury=0.0595 $dir=1
R5_287 sa:125 sa:F36 10.1642 $l=0.0135 $w=0.0112 $lvl=5 $llx=0.1755 $lly=0.0413 $urx=0.1890 $ury=0.0525 $dir=0
R5_288 sa:125 sa:124 36.86 $a=0.00015600 $lvl=36 $llx=0.1825 $lly=0.0420 $urx=0.1955 $ury=0.0540
R5_289 sa:504 sa:F36 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.1755 $lly=0.0524 $urx=0.1890 $ury=0.0569 $dir=0
R5_290 sa:504 sa:510 30 $l=0.0135 $w=0.0045 $lvl=5 $llx=0.1890 $lly=0.0524 $urx=0.2025 $ury=0.0569 $dir=0
R5_291 sa:F56 sa:63 0.001 $l=0 $w=10.0000 $lvl=15
R5_292 sa:F56 sa:F4 3.06251 $l=0.0070 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.0215 $urx=0.1960 $ury=0.0285 $dir=1
R5_293 sa:F56 sa:162 8.53127 $l=0.0195 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.0285 $urx=0.1960 $ury=0.0480 $dir=1
R5_294 sa:61 sa:F4 4.15626 $l=0.0095 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.0120 $urx=0.1960 $ury=0.0215 $dir=1
R5_295 sa:F4 sa:62 0.001 $l=0 $w=10.0000 $lvl=15
R5_296 sa:162 sa:164 63.0001 $l=0.1440 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.0480 $urx=0.1960 $ury=0.1920 $dir=1
R5_297 sa:162 sa:124 54.9899 $a=0.00016800 $lvl=37 $llx=0.1820 $lly=0.0420 $urx=0.1960 $ury=0.0540
R5_298 sa:164 sa:529 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.1820 $lly=0.1920 $urx=0.1960 $ury=0.2020 $dir=1
R5_299 sa:164 sa:126 54.9899 $a=0.00016800 $lvl=37 $llx=0.1820 $lly=0.1860 $urx=0.1960 $ury=0.1980
R5_300 sa:126 sa:49 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1765 $lly=0.1860 $urx=0.1890 $ury=0.1980 $dir=0
R5_301 sa:126 sa:528 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.1890 $lly=0.1860 $urx=0.2015 $ury=0.1980 $dir=0
R5_302 sa:124 sa:48 9.01539 $l=0.0145 $w=0.0120 $lvl=13 $llx=0.1745 $lly=0.0420 $urx=0.1890 $ury=0.0540 $dir=0
R5_303 sa:124 sa:527 9.01539 $l=0.0145 $w=0.0120 $lvl=13 $llx=0.1890 $lly=0.0420 $urx=0.2035 $ury=0.0540 $dir=0

*|NET net4 5.15098e-05PF
*|I (net4:F50 MM1 DRN B 0 0.3285 0.1905) // $llx=0.3285 $lly=0.1905 $urx=0.3285 $ury=0.1905 $lvl=6
*|I (net4:F32 MM8 DRN B 0 0.3285 0.0465) // $llx=0.3285 $lly=0.0465 $urx=0.3285 $ury=0.0465 $lvl=5
*|I (net4:F33 MM0 SRC B 0 0.2595 0.0465) // $llx=0.2595 $lly=0.0465 $urx=0.2595 $ury=0.0465 $lvl=5
C12_256 net4:567 vdd:430 1.05596e-20
C12_257 net4:567 vdd:78 6.05682e-19
C12_258 net4:567 vss:79 5.51464e-19
Cg12_259 net4:567 0 3.81591e-19
C12_260 net4:565 vss:79 1.02234e-18
C12_261 net4:565 vdd:78 4.30005e-19
Cg12_262 net4:565 0 2.52571e-18
C12_263 net4:553 net30:477 3.93426e-20
C12_264 net4:553 vss:77 9.62768e-19
C12_265 net4:553 vdd:78 4.27305e-19
C12_266 net4:553 vss:398 3.28935e-20
C12_267 net4:553 net30:44 2.38321e-19
Cg12_268 net4:553 0 3.28964e-19
C12_269 net4:551 net30:44 1.39621e-19
C12_270 net4:551 vdd:78 4.98331e-19
C12_271 net4:551 vss:77 9.5018e-19
Cg12_272 net4:551 0 1.61776e-19
C12_273 net4:540 vss:77 8.45954e-19
C12_274 net4:540 vdd:78 4.33616e-19
C12_275 net4:540 net36:359 6.44457e-22
C12_276 net4:540 net30:44 2.33294e-19
Cg12_277 net4:540 0 7.72135e-19
C12_278 net4:538 net36:359 1.18867e-20
C12_279 net4:538 net30:44 1.66815e-19
C12_280 net4:538 vdd:78 5.54817e-19
C12_281 net4:538 vss:77 1.37776e-18
Cg12_282 net4:538 0 1.17008e-18
C12_283 net4:66 net30:60 3.50344e-21
C12_284 net4:66 net36:64 6.53815e-19
C12_285 net4:66 net36:42 1.48305e-19
C12_286 net4:66 net30:44 9.62561e-19
Cg12_287 net4:66 0 2.67845e-18
C12_288 net4:53 net36:64 6.20066e-20
Cg12_289 net4:53 0 1.22637e-18
C12_290 net4:51 net36:64 1.3319e-19
C12_291 net4:51 net36:359 9.71742e-20
C12_292 net4:51 net30:44 5.38652e-18
C12_293 net4:51 net30:46 3.66842e-21
C12_294 net4:51 net36:50 1.37168e-18
Cg12_295 net4:51 0 7.95259e-20
R12_304 net4:567 net4:F50 30 $l=0.0135 $w=0.0045 $lvl=6 $llx=0.3150 $lly=0.1964 $urx=0.3285 $ury=0.2009 $dir=0
R12_305 net4:567 net4:135 4.60512 $l=0.0090 $w=0.0210 $lvl=6 $llx=0.3044 $lly=0.1920 $urx=0.3254 $ury=0.2035 $dir=1
R12_306 net4:567 net4:562 30 $l=0.0135 $w=0.0045 $lvl=6 $llx=0.3015 $lly=0.1964 $urx=0.3150 $ury=0.2009 $dir=0
R12_307 net4:565 net4:135 5.32683 $l=0.0120 $w=0.0210 $lvl=6 $llx=0.3044 $lly=0.1775 $urx=0.3254 $ury=0.1920 $dir=1
R12_308 net4:565 net4:F50 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.3150 $lly=0.1800 $urx=0.3285 $ury=0.1853 $dir=0
R12_309 net4:565 net4:559 25.4717 $l=0.0135 $w=0.0053 $lvl=6 $llx=0.3015 $lly=0.1800 $urx=0.3150 $ury=0.1853 $dir=0
R12_310 net4:135 net4:560 22.3333 $l=0.0135 $w=0.0060 $lvl=6 $llx=0.3015 $lly=0.1853 $urx=0.3150 $ury=0.1913 $dir=0
R12_311 net4:135 net4:561 18.6538 $l=0.0135 $w=0.0052 $lvl=6 $llx=0.3015 $lly=0.1913 $urx=0.3150 $ury=0.1965 $dir=0
R12_312 net4:135 net4:F50 12.0536 $l=0.0135 $w=0.0112 $lvl=6 $llx=0.3150 $lly=0.1853 $urx=0.3285 $ury=0.1965 $dir=0
R12_313 net4:135 net4:134 36.86 $a=0.00015600 $lvl=36 $llx=0.3085 $lly=0.1860 $urx=0.3215 $ury=0.1980
R12_314 net4:561 net4:560 5 $l=0.0015 $w=0.0030 $lvl=6 $llx=0.3015 $lly=0.1905 $urx=0.3045 $ury=0.1920 $dir=1
R12_315 net4:561 net4:562 30 $l=0.0090 $w=0.0030 $lvl=6 $llx=0.3015 $lly=0.1920 $urx=0.3045 $ury=0.2010 $dir=1
R12_316 net4:560 net4:559 35 $l=0.0105 $w=0.0030 $lvl=6 $llx=0.3015 $lly=0.1800 $urx=0.3045 $ury=0.1905 $dir=1
R12_317 net4:553 net4:549 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.3015 $lly=0.0518 $urx=0.3150 $ury=0.0570 $dir=0
R12_318 net4:553 net4:554 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.0465 $urx=0.3254 $ury=0.0570 $dir=1
R12_319 net4:553 net4:133 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.3075 $lly=0.0570 $urx=0.3225 $ury=0.0720 $dir=1
R12_320 net4:553 net4:F32 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.3150 $lly=0.0518 $urx=0.3285 $ury=0.0570 $dir=0
R12_321 net4:554 net4:551 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.3044 $lly=0.0335 $urx=0.3254 $ury=0.0465 $dir=1
R12_322 net4:554 net4:548 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.3015 $lly=0.0413 $urx=0.3150 $ury=0.0517 $dir=0
R12_323 net4:554 net4:F32 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.3150 $lly=0.0413 $urx=0.3285 $ury=0.0517 $dir=0
R12_324 net4:551 net4:F32 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.3150 $lly=0.0360 $urx=0.3285 $ury=0.0413 $dir=0
R12_325 net4:551 net4:547 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.3015 $lly=0.0360 $urx=0.3150 $ury=0.0413 $dir=0
R12_326 net4:548 net4:549 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.3015 $lly=0.0465 $urx=0.3045 $ury=0.0570 $dir=1
R12_327 net4:548 net4:547 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.3015 $lly=0.0360 $urx=0.3045 $ury=0.0465 $dir=1
R12_328 net4:133 net4:132 36.86 $a=0.00015600 $lvl=36 $llx=0.3085 $lly=0.0660 $urx=0.3215 $ury=0.0780
R12_329 net4:133 net4:574 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.3075 $lly=0.0720 $urx=0.3225 $ury=0.0780 $dir=1
R12_330 net4:541 net4:543 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2730 $lly=0.0413 $urx=0.2865 $ury=0.0517 $dir=0
R12_331 net4:541 net4:540 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.0465 $urx=0.2834 $ury=0.0570 $dir=1
R12_332 net4:541 net4:538 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.2624 $lly=0.0335 $urx=0.2834 $ury=0.0465 $dir=1
R12_333 net4:541 net4:F33 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.2595 $lly=0.0413 $urx=0.2730 $ury=0.0517 $dir=0
R12_334 net4:543 net4:544 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2835 $lly=0.0465 $urx=0.2865 $ury=0.0570 $dir=1
R12_335 net4:543 net4:542 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.2835 $lly=0.0360 $urx=0.2865 $ury=0.0465 $dir=1
R12_336 net4:540 net4:544 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2730 $lly=0.0518 $urx=0.2865 $ury=0.0570 $dir=0
R12_337 net4:540 net4:131 12.5 $l=0.0150 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.0570 $urx=0.2805 $ury=0.0720 $dir=1
R12_338 net4:540 net4:F33 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.2595 $lly=0.0518 $urx=0.2730 $ury=0.0570 $dir=0
R12_339 net4:538 net4:542 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2730 $lly=0.0360 $urx=0.2865 $ury=0.0413 $dir=0
R12_340 net4:538 net4:F33 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.2595 $lly=0.0360 $urx=0.2730 $ury=0.0413 $dir=0
R12_341 net4:131 net4:130 36.86 $a=0.00015600 $lvl=36 $llx=0.2665 $lly=0.0660 $urx=0.2795 $ury=0.0780
R12_342 net4:131 net4:573 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.2655 $lly=0.0720 $urx=0.2805 $ury=0.0780 $dir=1
R12_343 net4:172 net4:174 52.5001 $l=0.1200 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.0720 $urx=0.3220 $ury=0.1920 $dir=1
R12_344 net4:172 net4:66 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.0620 $urx=0.3220 $ury=0.0720 $dir=1
R12_345 net4:172 net4:132 54.9899 $a=0.00016800 $lvl=37 $llx=0.3080 $lly=0.0660 $urx=0.3220 $ury=0.0780
R12_346 net4:174 net4:577 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.3080 $lly=0.1920 $urx=0.3220 $ury=0.2020 $dir=1
R12_347 net4:174 net4:134 54.9899 $a=0.00016800 $lvl=37 $llx=0.3080 $lly=0.1860 $urx=0.3220 $ury=0.1980
R12_348 net4:134 net4:53 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3025 $lly=0.1860 $urx=0.3150 $ury=0.1980 $dir=0
R12_349 net4:134 net4:576 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3150 $lly=0.1860 $urx=0.3275 $ury=0.1980 $dir=0
R12_350 net4:132 net4:575 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.3150 $lly=0.0660 $urx=0.3275 $ury=0.0780 $dir=0
R12_351 net4:132 net4:130 26.1136 $l=0.0420 $w=0.0120 $lvl=13 $llx=0.2730 $lly=0.0660 $urx=0.3150 $ury=0.0780 $dir=0
R12_352 net4:130 net4:51 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.2605 $lly=0.0660 $urx=0.2730 $ury=0.0780 $dir=0

*|NET wd 0.000135074PF
*|I (wd:F49 MM1 GATE I 3.15e-19 0.3360 0.1905) // $llx=0.3360 $lly=0.1905 $urx=0.3360 $ury=0.1905 $lvl=9
*|I (wd:F31 MM8 GATE I 3.15e-19 0.3360 0.0465) // $llx=0.3360 $lly=0.0465 $urx=0.3360 $ury=0.0465 $lvl=8
*|P (wd_1 B 0 0.2940 0.0215) // $llx=0.2940 $lly=0.0215 $urx=0.2940 $ury=0.0215 $lvl=20
*|P (wd B 0 0.2870 0.0145) // $llx=0.2870 $lly=0.0145 $urx=0.2870 $ury=0.0145 $lvl=20
*|I (wd:F18 MM2 SRC B 0 0.4275 0.0465) // $llx=0.4275 $lly=0.0465 $urx=0.4275 $ury=0.0465 $lvl=5
Rxwd wd wd:F8 0.001
Rxwd_1 wd_1 wd:F62 0.001
C1_296 wd:590 net30:477 1.56076e-19
C1_297 wd:590 vss:79 1.49664e-19
C1_298 wd:590 vdd:78 2.17914e-18
C1_299 wd:590 vss:77 1.32028e-18
Cg1_300 wd:590 0 4.49436e-18
C1_301 wd:588 net30:477 1.11397e-19
C1_302 wd:588 vss:79 6.91431e-19
C1_303 wd:588 vdd:78 2.61364e-18
C1_304 wd:588 vss:77 4.97888e-18
Cg1_305 wd:588 0 1.93662e-18
C1_306 wd:268 net4:567 1.57943e-18
C1_307 wd:268 net4:53 9.74836e-19
C1_308 wd:268 vdd:78 3.09717e-19
C1_309 wd:74 vss:400 4.75267e-20
C1_310 wd:74 net4:66 1.00992e-18
C1_311 wd:74 vss:77 1.61724e-20
Cg1_312 wd:74 0 6.16417e-18
C1_313 wd:65 net4:538 1.32883e-19
C1_314 wd:65 net4:540 1.63737e-19
C1_315 wd:65 net4:66 5.45727e-18
C1_316 wd:65 vss:400 1.29145e-20
C1_317 wd:65 net30:44 7.2939e-19
C1_318 wd:65 net4:51 1.12422e-18
Cg1_319 wd:65 0 2.55701e-18
C1_320 wd:73 net4:538 4.42036e-21
C1_321 wd:73 net4:540 5.84557e-22
C1_322 wd:73 net4:66 6.86187e-19
C1_323 wd:73 net4:551 1.22835e-20
C1_324 wd:73 net4:553 1.88857e-21
C1_325 wd:73 net30:44 2.29498e-20
C1_326 wd:73 net4:51 1.05656e-19
Cg1_327 wd:73 0 1.17798e-18
C1_328 wd:52 net4:53 7.32643e-20
C1_329 wd:52 net30:477 2.62471e-19
C1_330 wd:52 vdd:430 7.41967e-20
C1_331 wd:52 vdd:432 6.59129e-20
C1_332 wd:52 net4:540 4.14929e-20
C1_333 wd:52 net4:66 1.02542e-18
C1_334 wd:52 net4:553 3.49113e-20
C1_335 wd:52 vss:398 6.56259e-20
C1_336 wd:52 vss:400 6.44955e-20
C1_337 wd:52 net4:565 1.24457e-19
C1_338 wd:52 net4:567 3.33498e-20
C1_339 wd:52 net30:44 1.12007e-17
C1_340 wd:52 net30:475 1.56519e-19
C1_341 wd:52 net4:51 1.60324e-19
C1_342 wd:262 net4:553 1.59424e-18
C1_343 wd:262 net30:44 1.23919e-19
C1_344 wd:262 vdd:78 2.16156e-19
C1_345 wd:262 vss:77 4.26933e-34
C1_346 wd:265 net30:477 2.73138e-18
C1_347 wd:265 vdd:432 3.1468e-18
C1_348 wd:265 net4:540 4.85689e-21
C1_349 wd:265 net4:553 2.42299e-18
C1_350 wd:265 vss:77 1.35225e-19
C1_351 wd:265 vdd:78 5.57928e-18
C1_352 wd:265 net4:567 3.59322e-19
C1_353 wd:265 net30:44 1.95462e-18
C1_354 wd:265 net30:208 2.24007e-24
C1_355 wd:265 net4:51 7.78431e-19
Cg1_356 wd:265 0 4.50487e-18
C1_357 wd:271 net30:60 1.84071e-20
C1_358 wd:271 net4:66 4.26505e-20
C1_359 wd:271 vdd:78 3.85305e-19
C1_360 wd:271 vss:79 6.36628e-18
C1_361 wd:271 net4:567 3.59322e-19
C1_362 wd:271 net30:465 1.02357e-20
C1_363 wd:271 net30:47 2.98971e-20
Cg1_364 wd:271 0 5.03583e-18
C1_365 wd:259 vss:400 3.27371e-18
C1_366 wd:259 vss:77 1.83279e-18
C1_367 wd:259 net4:553 3.84055e-19
Cg1_368 wd:259 0 7.67372e-19
R1_353 wd:591 wd:593 12.7619 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.4410 $lly=0.0413 $urx=0.4545 $ury=0.0517 $dir=0
R1_354 wd:591 wd:590 5 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.4304 $lly=0.0465 $urx=0.4514 $ury=0.0570 $dir=1
R1_355 wd:591 wd:588 5.32683 $l=0.0105 $w=0.0210 $lvl=5 $llx=0.4304 $lly=0.0335 $urx=0.4514 $ury=0.0465 $dir=1
R1_356 wd:591 wd:F18 12.8571 $l=0.0135 $w=0.0105 $lvl=5 $llx=0.4275 $lly=0.0413 $urx=0.4410 $ury=0.0517 $dir=0
R1_357 wd:593 wd:594 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.4515 $lly=0.0465 $urx=0.4545 $ury=0.0570 $dir=1
R1_358 wd:593 wd:592 35 $l=0.0105 $w=0.0030 $lvl=5 $llx=0.4515 $lly=0.0360 $urx=0.4545 $ury=0.0465 $dir=1
R1_359 wd:590 wd:139 52.5 $l=0.0630 $w=0.0150 $lvl=12 $llx=0.4335 $lly=0.0570 $urx=0.4485 $ury=0.1200 $dir=1
R1_360 wd:590 wd:594 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.4410 $lly=0.0518 $urx=0.4545 $ury=0.0570 $dir=0
R1_361 wd:590 wd:F18 25.9615 $l=0.0135 $w=0.0052 $lvl=5 $llx=0.4275 $lly=0.0518 $urx=0.4410 $ury=0.0570 $dir=0
R1_362 wd:588 wd:592 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.4410 $lly=0.0360 $urx=0.4545 $ury=0.0413 $dir=0
R1_363 wd:588 wd:F18 25.4717 $l=0.0135 $w=0.0053 $lvl=5 $llx=0.4275 $lly=0.0360 $urx=0.4410 $ury=0.0413 $dir=0
R1_364 wd:139 wd:138 36.86 $a=0.00015600 $lvl=36 $llx=0.4345 $lly=0.1140 $urx=0.4475 $ury=0.1260
R1_365 wd:139 wd:595 5 $l=0.0060 $w=0.0150 $lvl=12 $llx=0.4335 $lly=0.1200 $urx=0.4485 $ury=0.1260 $dir=1
R1_366 wd:F49 wd:268 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.3285 $lly=0.1905 $urx=0.3435 $ury=0.2010 $dir=1
R1_367 wd:F49 wd:267 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.3285 $lly=0.1800 $urx=0.3435 $ury=0.1905 $dir=1
R1_368 wd:268 wd:267 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.6640 $lly=0.1800 $urx=25.3360 $ury=0.2010
R1_369 wd:268 wd:273 38.029 $l=0.0820 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.2010 $urx=0.3435 $ury=0.2830 $dir=1
R1_370 wd:F31 wd:260 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.3285 $lly=0.0360 $urx=0.3435 $ury=0.0465 $dir=1
R1_371 wd:F31 wd:262 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.3285 $lly=0.0465 $urx=0.3435 $ury=0.0570 $dir=1
R1_372 wd:260 wd:262 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.6640 $lly=0.0360 $urx=25.3360 $ury=0.0570
R1_373 wd:260 wd:601 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.0050 $urx=0.3435 $ury=0.0360 $dir=1
R1_374 wd:F62 wd:76 0.001 $l=0 $w=10.0000 $lvl=19
R1_375 wd:F62 wd:F8 3.06251 $l=0.0070 $w=0.0140 $lvl=19 $llx=0.2870 $lly=0.0145 $urx=0.3010 $ury=0.0215 $dir=1
R1_376 wd:F62 wd:182 11.5938 $l=0.0265 $w=0.0140 $lvl=19 $llx=0.2870 $lly=0.0215 $urx=0.3010 $ury=0.0480 $dir=1
R1_377 wd:F8 wd:74 4.15626 $l=0.0095 $w=0.0140 $lvl=19 $llx=0.2870 $lly=0.0050 $urx=0.3010 $ury=0.0145 $dir=1
R1_378 wd:F8 wd:75 0.001 $l=0 $w=10.0000 $lvl=19
R1_379 wd:182 wd:183 47.1342 $a=0.00019600 $lvl=39 $llx=0.2870 $lly=0.0410 $urx=0.3010 $ury=0.0550
R1_380 wd:182 wd:599 61.2501 $l=0.1400 $w=0.0140 $lvl=19 $llx=0.2870 $lly=0.0480 $urx=0.3010 $ury=0.1880 $dir=1
R1_381 wd:183 wd:598 9.0598 $l=0.0170 $w=0.0140 $lvl=17 $llx=0.2940 $lly=0.0410 $urx=0.3110 $ury=0.0550 $dir=0
R1_382 wd:183 wd:180 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.2870 $lly=0.0410 $urx=0.2940 $ury=0.0550 $dir=0
R1_383 wd:180 wd:181 47.1342 $a=0.00019600 $lvl=38 $llx=0.2800 $lly=0.0410 $urx=0.2940 $ury=0.0550
R1_384 wd:180 wd:73 12.2574 $l=0.0230 $w=0.0140 $lvl=17 $llx=0.2640 $lly=0.0410 $urx=0.2870 $ury=0.0550 $dir=0
R1_385 wd:181 wd:65 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.2800 $lly=0.0370 $urx=0.2940 $ury=0.0480 $dir=1
R1_386 wd:181 wd:170 31.5001 $l=0.0720 $w=0.0140 $lvl=15 $llx=0.2800 $lly=0.0480 $urx=0.2940 $ury=0.1200 $dir=1
R1_387 wd:170 wd:171 54.9899 $a=0.00016800 $lvl=37 $llx=0.2800 $lly=0.1140 $urx=0.2940 $ury=0.1260
R1_388 wd:170 wd:597 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.2800 $lly=0.1200 $urx=0.2940 $ury=0.1300 $dir=1
R1_389 wd:171 wd:52 16.4764 $l=0.0265 $w=0.0120 $lvl=13 $llx=0.2605 $lly=0.1140 $urx=0.2870 $ury=0.1260 $dir=0
R1_390 wd:171 wd:108 30.4658 $l=0.0490 $w=0.0120 $lvl=13 $llx=0.2870 $lly=0.1140 $urx=0.3360 $ury=0.1260 $dir=0
R1_391 wd:138 wd:596 7.77189 $l=0.0125 $w=0.0120 $lvl=13 $llx=0.4410 $lly=0.1140 $urx=0.4535 $ury=0.1260 $dir=0
R1_392 wd:138 wd:108 65.2839 $l=0.1050 $w=0.0120 $lvl=13 $llx=0.3360 $lly=0.1140 $urx=0.4410 $ury=0.1260 $dir=0
R1_393 wd:108 wd:109 31.94 $a=0.00018000 $lvl=35 $llx=0.3285 $lly=0.1140 $urx=0.3435 $ury=0.1260
R1_394 wd:109 wd:263 29.2174 $l=0.0630 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.0570 $urx=0.3435 $ury=0.1200 $dir=1
R1_395 wd:109 wd:262 29.2174 $l=0.0630 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.0570 $urx=0.3435 $ury=0.1200 $dir=1
R1_396 wd:109 wd:264 29.2174 $l=0.0630 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.0570 $urx=0.3435 $ury=0.1200 $dir=1
R1_397 wd:109 wd:267 27.8261 $l=0.0600 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.1200 $urx=0.3435 $ury=0.1800 $dir=1
R1_398 wd:109 wd:266 27.8261 $l=0.0600 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.1200 $urx=0.3435 $ury=0.1800 $dir=1
R1_399 wd:109 wd:265 27.8261 $l=0.0600 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.1200 $urx=0.3435 $ury=0.1800 $dir=1
R1_400 wd:263 wd:259 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.0360 $urx=0.3435 $ury=0.0570 $dir=1
R1_401 wd:264 wd:261 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.0360 $urx=0.3435 $ury=0.0570 $dir=1
R1_402 wd:266 wd:270 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.1800 $urx=0.3435 $ury=0.2010 $dir=1
R1_403 wd:270 wd:272 38.029 $l=0.0820 $w=0.0150 $lvl=10 $llx=0.3285 $lly=0.2010 $urx=0.3435 $ury=0.2830 $dir=1
R1_404 wd:265 wd:269 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.1800 $urx=0.3435 $ury=0.2010 $dir=1
R1_405 wd:269 wd:271 38.029 $l=0.0820 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.2010 $urx=0.3435 $ury=0.2830 $dir=1
R1_406 wd:261 wd:602 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.3285 $lly=0.0050 $urx=0.3435 $ury=0.0360 $dir=1
R1_407 wd:259 wd:600 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.3285 $lly=0.0050 $urx=0.3435 $ury=0.0360 $dir=1

*|NET wrena 9.95238e-05PF
*|I (wrena:F37 MM6 GATE I 3.15e-19 0.1680 0.0465) // $llx=0.1680 $lly=0.0465 $urx=0.1680 $ury=0.0465 $lvl=8
*|I (wrena:F46 MM11 GATE I 3.15e-19 0.0420 0.0465) // $llx=0.0420 $lly=0.0465 $urx=0.0420 $ury=0.0465 $lvl=8
*|P (wrena_1 B 0 0.1460 0.0240) // $llx=0.1460 $lly=0.0240 $urx=0.1460 $ury=0.0240 $lvl=18
*|P (wrena B 0 0.1390 0.0170) // $llx=0.1390 $lly=0.0170 $urx=0.1390 $ury=0.0170 $lvl=18
Rxwrena wrena wrena:F9 0.001
Rxwrena_1 wrena_1 wrena:F63 0.001
C2_369 wrena:235 net30:454 1.43434e-18
C2_370 wrena:235 sa:48 7.05222e-19
C2_371 wrena:235 net30:46 1.55985e-19
C2_372 wrena:235 net30:44 6.90396e-20
C2_373 wrena:235 vss:77 4.26933e-34
C2_374 wrena:187 san:297 1.50412e-18
C2_375 wrena:187 net36:41 1.32049e-19
C2_376 wrena:187 san:37 9.03863e-19
C2_377 wrena:67 san:54 1.18064e-18
C2_378 wrena:67 net36:57 5.617e-19
C2_379 wrena:67 net30:60 5.5617e-19
C2_380 wrena:67 sa:61 1.39629e-18
C2_381 wrena:67 net36:41 6.30685e-20
C2_382 wrena:67 net30:44 5.91456e-20
C2_383 wrena:67 net30:46 8.66777e-20
Cg2_384 wrena:67 0 3.74759e-18
C2_385 wrena:58 san:54 3.74888e-19
C2_386 wrena:58 net36:217 2.17087e-21
C2_387 wrena:58 sa:61 3.31121e-19
C2_388 wrena:58 vss:389 3.55068e-21
C2_389 wrena:58 vss:77 1.37404e-21
C2_390 wrena:58 san:37 3.60454e-20
C2_391 wrena:58 net36:41 1.07321e-19
C2_392 wrena:58 net30:202 2.83494e-21
C2_393 wrena:58 net30:44 1.25982e-19
C2_394 wrena:58 sa:48 2.52386e-20
Cg2_395 wrena:58 0 5.0271e-19
C2_396 wrena:39 san:54 9.43678e-19
C2_397 wrena:39 net36:57 6.25641e-20
C2_398 wrena:39 net36:217 1.28151e-18
C2_399 wrena:39 net30:60 1.70751e-19
C2_400 wrena:39 net36:220 2.50718e-19
C2_401 wrena:39 sa:61 5.9221e-19
C2_402 wrena:39 net36:334 1.83379e-19
C2_403 wrena:39 vss:387 4.49512e-19
C2_404 wrena:39 net36:336 4.76062e-19
C2_405 wrena:39 vss:389 1.78518e-18
C2_406 wrena:39 sa:502 2.59733e-19
C2_407 wrena:39 sa:504 3.28285e-19
C2_408 wrena:39 net30:452 4.12424e-19
C2_409 wrena:39 san:295 2.57086e-19
C2_410 wrena:39 net30:454 4.84031e-19
C2_411 wrena:39 san:297 3.86454e-19
C2_412 wrena:39 san:37 2.88471e-18
C2_413 wrena:39 san:38 3.29465e-22
C2_414 wrena:39 net36:41 9.67982e-19
C2_415 wrena:39 net36:42 1.44682e-23
C2_416 wrena:39 net30:202 1.26842e-18
C2_417 wrena:39 net30:44 4.16961e-19
C2_418 wrena:39 net30:46 1.01874e-18
C2_419 wrena:39 net30:205 2.36294e-19
C2_420 wrena:39 sa:48 2.17867e-18
C2_421 wrena:232 sa:48 7.62104e-36
C2_422 wrena:232 net30:454 3.42031e-19
C2_423 wrena:232 vss:77 1.79765e-18
C2_424 wrena:232 vss:389 1.06441e-20
C2_425 wrena:232 sa:61 4.10651e-21
C2_426 wrena:232 net36:217 3.26876e-18
Cg2_427 wrena:232 0 6.77765e-19
C2_428 wrena:238 net30:60 7.10437e-20
C2_429 wrena:238 net36:223 9.4993e-18
C2_430 wrena:238 vss:77 1.40325e-19
C2_431 wrena:238 vdd:78 2.81471e-18
C2_432 wrena:238 net30:454 2.34877e-18
C2_433 wrena:238 net36:359 8.31863e-19
C2_434 wrena:238 net30:44 1.7984e-18
C2_435 wrena:238 net30:46 8.90311e-19
C2_436 wrena:238 sa:48 9.72477e-20
C2_437 wrena:238 net30:208 2.05535e-20
C2_438 wrena:238 net36:50 1.0232e-19
Cg2_439 wrena:238 0 2.41583e-18
C2_440 wrena:184 vss:77 1.90861e-18
C2_441 wrena:184 net30:202 3.27384e-18
C2_442 wrena:184 san:54 7.12966e-21
C2_443 wrena:184 san:297 3.39027e-19
C2_444 wrena:184 vss:389 1.06441e-20
Cg2_445 wrena:184 0 1.28132e-18
C2_446 wrena:190 san:54 1.4659e-19
C2_447 wrena:190 net36:57 1.57139e-19
C2_448 wrena:190 net36:223 7.02651e-20
C2_449 wrena:190 net36:336 1.67472e-18
C2_450 wrena:190 vss:77 1.97672e-19
C2_451 wrena:190 vdd:78 3.20874e-18
C2_452 wrena:190 san:297 3.39022e-19
C2_453 wrena:190 san:37 1.15508e-19
C2_454 wrena:190 net36:41 9.98498e-19
C2_455 wrena:190 net36:42 1.13347e-19
C2_456 wrena:190 net30:44 5.49048e-19
C2_457 wrena:190 net30:208 9.72814e-18
Cg2_458 wrena:190 0 3.7362e-18
R2_408 wrena:F37 wrena:235 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.0465 $urx=0.1755 $ury=0.0570 $dir=1
R2_409 wrena:F37 wrena:234 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.1605 $lly=0.0360 $urx=0.1755 $ury=0.0465 $dir=1
R2_410 wrena:235 wrena:234 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.8320 $lly=0.0360 $urx=25.1680 $ury=0.0570
R2_411 wrena:235 wrena:240 38.029 $l=0.0820 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0570 $urx=0.1755 $ury=0.1390 $dir=1
R2_412 wrena:F46 wrena:187 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0465 $urx=0.0495 $ury=0.0570 $dir=1
R2_413 wrena:F46 wrena:186 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.0345 $lly=0.0360 $urx=0.0495 $ury=0.0465 $dir=1
R2_414 wrena:187 wrena:186 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.9580 $lly=0.0360 $urx=25.0420 $ury=0.0570
R2_415 wrena:187 wrena:192 38.029 $l=0.0820 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.1390 $dir=1
R2_416 wrena:F63 wrena:609 23.4489 $l=0.0440 $w=0.0140 $lvl=17 $llx=0.1460 $lly=0.0170 $urx=0.1900 $ury=0.0310 $dir=0
R2_417 wrena:F63 wrena:72 0.001 $l=0 $w=10.0000 $lvl=17
R2_418 wrena:F63 wrena:F9 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.1390 $lly=0.0170 $urx=0.1460 $ury=0.0310 $dir=0
R2_419 wrena:F9 wrena:176 19.1855 $l=0.0360 $w=0.0140 $lvl=17 $llx=0.1030 $lly=0.0170 $urx=0.1390 $ury=0.0310 $dir=0
R2_420 wrena:F9 wrena:70 0.001 $l=0 $w=10.0000 $lvl=17
R2_421 wrena:176 wrena:67 38.9039 $l=0.0730 $w=0.0140 $lvl=17 $llx=0.0300 $lly=0.0170 $urx=0.1030 $ury=0.0310 $dir=0
R2_422 wrena:176 wrena:150 47.1342 $a=0.00019600 $lvl=38 $llx=0.0960 $lly=0.0170 $urx=0.1100 $ury=0.0310
R2_423 wrena:150 wrena:151 54.9899 $a=0.00016800 $lvl=37 $llx=0.0960 $lly=0.0180 $urx=0.1100 $ury=0.0300
R2_424 wrena:150 wrena:58 7.21876 $l=0.0165 $w=0.0140 $lvl=15 $llx=0.0960 $lly=0.0075 $urx=0.1100 $ury=0.0240 $dir=1
R2_425 wrena:150 wrena:608 6.34376 $l=0.0145 $w=0.0140 $lvl=15 $llx=0.0960 $lly=0.0240 $urx=0.1100 $ury=0.0385 $dir=1
R2_426 wrena:151 wrena:102 40.4138 $l=0.0650 $w=0.0120 $lvl=13 $llx=0.1030 $lly=0.0180 $urx=0.1680 $ury=0.0300 $dir=0
R2_427 wrena:151 wrena:94 37.9268 $l=0.0610 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.0180 $urx=0.1030 $ury=0.0300 $dir=0
R2_428 wrena:102 wrena:103 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.0180 $urx=0.1755 $ury=0.0300
R2_429 wrena:102 wrena:607 11.5024 $l=0.0185 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.0180 $urx=0.1865 $ury=0.0300 $dir=0
R2_430 wrena:103 wrena:613 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0240 $dir=1
R2_431 wrena:103 wrena:614 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0240 $dir=1
R2_432 wrena:103 wrena:615 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0050 $urx=0.1755 $ury=0.0240 $dir=1
R2_433 wrena:103 wrena:234 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.0240 $urx=0.1755 $ury=0.0360 $dir=1
R2_434 wrena:103 wrena:232 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0240 $urx=0.1755 $ury=0.0360 $dir=1
R2_435 wrena:103 wrena:233 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0240 $urx=0.1755 $ury=0.0360 $dir=1
R2_436 wrena:94 wrena:95 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.0180 $urx=0.0495 $ury=0.0300
R2_437 wrena:94 wrena:39 12.435 $l=0.0200 $w=0.0120 $lvl=13 $llx=0.0220 $lly=0.0180 $urx=0.0420 $ury=0.0300 $dir=0
R2_438 wrena:95 wrena:610 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0240 $dir=1
R2_439 wrena:95 wrena:611 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0240 $dir=1
R2_440 wrena:95 wrena:612 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0050 $urx=0.0495 $ury=0.0240 $dir=1
R2_441 wrena:95 wrena:186 5.56522 $l=0.0120 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.0240 $urx=0.0495 $ury=0.0360 $dir=1
R2_442 wrena:95 wrena:184 5.56522 $l=0.0120 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0240 $urx=0.0495 $ury=0.0360 $dir=1
R2_443 wrena:95 wrena:185 5.56522 $l=0.0120 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0240 $urx=0.0495 $ury=0.0360 $dir=1
R2_444 wrena:232 wrena:237 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0360 $urx=0.1755 $ury=0.0570 $dir=1
R2_445 wrena:237 wrena:238 38.029 $l=0.0820 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.0570 $urx=0.1755 $ury=0.1390 $dir=1
R2_446 wrena:233 wrena:236 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0360 $urx=0.1755 $ury=0.0570 $dir=1
R2_447 wrena:236 wrena:239 38.029 $l=0.0820 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.0570 $urx=0.1755 $ury=0.1390 $dir=1
R2_448 wrena:184 wrena:189 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0360 $urx=0.0495 $ury=0.0570 $dir=1
R2_449 wrena:189 wrena:190 38.029 $l=0.0820 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.1390 $dir=1
R2_450 wrena:185 wrena:188 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0360 $urx=0.0495 $ury=0.0570 $dir=1
R2_451 wrena:188 wrena:191 38.029 $l=0.0820 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.0570 $urx=0.0495 $ury=0.1390 $dir=1

*|NET wrenan 0.000225282PF
*|I (wrenan:F19 MM2 GATE I 3.15e-19 0.4200 0.0465) // $llx=0.4200 $lly=0.0465 $urx=0.4200 $ury=0.0465 $lvl=8
*|I (wrenan:F34 MM0 GATE I 3.15e-19 0.2520 0.0465) // $llx=0.2520 $lly=0.0465 $urx=0.2520 $ury=0.0465 $lvl=8
*|I (wrenan:F52 MM5 GATE I 3.15e-19 0.1680 0.1905) // $llx=0.1680 $lly=0.1905 $urx=0.1680 $ury=0.1905 $lvl=9
*|I (wrenan:F28 MM10 GATE I 3.15e-19 0.0420 0.1905) // $llx=0.0420 $lly=0.1905 $urx=0.0420 $ury=0.1905 $lvl=9
*|P (wrenan_1 B 0 0.1440 0.1200) // $llx=0.1440 $lly=0.1200 $urx=0.1440 $ury=0.1200 $lvl=18
*|P (wrenan B 0 0.1370 0.1130) // $llx=0.1370 $lly=0.1130 $urx=0.1370 $ury=0.1130 $lvl=18
Rxwrenan wrenan wrenan:F10 0.001
Rxwrenan_1 wrenan_1 wrenan:F64 0.001
C3_459 wrenan:253 net36:359 1.53045e-18
C3_460 wrenan:253 net30:44 6.97268e-20
C3_461 wrenan:255 net30:477 2.31222e-21
C3_462 wrenan:255 wd:265 3.08912e-18
C3_463 wrenan:255 net4:540 1.68673e-18
C3_464 wrenan:255 net36:223 9.71142e-20
C3_465 wrenan:255 net4:553 4.85689e-21
C3_466 wrenan:255 vss:77 1.04968e-19
C3_467 wrenan:255 vdd:78 3.94574e-18
C3_468 wrenan:255 wrena:238 2.9034e-18
C3_469 wrenan:255 net36:359 2.30352e-18
C3_470 wrenan:255 net36:42 9.59763e-20
C3_471 wrenan:255 net30:44 2.4191e-18
C3_472 wrenan:255 net30:208 4.5134e-23
C3_473 wrenan:255 net36:50 3.29881e-19
C3_474 wrenan:255 net4:51 3.41982e-19
C3_475 wrenan:255 wd:52 5.8325e-19
Cg3_476 wrenan:255 0 2.85151e-18
C3_477 wrenan:250 net36:359 3.68304e-19
C3_478 wrenan:250 vss:400 5.69206e-20
C3_479 wrenan:250 sa:61 6.35463e-21
C3_480 wrenan:250 wrena:39 3.39276e-19
C3_481 wrenan:250 vss:77 2.0642e-18
C3_482 wrenan:250 wd:259 1.29767e-18
C3_483 wrenan:250 wrena:232 1.15429e-18
C3_484 wrenan:250 net36:217 1.87792e-21
Cg3_485 wrenan:250 0 8.41661e-19
C3_486 wrenan:59 san:54 2.94906e-19
C3_487 wrenan:59 net30:214 1.56688e-19
C3_488 wrenan:59 net36:57 3.20274e-18
C3_489 wrenan:59 wrena:58 4.15153e-19
C3_490 wrenan:59 net30:60 2.78628e-18
C3_491 wrenan:59 sa:61 1.58851e-19
C3_492 wrenan:59 net36:223 1.16195e-19
C3_493 wrenan:59 wrena:67 1.93376e-19
C3_494 wrenan:59 net36:229 1.48419e-19
C3_495 wrenan:59 vss:79 3.01749e-21
C3_496 wrenan:59 net36:347 3.67713e-20
C3_497 wrenan:59 san:38 3.36187e-20
C3_498 wrenan:59 wrena:39 6.23493e-21
C3_499 wrenan:59 net36:41 3.46437e-20
C3_500 wrenan:59 net36:42 1.50912e-18
C3_501 wrenan:59 net36:43 3.96705e-19
C3_502 wrenan:59 net30:44 8.55165e-19
C3_503 wrenan:59 net30:47 3.95941e-19
C3_504 wrenan:59 vdd:419 3.23173e-20
C3_505 wrenan:59 net30:208 1.21286e-19
C3_506 wrenan:59 sa:49 2.38846e-20
C3_507 wrenan:59 vdd:421 4.27114e-20
Cg3_508 wrenan:59 0 1.43102e-18
C3_509 wrenan:68 san:54 1.08629e-18
C3_510 wrenan:68 net36:57 1.67475e-18
C3_511 wrenan:68 wrena:58 2.082e-19
C3_512 wrenan:68 net30:60 1.73725e-18
C3_513 wrenan:68 sa:61 1.66817e-18
C3_514 wrenan:68 net36:64 2.07722e-18
C3_515 wrenan:68 net36:223 2.05045e-20
C3_516 wrenan:68 wd:65 9.78292e-19
C3_517 wrenan:68 net4:66 1.27253e-19
C3_518 wrenan:68 wrena:67 1.92733e-18
C3_519 wrenan:68 wd:73 4.79555e-19
C3_520 wrenan:68 wd:74 1.84232e-18
C3_521 wrenan:68 net36:41 1.92045e-20
C3_522 wrenan:68 net36:42 1.0557e-19
C3_523 wrenan:68 net36:43 4.39785e-20
C3_524 wrenan:68 net30:44 2.33002e-19
C3_525 wrenan:68 net30:46 3.37467e-20
C3_526 wrenan:68 net30:208 1.1871e-20
C3_527 wrenan:68 net4:51 2.91971e-20
C3_528 wrenan:68 wd:52 4.58979e-20
Cg3_529 wrenan:68 0 4.7434e-18
C3_530 wrenan:45 net30:477 1.91828e-19
C3_531 wrenan:45 net4:53 9.69581e-19
C3_532 wrenan:45 wd:265 2.17176e-18
C3_533 wrenan:45 san:54 6.45304e-20
C3_534 wrenan:45 wd:268 1.9825e-19
C3_535 wrenan:45 net36:57 3.45119e-19
C3_536 wrenan:45 wd:588 1.15999e-19
C3_537 wrenan:45 wrena:58 3.59872e-21
C3_538 wrenan:45 vdd:430 9.22798e-19
C3_539 wrenan:45 net30:60 1.08802e-18
C3_540 wrenan:45 sa:61 9.79988e-19
C3_541 wrenan:45 vdd:432 9.19031e-19
C3_542 wrenan:45 net36:220 3.8655e-20
C3_543 wrenan:45 net36:64 1.28859e-18
C3_544 wrenan:45 net36:223 1.58472e-18
C3_545 wrenan:45 wd:65 3.56142e-19
C3_546 wrenan:45 net4:66 1.55298e-18
C3_547 wrenan:45 net36:226 8.4784e-20
C3_548 wrenan:45 vss:387 1.16417e-20
C3_549 wrenan:45 vss:389 1.35057e-21
C3_550 wrenan:45 wd:74 6.97406e-21
C3_551 wrenan:45 vdd:78 8.93141e-19
C3_552 wrenan:45 vss:79 1.00781e-19
C3_553 wrenan:45 wrena:238 8.58898e-19
C3_554 wrenan:45 net30:454 6.82156e-20
C3_555 wrenan:45 wrena:190 1.1595e-19
C3_556 wrenan:45 net4:565 1.40765e-19
C3_557 wrenan:45 net4:567 2.44264e-19
C3_558 wrenan:45 net30:463 9.89641e-20
C3_559 wrenan:45 wrena:39 7.64998e-21
C3_560 wrenan:45 net36:359 7.09036e-20
C3_561 wrenan:45 net30:465 3.66622e-20
C3_562 wrenan:45 sa:518 1.97067e-19
C3_563 wrenan:45 net36:41 1.34827e-20
C3_564 wrenan:45 net36:42 1.12891e-17
C3_565 wrenan:45 sa:520 1.89392e-19
C3_566 wrenan:45 net36:43 2.45005e-20
C3_567 wrenan:45 net30:44 4.13535e-18
C3_568 wrenan:45 net30:46 4.90131e-20
C3_569 wrenan:45 net30:47 8.63974e-20
C3_570 wrenan:45 vdd:419 7.59277e-20
C3_571 wrenan:45 sa:48 3.30534e-21
C3_572 wrenan:45 sa:49 1.43164e-19
C3_573 wrenan:45 net30:208 1.50125e-18
C3_574 wrenan:45 vdd:421 5.33479e-19
C3_575 wrenan:45 net36:50 2.58292e-20
C3_576 wrenan:45 wd:52 1.27097e-17
C3_577 wrenan:45 net30:211 7.99495e-20
C3_578 wrenan:280 wd:265 2.30866e-18
C3_579 wrenan:280 net30:477 6.1857e-18
C3_580 wrenan:280 vdd:430 2.47544e-19
C3_581 wrenan:280 wd:590 9.06452e-18
C3_582 wrenan:280 vdd:432 1.88278e-18
C3_583 wrenan:280 net36:223 2.71529e-24
C3_584 wrenan:280 vss:77 1.08163e-19
C3_585 wrenan:280 vdd:78 5.28203e-18
C3_586 wrenan:280 vss:79 3.88368e-19
C3_587 wrenan:280 net30:44 8.21505e-19
C3_588 wrenan:280 net4:51 3.91695e-20
C3_589 wrenan:280 wd:52 1.66053e-18
Cg3_590 wrenan:280 0 4.4969e-18
C3_591 wrenan:277 wd:52 1.10838e-19
C3_592 wrenan:277 net30:477 1.62922e-18
C3_593 wrenan:277 vdd:78 2.16156e-19
C3_594 wrenan:277 vss:77 3.86273e-34
C3_595 wrenan:247 vss:79 4.06271e-18
C3_596 wrenan:247 net30:47 1.86712e-18
C3_597 wrenan:247 net30:60 3.8147e-20
C3_598 wrenan:247 net30:465 2.35706e-18
C3_599 wrenan:247 vdd:78 2.1605e-19
C3_600 wrenan:247 wd:271 1.23321e-18
C3_601 wrenan:247 net36:229 9.5684e-18
C3_602 wrenan:247 net30:214 4.78757e-20
Cg3_603 wrenan:247 0 2.42547e-18
C3_604 wrenan:244 net36:42 1.36284e-19
C3_605 wrenan:244 net30:47 2.12021e-19
C3_606 wrenan:244 sa:49 5.42138e-19
C3_607 wrenan:244 net30:60 8.2006e-21
C3_608 wrenan:244 net30:465 1.43639e-18
C3_609 wrenan:244 vdd:78 4.26933e-34
C3_610 wrenan:244 wrena:238 1.09077e-21
C3_611 wrenan:199 net36:43 1.86712e-18
C3_612 wrenan:199 vss:79 3.60803e-18
C3_613 wrenan:199 net36:57 3.8147e-20
C3_614 wrenan:199 san:313 3.39975e-19
C3_615 wrenan:199 net36:347 1.70457e-18
C3_616 wrenan:199 vdd:78 1.83232e-19
C3_617 wrenan:199 net36:229 4.78757e-20
C3_618 wrenan:199 net30:214 9.59844e-18
Cg3_619 wrenan:199 0 3.89627e-18
C3_620 wrenan:196 san:38 5.42138e-19
C3_621 wrenan:196 net36:42 2.2711e-19
C3_622 wrenan:196 net36:43 2.12021e-19
C3_623 wrenan:196 net36:57 8.2006e-21
C3_624 wrenan:196 san:313 1.51886e-18
C3_625 wrenan:196 wrena:190 1.09077e-21
C3_626 wrenan:40 san:54 3.2632e-20
C3_627 wrenan:40 net30:214 1.84745e-18
C3_628 wrenan:40 net36:57 3.20396e-19
C3_629 wrenan:40 wd:271 1.81921e-19
C3_630 wrenan:40 net30:60 3.20396e-19
C3_631 wrenan:40 sa:61 3.2632e-20
C3_632 wrenan:40 net36:226 1.48171e-19
C3_633 wrenan:40 net36:229 1.8484e-18
C3_634 wrenan:40 net36:345 9.04852e-20
C3_635 wrenan:40 net36:347 2.0613e-19
C3_636 wrenan:40 san:38 9.36603e-20
C3_637 wrenan:40 net30:463 9.04852e-20
C3_638 wrenan:40 net30:465 2.0613e-19
C3_639 wrenan:40 sa:518 1.60907e-19
C3_640 wrenan:40 net36:42 3.08845e-19
C3_641 wrenan:40 net36:43 1.4125e-18
C3_642 wrenan:40 sa:520 9.05195e-20
C3_643 wrenan:40 san:311 1.60907e-19
C3_644 wrenan:40 net30:47 1.43571e-18
C3_645 wrenan:40 san:313 9.05195e-20
C3_646 wrenan:40 vdd:419 4.56133e-19
C3_647 wrenan:40 sa:49 9.36603e-20
C3_648 wrenan:40 vdd:421 4.05757e-19
C3_649 wrenan:40 net30:211 1.42079e-19
Cg3_650 wrenan:40 0 3.94548e-19
C3_651 wrenan:274 vss:77 2.08081e-18
C3_652 wrenan:274 vss:400 1.89047e-18
C3_653 wrenan:274 net30:477 3.8791e-19
C3_654 wrenan:274 wd:259 6.5653e-20
Cg3_655 wrenan:274 0 1.40237e-18
C3_656 wrenan:241 wd:265 2.10356e-19
C3_657 wrenan:241 vdd:432 9.30302e-23
C3_658 wrenan:241 net36:223 3.2682e-18
C3_659 wrenan:241 wrena:235 5.84253e-22
C3_660 wrenan:241 vdd:78 1.50609e-18
C3_661 wrenan:241 wrena:238 2.50741e-18
C3_662 wrenan:241 net30:465 3.42031e-19
C3_663 wrenan:241 net36:42 1.06573e-18
C3_664 wrenan:241 net30:44 1.32158e-20
C3_665 wrenan:241 net30:46 4.61712e-22
C3_666 wrenan:241 vdd:421 8.68859e-21
Cg3_667 wrenan:241 0 8.10936e-19
C3_668 wrenan:193 net36:57 1.28134e-21
C3_669 wrenan:193 vdd:78 1.34428e-18
C3_670 wrenan:193 wrena:187 5.84253e-22
C3_671 wrenan:193 wrena:190 2.52772e-18
C3_672 wrenan:193 net36:41 1.71427e-20
C3_673 wrenan:193 net36:42 1.76983e-18
C3_674 wrenan:193 san:313 3.39977e-19
C3_675 wrenan:193 net30:208 3.22366e-18
C3_676 wrenan:193 vdd:421 1.16234e-20
Cg3_677 wrenan:193 0 9.5855e-19
R3_452 wrenan:F19 wrenan:276 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.4125 $lly=0.0360 $urx=0.4275 $ury=0.0465 $dir=1
R3_453 wrenan:F19 wrenan:277 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.4125 $lly=0.0465 $urx=0.4275 $ury=0.0570 $dir=1
R3_454 wrenan:276 wrenan:277 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.5800 $lly=0.0360 $urx=25.4200 $ury=0.0570
R3_455 wrenan:276 wrenan:637 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.4125 $lly=0.0050 $urx=0.4275 $ury=0.0360 $dir=1
R3_456 wrenan:F34 wrenan:253 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.0465 $urx=0.2595 $ury=0.0570 $dir=1
R3_457 wrenan:F34 wrenan:252 1.62319 $l=0.0105 $w=0.0150 $lvl=8 $llx=0.2445 $lly=0.0360 $urx=0.2595 $ury=0.0465 $dir=1
R3_458 wrenan:253 wrenan:252 -4.86957 $l=0.0210 $w=50.0000 $lvl=8 $llx=-24.7480 $lly=0.0360 $urx=25.2520 $ury=0.0570
R3_459 wrenan:253 wrenan:107 40.3478 $l=0.0870 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0570 $urx=0.2595 $ury=0.1440 $dir=1
R3_460 wrenan:252 wrenan:634 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0360 $dir=1
R3_461 wrenan:F52 wrenan:243 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1605 $lly=0.1800 $urx=0.1755 $ury=0.1905 $dir=1
R3_462 wrenan:F52 wrenan:244 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.1605 $lly=0.1905 $urx=0.1755 $ury=0.2010 $dir=1
R3_463 wrenan:243 wrenan:244 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.8320 $lly=0.1800 $urx=25.1680 $ury=0.2010
R3_464 wrenan:243 wrenan:631 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.1490 $urx=0.1755 $ury=0.1800 $dir=1
R3_465 wrenan:F28 wrenan:195 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.1905 $dir=1
R3_466 wrenan:F28 wrenan:196 1.62319 $l=0.0105 $w=0.0150 $lvl=9 $llx=0.0345 $lly=0.1905 $urx=0.0495 $ury=0.2010 $dir=1
R3_467 wrenan:195 wrenan:196 -4.86957 $l=0.0210 $w=50.0000 $lvl=9 $llx=-24.9580 $lly=0.1800 $urx=25.0420 $ury=0.2010
R3_468 wrenan:195 wrenan:628 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1800 $dir=1
R3_469 wrenan:F64 wrenan:625 70.3467 $l=0.1320 $w=0.0140 $lvl=17 $llx=0.1440 $lly=0.1130 $urx=0.2760 $ury=0.1270 $dir=0
R3_470 wrenan:F64 wrenan:71 0.001 $l=0 $w=10.0000 $lvl=17
R3_471 wrenan:F64 wrenan:F10 3.73051 $l=0.0070 $w=0.0140 $lvl=17 $llx=0.1370 $lly=0.1130 $urx=0.1440 $ury=0.1270 $dir=0
R3_472 wrenan:F10 wrenan:69 0.001 $l=0 $w=10.0000 $lvl=17
R3_473 wrenan:F10 wrenan:178 18.1196 $l=0.0340 $w=0.0140 $lvl=17 $llx=0.1030 $lly=0.1130 $urx=0.1370 $ury=0.1270 $dir=0
R3_474 wrenan:255 wrenan:107 40.3478 $l=0.0870 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0570 $urx=0.2595 $ury=0.1440 $dir=1
R3_475 wrenan:255 wrenan:250 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0360 $urx=0.2595 $ury=0.0570 $dir=1
R3_476 wrenan:250 wrenan:632 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0360 $dir=1
R3_477 wrenan:251 wrenan:254 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0360 $urx=0.2595 $ury=0.0570 $dir=1
R3_478 wrenan:251 wrenan:633 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0050 $urx=0.2595 $ury=0.0360 $dir=1
R3_479 wrenan:254 wrenan:107 40.3478 $l=0.0870 $w=0.0150 $lvl=7 $llx=0.2445 $lly=0.0570 $urx=0.2595 $ury=0.1440 $dir=1
R3_480 wrenan:107 wrenan:106 31.94 $a=0.00018000 $lvl=35 $llx=0.2445 $lly=0.1380 $urx=0.2595 $ury=0.1500
R3_481 wrenan:178 wrenan:179 47.1342 $a=0.00019600 $lvl=38 $llx=0.0960 $lly=0.1130 $urx=0.1100 $ury=0.1270
R3_482 wrenan:178 wrenan:68 38.9039 $l=0.0730 $w=0.0140 $lvl=17 $llx=0.0300 $lly=0.1130 $urx=0.1030 $ury=0.1270 $dir=0
R3_483 wrenan:179 wrenan:59 4.81251 $l=0.0110 $w=0.0140 $lvl=15 $llx=0.0960 $lly=0.1090 $urx=0.1100 $ury=0.1200 $dir=1
R3_484 wrenan:179 wrenan:152 10.5 $l=0.0240 $w=0.0140 $lvl=15 $llx=0.0960 $lly=0.1200 $urx=0.1100 $ury=0.1440 $dir=1
R3_485 wrenan:154 wrenan:155 54.9899 $a=0.00016800 $lvl=37 $llx=0.0960 $lly=0.2580 $urx=0.1100 $ury=0.2700
R3_486 wrenan:154 wrenan:624 4.37501 $l=0.0100 $w=0.0140 $lvl=15 $llx=0.0960 $lly=0.2640 $urx=0.1100 $ury=0.2740 $dir=1
R3_487 wrenan:154 wrenan:152 52.5001 $l=0.1200 $w=0.0140 $lvl=15 $llx=0.0960 $lly=0.1440 $urx=0.1100 $ury=0.2640 $dir=1
R3_488 wrenan:155 wrenan:104 40.4138 $l=0.0650 $w=0.0120 $lvl=13 $llx=0.1030 $lly=0.2580 $urx=0.1680 $ury=0.2700 $dir=0
R3_489 wrenan:155 wrenan:96 37.9268 $l=0.0610 $w=0.0120 $lvl=13 $llx=0.0420 $lly=0.2580 $urx=0.1030 $ury=0.2700 $dir=0
R3_490 wrenan:152 wrenan:153 54.9899 $a=0.00016800 $lvl=37 $llx=0.0960 $lly=0.1380 $urx=0.1100 $ury=0.1500
R3_491 wrenan:153 wrenan:45 10.8806 $l=0.0175 $w=0.0120 $lvl=13 $llx=0.0855 $lly=0.1380 $urx=0.1030 $ury=0.1500 $dir=0
R3_492 wrenan:153 wrenan:106 92.641 $l=0.1490 $w=0.0120 $lvl=13 $llx=0.1030 $lly=0.1380 $urx=0.2520 $ury=0.1500 $dir=0
R3_493 wrenan:110 wrenan:111 31.94 $a=0.00018000 $lvl=35 $llx=0.4125 $lly=0.1380 $urx=0.4275 $ury=0.1500
R3_494 wrenan:110 wrenan:623 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.4200 $lly=0.1380 $urx=0.4320 $ury=0.1500 $dir=0
R3_495 wrenan:110 wrenan:106 104.454 $l=0.1680 $w=0.0120 $lvl=13 $llx=0.2520 $lly=0.1380 $urx=0.4200 $ury=0.1500 $dir=0
R3_496 wrenan:111 wrenan:279 40.3478 $l=0.0870 $w=0.0150 $lvl=11 $llx=0.4125 $lly=0.0570 $urx=0.4275 $ury=0.1440 $dir=1
R3_497 wrenan:111 wrenan:280 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.4125 $lly=0.1440 $urx=0.4275 $ury=0.1750 $dir=1
R3_498 wrenan:111 wrenan:278 40.3478 $l=0.0870 $w=0.0150 $lvl=7 $llx=0.4125 $lly=0.0570 $urx=0.4275 $ury=0.1440 $dir=1
R3_499 wrenan:111 wrenan:281 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.4125 $lly=0.1440 $urx=0.4275 $ury=0.1750 $dir=1
R3_500 wrenan:111 wrenan:277 40.3478 $l=0.0870 $w=0.0150 $lvl=10 $llx=0.4125 $lly=0.0570 $urx=0.4275 $ury=0.1440 $dir=1
R3_501 wrenan:111 wrenan:282 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.4125 $lly=0.1440 $urx=0.4275 $ury=0.1750 $dir=1
R3_502 wrenan:279 wrenan:274 9.73913 $l=0.0210 $w=0.0150 $lvl=11 $llx=0.4125 $lly=0.0360 $urx=0.4275 $ury=0.0570 $dir=1
R3_503 wrenan:278 wrenan:275 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.4125 $lly=0.0360 $urx=0.4275 $ury=0.0570 $dir=1
R3_504 wrenan:104 wrenan:105 31.94 $a=0.00018000 $lvl=35 $llx=0.1605 $lly=0.2580 $urx=0.1755 $ury=0.2700
R3_505 wrenan:104 wrenan:622 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.1680 $lly=0.2580 $urx=0.1800 $ury=0.2700 $dir=0
R3_506 wrenan:105 wrenan:246 29.2174 $l=0.0630 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2010 $urx=0.1755 $ury=0.2640 $dir=1
R3_507 wrenan:105 wrenan:247 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.2640 $urx=0.1755 $ury=0.2830 $dir=1
R3_508 wrenan:105 wrenan:245 29.2174 $l=0.0630 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2010 $urx=0.1755 $ury=0.2640 $dir=1
R3_509 wrenan:105 wrenan:248 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.2640 $urx=0.1755 $ury=0.2830 $dir=1
R3_510 wrenan:105 wrenan:244 29.2174 $l=0.0630 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2010 $urx=0.1755 $ury=0.2640 $dir=1
R3_511 wrenan:105 wrenan:249 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.1605 $lly=0.2640 $urx=0.1755 $ury=0.2830 $dir=1
R3_512 wrenan:246 wrenan:241 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.1800 $urx=0.1755 $ury=0.2010 $dir=1
R3_513 wrenan:245 wrenan:242 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1800 $urx=0.1755 $ury=0.2010 $dir=1
R3_514 wrenan:96 wrenan:97 31.94 $a=0.00018000 $lvl=35 $llx=0.0345 $lly=0.2580 $urx=0.0495 $ury=0.2700
R3_515 wrenan:96 wrenan:40 7.46102 $l=0.0120 $w=0.0120 $lvl=13 $llx=0.0300 $lly=0.2580 $urx=0.0420 $ury=0.2700 $dir=0
R3_516 wrenan:97 wrenan:198 29.2174 $l=0.0630 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2640 $dir=1
R3_517 wrenan:97 wrenan:199 8.81159 $l=0.0190 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.2640 $urx=0.0495 $ury=0.2830 $dir=1
R3_518 wrenan:97 wrenan:197 29.2174 $l=0.0630 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2640 $dir=1
R3_519 wrenan:97 wrenan:200 8.81159 $l=0.0190 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.2640 $urx=0.0495 $ury=0.2830 $dir=1
R3_520 wrenan:97 wrenan:196 29.2174 $l=0.0630 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2010 $urx=0.0495 $ury=0.2640 $dir=1
R3_521 wrenan:97 wrenan:201 8.81159 $l=0.0190 $w=0.0150 $lvl=11 $llx=0.0345 $lly=0.2640 $urx=0.0495 $ury=0.2830 $dir=1
R3_522 wrenan:198 wrenan:193 9.73913 $l=0.0210 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.2010 $dir=1
R3_523 wrenan:197 wrenan:194 9.73913 $l=0.0210 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1800 $urx=0.0495 $ury=0.2010 $dir=1
R3_524 wrenan:274 wrenan:635 14.3768 $l=0.0310 $w=0.0150 $lvl=11 $llx=0.4125 $lly=0.0050 $urx=0.4275 $ury=0.0360 $dir=1
R3_525 wrenan:275 wrenan:636 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.4125 $lly=0.0050 $urx=0.4275 $ury=0.0360 $dir=1
R3_526 wrenan:241 wrenan:629 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.1605 $lly=0.1490 $urx=0.1755 $ury=0.1800 $dir=1
R3_527 wrenan:242 wrenan:630 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.1605 $lly=0.1490 $urx=0.1755 $ury=0.1800 $dir=1
R3_528 wrenan:193 wrenan:626 14.3768 $l=0.0310 $w=0.0150 $lvl=10 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1800 $dir=1
R3_529 wrenan:194 wrenan:627 14.3768 $l=0.0310 $w=0.0150 $lvl=7 $llx=0.0345 $lly=0.1490 $urx=0.0495 $ury=0.1800 $dir=1

*
* Instance Section
*
MMM0 net36:F35 wrenan:F34 net4:F33 nmos_rvt wgaa=0.021u
MMM1 net4:F50 wd:F49 vdd:F48 pmos_rvt wgaa=0.021u
MMM10 net36:F27 wrenan:F28 san:F29 pmos_rvt wgaa=0.021u
MMM11 net36:F45 wrena:F46 san:F47 nmos_rvt wgaa=0.021u
MMM2 net30:F20 wrenan:F19 wd:F18 nmos_rvt wgaa=0.021u
MMM3 net30:F21 net36:F22 vdd:F23 pmos_rvt wgaa=0.021u $ driver transistor sa
MMM4 net30:F39 net36:F40 vss:F41 nmos_rvt wgaa=0.021u $ driver transistor sa
MMM5 net30:F53 wrenan:F52 sa:F51 pmos_rvt wgaa=0.021u
MMM6 net30:F38 wrena:F37 sa:F36 nmos_rvt wgaa=0.021u
MMM7 net36:F26 net30:F25 vdd:F24 pmos_rvt wgaa=0.021u $ driver transistor san
MMM8 net4:F32 wd:F31 vss:F30 nmos_rvt wgaa=0.021u
MMM9 net36:F44 net30:F43 vss:F42 nmos_rvt wgaa=0.021u $ driver transistor san

.ENDS

