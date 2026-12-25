"""T-15: effect of the cabinet height on the continuous paternoster (B).

Reuses pat.py (same loop, tray envelope, hanger and chain allowances, and
clearance check). For each usable height it reports, with 10 mm gaps:
- "max volume": the passing layout with the highest usable volume
  (envelope height 100-400 mm);
- "max trays": the passing layout with the most trays when every tray has at
  least 150 mm of item height (envelope 190 mm), then the highest volume.
Volumes are shares of that cabinet's own inner volume (564 x 520 x height).
Usage: python pat_tall.py height [height ...]
"""
import math
import os
import sys
from itertools import product

sys.path.insert(0, os.path.dirname(__file__))  # run with python -I
import pat  # noqa: E402

WIDTH, DEPTH, GAP = 564.0, 520.0, 10


def search(height, envelopes, key):
    own = WIDTH * DEPTH * height / 1e9
    found = []
    for n, d, H, R, L in product(range(2, 25), range(150, 251, 10), envelopes,
                                 range(80, 261, 5), range(0, int(height), 20)):
        P = 2 * L + 2 * math.pi * R
        if (R + d / 2 > DEPTH / 2 - GAP or L + 2 * R + H > height - 2 * GAP
                or 2 * R < d + GAP or P / n < H + GAP):
            continue
        v = pat.volume_share(n, WIDTH, d, H, GAP) * pat.CARCASS_VOLUME / own
        found.append((key(n, v), v, n, R, L, d, H))
    found.sort(reverse=True)
    for _, v, n, R, L, d, H in found:
        if pat.min_distance(n, R, L, d, H, DEPTH, height, GAP + H + R) >= GAP:
            return v, n, R, L, d, H
    return None


def main():
    print("height_mm,case,trays,R_mm,L_mm,tray_depth_mm,item_height_mm,max_pitches,usable_volume_own")
    for height in (float(a) for a in sys.argv[1:]):
        for case, envs, key in (("max volume", range(100, 401, 20), lambda n, v: v),
                                ("max trays", (190,), lambda n, v: (n, v))):
            r = search(height, envs, key)
            if r:
                v, n, R, L, d, H = r
                print(f"{height:.0f},{case},{n},{R},{L},{d},{H - pat.WALL - pat.HANGER},{n // 2},{v:.1%}",
                      flush=True)
            else:
                print(f"{height:.0f},{case},none,,,,,,", flush=True)


if __name__ == "__main__":
    main()
