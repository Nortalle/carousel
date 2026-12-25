# Spike: mechanism (T-01 to T-03, T-13)

Throwaway models of the feasibility spike, never merged. Results are reported
in `docs/00-framing/spike.md` on `main`.

- `a1.py`: continuous carousel (A1) layout search and clearance check.
- `a2.py`: stepwise carousel (A2) clearance, steps to the front and usable
  volume.
- `pat.py`: paternoster turning from front to back (B), T-13.
- `Dockerfile.model`: the pinned image both run in.
- `a1-results.csv`, `a2-results.csv`, `pat-results.csv`: outputs, with the 10 % sensitivity
  cases (depth 468 and 572 mm, item height 252 and 308 mm).
