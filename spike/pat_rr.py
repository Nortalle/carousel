"""T-17: continuous paternoster (B) on a rounded-rectangle loop, two or four pivots per tray.

Each tray has two pivots on each side, each on its own chain loop; the two
loops of a side are identical and offset horizontally, so the tray only
translates (a parallelogram) and stays level whatever its load. The loop is
a rectangle with rounded corners: loop width Wl (between front and back
pivot columns), loop height Hl, corner radius r. r = Wl/2 gives the stadium
of T-13. The tray envelope hangs below its reference pivot: d deep and H high
(9 mm bottom and item space; pins on lugs outside the side walls, as T-16).
Each side takes 2 chain planes (CHAIN = 40 mm a side). Checks as T-13:
clearance at every sample (at most 5 mm apart), at most 5 pitches.
Usage: python pat_rr.py [chain_per_side]
"""
import math
import sys
from itertools import product

from shapely.geometry import box

WALL, DEPTH, HEIGHT, WIDTH = 9, 520.0, 684.0, 564.0
CARCASS = WIDTH * DEPTH * HEIGHT / 1e9
CHAIN = float(sys.argv[1]) if len(sys.argv) > 1 else 40.0


def loop(s, Wl, Hl, r, y0, z0):
    """Reference pivot at arc length s; up at the back, down at the front."""
    a, b = Wl - 2 * r, Hl - 2 * r                 # straight runs
    yb, yf, zb, zt = y0 + Wl, y0, z0, z0 + Hl      # back, front, bottom, top
    q = math.pi * r / 2
    # (length, function of the distance t along the segment)
    segs = [
        (b, lambda t: (yb, zb + r + t)),                                   # back, up
        (q, lambda t: (yb - r + r * math.cos(t / r), zt - r + r * math.sin(t / r))),
        (a, lambda t: (yb - r - t, zt)),                                   # top, to the front
        (q, lambda t: (yf + r - r * math.sin(t / r), zt - r + r * math.cos(t / r))),
        (b, lambda t: (yf, zt - r - t)),                                   # front, down
        (q, lambda t: (yf + r - r * math.cos(t / r), zb + r - r * math.sin(t / r))),
        (a, lambda t: (yf + r + t, zb)),                                   # bottom, to the back
        (q, lambda t: (yb - r + r * math.sin(t / r), zb + r - r * math.cos(t / r))),
    ]
    s %= perimeter(Wl, Hl, r)
    for ln, f in segs:
        if s <= ln:
            return f(s)
        s -= ln
    return segs[0][1](0)


def perimeter(Wl, Hl, r):
    return 2 * (Wl - 2 * r) + 2 * (Hl - 2 * r) + 2 * math.pi * r


def min_distance(n, Wl, Hl, r, d, H, gap):
    section = box(0, 0, DEPTH, HEIGHT)
    y0 = (DEPTH - Wl) / 2
    z0 = gap + H
    P = perimeter(Wl, Hl, r)
    samples = max(360, math.ceil(P / n / 5) * n)
    worst = float("inf")
    for k in range(samples):
        trays = []
        for i in range(n):
            y, z = loop(k * P / samples + i * P / n, Wl, Hl, r, y0, z0)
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


def coarse_fail(n, Wl, Hl, r, d, H, gap, samples=48):
    """Cheap pre-check on a few positions: a failure here is a real failure."""
    y0, z0, P = (DEPTH - Wl) / 2, gap + H, perimeter(Wl, Hl, r)
    for k in range(samples):
        pts = [loop(k * P / samples / n + i * P / n, Wl, Hl, r, y0, z0) for i in range(n)]
        for i in range(n):
            for j in range(i + 1, n):
                dy = abs(pts[i][0] - pts[j][0]) - d
                dz = abs(pts[i][1] - pts[j][1]) - H
                if math.hypot(max(dy, 0), max(dz, 0)) < gap - 0.01:
                    return True
    return False


def volume(n, d, H, gap):
    return n * (WIDTH - 2 * (CHAIN + gap) - 2 * WALL) * (d - 2 * WALL) * (H - WALL) / 1e9 / CARCASS


def main():
    print(f"# section {DEPTH:.0f} x {HEIGHT:.0f} mm, width {WIDTH:.0f} mm, chains {CHAIN:.0f} mm a side")
    print("gap_mm,trays,loop_width_mm,loop_height_mm,corner_radius_mm,tray_depth_mm,item_height_mm,"
          "min_distance_mm,max_pitches,usable_volume")
    for gap in (10, 25):
        cands = []
        for n, d, H, r, Wl, Hl in product(range(2, 11), range(150, 251, 10), range(80, 401, 10),
                                          range(30, 131, 10), range(160, 361, 10), range(100, 601, 10)):
            if (2 * r > min(Wl, Hl) or Wl < d + gap or Wl + d > DEPTH - 2 * gap
                    or Hl + H > HEIGHT - 2 * gap or Hl < H + gap):
                continue
            pitch = perimeter(Wl, Hl, r) / n
            # Two trays on one straight run need the tray depth (top and
            # bottom runs) or the tray height (columns) plus the gap.
            if (pitch < min(d, H) + gap or (Wl - 2 * r >= pitch and pitch < d + gap)
                    or (Hl - 2 * r >= pitch and pitch < H + gap)):
                continue
            cands.append((volume(n, d, H, gap), n, Wl, Hl, r, d, H))
        cands.sort(reverse=True)
        print(f"# gap {gap}: {len(cands)} layouts within the quick bounds", flush=True)
        for v, n, Wl, Hl, r, d, H in cands:
            if coarse_fail(n, Wl, Hl, r, d, H, gap):
                continue
            dist = min_distance(n, Wl, Hl, r, d, H, gap)
            if dist >= gap - 0.01:
                print(f"{gap},{n},{Wl},{Hl},{r},{d},{H - WALL},{dist:.1f},{n // 2},{v:.1%}", flush=True)
                break
        else:
            print(f"{gap},none")


if __name__ == "__main__":
    main()
