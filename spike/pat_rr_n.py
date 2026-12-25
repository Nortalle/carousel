"""T-17 with a fixed number of trays: best layout for n trays.

Same loop, checks and volume as pat_rr.py, one loop a side with diagonal
attachment (20 mm of chain a side). Usage: python pat_rr_n.py n gap
"""
import os
import sys
from itertools import product

n, gap = int(sys.argv[1]), int(sys.argv[2])
sys.argv = [sys.argv[0], "20"]
sys.path.insert(0, os.path.dirname(__file__))  # run with python -I
import pat_rr as m  # noqa: E402

cands = []
for d, H, r, Wl, Hl in product(range(150, 251, 10), range(50, 401, 10), range(30, 131, 10),
                               range(160, 361, 10), range(60, 601, 10)):
    if (2 * r > min(Wl, Hl) or Wl < d + gap or Wl + d > m.DEPTH - 2 * gap
            or Hl + H > m.HEIGHT - 2 * gap or Hl < H + gap):
        continue
    pitch = m.perimeter(Wl, Hl, r) / n
    if (pitch < min(d, H) + gap or (Wl - 2 * r >= pitch and pitch < d + gap)
            or (Hl - 2 * r >= pitch and pitch < H + gap)):
        continue
    cands.append((m.volume(n, d, H, gap), Wl, Hl, r, d, H))
cands.sort(reverse=True)
print(f"# {n} trays, gap {gap}: {len(cands)} layouts within the quick bounds", flush=True)
print("gap_mm,trays,loop_width_mm,loop_height_mm,corner_radius_mm,tray_depth_mm,item_height_mm,"
      "min_distance_mm,max_pitches,usable_volume")
for v, Wl, Hl, r, d, H in cands:
    if m.coarse_fail(n, Wl, Hl, r, d, H, gap):
        continue
    dist = m.min_distance(n, Wl, Hl, r, d, H, gap)
    if dist >= gap - 0.01:
        print(f"{gap},{n},{Wl},{Hl},{r},{d},{H - m.WALL},{dist:.1f},{n // 2},{v:.1%}", flush=True)
        break
else:
    print(f"{gap},{n},none")
