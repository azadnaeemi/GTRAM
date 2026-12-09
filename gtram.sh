#!/bin/bash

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


# GTRAM: SRAM bank compiler for the GT3 3nm GAA nanosheet PDK.
#
# Usage: bash gtram.sh <words> <bits> [options]
#   <words>  number of words W: a multiple of 8 from 16 to 1024
#   <bits>   word size B: a multiple of 2 from 4 to 64
# Options:
#   --period <ps>      clock period for synthesis and P&R (default 700)
#   --threads <N>      threads for HSPICE, Design Compiler (at most 16) and Innovus (default 8)
#   --steps <list>     comma-separated subset of: rtl,lef,gds,spice,hspice,lib,syn,pnr,out
#                      (default: all; steps always run in this order)
#   --run-dir <dir>    base directory of the run directories (default: ./run)
#   --out-dir <dir>    base directory of the final views (default: ./out)
#   -h, --help         print this help
#
# The bank of W words x B bits uses an array of W/4 rows x 4B columns (4:1 column
# multiplexer). Run directory: <run-dir>/<W>x<B>/; final views: <out-dir>/<W>x<B>/.
# Tools are taken from PATH: python3 (gds step), hspice (hspice step), lc_shell and
# dc_shell (syn step), innovus (pnr step). The pnr step needs GTRAM_QRC_TECH (Quantus
# technology file of the GT3 PDK, qrc/qrcTechFile.tch in the GT3 repository); it also
# writes the bank GDS when the gds step has written the array GDS.

set -o pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
ALL_STEPS="rtl lef gds spice hspice lib syn pnr out"

usage() { sed -n '/^# GTRAM: SRAM bank compiler/,/^# writes the bank GDS/p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; }
die() { echo "gtram: error: $*" >&2; exit 1; }
log() { echo "gtram: $*"; }
is_uint() { case "$1" in ''|*[!0-9]*) return 1 ;; *) return 0 ;; esac; }

# ---------------------------------------------------------------- arguments
[ $# -ge 1 ] && { [ "$1" = "-h" ] || [ "$1" = "--help" ]; } && { usage; exit 0; }
[ $# -ge 2 ] || { usage; die "missing <words> <bits>"; }
W=$1; B=$2; shift 2
PERIOD=700; THREADS=8; STEPS=$ALL_STEPS
RUN_BASE=$PWD/run; OUT_BASE=$PWD/out
while [ $# -gt 0 ]; do
    case "$1" in
        --period)  [ $# -ge 2 ] || die "--period needs a value"; PERIOD=$2; shift 2 ;;
        --threads) [ $# -ge 2 ] || die "--threads needs a value"; THREADS=$2; shift 2 ;;
        --steps)   [ $# -ge 2 ] || die "--steps needs a value"; STEPS=$(echo "$2" | tr ',' ' '); shift 2 ;;
        --run-dir) [ $# -ge 2 ] || die "--run-dir needs a value"; RUN_BASE=$2; shift 2 ;;
        --out-dir) [ $# -ge 2 ] || die "--out-dir needs a value"; OUT_BASE=$2; shift 2 ;;
        -h|--help) usage; exit 0 ;;
        *) die "unknown option '$1' (see --help)" ;;
    esac
done

is_uint "$W" || die "words must be a positive integer (got '$W')"
is_uint "$B" || die "bits must be a positive integer (got '$B')"
{ [ "$W" -ge 16 ] && [ "$W" -le 1024 ] && [ $((W % 8)) -eq 0 ]; } \
    || die "words must be a multiple of 8 from 16 to 1024 (got $W)"
{ [ "$B" -ge 4 ] && [ "$B" -le 64 ] && [ $((B % 2)) -eq 0 ]; } \
    || die "bits must be a multiple of 2 from 4 to 64 (got $B)"
{ is_uint "$PERIOD" && [ "$PERIOD" -ge 100 ] && [ "$PERIOD" -le 100000 ]; } \
    || die "--period must be an integer number of ps from 100 to 100000 (got '$PERIOD')"
{ is_uint "$THREADS" && [ "$THREADS" -ge 1 ]; } || die "--threads must be a positive integer (got '$THREADS')"
for s in $STEPS; do
    case " $ALL_STEPS " in *" $s "*) ;; *) die "unknown step '$s' (steps: ${ALL_STEPS// /,})" ;; esac
