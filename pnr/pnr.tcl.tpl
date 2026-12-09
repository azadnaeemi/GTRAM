# BSD 3-Clause License
#
# Copyright 2026 Dongwon Jang, Piyush Kumar, Azad Naeemi, or Georgia Institute of Technology
#
# Redistribution and use in source and binary forms, with or without 
# modification, are permitted provided that the following conditions are met:
#
# 1. Redistributions of source code must retain the above copyright notice, 
# this list of conditions and the following disclaimer.
#
# 2. Redistributions in binary form must reproduce the above copyright notice, 
# this list of conditions and the following disclaimer in the documentation 
# and/or other materials provided with the distribution.
#
# 3. Neither the name of the copyright holder nor the names of its contributors 
# may be used to endorse or promote products derived from this software without 
# specific prior written permission.
#
# THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS “AS IS” 
# AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO, 
# THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE 
# ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT HOLDER OR CONTRIBUTORS BE LIABLE 
# FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES 
# (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; 
# LOSS OF USE, DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND 
# ON ANY THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT 
# (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS 
# SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


# GTRAM bank placement and routing (Cadence Innovus)
# Written by gtram.sh from pnr/pnr.tcl.tpl for the @SRAM_SIZE@ bank (array @ARRAY_SIZE@, rows x cols).
# Floorplan: array LEF width + 50 x 0.042 um by array LEF height + 12 x 0.144 um.

setMultiCpuUsage -localCpu @CPUS@

puts  "--- MARK 1: Starting Netlist & PDK Setup ---"

## set pnr configurations
set sram_size		@SRAM_SIZE@
set array_size		@ARRAY_SIZE@
set init_top_cell	gt3_sram_bank_${sram_size}

## set paths and naming variables for import/export files
set SYN_DIR		"@SYN_DIR@"
set syn_top_cell	${init_top_cell}
set pnr_top_cell	${init_top_cell}

## set paths and naming variables for library files
set QRC_TECH	"@QRC_TECH@"
set LIB_DIR		"@LIB_DIR@"
set LEF_DIR		"./lef"

## set initial verilog
set init_verilog	${SYN_DIR}/${syn_top_cell}.netlist.v
## set .LEF
set init_lef_file	[list \
                                ${LEF_DIR}/gt3_tech.lef \
                                ${LEF_DIR}/gt3_sram_array_${array_size}.lef \
                                ${LEF_DIR}/gt3_std_cell_rvt.lef \
                                ${LEF_DIR}/gt3_std_cell_lvt.lef \
			]
if {[llength $init_lef_file] == 0} {
    puts "ERROR: No matching LEF files found in $LEF_DIR"
    exit 1
}
## Create RC corner
create_rc_corner	-name	curRC \
			-T	25 \
			-qx_tech_file  ${QRC_TECH}
## set .LIB
set lib_files		{}
foreach lib_file [glob -nocomplain "$LIB_DIR/"] {
    lappend lib_files $lib_file
}
if {[llength $lib_files] == 0} {
    puts "ERROR: No matching LIB files found in $LIB_DIR"
    exit 1
}
create_library_set	-name		curLib \
			-timing		$lib_files
## Create delay corner
create_delay_corner	-name		curDel \
			-library_set	curLib \
			-rc_corner	curRC
## Create constraint mode
create_constraint_mode	-name		curCon \
			-sdc_files	${SYN_DIR}/${syn_top_cell}.sdc
## Create analysis view
create_analysis_view	-name			curAna \
			-constraint_mode	curCon \
			-delay_corner		curDel
## initial design
#set init_pwr_net {vdd}
#set init_gnd_net {vss}

init_design		-setup		curAna \
			-hold		curAna

puts "--- MARK 2: Checking for Saved Designs ---"

