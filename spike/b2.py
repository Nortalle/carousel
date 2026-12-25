"""T-14 for concept B2, a stepwise paternoster turning from front to back.

The A2 grid stood on its side: in the depth-height section, places form 2
columns (front and back) x k rows, with one place empty. A step lifts,
lowers or moves across (front <-> back) one tray into the empty place; trays
keep their orientation. Trays are the full width less 20 mm of guide and the
gap on each side. Each place is a tray envelope: 9 mm bottom, item space and
30 mm for the carrier that lifts it. Clearance and steps use the A2 code.
Usage: python b2.py [width depth height]
"""
import sys
from itertools import product

sys.path.insert(0, __import__("os").path.dirname(__file__))  # run with python -I
import a2  # noqa: E402

CARRIER = 30
GUIDE = 20


def volume_share(width, depth, height, rows, gap):
    td, th, centres = a2.layout(depth, height, rows, gap)   # columns along depth
    trays = len(centres) - 1
    inner_w = width - 2 * (GUIDE + gap) - 2 * a2.WALL
    inner_d = td - 2 * a2.WALL
    item_h = th - a2.WALL - CARRIER
    return trays * inner_w * inner_d * item_h / 1e9 / a2.CARCASS_VOLUME, item_h


def main():
    width, depth, height = (float(a) for a in (sys.argv[1:] or (564, 520, 684)))
    print(f"# section {depth:.0f} x {height:.0f} mm, width {width:.0f} mm; volumes as shares of the reference 0.2006 m3")
    print("rows,gap_mm,trays,place_mm,item_height_mm,min_clearance_mm,max_steps,usable_volume")
    for rows, gap in product((2, 3, 4), (10, 25)):
        td, th, _ = a2.layout(depth, height, rows, gap)
        v, item_h = volume_share(width, depth, height, rows, gap)
        print(f"{rows},{gap},{2 * rows - 1},{td:.0f}x{th:.0f},{item_h:.0f},"
              f"{a2.min_clearance(depth, height, rows, gap):.1f},{a2.max_steps_to_front(rows)},{v:.1%}")


if __name__ == "__main__":
    main()
