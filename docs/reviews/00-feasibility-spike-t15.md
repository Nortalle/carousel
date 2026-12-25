# Review: feasibility spike, trial T-15 (feasibility-spike)

- Date: 2026-12-25
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: the uncommitted addition of T-15 (`git diff`): `docs/00-framing/spike.md`,
  `docs/00-framing/concept-study.md`, `CHANGELOG.md` and the new
  `docs/00-framing/spike/t15-paternoster-height.csv`; `spike/pat_tall.py` and
  `spike/pat.py` at `eb70a25` (`git show`), which `spike-mechanism-final` and
  `origin/spike/mechanism` point to (`git ls-remote`); read against
  `.claude/skills/feasibility-spike/SKILL.md`. Only T-15 is reviewed.
- Checks run:
  - No re-run: the searches take minutes, so the brief asked for a hand check.
  - Hand-checked the volume of four CSV rows with the formula in
    `pat.volume_share`: inner width 564 − 2 × (20 + 10) − 18 = 486 mm, inner
    depth d − 18, item height H − 39, divided by 564 × 520 × height.
    1934 max volume: 6 × 486 × 192 × 341 = 190.92 dm³ / 567.20 dm³ = 33.7 %.
    1934 max trays: 13 × 486 × 142 × 151 = 135.47 dm³ = 23.9 %.
    934 max volume: 27.6 %. 684 max trays: 23.7 %. All four match the CSV.
  - Checked the 1934 max-trays layout against the quick bounds in
    `pat_tall.search`: P = 2 × 1380 + 2π × 170 = 3828 mm, P / 13 = 294 ≥ 200;
    1380 + 340 + 190 = 1910 ≤ 1914; R + d/2 = 250 ≤ 250; 2R = 340 ≥ 170.
    It passes.
  - Compared every figure in the T-15 table, the Summary row and
    `concept-study.md` with the CSV. Read `pat_tall.py` for the volume basis,
    the search grids, the sort keys and the pitch count.
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B3, M2 | major | `spike.md` Plan (T-15 row, "The T-13 model and checks"); Results T-15 table and bullet on K-01 | `pat_tall.py` does not apply T-13's pitch check. T-13 kept at most 10 trays (`range(2, 2 * MAX_PITCHES + 1)`), so "at most 5 pitches" held by construction. `pat_tall.py` searches up to 24 trays (`range(2, 25)`) and never compares `n // 2` with 5. The 13-tray layout at 1934 mm (6 pitches) would fail T-13's criterion, yet the table gives it as a result. The bullet "With 13 trays, a tray can be 6 pitches away" says this, but the plan says "the T-13 model and checks". The verdict "confirmed for more trays" still holds: 9 trays at 1334 mm need 4 pitches. | In the plan row, say the pitch limit is not applied, and that the pitch count is reported instead. In the table, mark the 13-tray row as beyond K-01's 5 pitches. Optionally add the best layout within 5 pitches (at most 11 trays) at 1934 mm. |
| F2  | M3, wording | major | `spike.md` Results T-15, first bullet ("the limit in the reference cabinet is its height, not the principle"); Summary T-13 ("fits only 3 full-width trays") and T-13 bullet ("room for about 3 trays") | The CSV shows that **4 trays** already fit the reference cabinet (684 mm), at 151 mm of item height (23.7 %). The 3 trays of T-13 are the layout with the highest volume, not the most trays that fit. This answers the maintainer's question ("is three trays a limit of the space or of the system?") more precisely than the report does: the tray count is a trade-off with tray height in every cabinet. Height adds trays, but the volume share hardly moves. | Rewrite the first bullet, for example: "The tray count is a trade-off with tray height: the reference cabinet already takes 4 trays of 151 mm, or 3 of about 200 mm. Each extra 100 to 150 mm of height adds about one tray of 151 mm." In the T-13 Summary row and bullet, write "3 trays at the highest volume". |
| F3  | B3 | minor | `spike.md` Summary T-15 ("stays at 24–34 %") | The CSV ranges from 22.8 % (934 max trays) to 33.7 %. Three of the eight rows are below 24 %. | Write "23–34 %", or give both ranges: "25–34 % at the highest volume, 23–24 % with the most trays". |
| F4  | wording | minor | `spike.md` Results T-15, second bullet ("It levels off near a third") | The highest volume is still rising at 1934 mm: +2.5, +3.2 and +2.9 points over the three height steps. That is about 0.5 point per 100 mm at the top, so it does not level off within the range modelled. The margin to 50 % (−16.3 points at 1934 mm) is not given, although M2 asks for it. | Write "rises slowly, about 0.5 point per 100 mm between 1334 and 1934 mm; margin to 50 %: −16.3 points at 1934 mm". Do not extrapolate beyond 1934 mm. |
| F5  | M2 | minor | `spike.md` Plan T-15 ("at least 150 mm item height"); Summary ("150 mm"); table column header | The "max trays" search fixes the envelope at 190 mm (`(190,)`), so every tray has exactly 151 mm of item height, not "at least 150". The tray count is right, since a taller tray cannot give more trays. Its volume, however, is only that of 151 mm trays: with the same count, taller trays could fit and give more volume. | Write "trays of 151 mm item height" in the plan, the Summary and the column header, or say that the volume is for 151 mm trays. |
| F6  | M2 | minor | `spike.md` Results T-15, "Uncertain" bullet; 684 mm row | The grids are coarser than T-13's: envelope height and straight run in 20 mm steps (T-13: 10 mm), tray depth up to 250 mm (T-13: 270 mm). At 684 mm, T-15 therefore finds 25.1 % (3 trays, 190 mm deep, 201 mm of item height), not T-13's 25.3 % (200 mm deep, 191 mm). A reader comparing the two rows sees a discrepancy that the report does not explain. | List all three grid differences in the "Uncertain" bullet and add: "at 684 mm this gives 25.1 % against T-13's 25.3 %". |
| F7  | B2 (change of plan) | minor | `spike.md` paragraph under the T-15 plan row | `pat_tall.py` was committed at 20:59 (`eb70a25`), and the T-15 plan row is still uncommitted, so no commit shows the criterion before the run. For T-13 and T-14, the report says when the criteria were written; for T-15 it does not. The criterion is mild ("more trays", "≥ 50 %") and inherits K-02, so the risk of a criterion fitted to the results is low. | Say whether the T-15 criterion was written before `pat_tall.py` ran. |
| F8  | M4 | minor | `risks.md` R-02; `spike.md` "Updates to the framing" | R-02 reads "realised in the models (T-03, T-13, T-14)". T-15 also bears on R-02, and the plan row lists R-02 under "Covers", but the change does not touch `risks.md`. | Add T-15 to the R-02 row, or say in "Updates to the framing" that R-02 is unchanged by T-15. |
| F9  | m1 | minor | `spike.md` Plan, T-15 row | The T-15 row stands alone after a paragraph, with no header or separator row, so Markdown renders it as plain text. T-14 has the same problem, which predates this change. | Put T-14 and T-15 in the T-13 table, or repeat the header and separator rows above each. |
| F10 | B5 (branch hygiene) | minor | `spike/mechanism` at `eb70a25` | The commit adds `spike/__pycache__/pat.cpython-313.pyc`, a generated file. It is on the spike branch only, not on `main`. | None needed on the frozen tag. If the branch moves again, remove the file and ignore `__pycache__/`. |

