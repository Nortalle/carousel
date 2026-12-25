"""T-01 and T-03 for concept A1, the continuous carousel.

n trays ride a stadium-shaped loop lying flat: two straight runs of length L
along the depth, joined by half-circle tray turns of radius R. Each tray is a
rounded rectangle (width w across the loop, length l along it, corner radius
rc), fixed to the loop at its centre and turning with it. The trays are
equally spaced along the loop.
For each layout the check samples 360 positions of one full loop, at most
5 mm of travel apart, and records the smallest distance between two trays and
between a tray and the plan edges. A layout passes if every tray stays in the
plan and that smallest distance is at least the gap (10 or 25 mm).
The search keeps, for each gap, the passing layout with the largest usable
volume. Usage: python a1.py [width depth item_height [min_trays_per_level]]
"""
import math
import sys
from itertools import product

from shapely import affinity
from shapely.geometry import Point, box

WALL = 9
LEVELS = 2
ITEM_H = 280
CARCASS_VOLUME = 564 * 520 * 684 / 1e9


def rounded_rect(w, l, rc):
    return box(-w / 2 + rc, -l / 2 + rc, w / 2 - rc, l / 2 - rc).buffer(rc, quad_segs=8)


def loop_point(s, R, L):
    """Centre position and heading (degrees) at arc length s along the loop."""
    P = 2 * L + 2 * math.pi * R
    s %= P
    if s < L:                                  # right run, going to the back
        return R, -L / 2 + s, 90
    s -= L
    if s < math.pi * R:                        # back turn
        a = s / R
        return R * math.cos(a), L / 2 + R * math.sin(a), 90 + math.degrees(a)
    s -= math.pi * R
    if s < L:                                  # left run, coming to the front
        return -R, L / 2 - s, 270
    s -= L
    a = s / R                                  # front turn
    return -R * math.cos(a), -L / 2 - R * math.sin(a), 270 + math.degrees(a)


def min_distance(n, R, L, w, l, rc, width, depth, samples=360):
    shape = rounded_rect(w, l, rc)
    plan = box(-width / 2, -depth / 2, width / 2, depth / 2)
    P = 2 * L + 2 * math.pi * R
    samples = max(samples, math.ceil(P / n / 5) * n)
    worst = float("inf")
    for k in range(samples):
        trays = []
        for i in range(n):
            x, y, h = loop_point(k * P / samples + i * P / n, R, L)
            trays.append(affinity.translate(affinity.rotate(shape, h - 90, origin=(0, 0)), x, y))
        for t in trays:
            if not plan.contains(t):
                return -1.0
            worst = min(worst, plan.exterior.distance(t))
        for a in range(n):
            for b in range(a + 1, n):
                worst = min(worst, trays[a].distance(trays[b]))
                if worst < 0.01:
                    return worst
    return worst


def volume_share(n, w, l, rc, item_h):
    inner = rounded_rect(w, l, rc).buffer(-WALL).area / 1e6
    return n * inner * (item_h / 1000) * LEVELS / CARCASS_VOLUME


def main():
    args = sys.argv[1:] or ["564", "520", str(ITEM_H)]
    width, depth, item_h = (float(a) for a in args[:3])
    min_n = int(args[3]) if len(args) > 3 else 2
    print(f"# plan {width:.0f} x {depth:.0f} mm, item height {item_h:.0f} mm, {LEVELS} levels, at least {min_n} trays per level")
    print("gap_mm,trays_per_level,R_mm,L_mm,tray_mm,corner_mm,min_distance_mm,usable_volume")
    for gap in (10, 25):
        candidates = []
        for n, w, l, R, L in product(range(min_n, 7), range(120, 281, 10), range(100, 401, 10),
                                     range(20, 281, 10), range(0, 401, 10)):
            rc = min(w, l) / 2 * 0.6          # rounded ends: corner radius 60 % of half width
            P = 2 * L + 2 * math.pi * R
            if (R + w / 2 > width / 2 - gap or L / 2 + R + w / 2 > depth / 2 - gap
                    or L / 2 + l / 2 > depth / 2 - gap or P / n < l + gap):
                continue                      # cannot pass: quick necessary bounds
            candidates.append((volume_share(n, w, l, rc, item_h), n, R, L, w, l, rc))
        candidates.sort(reverse=True)
        print(f"# gap {gap}: {len(candidates)} layouts within the quick bounds", flush=True)
        for v, n, R, L, w, l, rc in candidates:
            d = min_distance(n, R, L, w, l, rc, width, depth)
            if d >= gap:
                print(f"{gap},{n},{R},{L},{w}x{l},{rc:.0f},{d:.1f},{v:.1%}", flush=True)
                break
        else:
            print(f"{gap},none,,,,,,")

if __name__ == "__main__":
    main()
