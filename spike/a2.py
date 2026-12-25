"""T-02 and T-03 for concept A2, the stepwise carousel.

Places form a grid of 2 columns x k rows in the usable plan, one place empty.
A step moves one tray into the neighbouring empty place, along a column or
across (cross move). Trays are rectangles that keep their orientation.
Checks, for gaps of 10 and 25 mm:
- clearance: every moving tray, sampled every 1 mm, keeps at least the gap
  from the other trays and from the carcass sides;
- steps: the most steps needed to bring any tray to a front place, from any
  arrangement (breadth-first search over the positions of that tray and the
  empty place);
- usable volume: inner tray area x item height x levels / carcass volume.
Usage: python a2.py [width depth height]
"""
import sys
from collections import deque
from itertools import product

from shapely.geometry import box

WALL = 9            # tray wall thickness, mm
LEVELS = 2
ITEM_H = 280        # item height per level, mm
MECH_H = 60         # mechanism height per level, mm
CARCASS_VOLUME = 564 * 520 * 684 / 1e9   # m3, inner volume (0.2006)


def layout(width, depth, rows, gap):
    tw = (width - 3 * gap) / 2
    td = (depth - (rows + 1) * gap) / rows
    centres = {(c, r): (gap + tw / 2 + c * (tw + gap), gap + td / 2 + r * (td + gap))
               for c in range(2) for r in range(rows)}
    return tw, td, centres


def tray(cx, cy, tw, td):
    return box(cx - tw / 2, cy - td / 2, cx + tw / 2, cy + td / 2)


def min_clearance(width, depth, rows, gap):
    """Smallest distance seen while each tray moves into the empty place."""
    tw, td, centres = layout(width, depth, rows, gap)
    plan = box(0, 0, width, depth)
    worst = float("inf")
    for empty in centres:
        for place in centres:
            if abs(place[0] - empty[0]) + abs(place[1] - empty[1]) != 1:
                continue
            (x0, y0), (x1, y1) = centres[place], centres[empty]
            others = [tray(*centres[p], tw, td) for p in centres if p not in (place, empty)]
            n = int(max(abs(x1 - x0), abs(y1 - y0))) + 1
            for i in range(n + 1):
                t = i / n
                moving = tray(x0 + t * (x1 - x0), y0 + t * (y1 - y0), tw, td)
                worst = min(worst, plan.exterior.distance(moving),
                            *(moving.distance(o) for o in others))
    return worst


def max_steps_to_front(rows):
    """Worst case, over all arrangements, of the fewest steps to the front."""
    places = list(product(range(2), range(rows)))
    worst = 0
    for target, empty in product(places, places):
        if target == empty:
            continue
        seen, queue, best = {(target, empty)}, deque([(target, empty, 0)]), None
        while queue:
            t, e, n = queue.popleft()
            if t[1] == 0:           # row 0 is at the front opening
                best = n
                break
            for dc, dr in ((1, 0), (-1, 0), (0, 1), (0, -1)):
                p = (e[0] + dc, e[1] + dr)
                if p not in places:
                    continue
                state = (e, p) if p == t else (t, p)
                if state not in seen:
                    seen.add(state)
                    queue.append((*state, n + 1))
        worst = max(worst, best)
    return worst


def volume_share(width, depth, rows, gap, item_h):
    tw, td, centres = layout(width, depth, rows, gap)
    trays = len(centres) - 1
    inner = (tw - 2 * WALL) * (td - 2 * WALL) / 1e6
    return trays * inner * (item_h / 1000) * LEVELS / CARCASS_VOLUME


def main():
    width, depth, item_h = (float(a) for a in (sys.argv[1:] or (564, 520, ITEM_H)))
    fits = LEVELS * (item_h + MECH_H) <= 684
    print(f"# plan {width:.0f} x {depth:.0f} mm, item height {item_h:.0f} mm, {LEVELS} levels; "
          f"levels fit the 684 mm usable height: {'yes' if fits else 'no'}; volumes as shares of the reference 0.2006 m3")
    print("rows,gap_mm,trays_per_level,tray_mm,min_clearance_mm,max_steps,usable_volume")
    for rows, gap in product((2, 3, 4), (10, 25)):
        tw, td, _ = layout(width, depth, rows, gap)
        print(f"{rows},{gap},{2 * rows - 1},{tw:.0f}x{td:.0f},"
              f"{min_clearance(width, depth, rows, gap):.1f},{max_steps_to_front(rows)},"
              f"{volume_share(width, depth, rows, gap, item_h):.1%}")


if __name__ == "__main__":
    main()
