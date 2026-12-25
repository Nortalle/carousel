# Review: feasibility spike, trial T-18 (feasibility-spike)

- Date: 2026-12-26
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: the uncommitted addition of T-18 (`git diff`): `docs/00-framing/spike.md`,
  `docs/00-framing/concept-study.md`, `CHANGELOG.md` and the new
  `docs/00-framing/spike/t18-inverted-u.csv`; `spike/pat_u.py`,
  `spike/pat-u-results.csv` and `spike/README.md` at `6856f4a` (`git show`),
  which `spike-mechanism-final` points to on `origin` (`git ls-remote`);
  read against `.claude/skills/feasibility-spike/SKILL.md`. Only T-18 is
  reviewed.
- Checks run:
  - No full re-run of the eight searches as published. Targeted runs in the
    `spike-model` image (`python -I`, `pat_u.py` from `6856f4a` on
    `sys.path`):
    - `reaches_top` and `min_distance` on the four 10 mm layouts of the
      evidence (2 trays top row, 3 and 4 trays imposed, 2 trays front): all
      reach, all give 10.0 mm. Re-sampled at 0.5 mm steps instead of 5 mm,
      the 3- and 4-tray layouts still give 10.0 mm (the floor clearance,
      exact by construction since z0 = gap + H).
    - The 3- and 4-tray searches re-run with the train's stroke limited to
      the positions access needs (from the first to the last train position
      at which some tray is in the top row), which is what a shorter column
      gives: same layouts, 22.6 % and 16.8 %.
    - The front search (2 to 8 trays) re-run with a strict front place:
      reference point at most 25 mm behind the front column and at most
      25 mm below the top run: 22.2 % (2 trays 240 mm deep, 206 mm items,
      r 20) with 10 mm gaps, 17.1 % with 25 mm gaps (F3).
    - Smallest passing pitch for 4 trays 150 mm deep, 140 mm envelope, r 60
      (no access rule): 279 mm, against 284 mm predicted by the corner bound
      d + H + 2 gap − (2 − π/2) r and 160 mm by the report's top-run
      explanation (F1).
    - The hand layout, 4 trays 240 mm deep with 205 mm items, on the model's
      track (width 260, column 450 mm), every radius of the grid and every
      pitch at 1 mm steps: no pitch that lets every tray reach the top row
      keeps trays apart (best 0.0 mm, trays touching); pitches of 346 mm and
      more keep 10 mm but no longer let every tray reach the top row (F2).
  - Hand check of the volumes, inner width 564 − 2 × (chain + gap) − 18,
    depth d − 18, item height, over 564 × 520 × 684 = 200.60 dm³:
    2 × 486 × 222 × 391 = 84.37 dm³ = 42.1 %; 2 × 446 × 222 × 391 = 38.6 %.
    All other rows match the same formula.
  - The evidence file equals `spike/pat-u-results.csv` at `6856f4a` plus its
    header line; every figure in the Summary, the T-18 table and bullets and
    `concept-study.md` matches it.
  - Code read: `track()` is continuous at its five joints, starts at the
    back bottom, ends at the front bottom, and `length()` is its arc length;
    the envelope is centred on the reference point and hangs below it;
    `top_row()` finds the first point 25 mm below the top run at 1 mm
    resolution (conservative by under 1 mm) and uses the track's symmetry
    for the other end. Track width and column length are the largest that
    fit (tray 10 mm from the front, back, floor and top); a shorter column
    is the same track with fewer train positions, so the stroke-limited
    re-run above covers it. The pitch's lower bound min(d, H) + gap is safe
    (two rectangles closer than both their depth and height plus the gap
    along a chord no longer than the pitch cannot be a gap apart); its upper
    bound is the track length; the step is 5 mm.
  - Commits: the tag `spike-mechanism-final` is at `6856f4a` on `origin`;
    the cited commits exist.

## Checklist

