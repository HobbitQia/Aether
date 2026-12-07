#!/usr/bin/env python3
"""Check task execution against plain integer reference implementations."""
import argparse
import json
from pathlib import Path
import random

from check_task_semantics import compare, run


def i32(value):
    return (value + 2**31) % 2**32 - 2**31


def harris_reference(seed):
    """Independent scalar implementation of the saved 64x64 Harris input.

    All ten argument buffers, including untouched border elements, remain
    observable. Arithmetic follows the source's i32 wrap and signed division.
    """
    rng = random.Random(seed)
    a = [[rng.randint(-2, 2) for _ in range(64*64)] for _ in range(10)]
    for i in range(1, 63):
        for j in range(1, 63):
            k = i*64+j
            x = lambda di, dj: a[0][(i+di)*64+j+dj]
            a[1][k] = i32(x(-1,1)-x(-1,-1)+2*x(-1,0)-2*x(1,0)+x(1,1)-x(1,-1))
            a[2][k] = i32(x(1,-1)-x(-1,-1)+2*x(0,-1)-2*x(0,1)+x(1,1)-x(-1,1))
            a[3][k] = i32(a[1][k]*a[1][k])
            a[4][k] = i32(a[2][k]*a[2][k])
            a[5][k] = i32(a[1][k]*a[2][k])
    for source, dest in [(3,6),(4,7),(5,8)]:
        for i in range(2, 62):
            for j in range(2, 62):
                value = i32(sum(a[source][(i+di)*64+j+dj] * wi * wj
                    for di,wi in [(-1,1),(0,2),(1,1)]
                    for dj,wj in [(-1,1),(0,2),(1,1)]))
                a[dest][i*64+j] = (abs(value)//16) * (-1 if value < 0 else 1)
    for i in range(2, 62):
        for j in range(2, 62):
            k=i*64+j
            a[9][k]=i32(a[6][k]*a[7][k]-a[8][k]*a[8][k]-4*(a[6][k]+a[7][k])**2)
    return a


def reference(app, seed):
    if app == "harris":
        return harris_reference(seed)
    sizes = ([16, 16] + [256] * 8 + [16] * 7 if app == "lstm" else
             [16, 256, 16, 16, 1, 256, 16, 256, 16, 256, 16, 16, 256, 16])
    rng = random.Random(seed)
    a = [[rng.randint(-2, 2) for _ in range(n)] if n > 1 else [3] for n in sizes]

    def gemv(out, x, w, transpose=False):
        for i in range(16):
            for j in range(16):
                matrix_index = j * 16 + i if transpose else i * 16 + j
                a[out][i] = i32(a[out][i] + i32(a[x][j] * a[w][matrix_index]))

    if app == "lstm":
        for gate in range(4):
            gemv(10 + gate, 0, 2 + gate)
        for gate in range(4):
            gemv(10 + gate, 1, 6 + gate)
        for i in range(16):
            a[15][i] = i32(i32(a[11][i] * a[14][i]) + i32(a[10][i] * a[13][i]))
        for i in range(16):
            a[16][i] = i32(a[12][i] * i32(a[15][i] * a[15][i]))
    else:
        gemv(2, 0, 1)
        for i in range(16):
            a[3][i] = i32(i32(a[2][i] * a[2][i]) + 1)
        for i in range(16):
            v, d = a[3][i], a[4][0]
            a[3][i] = (abs(v) // abs(d)) * (-1 if (v < 0) != (d < 0) else 1)
        gemv(6, 3, 5, transpose=True)
        gemv(8, 6, 7)
        gemv(10, 6, 9)
        for i in range(16):
            a[11][i] = i32(a[8][i] * a[10][i])
        gemv(13, 11, 12)
    return a

