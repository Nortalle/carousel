"""T-16: continuous paternoster (B) with side pivots.

Same model and checks as pat.py (T-13), but each tray hangs from two pins
at the top of its side walls, on the axis of the side chains, instead of a
hanger above it: the 30 mm hanger allowance is dropped, so the envelope is
the tray itself (9 mm bottom and the item space). The pins sit in the chain
plane, outside the trays' width, so they meet no other tray.
Usage: python pat_side.py            -> best layouts, as pat.py (gaps 10, 25)
       python pat_side.py H [H ...]  -> most trays for each tray height H
                                        (envelope, mm), 10 mm gaps, as pat_tall.py
"""
import os
import sys

sys.path.insert(0, os.path.dirname(__file__))  # run with python -I
import pat  # noqa: E402
import pat_tall  # noqa: E402

# PIN_ALLOWANCE: material kept above the pivot inside the tray width, mm
# (0 when the pin is carried on a lug outside the side wall).
pat.HANGER = int(os.environ.get("PIN_ALLOWANCE", "0"))

if __name__ == "__main__":
    if len(sys.argv) == 1:
        pat.main()
    else:
        print("envelope_mm,item_height_mm,trays,R_mm,L_mm,tray_depth_mm,max_pitches,usable_volume")
        for H in (int(a) for a in sys.argv[1:]):
            v, n, R, L, d, _ = pat_tall.search(684, (H,), lambda n, v: (n, v))
            print(f"{H},{H - pat.WALL},{n},{R},{L},{d},{n // 2},{v:.1%}", flush=True)