| Item | Result | Note |
| ---- | ------ | ---- |
| B1, B2 | n/a | Plan items; the T-18 row and its pass criterion were written after the run, and the report says so |
| B3 | pass | 42.1 % and 2 trays are below 50 % and T-17's 3 trays: Refuted follows, whatever F3 changes |
| B4 | fail | Evidence and tag exist and the reported layouts reproduce, but the hand-layout claim has no evidence and does not reproduce (F2) |
| B5 | pass | No spike branch merged; only the report, evidence and framing files change |
| M1 | pass | Image and script named in the evidence header, as for T-13 to T-17 |
| M2 | fail | No margin to 50 % and no 10 % sensitivity statement (F4); grid steps not stated (F7) |
| M3 | n/a | No ADR or answer to an open question changes |
| M4 | pass | R-02 and the concept study updated and listed |
| M5 | n/a | No maintainer check pending |
| M6 | pass | Header line present; nothing generated committed |
| M7 | pass | No part ID, scenario or parameter defined |
| M8 | n/a | Freeze not reached |
| M9 | n/a | Plan item |
| m1 | pass | T-18 placed in the Summary, the trial table and the Results |
| m2 | fail | Wording that misdescribes the layouts or the result (F5, F6, F8, F9, F10) |
| m3 | n/a | Within the time box |

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| -- | ---- | -------- | -------- | ------- | ------------------- |
| F1 | B3 | Major | `spike.md`, T-18 results, second bullet | The explanation of why 3 or 4 trays fail is wrong. Two trays on the top run need a pitch of d + gap, which is not what binds. The corner binds: while one tray has turned onto the top run and the next is still in the column, they are apart neither in depth nor in height until the sum of their offsets passes d + H. So the pitch must be at least about d + H + 2 gap − (2 − π/2) r. For 4 trays of 150 × 140 mm at r 60 this is 284 mm; the model's smallest passing pitch is 279 mm, and the reported layout uses 280 mm. The top-run bound would give 160 mm. | Replace with: "A tray turning a corner and the next tray still in the column are apart neither in depth nor in height, so a fixed pitch must be about the tray depth plus the tray envelope height plus two gaps (284 mm for 150 mm deep, 140 mm high trays at r 60; 279 mm in the model). That is twice what a column needs, so a full front column of trays at one pitch cannot also turn the corner." |
| F2 | B4 | Major | `spike.md`, T-18 results, second bullet | The hand layout (4 trays 240 mm deep, 205 mm items, "within 6–8 mm of the next tray at a corner") has no evidence: its pitch, radius and track are not given. On the model's track, no pitch that lets all 4 trays reach the top row keeps them apart: the best is 0.0 mm (touching). Pitches of 346 mm and more keep 10 mm, but then the trays no longer all reach the top row. | Delete the sentence, or replace it with: "On the model's track, 4 trays 240 mm deep with 205 mm items touch (0 mm) at every pitch that lets each reach the top row; a pitch that keeps them 10 mm apart (346 mm or more) is too long for each to reach it." |
| F3 | B3 | Major | `pat_u.py` `reaches_top`, `ACCESS == "front"`; `spike.md` Summary, T-18 table and bullets, `t18-inverted-u.csv` | The "front" interval runs from the start of the front corner to 25 mm below the top run. With a large radius it never reaches the front column. For the reported layout (r 130) the reference point is 130 mm behind the front column at the start of the interval and still 54 mm behind it, 25 mm down, at the end. The tray is never in the front place, and the search picks the largest radius of its grid. With a strict front place (at most 25 mm behind the front column and 25 mm below the top run), the best is 22.2 % (2 trays 240 mm deep, 206 mm items, r 20) with 10 mm gaps and 17.1 % with 25 mm gaps, not 24.7 % and 19.5 %. The verdict holds. | Fix the interval in `pat_u.py` (reference point within 25 mm of the front column and of the top run), re-run the two front blocks and report 22.2 % / 17.1 %, or keep the figures and state that "front" there counts any point of the front corner, up to 130 mm behind the front column. |
| F4 | M2 | Major | `spike.md`, T-18 results | Unlike T-16 and T-17, T-18 gives no margin to the threshold and no effect of a 10 % change in the estimated inputs. | Add: "Margin to 50 %: −7.9 points for the top-row rule (two fixed bins), −17.4 points (front, 3 trays). No 10 % sensitivity run; by T-13's scaling, about ±3 points, far from the threshold." Use −25.3 points for the front rule if F3 is corrected that way. |
| F5 | m2 | Minor | `spike.md`, T-18 table, third row | "4 trays imposed (full front column and one at the back top)" describes the maintainer's idea, not the layout found. At a 280 mm pitch the 464 mm front column holds at most 2 trays. At either end of the stroke the trays are spread over the back column, the top run and the front column. | Label the row "Top row, 4 trays imposed" and add a bullet: "the full front column with one tray at the back top is not possible at a fixed pitch (F1)." |
| F6 | m2 | Minor | `concept-study.md`, A2/B bullet | "an inverted-U track with a sliding train does no better (T-18)" contradicts the 42.1 % top-row figure, which is above T-17's 32.5 %. | "an inverted-U track with a sliding train does no better as a mechanism: its best top-row layout is two fixed bins (42 %), the back one out of reach under the worktop, and with access at the front it gives 24.7 % (T-18)" (22.2 % if F3 is corrected). |
| F7 | M2 | Minor | `spike.md`, T-18 trial row | The grid is not stated in full. The pitch steps by 5 mm, the tray depth is 150–250 mm in 10 mm steps, the envelope height is 60–400 mm in 5 mm steps, and the corner radius takes only 20, 30, 40, 60, 90 or 130 mm, not every value from 20 to 130. The best top-row layouts are at the 20 mm lower bound of the radius. | Write "corner radius 20, 30, 40, 60, 90 or 130 mm, tray depth 150–250 mm in 10 mm steps, envelope height 60–400 mm in 5 mm steps, pitch in 5 mm steps", and add to the results: "the best top-row layouts are at the smallest radius searched." |
| F8 | m2 | Minor | `spike.md`, line under the T-18 table | "with 40 mm of chain a side, 38.6 % and 32.8 % (top row)" does not say that 32.8 % is for 25 mm gaps. | "with 40 mm of chain a side (top row): 38.6 % with 10 mm gaps and 32.8 % with 25 mm gaps." |
| F9 | m2 | Minor | `spike.md`, T-18 results, third bullet | "the train must keep about half the places free" is vague. With front access, the first tray reaches the front only if the whole train, (n − 1) × pitch, fits within the front column and front corner, so about half the track stays empty. | "With access at the front, every tray must pass the front place, so the whole train must fit in the front column and corner: about half the track stays empty, and 2 trays are best." |
| F10 | m2 | Minor | `spike.md`, T-18 trial row and results | The top-row rule is described as "front or back top place", but `top_row()` accepts any point of the top run and the corners up to 25 mm down. In the reported layouts every tray does reach within 14 mm of a column, so the figures stand. | Write "at most 25 mm below the top run anywhere along it (the reported layouts reach within 14 mm of the front or back column)." |

## Verdict

Approved with corrections. The figures match the evidence, and the reported
layouts, volumes and the 3- and 4-tray searches reproduce. The Refuted
verdict stands. Before committing, correct F1 to F4: the explanation of the
4-tray failure (it is the corner, not the top run), the unsupported hand
layout, the too-lenient "front" interval (24.7 % becomes 22.2 % with a
strict front place) and the missing margin statement. F5 to F10 are
wording.
