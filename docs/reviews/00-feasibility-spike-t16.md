# Review: feasibility spike, trial T-16 (feasibility-spike)

- Date: 2026-12-25
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: the uncommitted addition of T-16 (`git diff`): `docs/00-framing/spike.md`,
  `docs/00-framing/risks.md`, `docs/00-framing/concept-study.md`, `CHANGELOG.md`
  and the new `docs/00-framing/spike/t16-side-pivots.csv`; `spike/pat_side.py`,
  `spike/pat.py`, `spike/pat_tall.py` and `spike/pat-side-results.csv` at
  `e0819bb` (`git show`), which `spike-mechanism-final` points to locally and
  on `origin` (`git ls-remote`); read against
  `.claude/skills/feasibility-spike/SKILL.md`. Only T-16 is reviewed.
- Checks run:
  - No re-run: the searches take minutes, so the brief asked for a hand check.
  - Code: `pat_side.py` sets `pat.HANGER = 0` before calling `pat.main()` or
    `pat_tall.search()`. Both read `pat.HANGER` at call time
    (`volume_share`, the item-height column), so the override takes effect;
    the envelope is `box(y − d/2, z − H, y + d/2, z)`, so the tray's top edge
    is the pivot. `pat.main` limits the search to 10 trays (5 pitches);
    `pat_tall.search` does not, but every T-16 row needs at most 4 pitches.
  - Hand-checked four rows with `pat.volume_share` (inner width
    564 − 2 × (20 + gap) − 18, inner depth d − 18, item height H − 9, over
    564 × 520 × 684 = 200.60 dm³):
    gap 10: 3 × 486 × 182 × 221 = 58.64 dm³ = 29.2 %;
    gap 25: 3 × 456 × 152 × 221 = 45.95 dm³ = 22.9 %;
    70 mm envelope: 8 × 486 × 132 × 61 = 31.31 dm³ = 15.6 %;
    210 mm envelope: 4 × 486 × 142 × 201 = 55.49 dm³ = 27.7 %. All match.
  - Checked the 10 mm best layout against the quick bounds and the floor and
    ceiling: R + d/2 = 250 ≤ 250; L + 2R + H = 660 ≤ 664; 2R = 300 ≥ 210;
    P / 3 = 1202.5 / 3 = 401 ≥ 240; lowest tray bottom 10 mm above the
    floor, highest pivot 14 mm below the ceiling. It passes.
  - The evidence file equals `spike/pat-side-results.csv` at `e0819bb` plus
    its header line. Compared every figure in the Summary, the Results,
    the proposals, `risks.md` and `concept-study.md` with it; margin
    50 − 29.2 = −20.8 points is right; 12 kg × 9.81 = 118 N is right.
  - Checked the pin and chain clearance at the turns by reasoning: the pins
    and the chain lie in the side strips (gap + chain), outside the trays'
    width, and two pivots are always at least P/n ≈ 400 mm apart along the
    loop, so no pin meets another tray or pin. This claim of the docstring
    holds.
  - Estimated the tilt of a tray hung from its top edge under an
    off-centre load (finding F2).
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M2 | major | `spike.md` Plan T-16 ("the envelope is the tray"); Results T-16 first paragraph; `pat_side.py` docstring | Removing the whole 30 mm allowance puts the pin's centre exactly on the top edge of the side wall. A pin through a 9 mm plywood wall needs material around its hole (an edge distance of about 1.5 pin diameters, so 10–15 mm for an 8 mm pin), which rises above the pivot **inside the tray's width**, where the other trays pass. The best layouts keep exactly the gap (min distance 10.0 and 25.0 mm), so any such boss breaks them as modelled. The removal holds only if the pin is carried by a lug or bracket fixed to the outside of the wall, in the side strip, where only pins and chain pass. With a 12 mm allowance instead, a rough scaling gives about 27.6 % (221 → 209 mm of items) instead of 29.2 %; the verdict does not change. | State the design condition in the plan row and the Results: "the pin is carried outside the tray's width (a lug on the outer face of the side wall); a pin through the wall needs about 10–15 mm above the pivot". Add a sensitivity case with `pat.HANGER = 12` (one run of `pat.main`), or give the scaled estimate as such. |
| F2  | M2, B3 (physical claim) | major | `spike.md` Results T-16, "Not modelled" ("the tray stays level only if its centre of mass is below the pins, which holds when it hangs from its top edge") | The claim is wrong as written. A tray on one pin axis is a pendulum: it is level only if its centre of mass is **directly below** the pin axis. An off-centre load in depth tilts it by atan(e/h). With the pins at the top edge, h is about 120 mm (half the item height plus the bottom); 10 kg of items all in the front half of a 182 mm inner depth, with a 2 kg tray, give e ≈ 38 mm and a tilt of about 17°, which moves the lower corners about 65 mm. Even one 1 kg jar at the front edge (e ≈ 8 mm, about 4°) moves them about 15 mm, more than the 10 mm gap. Hanging from the top edge makes this worse than T-13's hanger (smaller h). The model, like T-13's, assumes trays that never tilt; the swing at the turns (about atan(v²/(R g)) ≈ 1.5° at 0.2 m/s and R = 150 mm, plus the jerk entering the turn) is also left out. Without an anti-tilt guide, the 10 mm clearances of T-13 and T-16 do not hold with real loads; a guide (second follower on a parallel track, parallelogram linkage) takes room, maybe in the side strips, maybe at the turns. | Replace the sentence with: "each tray swings about its pin axis: an off-centre load tilts it (about 4° for a 1 kg jar at the front edge, about 17° with all 10 kg in the front half), more than the 10 mm gap allows; the model assumes level trays, so an anti-tilt guide is needed and its room is not counted". Add the swing at the turns. Note in R-01 that the collision result for B (T-13, T-16) assumes level trays. |
| F3  | M2 | minor | `spike.md` Results T-16; `t16-side-pivots.csv` | No 10 % sensitivity case is given (T-13 gives depth 468 / 572 mm). The margin (−20.8 points) is far larger than any 10 % change, so the verdict is safe, but M2 asks for it. | Add one sentence: the volume scales with item height and depth, so a 10 % change moves it by about ±3 points; or reuse the F1 sensitivity case. |
| F4  | M4 | minor | `risks.md` R-01 and R-02; `spike.md` "Updates to the framing" | The T-16 plan row covers R-01, but R-01 still lists only T-01, T-02, T-13 and T-14, and "Updates to the framing" lists R-02 only. R-02 gives only "29 %" for T-16, without the 23 % with 25 mm gaps that the other figures in the row carry. | Add T-16 to R-01 (with the level-tray condition of F2) and to its line in "Updates to the framing"; in R-02 write "to 23–29 %". |
| F5  | wording | minor | `spike.md` Proposals, option 4 and the sentence after it ("option 4 to about 25 %") | With 25 mm gaps T-16 gives 22.9 %, so K-02 at "about 25 %" would fail where a finger can reach the gap; the option also rests on the level-tray assumption (F2). | Write "K-02 lowered to about 23 % (25 mm gaps) or 29 % (10 mm gaps out of a finger's reach)" and add "if an anti-tilt guide fits without losing height (F2)". |
| F6  | M2 | minor | `spike.md` Results T-16, "Not modelled" ("about 118 N at 12 kg") | The framing's design load is 10 kg per tray (K-04, `README.md`); 12 kg is unexplained here (T-14 uses it too). | Write "10 kg design load plus about 2 kg of tray, about 118 N, about 59 N per pin". |
| F7  | M2 | minor | `spike.md` Results T-16, lower-trays table | The table comes from the T-15 search (`pat_tall.search`): tray depth 150–250 mm, straight run in 20 mm steps, no pitch limit. The plan row says "the T-15 search", but the Results do not, and they do not say that every row needs at most 4 pitches, so K-01 holds. | Add under the table: "T-15 search grid (coarser than T-13); at most 4 pitches in every row". |
| F8  | B2 (change of plan) | minor | `spike.md` paragraph under the plan ("its criterion, that of T-13, was written before its run") | `pat_side.py` was committed at 21:37 (`e0819bb`) and the T-16 plan row is still uncommitted, so the hypothesis and method were written after the run; only the criterion reused from T-13 predates it. The sentence is accurate but easy to misread. | Write "the T-16 row was written after its run; its pass criterion is T-13's, fixed before". |

Pass for the other items read: B4 (evidence on `main` and the tagged
commit), B5 (no spike branch merged), M6 (header line present, no render
committed), M7, m1, m2; the code computes what the report says, and the
pin and chain clearance at the turns holds as claimed.
