# Review: feasibility spike report (feasibility-spike)

- Date: 2026-12-25
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: `docs/00-framing/spike.md` and `docs/00-framing/spike/` (working
  tree, uncommitted), the framing updates in `concept-study.md`, `risks.md`,
  `scope.md` and `docs/decisions/README.md` (`git diff`), ADR-0018 and
  ADR-0019, read against `.claude/skills/feasibility-spike/SKILL.md` and
  `.claude/skills/project-conventions/SKILL.md`; the branches
  `spike/mechanism` (`139da2d`, tag `spike-mechanism-final`) and
  `spike/toolchain` (`d84de5b`, tag `spike-toolchain-final`), both on
  `origin` together with their tags (`git ls-remote`); the plan commit
  `61264d9`
- Checks run:
  - Re-ran T-02/T-03: `a2.py` from `git archive spike-mechanism-final`, in
    the image built from `spike/Dockerfile.model` (`python -I a2.py`, plus the
    four sensitivity cases 468, 572, 252 and 308). The output is identical,
    line for line, to `t02-t03-a2.csv`.
  - Re-ran T-13: `pat.py` gives the same output as `t13-paternoster.csv`
    (25.3 % and 19.8 %). Extra run at 10 % more height (`pat.py 564 520 752`):
    29.2 % with 10 mm gaps and 22.9 % with 25 mm gaps, still 3 trays.
  - Checked by hand: A2 2 × 2 with 10 mm gaps. Trays (564 − 3 × 10) / 2 = 267
    by (520 − 3 × 10) / 2 = 245 mm, inner 249 × 227 mm, 280 mm of item height,
    6 trays: 94.96 dm³ out of 564 × 520 × 684 mm = 200.60 dm³, which is
    47.3 %. With 25 mm gaps the trays are 244.5 × 222.5 mm, which gives
    38.8 % (the CSV prints 244 × 222 because of rounding). T-13 with 10 mm
    gaps: inner 486 × 182 mm × 191 mm × 3 trays = 25.3 %. Drawers (C):
    514 × 500 × 594 mm = 76.1 %.
  - Read `a1.py`, `a2.py` and `pat.py` for their assumptions. Compared the
    `Plan` section with `61264d9` (unchanged) and the commit dates (plan
    19:23, first spike commit 20:02).
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M3 (Q-01 proposal), M4 | major | `spike.md` Summary (Q-01 bullet), Proposals item 4, "Updates to the framing"; `concept-study.md` (new paragraph and "Usable volume" row) | T-13 models only one kind of paternoster: a continuous, gravity-levelled loop with equally spaced trays. In that design the tray turns take most of the height, so only 3 trays fit, 170–200 mm deep. The report then generalises the result to concept B as a whole: "B … reaches 20–25 %", and "the front-to-back paternoster (B) the maintainer pictured reaches at most 25 %". A stepwise variant was not modelled: two stacked columns, front and back, with one empty place, where trays move by vertical and horizontal translations, as in A2 turned into the depth-height plane. It matches the description in the change of plan (full-width trays a little under half the depth, about 245 mm). With T-13's own allowances (20 mm chain per side, 9 mm floor, 30 mm hanger), my rough count for that variant is about 47.5 % (2 × 2 places) or 48.3 % (2 × 3 places) with 10 mm gaps, and 36–37 % with 25 mm gaps. That is the same range as A2 and almost twice the continuous loop. These are my estimates, not a modelled result. The decision-rule outcome does not change, since nothing reaches 50 %, but the ranking the maintainer sees does. There may be a real reason to leave the variant out: each step lifts a loaded tray, unbalanced, about 100 N for 10 kg, well above K-03 without a counterweight. The report does not give that reason. | Either model the stepwise front-to-back variant (as a dated change of plan, with its own pass criterion), or limit every B figure to "continuous paternoster (T-13)" and state why the stepwise variant is left out (for example the unbalanced lift against K-03), saying this rests on reasoning, not on a model. Make the same change in the concept-study paragraph and table row. |
| F2  | M4 | minor | `spike.md` "Updates to the framing"; `risks.md` R-01, R-04, R-05 | Re-ratings made in `risks.md` are not listed in "Updates to the framing": R-01 likelihood High → Medium, R-04 High/Medium → Medium/Low, R-05 likelihood Medium → Low. The R-04 change is not mentioned at all. Lowering R-01 rests on models only, while its main mitigation, the loaded mock-up (T-04), is still pending. R-01's text also drops the A1 depth condition without saying so. | List each re-rating with its reason. Either keep R-01 at High until T-04 reports, or say in the R-01 row that the re-rating rests on models only. |
| F3  | M4, M8 (preparation) | minor | `scope.md` Q-01 row | The Q-01 row still proposes "keep the horizontal carousel … fall back to drawers if the spike refutes it". The spike's proposal (a trade-off between A2 and drawers, with a lower K-02) is not reflected there, and "Updates to the framing" lists Q-04 and Q-08 but not Q-01. | Update the Q-01 proposal to point at the spike's options, pending the maintainer's choice (which becomes a `D-xx` at the freeze), and list it in "Updates to the framing". |
| F4  | M2 | minor | `spike.md` T-03, T-13; `a2.py` `main()` | (a) The "item height 308 mm" case (52.1 %) does not fit the usable height: 2 × (308 + 60) = 736 mm > 684 mm. The script does not catch it because its assertion checks the constant `ITEM_H`, not the argument. The report's wording ("levels taller than the reference") implies this, but it should say that the case means a 736 mm usable height (+7.6 %). (b) For A1 and A2, the depth variants are shares of the reference volume (0.2006 m³). This is said for T-13 only. (c) T-13 reports no sensitivity to its main estimated input, the usable height. My run at 752 mm gives 29.2 % / 22.9 %, so the conclusion on the continuous loop holds. (d) The A1 margin of 0.3 mm is about the size of the polygon error of the rounded corners (8 segments per quarter, sagitta about 0.2 mm). It is a rigid rotation (no straight run), so sampling is not the issue, but the pass is tight. | State the usable height each item-height case implies, the volume basis of every sensitivity case, and the T-13 height sensitivity. Mention the A1 margin against the geometric approximation. |
| F5  | B3 | minor | `spike.md` Summary T-13, T-02 | T-13 has a single pass criterion that includes "usable volume ≥ 50 %", so its verdict is "refuted"; "Geometry confirmed, volume refuted" reads as a partial pass. The same goes for T-02: its criterion is met for 2 × 2 only. The detail is useful, but the verdict column should give the verdict against the criterion. Lowered from major: the one-line explanation states the volume failure openly. | Write "Refuted (geometry passes, volume 25 %)" for T-13, and "Confirmed (2 × 2 only)" for T-02. |
| F6  | M3 | minor | `spike.md` Summary (Q-08 bullet), Proposals (Q-08) | The toolchain decision rule says "the extension is the first one that passes T-10". Neither passes (no diagnostics). The report proposes to accept ADR-0004 anyway on completion and formatting alone, "since diagnostics come from CI". This may be sensible, but it departs from a rule set before the trial, and the report does not say so. | Say explicitly that this departs from the decision rule, and leave it to the maintainer, for example with the option of rejecting ADR-0004 and keeping the extension only as a convenience. |
| F7  | M1 | minor | `spike/t12-install.txt` header; `spike/t11-preview.txt` header | The devcontainer base digest is shortened (`sha256:41ff7ce1...a70f9`); the full digest is only in the branch's Dockerfile. The `desktop-lite:1` feature is cited by major version only, with no exact version or digest. | Give the full digest in the header, and the resolved feature version (from the devcontainer lock or build log). |
| F8  | m2 | minor | `spike.md` lines 31, 38, 43, 165, 263–265, 275, 285–296 | Several IDs used across files are not links: Q-01 and Q-08 in the Summary, ADR-0004 (twice), K-01, K-02 and K-05 in the Results and Proposals, and R-01 to R-23 in "Updates to the framing". | Link each ID (`risks.md#register`, `scope.md#open-questions`, `README.md#success-criteria`, the ADR file). |
| F9  | M3 | minor | `spike.md` Summary and Proposals (Q-01) | "These figures rest on models only" is placed right after the 76 % for drawers, which comes from the concept study's paper estimate and not from a spike model. The comparison also mixes models that subtract walls and gaps with a paper figure. | Say that the drawers' 76 % is a paper estimate from the concept study, not checked by the spike. |
| F10 | B2 (change of plan) | minor | `spike.md` "Change of plan", T-13 | T-13's pass criterion has no commit older than its run: `pat.py` was committed at 20:11 (`139da2d`) and the change-of-plan text is still uncommitted. The criterion reuses the thresholds of T-01 to T-03, so a criterion written after the results is unlikely. Also, "any tray reaches the front in at most 5 pitches" is not computed: `pat.py` prints `n // 2`, which is true by construction for n ≤ 10. Lowered from major: the change of plan is dated and its thresholds are inherited. | Say in the change of plan that the criterion was written before `pat.py` ran (if true), and that the pitch criterion holds by construction. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1  | pass | The plan (unchanged since `61264d9`) lists every Spike risk and every due question; checked at the plan review |
| B2  | pass | Every trial has a criterion and a time box. Plan commit 19:23, first spike commit 20:02. T-13 is a dated change of plan (F10) |
| B3  | pass | Verdicts follow from the evidence; T-04, T-05, T-10 (editor) and T-11 stay pending. Verdict wording for T-13 and T-02 (F5) |
| B4  | pass | Every evidence file exists. Cited commits are reachable from the tags, which are pushed. The re-runs of `a2.py` and `pat.py` reproduce the CSVs exactly |
| B5  | pass | `main` is linear and has no merge from a spike branch; the files from the spike are only the report, `spike/`, ADRs, framing files and reviews |
| M1  | pass | Image digests, AppImage SHA-256, `openscad --version`, extension and server versions and commands are given; two headers are incomplete (F7) |
| M2  | pass | Reference cabinet, assumptions, margins and 10 % depth and item-height cases are given; gaps in sensitivity labelling (F4) |
| M3  | fail | The Q-01 proposal generalises T-13 to all of concept B (F1). It mixes a paper estimate with model results (F9) and departs from the toolchain rule without saying so (F6). The ADRs are `proposed`, as they should be before acceptance, and no accepted ADR was edited |
| M4  | fail | Re-ratings not listed (F2), Q-01 row not updated (F3), concept study generalises B (F1) |
| M5  | pass | T-04, T-05, T-10 and T-11 have what to build or open, dimensions, what to look for, the tool and the pass criterion |
| M6  | pass | Every evidence file starts with a header naming the trial, branch and commit, date and method. No photo yet. No render, STL or DXF is committed |
| M7  | pass | No `P-xx`, `H-xx`, scenario or parameter on `main`; design ideas are in "For Step 2" |
| M8  | n/a | The spike is not frozen yet (T-04, T-05, T-10, T-11 pending; ADRs proposed). Both `spike-<topic>-final` tags exist |
| M9  | pass | Starts from the concept study's hypotheses and uses K-01, K-02, K-03 and K-05 |
| m1  | pass | Sections are in the order of the producer guide |
| m2  | fail | Several cross-file IDs are not links (F8) |
| m3  | pass | T-11 reached its time box and is reported as inconclusive, with what was learned |

