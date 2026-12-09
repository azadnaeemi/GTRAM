#!/usr/bin/env python3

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


"""GTRAM array GDS generator.

Usage:  python3 gen_sram_gds.py <nrow> <ncol> [-o OUT.gds] [--cells DIR]

Writes gt3_sram_array_<nrow>x<ncol>.gds (rows x cols, the same naming as lef/gen_sram_lef.pl), a
hierarchical GDSII built by tiling the leaf-cell GDS in --cells (default: ./cells next to this script).
Outline, pin shapes and pin labels follow the LEF that gen_sram_lef.pl writes for the same size:
origin (0,0), SIZE nrow*0.084+0.882 by ncol*0.288+0.576 um, pins on the same layers and coordinates.

Floorplan (x = rows at 0.084 um, y = columns at 0.288 um), identical to the hand-built GT3 colgroups:
  * ncol/4 column groups (one per data bit) gt3_sramcolgrp_<nrow>x4, 1.152 um tall, stacked in y;
    ncol/8 below and ncol/8 above a 0.576 um wordline-driver strip.
  * a column group = sramcol_x<nrow/2> (left rows) | periphery 0.798 um (8 prech/ymux, write driver,
    sense amp, read latch, fillers) | sramcol_x<nrow/2> (right rows), routing as in the hand layout.
  * the strip holds one sram_wl_driver_x4 per row (wl[i] input on M3) and sram_filler cells.
  * array-level routing: din/dout M4 lines and V3 per bit, sae V3/M4/V4 jog per bit, full-height M5
    control lines, full-width BPR vdd/vss rails, prBoundary outline (235/5).

Leaf cells: <cells>/<name>.gds, each holding a structure <name> (plus any sub-structures it uses).

Dependencies: Python 3.6+ standard library only (built-in GDSII reader/writer).
"""
import argparse
import os
import struct
import sys
import time

DBU_UM = 0.0005            # database unit: 0.5 nm (same as the leaf GDS streamed from the layout tool)
UNITS = (DBU_UM, DBU_UM * 1e-6)


def d(um):
    """um -> integer database units (exact for every coordinate used here)."""
    n = um / DBU_UM
    r = int(round(n))
    if abs(n - r) > 1e-6:
        raise ValueError('coordinate %r um is not on the 0.5 nm grid' % um)
    return r


# ----------------------------------------------------------------------------------------------
# GDSII records
# ----------------------------------------------------------------------------------------------
HEADER, BGNLIB, LIBNAME, UNITS_R, ENDLIB = 0x0002, 0x0102, 0x0206, 0x0305, 0x0400
BGNSTR, STRNAME, ENDSTR = 0x0502, 0x0606, 0x0700
BOUNDARY, SREF, AREF, TEXT = 0x0800, 0x0A00, 0x0B00, 0x0C00
LAYER, DATATYPE, XY, ENDEL, SNAME, COLROW = 0x0D02, 0x0E02, 0x1003, 0x1100, 0x1206, 0x1302
TEXTTYPE, PRESENTATION, STRING, STRANS, MAG, ANGLE = 0x1602, 0x1701, 0x1906, 0x1A01, 0x1B05, 0x1C05


def rec(rt, payload=b''):
    return struct.pack('>HH', len(payload) + 4, rt) + payload


def i16(*v):
    return struct.pack('>%dh' % len(v), *v)


def i32(*v):
    return struct.pack('>%di' % len(v), *v)


def gstr(s):
    b = s.encode('ascii')
    return b + (b'\0' if len(b) % 2 else b'')


def real8(x):
    if x == 0:
        return b'\0' * 8
    sign = 0x80 if x < 0 else 0
    x = abs(x)
    e = 64
    while x >= 1:
        x /= 16.0
        e += 1
    while x < 1 / 16.0:
        x *= 16.0
        e -= 1
    m = int(round(x * (1 << 56)))
    if m >= (1 << 56):
        m >>= 4
        e += 1
    return bytes([sign | e]) + m.to_bytes(7, 'big')


def unreal8(b):
    if b == b'\0' * 8:
        return 0.0
    sign = -1.0 if b[0] & 0x80 else 1.0
    e = (b[0] & 0x7F) - 64
    m = int.from_bytes(b[1:], 'big')
    return sign * m / float(1 << 56) * (16.0 ** e)


