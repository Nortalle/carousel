"""T-19: counter-moving columns with a separate top transfer (concept B3).

Two columns of k places (front and back), trays full width, 245 mm deep
at most (two columns and three gaps in 520 mm). The columns move together
in opposite directions by one place: the front goes down while the back
goes up, or the reverse; a column cannot push a tray below the floor or
above the top, so the move needs the front bottom and back top places
empty (or the reverse). A separate transfer at the top moves one tray
between the front top and back top places. The search finds, for each k
and number of trays n, whether some arrangement lets every tray reach the
access place (front top, or any front place), and the most moves needed
from any arrangement of that set. Tray height: the largest that fits k
places with gaps; 9 mm bottom; pins on lugs outside the walls (as T-16);
20 mm of chain a side. With the argument bottom, a second transfer at the bottom is added.
Usage: python b3.py [gap] [bottom]
"""
import sys
from collections import deque
from itertools import permutations

WIDTH, DEPTH, HEIGHT, WALL, CHAIN = 564, 520, 684, 9, 20
CARCASS = WIDTH * DEPTH * HEIGHT / 1e9
BOTTOM = False   # a second transfer at the bottom (variant)


def moves(state, k):
    front, back = state[:k], state[k:]
    out = []
    if front[0] is None and back[-1] is None:          # front down, back up
        out.append(front[1:] + (None,) + (None,) + back[:-1])
    if front[-1] is None and back[0] is None:          # front up, back down
        out.append((None,) + front[:-1] + back[1:] + (None,))
    if (front[-1] is None) != (back[-1] is None):      # top transfer
        out.append(front[:-1] + (back[-1],) + back[:-1] + (front[-1],))
    if BOTTOM and (front[0] is None) != (back[0] is None):   # bottom transfer
        out.append((back[0],) + front[1:] + (front[0],) + back[1:])
    return out


def component(start, k):
    seen, todo = {start}, deque([start])
    while todo:
        for nxt in moves(todo.popleft(), k):
            if nxt not in seen:
                seen.add(nxt)
                todo.append(nxt)
    return seen


def worst_steps(comp, k, n, access):
    """Largest, over arrangements and trays, of the fewest moves to access."""
    worst = 0
    for tray in range(n):
        targets = [s for s in comp if any(s[p] == tray for p in access)]
        dist = {s: 0 for s in targets}
        todo = deque(targets)
        while todo:
            s = todo.popleft()
            for nxt in moves(s, k):                    # moves are reversible
                if nxt not in dist:
                    dist[nxt] = dist[s] + 1
                    todo.append(nxt)
        if len(dist) < len(comp):
            return None
        worst = max(worst, max(dist.values()))
    return worst


def main():
    global BOTTOM
    gap = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    BOTTOM = len(sys.argv) > 2 and sys.argv[2] == "bottom"
    d = (DEPTH - 3 * gap) // 2
    print(f"# gap {gap} mm, tray depth {d} mm, chains {CHAIN} mm a side, bottom transfer: {BOTTOM}")
    print("gap_mm,places_per_column,trays,access,item_height_mm,max_moves,usable_volume")
    for k in (2, 3, 4, 5):
        H = (HEIGHT - gap) / k - gap
        per = (WIDTH - 2 * (CHAIN + gap) - 2 * WALL) * (d - 2 * WALL) * (H - WALL) / 1e9 / CARCASS
        for access_name, access in (("front top", [k - 1]), ("any front place", list(range(k)))):
            best = None
            for n in range(1, 2 * k):
                found = None
                for places in permutations(range(2 * k), n):
                    start = [None] * (2 * k)
                    for tray, p in enumerate(places):
                        start[p] = tray
                    comp = component(tuple(start), k)
                    w = worst_steps(comp, k, n, access)
                    if w is not None and (found is None or w < found):
                        found = w
                    if found is not None and found <= 1:
                        break
                if found is not None:
                    best = (n, found)
            if best:
                n, w = best
                print(f"{gap},{k},{n},{access_name},{H - WALL:.0f},{w},{n * per:.1%}", flush=True)


if __name__ == "__main__":
    main()