## Notes outside the checklist

- Could the models bias the Q-01 conclusion? For the continuous paternoster,
  no. Its conclusion holds even if some of the model's estimates are off:
  +10 % height gives only 29 %, and the 30 mm hanger allowance costs about
  4 points at most. The model also leaves out a constraint that would make
  the continuous paternoster worse: with an envelope of 230 mm and a turn
  radius of 150 mm, a tray passing a turn sweeps the axis of the sprockets,
  so no cross shaft at the top or bottom can join the two side chains. Here
  the model favours B. The bias lies in the scope of the model (F1), not in
  its numbers. A2's result depends mostly on the planned "2 levels × (280 +
  60) mm"; for example, a single level of about 624 mm of item height would
  reach about 53 %, but that changes the use case. It is a question for the
  maintainer (K-02, Q-04), not a modelling error.
- A2 and the two paternoster variants all land near 47 % with 10 mm gaps,
  because one place out of four (2 × 2) stays empty. The 50 % threshold of
  K-02, an estimate (Q-04), is about 5 % away for A2 (depth 546 mm, or a
  712 mm usable height). The maintainer should see this sensitivity next to
  the 76 % of drawers.
- The mock-up instructions use trays that slide on the board without rollers.
  A pass is therefore conservative for the handle force, and a fail does not
  rule out a design with rollers. The report could say so.
- T-09 judged the false positives on the 19-line test model, while the plan
  says "on the spike models". The spike's only `.scad` files are the test
  files, so this is not a finding.
