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


# GTRAM bank synthesis (Synopsys Design Compiler)
# Written by gtram.sh from syn/syn.tcl.tpl for the @SRAM_SIZE@ bank (array @ARRAY_SIZE@, rows x cols).

#user variables
set sram_size		@SRAM_SIZE@
set array_size		@ARRAY_SIZE@
set top			gt3_sram_bank_${sram_size}
set clk_port		clk
set rst_port		reset

set_host_options -max_cores @MAX_CORES@

set search_path			[concat . @RTL_DIR@ ./db/ ]
set link_library		[concat * gt3_lvt_tt_0p7v25c.db gt3_rvt_tt_0p7v25c.db gt3_sram_array_${array_size}.db dw_foundation.sldb ]
set symbol_library		{}
set target_library		[concat gt3_lvt_tt_0p7v25c.db gt3_rvt_tt_0p7v25c.db gt3_sram_array_${array_size}.db ]
set verilog_files [list gt3_sram_bank_${sram_size}.sv col_mux_decoder.sv wl_decoder.sv]


if {![file exists ./output/${top}.netlist.v]} {

analyze -format sverilog $verilog_files
elaborate $top
current_design $top
link
check_design

set clk_period @CLK_PERIOD@ ; # Unit: ps
create_clock [get_ports $clk_port] -period $clk_period
set_max_fanout 20 [get_ports $clk_port]
set_ideal_network [get_ports $clk_port]

set_input_delay [expr 0.9*$clk_period] -clock [get_clocks $clk_port] [all_inputs]
set_output_delay [expr 0.9*$clk_period] -clock [get_clocks $clk_port] [all_outputs]

set_max_fanout 20 [get_ports $rst_port]
set_false_path -from [get_ports $rst_port]

set_cost_priority -delay
compile_ultra -no_autoungroup
uniquify

## write the files
define_name_rules verilog -remove_internal_net_bus -remove_port_bus
change_names -rule verilog -hierarchy

sh mkdir -p report
report_qor > report/qor.rpt
report_timing -max_path 1000 > report/timing.rpt
report_area -hierarchy > report/area.rpt
report_power -hierarchy > report/power.rpt
report_reference -hierarchy > report/ref.rpt
report_hierarchy > report/hier.rpt
report_cell > report/cell.rpt
report_port > report/port.rpt

set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/blprechn
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/din
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/sae
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/wl
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/wrena
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/wrenan
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/ysel
set_max_delay 200 -from [get_pins *_reg*/CLK] -to u_sram_array_${array_size}/yseln
set_max_delay 200 -from u_sram_array_${array_size}/dout -to [get_pins dout_reg*/D]

remove_ideal_network [get_ports $clk_port]
set_propagated_clock [get_ports $clk_port]

sh mkdir -p output
write -hierarchy -format verilog -output output/${top}.netlist.v
write_sdc -version 2.1 output/${top}.sdc

}

exit