def box(layer, dt, x0, y0, x1, y1):
    if x1 < x0:
        x0, x1 = x1, x0
    if y1 < y0:
        y0, y1 = y1, y0
    return (rec(BOUNDARY) + rec(LAYER, i16(layer)) + rec(DATATYPE, i16(dt)) +
            rec(XY, i32(x0, y0, x1, y0, x1, y1, x0, y1, x0, y0)) + rec(ENDEL))


def text(layer, tt, x, y, s, mag=None):
    out = rec(TEXT) + rec(LAYER, i16(layer)) + rec(TEXTTYPE, i16(tt)) + rec(PRESENTATION, i16(5))
    if mag:
        out += rec(STRANS, i16(0)) + rec(MAG, real8(mag))
    return out + rec(XY, i32(x, y)) + rec(STRING, gstr(s)) + rec(ENDEL)


def _strans(orient):
    if orient == 'R0':
        return b''
    if orient == 'MY':      # mirror about the y axis = reflect about x, then rotate 180
        return rec(STRANS, struct.pack('>H', 0x8000)) + rec(ANGLE, real8(180.0))
    if orient == 'MX':
        return rec(STRANS, struct.pack('>H', 0x8000))
    raise ValueError(orient)


def sref(name, x, y, orient='R0'):
    return rec(SREF) + rec(SNAME, gstr(name)) + _strans(orient) + rec(XY, i32(x, y)) + rec(ENDEL)


def aref(name, x, y, ncols, nrows, dx, dy, orient='R0'):
    """Regular array; (x, y) is the origin of the element with the smallest x and y; dx, dy >= 0 are
    the steps in the parent coordinate system (lattice vectors are not affected by STRANS)."""
    if ncols == 1 and nrows == 1:
        return sref(name, x, y, orient)
    return (rec(AREF) + rec(SNAME, gstr(name)) + _strans(orient) + rec(COLROW, i16(ncols, nrows)) +
            rec(XY, i32(x, y, x + ncols * max(dx, 1), y, x, y + nrows * max(dy, 1))) + rec(ENDEL))


# ----------------------------------------------------------------------------------------------
# GDSII reader (keeps every element's records byte-for-byte)
# ----------------------------------------------------------------------------------------------
class Struct(object):
    def __init__(self, name):
        self.name = name
        self.body = []      # raw bytes of each element (BOUNDARY...ENDEL)
        self.refs = set()   # names of referenced structures


def read_gds(path):
    data = open(path, 'rb').read()
    i, structs, units, cur, el, el_refs = 0, {}, None, None, None, None
    while i + 4 <= len(data):
        ln, rt = struct.unpack('>HH', data[i:i + 4])
        if ln < 4:
            if ln == 0 and rt == 0:      # zero padding after ENDLIB
                break
            raise ValueError('%s: bad record length at byte %d' % (path, i))
        raw = data[i:i + ln]
        payload = raw[4:]
        i += ln
        if rt == UNITS_R:
            units = (unreal8(payload[:8]), unreal8(payload[8:16]))
        elif rt == BGNSTR:
            cur = None
        elif rt == STRNAME:
            cur = Struct(payload.rstrip(b'\0').decode('ascii'))
            structs[cur.name] = cur
        elif rt == ENDSTR:
            cur = None
        elif rt == ENDLIB:
            break
        elif cur is not None:
            if el is None:
                el = [raw]
                if rt not in (BOUNDARY, SREF, AREF, TEXT, 0x0900, 0x2D00, 0x1500):
                    raise ValueError('%s: unexpected record 0x%04x outside an element' % (path, rt))
            else:
                el.append(raw)
                if rt == SNAME:
                    cur.refs.add(payload.rstrip(b'\0').decode('ascii'))
                if rt == ENDEL:
                    cur.body.append(b''.join(el))
                    el = None
    if units is None:
        raise ValueError('%s: no UNITS record' % path)
    return units, structs


# ----------------------------------------------------------------------------------------------
# Layers (GT3 PDK icv_runset/gt3_techfile.layermap): drawing = 0, pin = 251; prBoundary = 235
# ----------------------------------------------------------------------------------------------
L = {'DUMMY': 4, 'BPR': 8, 'M2': 30, 'V2': 32, 'M3': 35, 'V3': 37, 'M4': 40, 'V4': 42, 'M5': 45}
PIN = 251
OUTLINE = (235, 5)          # DIEAREA/prBoundary, as in cdslib/gt3_from_apr.layermap

