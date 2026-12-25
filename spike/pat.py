"""T-13 for concept B, a paternoster turning from front to back.

The model works in the depth-height plane of the carcass (y: depth from the
front, z: height). Two chains, one on each side, carry n pivots around a
vertical stadium loop: a front column and a back column, joined by half-circle
tray turns of radius R at the top and the bottom, with straight runs of
length L. Each tray hangs below its pivot and stays level, so it only
translates. Its envelope is a rectangle d deep and H high below the pivot:
tray bottom (9 mm), item space, and a 30 mm allowance for the hanger.
The trays are equally spaced along the loop. A layout passes if, at every
sample (at most 5 mm of travel apart, at least 360 per loop), every envelope
stays in the usable section and keeps at least the gap from the other trays
and the carcass, and any tray reaches the front in at most 5 tray pitches.
The search keeps, for each gap, the passing layout with the highest usable
volume. Usage: python pat.py [width depth height]
"""
import math
import sys
from itertools import product

from shapely.geometry import box

WALL = 9
HANGER = 30          # height kept above the tray for the hanger, mm
CHAIN = 20           # width taken by each side chain, mm
MAX_PITCHES = 5      # K-01: 10 s at an assumed 2 s per tray pitch
CARCASS_VOLUME = 564 * 520 * 684 / 1e9


def loop_point(s, R, L, yc, z0):
    """Pivot position at arc length s; the loop goes up at the back."""
    P = 2 * L + 2 * math.pi * R
    s %= P
    if s < L:                                   # back column, going up
        return yc + R, z0 + s
    s -= L
    if s < math.pi * R:                         # top turn, back to front
        a = s / R
        return yc + R * math.cos(a), z0 + L + R * math.sin(a)
    s -= math.pi * R
    if s < L:                                   # front column, going down
        return yc - R, z0 + L - s
    s -= L
    a = s / R                                   # bottom turn, front to back
    return yc - R * math.cos(a), z0 - R * math.sin(a)


def min_distance(n, R, L, d, H, depth, height, z0):
    section = box(0, 0, depth, height)
    P = 2 * L + 2 * math.pi * R
    samples = max(360, math.ceil(P / n / 5) * n)
    worst = float("inf")
    yc = depth / 2
    for k in range(samples):
        trays = []
        for i in range(n):
            y, z = loop_point(k * P / samples + i * P / n, R, L, yc, z0)
            trays.append(box(y - d / 2, z - H, y + d / 2, z))
        for t in trays:
            if not section.contains(t):
                return -1.0
            worst = min(worst, section.exterior.distance(t))
        for a in range(n):
            for b in range(a + 1, n):
                worst = min(worst, trays[a].distance(trays[b]))
                if worst < 0.01:
                    return worst
    return worst


def volume_share(n, width, d, H, gap):
    inner_w = width - 2 * (CHAIN + gap) - 2 * WALL
    inner_d = d - 2 * WALL
    item_h = H - WALL - HANGER
    return n * inner_w * inner_d * item_h / 1e9 / CARCASS_VOLUME


def main():
    width, depth, height = (float(a) for a in (sys.argv[1:] or (564, 520, 684)))
    print(f"# section {depth:.0f} x {height:.0f} mm, width {width:.0f} mm")
    print("gap_mm,trays,R_mm,L_mm,tray_depth_mm,envelope_height_mm,item_height_mm,"
          "min_distance_mm,max_pitches,usable_volume")
    for gap in (10, 25):
        candidates = []
        for n, d, H, R, L in product(range(2, 2 * MAX_PITCHES + 1), range(150, 271, 10),
                                     range(80, 401, 10), range(80, 261, 5), range(0, 601, 10)):
            P = 2 * L + 2 * math.pi * R
            # Quick necessary bounds: depth, height, columns passing, spacing.
            if (R + d / 2 > depth / 2 - gap or L + 2 * R + H > height - 2 * gap
                    or 2 * R < d + gap or P / n < H + gap):
                continue
            candidates.append((volume_share(n, width, d, H, gap), n, R, L, d, H))
        candidates.sort(reverse=True)
        print(f"# gap {gap}: {len(candidates)} layouts within the quick bounds", flush=True)
        for v, n, R, L, d, H in candidates:
            z0 = gap + H + R                 # lowest pivot keeps the envelope above the floor
            dist = min_distance(n, R, L, d, H, depth, height, z0)
            if dist >= gap:
                print(f"{gap},{n},{R},{L},{d},{H},{H - WALL - HANGER},{dist:.1f},"
                      f"{n // 2},{v:.1%}", flush=True)
                break
        else:
            print(f"{gap},none,,,,,,,,")


if __name__ == "__main__":
    main()