# The logic below attempts to restore the design from the latest possible checkpoint (Route -> PostCTS -> Floorplan)
if {[file exists ./impl/${pnr_top_cell}.enc]} {
	restoreDesign ./impl/${pnr_top_cell}.enc.dat [file rootname [file tail [glob ./impl/${pnr_top_cell}.enc.dat/*.init]]]
} else {
if {[file exists ./process/05_Route.enc]} {
	restoreDesign ./process/05_Route.enc.dat [file rootname [file tail [glob ./process/05_Route.enc.dat/*.init]]]
} else {
if {[file exists ./process/04_PostCTS.enc]} {
	restoreDesign ./process/04_PostCTS.enc.dat [file rootname [file tail [glob ./process/04_PostCTS.enc.dat/*.init]]]
} else {
if {[file exists ./process/03_CCOPT.enc]} {
	restoreDesign ./process/03_CCOPT.enc.dat [file rootname [file tail [glob ./process/03_CCOPT.enc.dat/*.init]]]
} else {
if {[file exists ./process/02_Placement.enc]} {
	restoreDesign ./process/02_Placement.enc.dat [file rootname [file tail [glob ./process/02_Placement.enc.dat/*.init]]]
} else {
if {[file exists ./process/01_Floorplan.enc]} {
	restoreDesign ./process/01_Floorplan.enc.dat [file rootname [file tail [glob ./process/01_Floorplan.enc.dat/*.init]]]
} else {


puts "--- MARK 3: Starting Floorplan ---"

## Floorlan opt.
floorplan	-d @FP_X@ @FP_Y@ 0 0 0 0 -noSnapToGrid

# Innovus is not putting tracks on the bottom cell row. That causes problems
# since it won't route to them on proper tracks.
#changeFloorplan -coreToBottom 5.04 -coreToTop 5.04 -coreToLeft 5.04 -coreToRight 5.04
changeFloorplan -coreToBottom 0.144 -coreToTop 0.144 -coreToLeft 0.126 -coreToRight 0.126 -noSnapToGrid

saveDesign ./process/01_Floorplan.enc -compress -verilog
}; # Floorplan completed / already present

# Connect power pins of all instances to global power nets
#clearGlobalNets
#globalNetConnect vdd -type pgpin -pin vdd
#globalNetConnect vss -type pgpin -pin vss


puts "--- MARK 4: Starting Placement ---"

##### Set options
## DesignMode opt.
# first routing layer (index 1) is M0 in lef, index 3 corresponds to M2
setDesignMode	-reset
setDesignMode	-process	3 \
		-node	N3 \
		-flowEffort	extreme \
		-powerEffort	high \
		-topRoutingLayer 8 \
		-bottomRoutingLayer 2
## Placement opt.
setPlaceMode	-reset
setPlaceMode	-place_global_max_density	0.90 \
		-place_global_timing_effort	high \
		-place_global_place_io_pins	true \
		-place_global_cong_effort	high \
		-place_global_uniform_density true
## Pin assign opt.
## Delay calculation opt.
setDelayCalMode	-reset
setDelayCalMode	-reportOutBound	false \
		-SIAware	true
## Analysis mode opt.
setAnalysisMode	-reset
setAnalysisMode	-analysisType	onChipVariation \
		-cppr		both
## Nano router opt.
setNanoRouteMode -reset
setNanoRouteMode -drouteEndIteration		10 \
		 -drouteFixAntenna		false \
		 -routeWithViaInPin		true \
		 -routeUnconnectedPorts		true \
		 -routeWithSiDriven		true
#		 -routeConcurrentMinimizeViaCountEffort	high \
## Pre-CTS Opt.
setOptMode	-reset
setOptMode	-maxDensity		0.90 \
		-addInst		true \
		-allEndPoints		true \
		-effort			high \
		-fixFanoutLoad		true \
		-leakageToDynamicRatio	0.1 \
		-postRouteAllowOverlap	false \
		-powerEffort		high \
		-simplifyNetlist	true \
		-verbose		true

## Set prefix for PlaceOpt
setOptMode	-addInstancePrefix	placeopt_

## Set pin group
# updated since index 2 is M1, want the pins from M2 to M6
createPinGroup		pinG \
			-pin * \
			-optimizeOrder
createPinGuide		-edge		0 \
			-pinGroup	pinG \
			-layer		{4 5 6 7 8}
#createPinGuide		-edge		1 \
#			-pinGroup	pinG \
#			-layer		{2 3 4 5 6}
#createPinGuide		-edge		2 \
#			-pinGroup	pinG \
#			-layer		{2 3 4 5 6}
#createPinGuide		-edge		3 \
#			-pinGroup	pinG \
#			-layer		{2 3 4 5 6}

## Assign pins
assignIoPins	-align
assignPtnPin

#placePIO -optIOs
## Place design at the center of floorplan
placeInstance u_sram_array_${array_size} 1.050 0.864
set macro [dbGet top.insts.name u_sram_array_${array_size}]
#addHaloToBlock 0.042 0 0.042 0 $macro
createPlaceBlockage -type hard -inst $macro -outerRingByEdge {0.042 0.144 0.042 0.144}
place_design

optDesign	-preCTS

saveDesign ./process/02_Placement.enc -compress -verilog
}; # Placement completed / already present

puts "--- MARK 5: Starting CTS ---"

## CTS (CCOPT)
set vars(tech,cts_buffer_cells)		[list	\
						"*_buf_x1_*" \
						"*_buf_x2_*" \
						"*_buf_x3_*" \
						"*_buf_x4_*" \
						"*_buf_x6_*" \
						"*_buf_x8_*" \
						"*_buf_x10_*" \
						"*_buf_x12_*" \
						]
set vars(tech,cts_inverter_cells)	[list	\
						"*_inv_x1_*" \
						"*_inv_x2_*" \
						"*_inv_x3_*" \
						"*_inv_x4_*" \
						"*_inv_x6_*" \
						"*_inv_x8_*" \
						"*_inv_x10_*" \
						"*_inv_x12_*" \
						]
## Set prefix for CCOPT
setOptMode		-addInstancePrefix	ccopt_
# updated to 7/6, 5/4
create_route_type	-name				top \
			-preferred_routing_layer_effort	medium \
			-top_preferred_layer		8 \
			-bottom_preferred_layer		7
create_route_type	-name				trunk \
			-preferred_routing_layer_effort	medium \
			-top_preferred_layer		6 \
			-bottom_preferred_layer		5
#create_route_type	-name				leaf \
#			-preferred_routing_layer_effort	medium \
#			-top_preferred_layer		2 \
#			-bottom_preferred_layer		1

set_ccopt_property	route_type	-net_type	top	top
set_ccopt_property	route_type	-net_type	trunk	trunk
#set_ccopt_property	route_type	-net_type	leaf	leaf
set_ccopt_property	buffer_cells	$vars(tech,cts_buffer_cells)
set_ccopt_property	inverter_cells	$vars(tech,cts_inverter_cells)
set_ccopt_property	target_skew	auto
set_ccopt_property	target_max_trans	-net_type	top	auto
set_ccopt_property	target_max_trans	-net_type	trunk	auto
#set_ccopt_property	target_max_trans	-net_type	leaf	auto

#create_ccopt_clock_tree_spec		-immediate
create_ccopt_clock_tree -name clk -source clk
clock_opt_design
ccopt_design

saveDesign ./process/03_CCOPT.enc -compress -verilog
}; # CTS completed / already present

puts "--- MARK 6: Starting Post-CTS Opt ---"

## Post-CTS Opt.
## Set prefix for post CTS opt.
setOptMode	-addInstancePrefix		postctshold_

set_global	timing_disable_library_data_to_data_checks	1
set_global	timing_disable_user_data_to_data_checks		1

optDesign	-postCTS \
		-hold

saveDesign ./process/04_PostCTS.enc -compress -verilog
}; # PostCTS completed / already present

puts "--- MARK 7: Starting Routing ---"

setExtractRCMode	-engine		postRoute \
			-effortLevel	high \
			-coupled	true
setAnalysisMode		-analysisType	onChipVariation

routeDesign
optDesign		-postRoute \
			-setup \
			-hold

# Places filler cells after overall placement
addFiller -cell gt3_6t_filler_x1

saveDesign ./process/05_Route.enc -compress -verilog
}; # Routing completed / already present

puts "--- MARK 8: Saving Final Design ---"

## Save design
saveDesign	./impl/${pnr_top_cell}.enc \
		-verilog

do_extract_model -view curAna ${pnr_top_cell}.lib
write_lef_abstract ${pnr_top_cell}.lef
saveNetlist ${pnr_top_cell}.v

## Bank GDS: routed design merged with the std-cell and array GDS (written when the array GDS exists)
set gds_merge [list @GDS_MERGE@]
if {[llength $gds_merge] > 0} {
	source @GDS_STREAM_TCL@
	gtram_stream_out ${pnr_top_cell}.gds @GDS_MAP@ $gds_merge
}

}; # Design completed / already present

puts "--- MARK 9: Starting Reports ---"

## STA (Static Timing Analysis)
summaryReport -outfile ./report/summary.rpt -noHtml
report_area -detail > ./report/util.rpt
report_route -summary > ./report/routing.rpt
reportNetStat >> ./report/routing.rpt
reportCongestion -overflow >> ./report/routing.rpt
report_power > ./report/power.rpt
report_timing > ./report/timing.rpt
report_clocks >> ./report/timing.rpt
report_clock_timing -type summary >> ./report/timing.rpt
report_clock_timing -type latency -nworst 100 >> ./report/timing.rpt
report_clock_timing -type skew -nworst 100 >> ./report/timing.rpt
report_clock_timing -type jitter -nworst 100 >> ./report/timing.rpt

exit