# ----------------------------------------------------------------------------------------------
# Geometry constants (database units, 0.5 nm)
# ----------------------------------------------------------------------------------------------
XP = d(0.084)     # row pitch (bitcell width)
YP = d(0.288)     # column pitch (bitcell height)
CG_H = 4 * YP     # column-group height 1.152
STRIP_H = 2 * YP  # wordline-driver strip 0.576
PERI = d(0.798)   # periphery between the left sramcol (ends at L+0.042) and the right half (L+0.840)
RIGHT0 = d(0.840) # x offset of the right half relative to L = nrow/2*0.084

# Column-group routing shapes: hand layout gt3_official/gt3_sramcolgrp_256x4 (L = 10.752), layer,
# x0, y0, x1, y1 in um. All lie inside the periphery; they move with L. The same 119 shapes, shifted,
# are in gt3_sramcolgrp_64x4 (checked by verify/check_colgroup_ref.py).
CG_REF_L = 10.752
CG_SHAPES = [
    ('M1', 10.934, 0.197, 10.948, 0.243), ('M1', 11.102, 0.1965, 11.116, 0.222),
    ('M1', 11.27, 0.582, 11.284, 1.124), ('M1', 11.312, 0.677, 11.326, 1.001),
    ('M2', 10.8025, 0.097, 11.5835, 0.109), ('M2', 10.8025, 0.155, 11.5835, 0.167),
    ('M2', 10.8025, 0.385, 11.5835, 0.397), ('M2', 10.8025, 0.443, 11.5835, 0.455),
    ('M2', 10.8025, 0.673, 11.5835, 0.685), ('M2', 10.8025, 0.731, 11.5835, 0.743),
    ('M2', 10.8025, 1.019, 11.5835, 1.031), ('M2', 10.837, 0.179, 11.551, 0.191),
    ('M2', 10.837, 0.467, 11.551, 0.479), ('M2', 10.837, 0.755, 11.551, 0.767),
    ('M2', 10.837, 0.961, 11.551, 0.973), ('M2', 10.837, 1.043, 11.551, 1.055),
    ('M2', 10.919, 0.361, 11.469, 0.373), ('M2', 10.919, 0.491, 11.469, 0.503),
    ('M2', 10.919, 0.649, 11.469, 0.661), ('M2', 10.919, 0.779, 11.469, 0.791),
    ('M2', 10.919, 0.937, 11.47, 0.949), ('M2', 10.919, 1.067, 11.47, 1.079),
    ('M2', 10.92, 0.073, 11.47, 0.085), ('M2', 10.92, 0.203, 11.47, 0.215),
    ('M2', 10.93, 0.227, 11.092, 0.239), ('M2', 11.0765, 0.985, 11.3305, 0.997),
    ('M2', 11.095, 0.803, 11.207, 0.815), ('M2', 11.185, 1.108, 11.29, 1.12),
    ('M3', 10.8065, 0.0, 10.8205, 1.152), ('M3', 10.8345, 0.0, 10.8485, 1.152),
    ('M3', 10.8625, 0.0, 10.8765, 1.152), ('M3', 10.8905, 0.0, 10.9045, 1.152),
    ('M3', 10.99, 0.0, 11.004, 1.152), ('M3', 11.018, 0.0, 11.032, 1.152),
    ('M3', 11.046, 0.0, 11.06, 1.152), ('M3', 11.074, 0.223, 11.088, 0.3195),
    ('M3', 11.074, 0.681, 11.088, 0.953), ('M3', 11.102, 0.1695, 11.116, 0.3195),
    ('M3', 11.102, 0.681, 11.116, 1.083), ('M3', 11.152, 0.0, 11.166, 1.152),
    ('M3', 11.18, 0.727, 11.194, 0.927), ('M3', 11.4815, 0.0, 11.4955, 1.152),
    ('M3', 11.5095, 0.0, 11.5235, 1.152), ('M3', 11.5375, 0.0, 11.5515, 1.152),
    ('M3', 11.5655, 0.0, 11.5795, 1.152), ('M4', 10.772, 0.288, 10.8265, 0.309),
    ('M4', 10.803, 0.33, 10.8575, 0.351), ('M4', 10.846, 0.372, 10.9005, 0.393),
    ('M4', 10.8825, 0.414, 10.937, 0.435), ('M4', 10.962, 0.2165, 11.01, 0.2375),
    ('M4', 11.004, 0.0125, 11.046, 0.0335), ('M4', 11.04, 0.1745, 11.088, 0.1955),
    ('M4', 11.449, 0.414, 11.5035, 0.435), ('M4', 11.4855, 0.372, 11.54, 0.393),
    ('M4', 11.5285, 0.33, 11.583, 0.351), ('M4', 11.5595, 0.288, 11.614, 0.309),
    ('M5', 10.78, 0.0, 10.801, 1.152), ('M5', 10.822, 0.0, 10.843, 1.152),
    ('M5', 10.864, 0.0, 10.885, 1.152), ('M5', 10.906, 0.0, 10.927, 1.152),
    ('M5', 10.9725, 0.0, 10.9935, 1.152), ('M5', 11.0145, 0.0, 11.0355, 1.152),
    ('M5', 11.0565, 0.0, 11.0775, 1.152), ('M5', 11.459, 0.0, 11.48, 1.152),
    ('M5', 11.501, 0.0, 11.522, 1.152), ('M5', 11.543, 0.0, 11.564, 1.152),
    ('M5', 11.585, 0.0, 11.606, 1.152), ('V1', 10.934, 0.073, 10.948, 0.085),
    ('V1', 10.934, 0.227, 10.948, 0.239), ('V1', 11.102, 0.203, 11.116, 0.215),
    ('V1', 11.102, 0.803, 11.116, 0.815), ('V1', 11.27, 1.108, 11.284, 1.12),
    ('V1', 11.312, 0.985, 11.326, 0.997), ('V2', 10.8065, 1.019, 10.8205, 1.031),
    ('V2', 10.8345, 0.731, 10.8485, 0.743), ('V2', 10.8625, 0.443, 10.8765, 0.455),
    ('V2', 10.8905, 0.155, 10.9045, 0.167), ('V2', 10.99, 0.121, 11.004, 0.133),
    ('V2', 11.018, 0.017, 11.032, 0.029), ('V2', 11.046, 0.179, 11.06, 0.191),
    ('V2', 11.046, 0.467, 11.06, 0.479), ('V2', 11.046, 0.755, 11.06, 0.767),
    ('V2', 11.046, 1.043, 11.06, 1.055), ('V2', 11.074, 0.227, 11.088, 0.239),
    ('V2', 11.074, 0.361, 11.088, 0.373), ('V2', 11.074, 0.649, 11.088, 0.661),
    ('V2', 11.074, 0.937, 11.088, 0.949), ('V2', 11.102, 0.203, 11.116, 0.215),
    ('V2', 11.102, 0.491, 11.116, 0.503), ('V2', 11.102, 0.779, 11.116, 0.791),
    ('V2', 11.102, 1.067, 11.116, 1.079), ('V2', 11.18, 0.803, 11.194, 0.815),
    ('V2', 11.186, 0.606, 11.2, 0.618), ('V2', 11.4815, 0.097, 11.4955, 0.109),
    ('V2', 11.5095, 0.385, 11.5235, 0.397), ('V2', 11.5375, 0.673, 11.5515, 0.685),
    ('V2', 11.5655, 0.961, 11.5795, 0.973), ('V3', 10.8065, 0.288, 10.8205, 0.309),
    ('V3', 10.8345, 0.33, 10.8485, 0.351), ('V3', 10.8625, 0.372, 10.8765, 0.393),
    ('V3', 10.8905, 0.414, 10.9045, 0.435), ('V3', 10.99, 0.2165, 11.004, 0.2375),
    ('V3', 11.018, 0.0125, 11.032, 0.0335), ('V3', 11.046, 0.1745, 11.06, 0.1955),
    ('V3', 11.4815, 0.414, 11.4955, 0.435), ('V3', 11.5095, 0.372, 11.5235, 0.393),
    ('V3', 11.5375, 0.33, 11.5515, 0.351), ('V3', 11.5655, 0.288, 11.5795, 0.309),
    ('V4', 10.78, 0.288, 10.801, 0.309), ('V4', 10.822, 0.33, 10.843, 0.351),
    ('V4', 10.864, 0.372, 10.885, 0.393), ('V4', 10.906, 0.414, 10.927, 0.435),
    ('V4', 10.9725, 0.2165, 10.9935, 0.2375), ('V4', 11.0145, 0.0125, 11.0355, 0.0335),
    ('V4', 11.0565, 0.1745, 11.0775, 0.1955), ('V4', 11.459, 0.414, 11.48, 0.435),
    ('V4', 11.501, 0.372, 11.522, 0.393), ('V4', 11.543, 0.33, 11.564, 0.351),
    ('V4', 11.585, 0.288, 11.606, 0.309),
]
LAYERS_ALL = {'M1': 25, 'V1': 27, 'M2': 30, 'V2': 32, 'M3': 35, 'V3': 37, 'M4': 40, 'V4': 42, 'M5': 45}

