"""T-18: paternoster (B) on an inverted-U track, trays in a sliding train.

The track goes up at the back, across the top and down at the front, with
rounded top corners of radius r; there is no bottom run, so the trays form
a train at a fixed pitch q along the track and slide back and forth. Trays
are carried by two offset tracks (as T-17), so they only translate. Each
tray's envelope hangs below its reference point: d deep, H high (9 mm
bottom and the items). Column length and track width take the largest
values that fit. Access is the top row: every tray must be able to reach
a place at most ROW (25 mm) below the top run, which holds the front and
back top places. A layout passes if, at every train position
(at most 5 mm apart), every envelope stays in the section and keeps at
least the gap from the others and the carcass.
Usage: python pat_u.py chain_per_side gap [row|front] [trays]
"""
import functools
import math
import sys
from itertools import product

from shapely.geometry import box

WALL, DEPTH, HEIGHT, WIDTH = 9, 520.0, 684.0, 564.0
CARCASS = WIDTH * DEPTH * HEIGHT / 1e9


def track(s, Wl, Hl, r, y0, z0):
    """Reference point at arc length s from the back bottom."""
    b, a, q = Hl - r, Wl - 2 * r, math.pi * r / 2
    yb, yf, zt = y0 + Wl, y0, z0 + Hl
    if s <= b:
        return yb, z0 + s
    s -= b
    if s <= q:
        t = s / r
        return yb - r + r * math.cos(t), zt - r + r * math.sin(t)
    s -= q
    if s <= a:
        return yb - r - s, zt
    s -= a
    if s <= q:
        t = s / r
        return yf + r - r * math.sin(t), zt - r + r * math.cos(t)
    s -= q
    return yf, zt - r - s


def length(Wl, Hl, r):
    return 2 * (Hl - r) + (Wl - 2 * r) + math.pi * r


ROW = 25   # a tray is in the top row when it is at most this much below the top run, mm


@functools.lru_cache(maxsize=None)
def top_row(Wl, Hl, r):
    """Arc-length interval where the reference point is in the top row."""
    lo = 0.0
    while track(lo, Wl, Hl, r, 0, 0)[1] < Hl - ROW:
        lo += 1
    return lo, length(Wl, Hl, r) - lo             # the track is symmetric


ACCESS = "row"   # "row": any top place; "front": the front top place only


@functools.lru_cache(maxsize=None)
def front_place(Wl, Hl, r):
    """First arc length where the reference point is within ROW of the front column."""
    s = Hl - r
    while track(s, Wl, Hl, r, 0, 0)[0] > ROW:
        s += 1
    return s


def reaches_top(n, q, Wl, Hl, r):
    P = length(Wl, Hl, r)
    lo, hi = top_row(Wl, Hl, r)
    if ACCESS == "front":                         # within ROW of the front column and of the top run
        lo = front_place(Wl, Hl, r)
    smax = P - (n - 1) * q
    return smax >= 0 and all(max(lo - i * q, 0) <= min(hi - i * q, smax) for i in range(n))


def min_distance(n, q, Wl, Hl, r, d, H, gap):
    section = box(0, 0, DEPTH, HEIGHT)
    y0, z0 = (DEPTH - Wl) / 2, gap + H
    smax = length(Wl, Hl, r) - (n - 1) * q
    steps = max(1, math.ceil(smax / 5))
    worst = float("inf")
    for k in range(steps + 1):
        s0 = smax * k / steps
        trays = []
        for i in range(n):
            y, z = track(s0 + i * q, Wl, Hl, r, y0, z0)
            trays.append(box(y - d / 2, z - H, y + d / 2, z))
        for t in trays:
            if not section.contains(t):
                return -1.0
            worst = min(worst, section.exterior.distance(t))
        for a in range(n):
            for b in range(a + 1, n):
                worst = min(worst, trays[a].distance(trays[b]))
                if worst < gap - 0.01:
                    return worst
    return worst


def main():
    global ACCESS
    chain, gap = float(sys.argv[1]), int(sys.argv[2])
    ACCESS = sys.argv[3] if len(sys.argv) > 3 else "row"
    counts = [int(sys.argv[4])] if len(sys.argv) > 4 else range(2, 9)
    print(f"# section {DEPTH:.0f} x {HEIGHT:.0f} mm, width {WIDTH:.0f} mm, chains {chain:.0f} mm a side, gap {gap} mm, access {ACCESS}, trays {list(counts)}")
    print("gap_mm,trays,pitch_mm,track_width_mm,column_mm,corner_radius_mm,tray_depth_mm,item_height_mm,"
          "min_distance_mm,usable_volume")
    cands = []
    for n, d, H, r in product(counts, range(150, 251, 10), range(60, 401, 5), (20, 30, 40, 60, 90, 130)):
        Wl = DEPTH - 2 * gap - d
        Hl = HEIGHT - 2 * gap - H
        if Wl < d + gap or 2 * r > Wl or r > Hl:
            continue
        v = n * (WIDTH - 2 * (chain + gap) - 2 * WALL) * (d - 2 * WALL) * (H - WALL) / 1e9 / CARCASS
        for q in range(int(min(d, H) + gap), int(length(Wl, Hl, r)) + 1, 5):
            if reaches_top(n, q, Wl, Hl, r):
                cands.append((v, n, q, Wl, Hl, r, d, H))
    cands.sort(reverse=True)
    print(f"# {len(cands)} layouts reach the top row", flush=True)
    for v, n, q, Wl, Hl, r, d, H in cands:
        dist = min_distance(n, q, Wl, Hl, r, d, H, gap)
        if dist >= gap - 0.01:
            print(f"{gap},{n},{q},{Wl:.0f},{Hl:.0f},{r},{d},{H - WALL},{dist:.1f},{v:.1%}", flush=True)
            break
    else:
        print(f"{gap},none")


if __name__ == "__main__":
    main()
