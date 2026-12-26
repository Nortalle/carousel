"""T-19, bottom-transfer variant driven by one crank: a fixed two-phase cycle.

Phase 1: columns step (front down, back up); phase 2: both transfers at
once (bottom: front to back; top: back to front). With 2k places and
n = 2k - 2 trays, the two empty places return to their start after each
cycle, so every tray goes round the circuit. Turning the crank the other
way runs the cycle backwards. Reports, for each k and gap, the most cycles
needed to bring a tray to the front top place, turning the shorter way,
and the usable volume, with no room for the column carriers and with
30 mm a place as T-14 counted for B2. Usage: python b3_cycle.py
"""
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))  # run with python -I
import b3  # noqa: E402


def cycle(state, k):
    f, b = list(state[:k]), list(state[k:])
    assert f[0] is None and b[-1] is None
    f, b = f[1:] + [None], [None] + b[:-1]              # front down, back up
    f[0], b[0] = None, f[0]                             # bottom transfer, front to back
    f[-1], b[-1] = b[-1], None                          # top transfer, back to front
    return tuple(f + b)


def main():
    print("gap_mm,carrier_mm,places_per_column,trays,item_height_mm,max_cycles_either_way,usable_volume")
    for gap, carrier in ((10, 0), (25, 0), (10, 30), (25, 30)):
        d = (b3.DEPTH - 3 * gap) // 2
        for k in (3, 4, 5):
            n = 2 * k - 2
            start = (None,) + tuple(range(k - 1)) + tuple(range(k - 1, n)) + (None,)
            seq = [start]
            for _ in range(n):
                seq.append(cycle(seq[-1], k))
            assert seq[n] == start, "the cycle does not return"
            worst = 0
            for tray in range(n):
                fwd = next(i for i, s in enumerate(seq) if s[k - 1] == tray)
                worst = max(worst, min(fwd, n - fwd))
            H = (b3.HEIGHT - gap) / k - gap
            item = H - b3.WALL - carrier
            per = (b3.WIDTH - 2 * (b3.CHAIN + gap) - 2 * b3.WALL) * (d - 2 * b3.WALL) * item / 1e9 / b3.CARCASS
            print(f"{gap},{carrier},{k},{n},{item:.0f},{worst},{n * per:.1%}")


if __name__ == "__main__":
    main()