# Column-group placements (hand layout, L = 10.752): (cell, x - L in um, y, nrows, dy, orient)
CG_PERIPHERY = [
    ('sram_prech_ymux_v2', 0.042, 0.0, 4, 0.288, 'R0'),
    ('sram_write_driver_v2', 0.168, 0.0, 1, 0.0, 'R0'),
    ('sram_senseamp_v2', 0.252, 0.288, 1, 0.0, 'R0'),
    ('sram_srlatch_v2', 0.252, 0.72, 1, 0.0, 'R0'),
    ('sram_prech_ymux_v2', 0.840, 0.0, 4, 0.288, 'MY'),
    ('sram_filler', 0.630, 0.0, 8, 0.144, 'R0'),
    ('sram_filler', 0.168, 0.288, 6, 0.144, 'R0'),
    ('sram_filler', 0.546, 0.72, 3, 0.144, 'R0'),
]

LEAVES = ['sram_senseamp_v2', 'sram_srlatch_v2', 'sram_filler']
# Wordline driver: sram_wl_driver_x4_r1 = the layout of sram_wl_driver_x4 without its two edge DUMMY lines
# (array version; at the 0.084 row pitch each edge gate is an active gate of the neighbour). Placed R0 at
# x = i*0.084 (+0.84 for the right half); the strip draws DUMMY at the row ends.
DEFAULT_WLDRV = 'sram_wl_driver_x4_r1'
# Default: the 20/24 nm bitcell, revision r1 (V1/V2 aligned to the widened lines), with the r1 prech/ymux
# (20 nm bitline stubs) and the r1 write driver (M0 corner-spacing fix).
DEFAULT_BITCELL = 'gt3_6t_sram122_arr_bl20_wl24_r1'
DEFAULT_WDRV = 'sram_write_driver_v2_r1'


