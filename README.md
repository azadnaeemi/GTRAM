# GTRAM

GTRAM is an open-source SRAM compiler for the GT3 3nm gate-all-around (GAA)
nanosheet PDK. From the number of words W and the word size B, it generates a
single-ported SRAM bank: the bank RTL and behavioral model, the array LEF, GDS,
SPICE netlist and Liberty model, and, after synthesis and P&R, the bank LEF,
Liberty model, gate-level netlist and GDS. The bitcell is the 0.0242-um2 HVT
SRAM122 6T cell of GT3, with 0.084 um x 0.288 um pitches.

## Requirements

- bash, Perl 5, Python 3.6 or later
- Synopsys HSPICE, Library Compiler and Design Compiler, Cadence Innovus
- The GT3 Quantus technology file (`qrc/qrcTechFile.tch` of the GT3 PDK), set in `GTRAM_QRC_TECH`

```bash
export PATH=<hspice>/bin:<lc>/bin:<syn>/bin:<innovus>/bin:$PATH
export SNPSLMD_LICENSE_FILE=<port>@<server>   # Synopsys
export CDS_LIC_FILE=<port>@<server>           # Cadence
export GTRAM_QRC_TECH=<GT3 PDK>/qrc/qrcTechFile.tch
```

## Quick start

```bash
bash gtram.sh 1024 64                            # 1024 words x 64 bits, all steps
bash gtram.sh 512 32 --period 700 --threads 16
bash gtram.sh 256 64 --steps rtl,lef,gds,spice   # generators only
```

W is a multiple of 8 from 16 to 1024 and B is a multiple of 2 from 4 to 64.
Options: `--period <ps>` (default 700), `--threads <N>` (default 8),
`--steps <list>` (default all), `--run-dir <dir>` (default `./run`),
`--out-dir <dir>` (default `./out`); `bash gtram.sh --help` prints the usage.
The steps run in this order:

| step | output | tool |
|---|---|---|
| `rtl`, `lef`, `gds`, `spice` | bank RTL and behavioral model; array LEF, GDS, SPICE netlist and testbench | Perl, Python 3 |
| `hspice` | full-array leakage and read/write delays | HSPICE |
| `lib` | array Liberty model | Perl |
| `syn` | gate-level bank netlist | Library Compiler, Design Compiler |
| `pnr` | bank LEF, Liberty, netlist and GDS | Innovus |
| `out` | final views in `<out-dir>/<W>x<B>/` | |

## Outputs

| file in `out/<W>x<B>/` | content |
|---|---|
| `gt3_sram_bank_<W>x<B>.lef` | bank LEF abstract |
| `gt3_sram_bank_<W>x<B>.lib` | bank Liberty timing model (0.70 V, 25 C) |
| `gt3_sram_bank_<W>x<B>.v` | post-route gate-level netlist |
| `gt3_sram_bank_<W>x<B>.gds` | bank layout with standard-cell and array layouts merged |
| `gt3_sram_bank_<W>x<B>_sim.sv` | behavioral model |
| `gt3_sram_bank_<W>x<B>_summary.txt` | dimensions, array characterization, areas |

## Examples

`examples/<W>x<B>/` holds the outputs for four banks with 64-bit words (700-ps clock):

| bank (words x bits) | capacity | array (rows x cols) | bank W x H (um) | bank area (um2) | bit density (Mb/mm2) |
|---|---|---|---|---|---|
| 128 x 64 | 1 KB | 32 x 256 | 5.670 x 76.032 | 431.10 | 18.12 |
| 256 x 64 | 2 KB | 64 x 256 | 8.358 x 76.032 | 635.48 | 24.59 |
| 512 x 64 | 4 KB | 128 x 256 | 13.734 x 76.032 | 1044.22 | 29.93 |
| 1024 x 64 | 8 KB | 256 x 256 | 24.486 x 76.032 | 1861.72 | 33.57 |

## Repository layout

| path | content |
|---|---|
| `gtram.sh` | flow driver |
| `rtl/` | bank RTL and behavioral model generator |
| `lef/` | array LEF generator |
| `gds/` | array GDS generator and leaf-cell layouts (`cells/`) |
| `hspice/` | array SPICE generator, HSPICE run and check, extracted leaf cells (`subckt/`) |
| `lib/` | array Liberty generator |
| `syn/` | synthesis templates |
| `pnr/` | P&R template |
| `stream/` | bank GDS stream-out script and layer map |
| `scripts/` | template, floorplan, view-copy and summary helpers |
| `GT3_PDK/` | GT3 standard-cell Liberty, LEF and GDS, technology LEF, device models |
| `examples/` | outputs of the four example banks |

## Naming

- Banks are named `<words>x<bits>`, for example `gt3_sram_bank_1024x64`.
- Arrays are named `<rows>x<cols>`, for example `gt3_sram_array_256x256`.

## How to cite

If you use GTRAM, please cite

D. Jang, S. Jung, M. M. R. Nayan, S. P. Gooty, P. Kumar, M. N. H. Shazon,
S. J. Ram, and A. Naeemi, "Invited: GT2N Open-Source 2nm Nanosheet PDK for ML
Hardware and CAD Research," in Proc. ACM/IEEE International Symposium on
Machine Learning for CAD (MLCAD), Jeju Island, Republic of Korea, 2026,
doi: 10.1145/3831599.3840359.

## License

BSD 3-Clause License, see `LICENSE`.