## Checklist results (T-15 only)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1  | n/a | Plan coverage was reviewed earlier; T-15 is an extra trial |
| B2  | pass | Criterion with thresholds and a 1 h time box; timing not stated (F7) |
| B3  | pass | Both parts of the verdict follow from the CSV. The pitch check is missing (F1) and one range is wrong (F3) |
| B4  | pass | The CSV exists; `eb70a25` is the tag `spike-mechanism-final`, which is pushed; four rows match by hand |
| B5  | pass | Nothing is merged; the change touches only the report, the evidence, the concept study and the changelog |
| M1  | n/a | Not a toolchain trial |
| M2  | pass | Allowances inherited from T-13 and the volume basis are stated; margin missing (F4); grid differences (F6) and the fixed tray height (F5) not stated |
| M3  | pass | The report says T-15 informs Q-01 without changing the decision rule; the tray-count wording should be more precise (F2) |
| M4  | pass | Concept study updated and listed; R-02 not mentioned (F8) |
| M5  | n/a | No maintainer check |
| M6  | pass | The CSV header names the trial, branch and commit, date, method and volume basis |
| M7  | pass | No part ID, scenario or parameter |
| M8  | n/a | The spike is not frozen |
| M9  | pass | Threshold of K-02 (50 %) |
| m1  | fail | The T-15 plan row does not render as a table (F9) |
| m2  | pass | R-02, Q-01 and K-01 are links; trial ID `T-15` |
| m3  | n/a | Within the time box |

## Notes

- `concept-study.md` ("stays under 34 % even at 1934 mm usable height") and
  `CHANGELOG.md` ("T-01 to T-15") are correct as written.
- The volume basis is right: `pat_tall.py` multiplies `pat.volume_share`
  (a share of the reference volume) by `CARCASS_VOLUME` and divides it by
  564 × 520 × height, which matches the CSV header and the report.