def default_prech(bitcell):
    return 'sram_prech_ymux_v2_r1'


# ----------------------------------------------------------------------------------------------
def load_leaves(cells_dir, names):
    """Return an ordered dict name->Struct for all needed structures."""
    lib = {}
    for name in names:
        path = os.path.join(cells_dir, name + '.gds')
        if not os.path.isfile(path):
            raise SystemExit('ERROR: leaf cell GDS missing: %s' % path)
        units, structs = read_gds(path)
        if abs(units[0] - UNITS[0]) > 1e-12 or abs(units[1] - UNITS[1]) > 1e-18:
            raise SystemExit('ERROR: %s has units %r, expected %r' % (path, units, UNITS))
        if name not in structs:
            raise SystemExit('ERROR: %s does not contain structure %s' % (path, name))
        need, todo = [], [name]
        while todo:
            n = todo.pop()
            if n in need:
                continue
            if n not in structs:
                raise SystemExit('ERROR: %s: structure %s references missing %s' % (path, name, n))
            need.append(n)
            todo.extend(sorted(structs[n].refs))
        for n in reversed(need):
            if n in lib and lib[n].body != structs[n].body:
                raise SystemExit('ERROR: structure %s defined differently in two leaf files' % n)
            lib[n] = structs[n]
    return lib


