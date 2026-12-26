# Spike: mechanism (T-01 to T-03, T-13 to T-19)

Throwaway models of the feasibility spike, never merged. Results are reported
in `docs/00-framing/spike.md` on `main`.

- `a1.py`: continuous carousel (A1) layout search and clearance check.
- `a2.py`: stepwise carousel (A2) clearance, steps to the front and usable
  volume.
- `pat.py`: paternoster turning from front to back (B), T-13.
- `b2.py`: stepwise paternoster turning from front to back (B2), T-14; reuses `a2.py`.
- `pat_tall.py`: continuous paternoster in taller cabinets, T-15; reuses `pat.py`.
- `pat_side.py`: continuous paternoster with side pivots, T-16; reuses `pat.py` and `pat_tall.py`.
- `pat_rr.py`: continuous paternoster on a rounded-rectangle loop, two or four pivots per tray, T-17; `pat_rr_n.py`: the same for a fixed number of trays.
- `pat_u.py`: paternoster on an inverted-U track, trays in a sliding train, T-18.
- `b3.py`, `b3_cycle.py`: counter-moving columns with transfers at the top (and the bottom), T-19.
- `Dockerfile.model`: the pinned image both run in.
- `a1-results.csv`, `a2-results.csv`, `pat-results.csv`, `b2-results.csv`, `pat-tall-results.csv`, `pat-side-results.csv`, `pat-rr-results.csv`, `pat-rr-n-results.csv`, `pat-u-results.csv`, `b3-results.csv`: outputs, with the 10 % sensitivity
  cases (depth 468 and 572 mm, item height 252 and 308 mm).
