# BSD 3-Clause License
#
# Copyright 2026 Piyush Kumar, Dongwon Jang, Azad Naeemi, or Georgia Institute of Technology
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


# This script runs HSPICE on the full-array deck written by gen_sram_array.pl and
# reports the leakage power and the write and read delays from the measurement file.
#
# Usage: bash run_hspice.sh <nrow> <ncol> <nthreads> [hspice directory]
# The deck is <hspice directory>/<nrow>x<ncol>/sram_array_<nrow>x<ncol>.sp (default: .)

if [ $# -lt 3 ]; then
    echo "Usage: bash $0 <nrow> <ncol> <nthreads> [hspice directory]"
    exit 1
fi
nrow=$1
ncol=$2
nthreads=$3
hsdir=${4:-.}
scriptdir=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)

case "$nthreads" in
    ''|*[!0-9]*) echo "Error: no. of threads must be a positive integer (got '$nthreads')"; exit 1 ;;
esac
run_dir="${hsdir}/${nrow}x${ncol}"
filename="sram_array_${nrow}x${ncol}"
if [ ! -f "${run_dir}/${filename}.sp" ]; then
    echo "Error: ${run_dir}/${filename}.sp not found (run gen_sram_array.pl first)"
    exit 1
fi
if ! command -v hspice >/dev/null 2>&1; then
    echo "Error: hspice is not in PATH"
    exit 1
fi

cd "$run_dir" || exit 1
rm -f ${filename}.out.*
cmd="hspice -mt $nthreads -i ${filename}.sp -o ${filename}.out"
echo "Running: $cmd"
$cmd
rc=$?
if [ $rc -ne 0 ] || [ ! -f ${filename}.out.mt0.csv ]; then
    echo "Error: HSPICE failed for ${nrow}x${ncol} (exit code $rc); see ${run_dir}/${filename}.out.lis"
    exit 1
fi
perl "$scriptdir/report_mt0.pl" ${filename}.out.mt0.csv