done
want() { case " $STEPS " in *" $1 "*) return 0 ;; *) return 1 ;; esac; }

NROW=$((W / 4))
NCOL=$((B * 4))
BANK=${W}x${B}
ARRAY=${NROW}x${NCOL}
TOP=gt3_sram_bank_${BANK}
DC_CORES=$THREADS; [ "$DC_CORES" -gt 16 ] && DC_CORES=16

mkdir -p "$RUN_BASE" "$OUT_BASE" || die "cannot create $RUN_BASE or $OUT_BASE"
RUN=$(cd "$RUN_BASE" && pwd)/$BANK
OUT=$(cd "$OUT_BASE" && pwd)/$BANK
mkdir -p "$RUN" || die "cannot create $RUN"

log "bank ${BANK} (words x bits) -> array ${ARRAY} (rows x cols), clock ${PERIOD} ps"
log "run directory ${RUN}"

need_tool() { command -v "$1" >/dev/null 2>&1 || die "$1 is not in PATH (needed by the $2 step)"; }
need_file() { [ -f "$1" ] || die "$1 not found (run the $2 step first)"; }

MT0=$RUN/hspice/$ARRAY/sram_array_${ARRAY}.out.mt0.csv
ARRAY_LEF=$RUN/lef/gt3_sram_array_${ARRAY}.lef
ARRAY_LIB=$RUN/lib/gt3_sram_array_${ARRAY}.lib

# ---------------------------------------------------------------- rtl
if want rtl; then
    log "rtl: bank RTL (impl) and behavioral model (sim)"
    mkdir -p "$RUN/rtl"
    perl "$ROOT/rtl/gen_sram_rtl.pl" "$W" "$B" "$RUN/rtl" || die "rtl generation failed"
fi

# ---------------------------------------------------------------- lef
if want lef; then
    log "lef: array LEF abstract"
    mkdir -p "$RUN/lef"
    perl "$ROOT/lef/gen_sram_lef.pl" "$NROW" "$NCOL" "$RUN/lef" || die "LEF generation failed"
fi

# ---------------------------------------------------------------- gds
if want gds; then
    need_tool python3 gds
    if [ $((NROW % 4)) -ne 0 ]; then
        log "gds: skipped (the array GDS generator needs a row count that is a multiple of 4, i.e. words a multiple of 16)"
    else
        log "gds: array GDS"
        mkdir -p "$RUN/gds"
        python3 "$ROOT/gds/gen_sram_gds.py" "$NROW" "$NCOL" -o "$RUN/gds/gt3_sram_array_${ARRAY}.gds" \
            > "$RUN/gds/gen_${ARRAY}.log" 2>&1 || { cat "$RUN/gds/gen_${ARRAY}.log" >&2; die "array GDS generation failed"; }
    fi
fi

