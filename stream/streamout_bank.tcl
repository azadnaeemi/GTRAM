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


# GTRAM bank stream-out step for the Innovus flow (legacy UI, as pnr/<words>x<bits>/pnr.tcl).
#
# Use at the end of pnr.tcl (after the final saveDesign) or after restoreDesign:
#
#   source <gds_track>/stream/streamout_bank.tcl
#   gtram_stream_out <out.gds> <gt3_streamout.map> [list <std_rvt.gds> <std_lvt.gds> <array.gds>]
#
# The routed design (rows, nets, vias, pins, die area) is written with the layer map; every cell
# instance is written as a reference, and the structures of the std cells and the SRAM array are taken
# from the -merge GDS files (std-cell RVT/LVT GDS and gt3_sram_array_<r>x<c>.gds from gen_sram_gds.py).
# Units 2000 per um (0.5 nm), the database unit of all GT3 leaf GDS.
proc gtram_stream_out {out map merge {top ""}} {
    if {$top eq ""} { set top [dbGet top.name] }
    foreach f [concat [list $map] $merge] {
        if {![file readable $f]} { error "gtram_stream_out: cannot read $f" }
    }
    streamOut $out -mapFile $map -merge $merge -libName GTRAM -structureName $top \
        -units 2000 -mode ALL
    puts "GTRAM_STREAMOUT wrote $out (top $top, merged: $merge)"
    return $out
}