def build(nrow, ncol, cells_dir, bitcell, prech=None, wdrv=DEFAULT_WDRV, wldrv=DEFAULT_WLDRV):
    prech = prech or default_prech(bitcell)
    use = {'sram_prech_ymux_v2': prech, 'sram_write_driver_v2': wdrv}
    if nrow < 4 or nrow % 4 or ncol < 8 or ncol % 8:
        raise SystemExit('ERROR: need nrow a multiple of 4 (>= 4) and ncol a multiple of 8 (>= 8)')
    half = nrow // 2
    Lx = half * XP                       # x where the periphery region starts (nrow/2 * 0.084)
    W = nrow * XP + d(0.882)
    H = ncol * YP + 2 * YP
    ncg = ncol // 4
    y_strip = (ncol // 8) * CG_H         # = ncol/2 * 0.288
    top = 'gt3_sram_array_%dx%d' % (nrow, ncol)
    col = 'sramcol_x%d' % half
    cg = 'gt3_sramcolgrp_%dx4' % nrow
    strip = 'gt3_sram_wldrv_strip_%d' % nrow

    lib = load_leaves(cells_dir, [bitcell, prech, wdrv, wldrv] + LEAVES)
    structs = []                          # (name, [element bytes]) in write order
    for n, s in lib.items():
        structs.append((n, s.body))

    # sramcol_x<half>: half rows of bitcells, R0 at 0.168k and MY interleaved, edge DUMMY at both ends
    npair = half // 2
    lc = Lx + d(0.042)                   # sramcol width
    body = [aref(bitcell, 0, 0, npair, 1, 2 * XP, 0, 'R0'),
            aref(bitcell, lc - (npair - 1) * 2 * XP, 0, npair, 1, 2 * XP, 0, 'MY'),
            box(L['DUMMY'], 0, -d(0.0075), 0, d(0.0075), YP),
            box(L['DUMMY'], 0, lc - d(0.0075), 0, lc + d(0.0075), YP)]
    structs.append((col, body))

    # column group
    dl = Lx - d(CG_REF_L)
    body = [aref(col, 0, 0, 1, 4, 0, YP, 'R0'), aref(col, Lx + RIGHT0, 0, 1, 4, 0, YP, 'R0')]
    for cell, xo, yo, nr, dy, orient in CG_PERIPHERY:
        cell = use.get(cell, cell)
        body.append(aref(cell, Lx + d(xo), d(yo), 1, nr, 0, d(dy), orient))
    for lay, a, b, c, e in CG_SHAPES:
        body.append(box(LAYERS_ALL[lay], 0, d(a) + dl, d(b), d(c) + dl, d(e)))
    structs.append((cg, body))

    # wordline-driver strip
    body = [aref(wldrv, 0, 0, half, 1, XP, 0, 'R0'),
            aref(wldrv, Lx + RIGHT0, 0, half, 1, XP, 0, 'R0'),
            aref('sram_filler', Lx + d(0.042), 0, 9, 4, XP, d(0.144), 'R0')]
    for x in (0, Lx + RIGHT0, W):
        body.append(box(L['DUMMY'], 0, x - d(0.0075), 0, x + d(0.0075), STRIP_H))
    structs.append((strip, body))

    # top
    body = [box(OUTLINE[0], OUTLINE[1], 0, 0, W, H),
            aref(cg, 0, 0, 1, ncol // 8, 0, CG_H, 'R0'),
            aref(cg, 0, y_strip + STRIP_H, 1, ncol // 8, 0, CG_H, 'R0'),
            sref(strip, 0, y_strip)]
    pins = []                            # (name, layer, x0, y0, x1, y1) exactly as in the LEF

    def pin(name, lay, x0, y0, x1, y1, drawn=True):
        if drawn:
            body.append(box(L[lay], 0, x0, y0, x1, y1))
        body.append(box(L[lay], PIN, x0, y0, x1, y1))
        body.append(text(L[lay], PIN, (x0 + x1) // 2, (y0 + y1) // 2, name))
        pins.append((name, lay, x0, y0, x1, y1))

    # wl[i]: M3 input of the row's wordline driver (drawn inside the driver cell)
    for i in range(nrow):
        x = d(0.056) + i * XP + (RIGHT0 if i >= half else 0)
        pin('wl[%d]' % i, 'M3', x, y_strip + d(0.054), x + d(0.014), y_strip + d(0.522), drawn=False)
    # per data bit: din / dout M4 lines with V3 to the column group, sae V3-M4-V4 jog
    for i in range(ncg):
        y = i * CG_H + (STRIP_H if i >= ncol // 8 else 0)
        body.append(box(L['V3'], 0, Lx + d(0.455), y + d(0.0945), Lx + d(0.469), y + d(0.1155)))
        pin('din[%d]' % i, 'M4', 0, y + d(0.0945), W, y + d(0.1155))
        body.append(box(L['V3'], 0, Lx + d(0.428), y + d(0.8165), Lx + d(0.442), y + d(0.8375)))
        pin('dout[%d]' % i, 'M4', 0, y + d(0.8165), W, y + d(0.8375))
        body.append(box(L['V3'], 0, Lx + d(0.434), y + d(0.4895), Lx + d(0.448), y + d(0.5105)))
        body.append(box(L['V3'], 0, Lx + d(0.400), y + d(0.4895), Lx + d(0.414), y + d(0.5105)))
        body.append(box(L['M4'], 0, Lx + d(0.395), y + d(0.4895), Lx + d(0.453), y + d(0.5105)))
        body.append(box(L['V4'], 0, Lx + d(0.4135), y + d(0.4895), Lx + d(0.4345), y + d(0.5105)))
    # full-height M5 control lines (continuous through the strip)
    pin('sae', 'M5', Lx + d(0.4135), 0, Lx + d(0.4345), H)
    for k in range(4):
        x = Lx + d(0.028) + k * d(0.042)
        pin('ysel[%d]' % (3 - k), 'M5', x, 0, x + d(0.021), H)
        x = Lx + d(0.028 + 0.679) + k * d(0.042)
        pin('yseln[%d]' % k, 'M5', x, 0, x + d(0.021), H)
    for name, off in (('wrenan', 0.0), ('wrena', 0.042), ('blprechn', 0.084)):
        x = Lx + d(0.028 + 0.1925 + off)
        pin(name, 'M5', x, 0, x + d(0.021), H)
    # BPR power rails, full width, every 0.144 um alternating vss / vdd
    for i in range(ncol + 3):
        pin('vss', 'BPR', 0, -d(0.016) + i * YP, W, d(0.016) + i * YP)
    for i in range(ncol + 2):
        pin('vdd', 'BPR', 0, d(0.128) + i * YP, W, d(0.160) + i * YP)
    structs.append((top, body))
    return top, structs, pins, (W, H)


def write_gds(path, libname, structs):
    t = time.gmtime(int(os.environ.get('SOURCE_DATE_EPOCH', time.time())))
    stamp = i16(t.tm_year, t.tm_mon, t.tm_mday, t.tm_hour, t.tm_min, t.tm_sec)
    with open(path, 'wb') as f:
        f.write(rec(HEADER, i16(600)) + rec(BGNLIB, stamp + stamp) + rec(LIBNAME, gstr(libname)) +
                rec(UNITS_R, real8(UNITS[0]) + real8(UNITS[1])))
        for name, body in structs:
            f.write(rec(BGNSTR, stamp + stamp) + rec(STRNAME, gstr(name)))
            for el in body:
                f.write(el)
            f.write(rec(ENDSTR))
        f.write(rec(ENDLIB))


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('nrow', type=int, help='rows (wordlines), multiple of 4')
    ap.add_argument('ncol', type=int, help='columns (bitline pairs), multiple of 8')
    ap.add_argument('-o', '--output', help='output GDS (default gt3_sram_array_<nrow>x<ncol>.gds)')
    ap.add_argument('--cells', default=os.path.join(os.path.dirname(os.path.abspath(__file__)), 'cells'),
                    help='leaf-cell GDS directory (default: cells/ next to this script)')
    a = ap.parse_args(argv)
    top, structs, pins, (W, H) = build(a.nrow, a.ncol, a.cells, DEFAULT_BITCELL, None, DEFAULT_WDRV, DEFAULT_WLDRV)
    out = a.output or top + '.gds'
    write_gds(out, 'GTRAM', structs)
    print('wrote %s  top=%s  size=%.4f x %.4f um  structures=%d  pins=%d' %
          (out, top, W * DBU_UM, H * DBU_UM, len(structs), len(pins)))
    return 0


if __name__ == '__main__':
    sys.exit(main())