# ---------------------------------------------------------------- spice
if want spice; then
    log "spice: full-array SPICE deck"
    mkdir -p "$RUN/hspice/models" "$RUN/hspice/subckt"
    cp "$ROOT"/GT3_PDK/models/gt3_*_gaafet.mod "$RUN/hspice/models/" || die "cannot copy the model cards"
    cp "$ROOT"/hspice/subckt/*.sp "$RUN/hspice/subckt/" || die "cannot copy the leaf-cell netlists"
    perl "$ROOT/hspice/gen_sram_array.pl" "$NROW" "$NCOL" "$RUN/hspice" > "$RUN/hspice/gen_${ARRAY}.log" \
        || die "SPICE deck generation failed (see $RUN/hspice/gen_${ARRAY}.log)"
fi

# ---------------------------------------------------------------- hspice
if want hspice; then
    need_tool hspice hspice
    need_file "$RUN/hspice/$ARRAY/sram_array_${ARRAY}.sp" spice
    log "hspice: simulating the ${ARRAY} array with ${THREADS} threads (log: hspice/run_${ARRAY}.log)"
    bash "$ROOT/hspice/run_hspice.sh" "$NROW" "$NCOL" "$THREADS" "$RUN/hspice" > "$RUN/hspice/run_${ARRAY}.log" 2>&1 \
        || { tail -n 20 "$RUN/hspice/run_${ARRAY}.log" >&2; die "HSPICE run or result check failed (see $RUN/hspice/run_${ARRAY}.log)"; }
    perl "$ROOT/hspice/report_mt0.pl" "$MT0" "$RUN/hspice/$ARRAY/array_${ARRAY}_summary.txt" | sed 's/^/gtram:   /'
fi

# ---------------------------------------------------------------- lib
if want lib; then
    need_file "$MT0" hspice
    log "lib: array Liberty model from $(basename "$MT0")"
    mkdir -p "$RUN/lib"
    perl "$ROOT/lib/gen_sram_arr_lib.pl" "$NROW" "$NCOL" "$MT0" "$RUN/lib" || die "Liberty generation failed"
fi

# ---------------------------------------------------------------- syn
if want syn; then
    need_tool lc_shell syn
    need_tool dc_shell syn
    need_file "$RUN/rtl/$BANK/impl/${TOP}.sv" rtl
    need_file "$ARRAY_LIB" lib
    log "syn: Design Compiler, ${PERIOD} ps, ${DC_CORES} cores"
    SYN=$RUN/syn
    mkdir -p "$SYN/lib" "$SYN/db"
    rm -rf "$SYN/output" "$SYN/report"
    cp "$ROOT/GT3_PDK/lib/gt3_lvt_tt_0p7v25c.lib" "$ROOT/GT3_PDK/lib/gt3_rvt_tt_0p7v25c.lib" "$ARRAY_LIB" "$SYN/lib/" \
        || die "cannot copy the Liberty files"
    perl "$ROOT/scripts/fill_template.pl" "$ROOT/syn/lib2db.tcl.tpl" "$SYN/db/lib2db.tcl" ARRAY_SIZE="$ARRAY" || die "template error"
    perl "$ROOT/scripts/fill_template.pl" "$ROOT/syn/syn.tcl.tpl" "$SYN/syn.tcl" \
        SRAM_SIZE="$BANK" ARRAY_SIZE="$ARRAY" MAX_CORES="$DC_CORES" CLK_PERIOD="$PERIOD" \
        RTL_DIR="../rtl/${BANK}/impl/" || die "template error"
    ( cd "$SYN/db" && lc_shell -f lib2db.tcl > lc.log 2>&1 ) || die "Library Compiler failed (see $SYN/db/lc.log)"
    for db in gt3_lvt_tt_0p7v25c gt3_rvt_tt_0p7v25c "gt3_sram_array_${ARRAY}"; do
        [ -f "$SYN/db/$db.db" ] || die "Library Compiler did not write $db.db (see $SYN/db/lc.log)"
    done
    ( cd "$SYN" && dc_shell -f syn.tcl > dc.log 2>&1 ) || die "Design Compiler failed (see $SYN/dc.log)"
    [ -f "$SYN/output/${TOP}.netlist.v" ] && [ -f "$SYN/output/${TOP}.sdc" ] \
        || die "Design Compiler did not write the netlist and SDC (see $SYN/dc.log)"
fi


# ---------------------------------------------------------------- pnr
if want pnr; then
    need_tool innovus pnr
    [ -n "$GTRAM_QRC_TECH" ] || die "set GTRAM_QRC_TECH to the GT3 Quantus technology file (qrc/qrcTechFile.tch of the GT3 PDK)"
    [ -f "$GTRAM_QRC_TECH" ] || die "GTRAM_QRC_TECH=$GTRAM_QRC_TECH not found"
    need_file "$RUN/syn/output/${TOP}.netlist.v" syn
    need_file "$ARRAY_LEF" lef
    FP=$(perl "$ROOT/scripts/floorplan.pl" "$ARRAY_LEF") || die "cannot read the array LEF size"
    read FP_X FP_Y <<< "$FP"
    [ -n "$FP_Y" ] || die "cannot read the array LEF size"
    ARRAY_GDS=$RUN/gds/gt3_sram_array_${ARRAY}.gds
    GDS_MERGE=""
    if [ -f "$ARRAY_GDS" ]; then
        GDS_MERGE="$ROOT/GT3_PDK/gds/gt3_6t_std_cell_rvt.gds $ROOT/GT3_PDK/gds/gt3_6t_std_cell_lvt.gds $ARRAY_GDS"
    fi
    log "pnr: Innovus, floorplan ${FP_X} x ${FP_Y} um, ${THREADS} threads"
    PNR=$RUN/pnr
    if [ -e "$PNR" ]; then
        mv "$PNR" "$RUN/pnr.prev.$(date +%Y%m%d_%H%M%S)" || die "cannot move the previous P&R directory"
    fi
    mkdir -p "$PNR/lef"
    cp "$ROOT/GT3_PDK/techlef/gt3_tech.lef" "$ROOT/GT3_PDK/lef/gt3_std_cell_lvt.lef" \
       "$ROOT/GT3_PDK/lef/gt3_std_cell_rvt.lef" "$ARRAY_LEF" "$PNR/lef/" || die "cannot copy the LEF files"
    perl "$ROOT/scripts/fill_template.pl" "$ROOT/pnr/pnr.tcl.tpl" "$PNR/pnr.tcl" \
        SRAM_SIZE="$BANK" ARRAY_SIZE="$ARRAY" CPUS="$THREADS" SYN_DIR="../syn/output" \
        LIB_DIR="../syn/lib" QRC_TECH="$GTRAM_QRC_TECH" FP_X="$FP_X" FP_Y="$FP_Y" \
        GDS_MERGE="$GDS_MERGE" GDS_STREAM_TCL="$ROOT/stream/streamout_bank.tcl" \
        GDS_MAP="$ROOT/stream/gt3_streamout.map" || die "template error"
    ( cd "$PNR" && innovus -nowin -files pnr.tcl > pnr.log 2>&1 < /dev/null )
    for f in "${TOP}.lef" "${TOP}.lib" "${TOP}.v"; do
        [ -f "$PNR/$f" ] || die "Innovus did not write $f (see $PNR/pnr.log)"
    done
    if [ -n "$GDS_MERGE" ]; then
        [ -f "$PNR/${TOP}.gds" ] || die "Innovus did not write ${TOP}.gds (see $PNR/pnr.log)"
    fi
fi

# ---------------------------------------------------------------- out
if want out; then
    need_file "$RUN/pnr/${TOP}.lef" pnr
    log "out: final views in ${OUT}"
    mkdir -p "$OUT"
    for f in "${TOP}.lef" "${TOP}.lib" "${TOP}.v"; do
        perl "$ROOT/scripts/copy_view.pl" "$RUN/pnr/$f" "$OUT/$f" || die "cannot copy $f"
    done
    [ -f "$RUN/pnr/${TOP}.gds" ] && { cp "$RUN/pnr/${TOP}.gds" "$OUT/" || die "cannot copy ${TOP}.gds"; }
    cp "$RUN/rtl/$BANK/sim/${TOP}.sv" "$OUT/${TOP}_sim.sv" || die "cannot copy the behavioral model"
    perl "$ROOT/scripts/summarize_run.pl" "$W" "$B" "$PERIOD" "$RUN" > "$OUT/${TOP}_summary.txt" \
        || die "cannot write the run summary"
    sed 's/^/gtram:   /' "$OUT/${TOP}_summary.txt"
fi

log "done: ${STEPS// /,}"
