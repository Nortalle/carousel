# Review: feasibility spike plan (feasibility-spike)

- Date: 2026-12-25
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: `docs/00-framing/spike.md` (sections "Summary" and "Plan") and
  `docs/00-framing/spike/README.md` (uncommitted working tree), read against
  `.claude/skills/feasibility-spike/SKILL.md`,
  `.claude/skills/project-conventions/SKILL.md`, `docs/00-framing/README.md`
  (success criteria, target cabinet, reference fablab), `scope.md`,
  `risks.md`, `concept-study.md` and `glossary.md`
- Checks run: every risk with "Spike" in "Addressed in" (R-01 to R-10, R-14,
  R-18, R-20) and every open question due "End of the spike" or blocking
  Step 1 (Q-01, Q-02, Q-04, Q-08) traced to a trial or a hand-off row;
  `git branch -a` and `git status` (no `spike/*` branch exists, the plan is
  not committed yet, so B2's commit-order condition holds so far); T-02
  sampling spacing worked out (a cross move of about 277 mm sampled at 20
  positions gives about 14 mm between samples, more than the 10 mm clearance);
  A2 step count worked out for the concept study's layout (3 trays and one
  empty place in a 2 × 2 grid: any tray reaches a front place in at most 3
  single moves). No trial was re-run: this is a plan review.
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B1 (Q-01) | major | `spike.md`, "Trials" and the last paragraph | The plan does not say how the trial results lead to the proposed answer to Q-01. The trials test A1 and A2 separately, but nothing says which outcomes keep A1, keep A2 or lead to drawers (C). The concept study's hypothesis 2 also allows "the maintainer accepts a lower value" when the 50 % is not reached, and the plan leaves this out. Without a rule decided in advance, the Q-01 proposal can be chosen after the results are known, which is the bias that pre-registered pass criteria are meant to prevent. | Add a short decision rule under the table. For example: a carousel concept is proposed only if it passes T-01 or T-02, T-03 and T-04. If it passes everything except T-03, the result goes to the maintainer as a K-02 trade-off (hypothesis 2). If no concept passes T-01 or T-02, or T-04 fails, the proposal is drawers (C), as the concept study recommends. Say which trials must be confirmed, and which may still be "pending maintainer check", before Q-01 can be answered. |
| F2  | M5 (instructions only), M9 | major | `spike.md`, T-04, T-05 | The mock-up is not defined. The plan does not say which concept it builds (A1 or A2), that its layout comes from the best layout of T-01 to T-03 (so T-04 and T-05 depend on them), whether it is full size, what it is made of, or how the 10 kg load is applied. It also does not say over which travel the force is read: it should cover at least one tray turn or cross move, not just a straight run. Nor does it say where the force is measured. The handle and its lever are settled in Step 2 (glossary, "Handle"), and the concept study gives forces "at the loop, before the losses in the tray turns and the handle's lever", so "≤ 20 N at the handle" cannot be read on a mock-up that has no handle. No gauge range or resolution is given. | State the concept and the layout source (the best result of T-01/T-02/T-03), full size, the materials (cardboard, offcuts, printed parts), how the load is applied (for example 10 kg of bagged sand or water bottles per tray), the travel (one full loop, or every step of a full cycle, including the tray turns or cross moves), and the measuring point and direction. Measure at the tray or loop, and state the lever ratio assumed in order to compare with 20 N, or set a threshold at the loop. Name the tool and its range (for example a 0–50 N spring gauge or a luggage scale with 0.1 kg resolution). Detailed instructions can wait for the report, but these choices belong in the plan. |
| F3  | B1 (R-01, hypothesis 1) | major | `spike.md`, T-01, T-02, T-04 | R-01 and hypothesis 1 are about collision or jamming "loaded or not" and "at the design load". T-01 and T-02 are empty-geometry models. T-04 measures force only, and covers R-03 but not R-01. No trial observes whether loaded trays jam at a tray turn or a cross move, which is the main physical question behind Q-01 (R-01 mitigation: "build a cardboard and offcut mock-up of one level"). | Add a yes/no observation to T-04 (or a separate trial on the same mock-up): "with 10 kg in each tray, the trays complete N full loops (for example 10) through every tray turn or cross move without jamming, catching or lifting". Add R-01 and Q-01 to the "Covers" column of T-04. |
| F4  | M9 (K-05), B1 (Q-04) | major | `spike.md`, T-01, T-02, Q-04 hand-off row | T-01 and T-02 accept 10 mm clearance between trays. When neighbouring trays approach each other at a tray turn or a cross move, the gap between them is a closing gap in the glossary's sense, and K-05 sets 25 mm, or the gap must be out of a finger's reach. A layout that passes with 10 mm may therefore fail K-05, and with 25 mm gaps the usable volume (T-03) may drop, possibly below 50 %. The Q-04 hand-off row also says that the spike tests "the handle force, closing gap and usable volume estimates (T-03, T-04)", but no trial tests the closing gap. | T-01 and T-02 also report, for the passing layouts, the smallest gap that closes during the motion and where it occurs. T-03 gives the usable volume both with 10 mm gaps and with closing gaps of at least 25 mm (or lists the gaps that would need guarding in Step 2, R-13). Correct the Q-04 row so that it lists only what the trials actually test. |
| F5  | B2 (meaningful criterion) | major | `spike.md`, T-02 | The criterion says the clearance holds "at every position", but the method samples 20 positions per step. With moves of about 277 mm, samples are about 14 mm apart, more than the 10 mm being checked. The distance between a translating convex tray and a fixed one is a convex function of the travel, so its minimum can fall between two samples, and a violation can be missed. (T-01, with 360 positions on a loop of about 0.8 m, samples about every 2 mm, which is adequate.) | Sample each move at intervals of at most 1 mm of travel, or check the swept area of each moving tray exactly, and state the interval in the method. |
| F6  | M9 (K-01) | minor | `spike.md`, T-02 | "At most 5 steps" is not derived from any success criterion, and "step" is not defined: a single tray moving into the empty place, or every tray shifting one place. In the concept study's layout (3 trays, a 2 × 2 grid) no tray ever needs more than 3 single moves, so the threshold cannot fail and tests nothing. | Define a step. Derive the limit from K-01 (10 s) with a stated time per step (estimate), for example "steps × 2 s ≤ 10 s", and apply it to the largest grid T-02 tries. |
| F7  | B1 (Q-08, R-04) | major | `spike.md`, T-06 | R-04's mitigation is to try 2021.01 (Debian trixie package 2021.01-8) and the 2026.11 snapshots side by side. T-06 names a "dated `trixie` snapshot" (an image tag or the Debian package?) and the 2026.11-RC1, and its criterion requires the Manifold backend, which 2021.01 does not have. As written, the old stable release is never compared. No rule says how one candidate is chosen over another, so Q-08's "which version" has no answer decided in advance. The test model is not defined, so "under 60 s" means nothing. T-07 and T-08 do not say which candidate or candidates they run on, although exit codes and offscreen rendering may differ between versions. | Name each candidate exactly (image tag and digest, or package version). Define the test model, for example the T-01 model at its largest layout plus a 2D cut outline, with its size. Run T-06 to T-08 on each candidate and record a per-candidate result. Add a selection rule, for example "the newest candidate that passes T-06 to T-08; 2021.01 only if no 2026.11 build passes". |
| F8  | B1 (Q-08 installation, R-05) | major | `spike.md`, T-06, T-11 | Q-08 asks "which installation", and D-03 leaves the spike to choose how OpenSCAD is installed. The plan only tests running an `openscad/openscad` image. It does not test how OpenSCAD gets into the devcontainer (Debian package, AppImage, the OpenSCAD image as the base image, which would supersede ADR-0003, or Docker-in-Docker). T-11 needs the OpenSCAD GUI inside the devcontainer, so it depends on that answer. T-06 claims to cover R-05, but R-05's mitigation (a Dockerfile that can rebuild the toolchain, or an AppImage, and tag retention being unconfirmed) appears in no criterion. Pulling by digest today shows nothing about the image disappearing later. | Add a trial, or extend T-06, to compare at least two installation routes in the devcontainer, with yes/no criteria: OpenSCAD runs in the devcontainer with the pinned version, CLI and GUI, and the toolchain can be rebuilt from a committed recipe without the pinned tag. Make T-11 run on the chosen route. Record the tag-retention finding (dated source) for R-05, or hand R-05 over with a reason. |
| F9  | B2 (time box) | major (lowered from blocking: the intro gives a date to every trial that needs a person) | `spike.md`, T-04, T-10, T-11 | T-04's time box is "Mock-up", which is neither a number of hours nor a date. T-10 and T-11 need the maintainer (closing paragraph) but have only hours. The intro sets 2027-01-31 for trials that need a person, so the table contradicts the text, and the trial that blocks Q-01 has no clear end date. | Give T-04 the date 2027-01-31. For T-10 and T-11, give both the producer's hours and the date of the maintainer's check. |
| F10 | B2 (meaningful criterion) | minor | `spike.md`, T-05 | The 50 N sideways push has no stated basis. R-14 says "pulled or bumped", but only a sideways push is tested. A guide in a cardboard mock-up says little about the guide of Step 2. | State where the 50 N comes from (for example 2.5 × K-03). Add a forward pull at the front edge. Say that a pass informs Step 2 and does not close R-14 (which is "Spike, Step 2"). |
| F11 | M9, M2 (as planned) | minor | `spike.md`, intro of "Trials", T-03 | Every model trial is to report the effect of 10 % changes in "the usable depth and the design load". The design load does not enter the geometric trials T-01 to T-03. For T-03, the estimates with the most effect are the usable height (684 mm, an estimate) and the 60 mm of mechanism per level. T-03 also does not state the number of levels (two in the concept study) or the item height per level. | Apply the sensitivity to the inputs each trial uses: depth for T-01 and T-02; depth, height and mechanism allowance for T-03; design load for T-04. State "2 levels, about 280 mm of item height each" in T-03. |
| F12 | B2 (testable criterion) | minor | `spike.md`, T-01, T-06, T-08, T-09 | Several criteria do not name how they are judged. T-01 bounds the trays only by "the carcass sides", not by the 520 mm depth that its hypothesis names. T-06 names no tool for the manifold check or for the DXF dimensions. T-08 does not define "not blank". T-09 does not say what kind of issue is planted: one that OpenSCAD already warns about would show nothing that sca2d adds. Nor does it say against what the false positives are counted. | T-01: "within the 564 × 520 mm plan, with 10 mm clearance to the sides, the back and the front". T-06: name the check, for example `admesh` or trimesh `is_watertight`, and the DXF bounding box read with `ezdxf`. T-08: "at least 1 % of pixels differ from the background colour". T-09: plant an issue that OpenSCAD itself does not report (for example an unused variable or an undefined module argument) and count false positives over all spike files. |
| F13 | m2 | minor | `spike.md:49` | A blank line splits the hand-off table, so the Q-04 row is shown as a separate paragraph instead of a table row. | Remove the blank line between the Q-02 and Q-04 rows. |
| F14 | B1 (R-18) | minor | `spike.md`, R-18 hand-off row | The register says R-18 is "Addressed in: Spike" ("measure kerf with test cuts in the spike"). The hand-off is allowed (the machines are not chosen, Q-05), but "the spike adds test-cut instructions to the mock-up instructions" leaves it unclear whether any cut is made during the spike. | Say plainly that no kerf is measured during the spike, and list "R-18: Addressed in → Step 2" among the framing updates expected in the report. |
| F15 | M6 (as planned) | minor | `spike/README.md` | The header line is to name "the hypothesis". The skill (section 5) asks for the trial, the branch and commit, the date and how it was produced. The README also does not say that it will list photos. | Write "the trial (`T-xx`), the spike branch and commit, the date and how it was produced". Add "Photos of mock-ups are in `../photos/` and listed below with the trial, the date and who took them." |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1  | pass | Every Spike risk and every open question due by the end of the spike or blocking Step 1 is listed: R-01 to R-10, R-14 and R-20 have trials; R-18, Q-02 and Q-04 are handed over with a reason and an owner; Q-01 and Q-08 have trials. Their coverage has gaps (F1, F3, F4, F7, F8, F14). |
| B2  | pass | Every trial has a criterion with a threshold or a yes/no observation. No `spike/*` branch exists, so no trial precedes the plan. Time boxes inconsistent (F9); several criteria need sharpening (F5, F10, F12). |
| B3  | n/a | Report review only |
| B4  | n/a | Report review only |
| B5  | n/a | Report review only |
| M1  | n/a | Report review only (T-06 already plans digests and versions) |
| M2  | n/a | Report review only; the planned assumptions are discussed in F11 |
| M3  | n/a | Report review only |
| M4  | n/a | Report review only |
| M5  | fail | The mock-up behind T-04 and T-05 is not defined (F2) |
| M6  | n/a | Report review only; header wording in F15 |
| M7  | n/a | Report review only; the plan defines no part ID, scenario or parameter |
| M8  | pass | The plan handles each question due by the end of the spike: Q-01 and Q-08 by trials, Q-02 by the maintainer at the end of the spike, Q-04 re-dated at the freeze. Tags follow the skill. |
| M9  | fail | Starts from the three hypotheses and uses K-02, K-03 and the 10 kg design load, but ignores K-05 (F4), does not derive T-02's limit from K-01 (F6) and drops hypothesis 2's maintainer-acceptance branch (F1) |
| m1  | pass | "Summary" then "Plan", in order; later sections come with the report |
| m2  | fail | Hand-off table broken (F13); T-04 omits Q-01 in "Covers" (F3). Terms otherwise follow the glossary (tray turn, cross move, place, level, carcass, design load, mock-up). |
| m3  | n/a | No trial run yet; the time-box rule comes from the skill |

## Notes outside the checklist

- Enough to answer Q-01? Not yet. The model trials (T-01 to T-03) are well
  aimed and match the concept study, which expects A1 to stay far below 50 %
  and A2 to come close. But the plan has no decision rule (F1), does not
  define the mock-up (F2), does not test loaded jamming (F3) and ignores the
  25 mm closing gap (F4), which may decide whether A2 keeps its volume. With
  those corrections, the trials cover the three hypotheses of the concept
  study. Drawers (C), the fallback, need no trial: they are commercial and
  their figures are sourced.
- Enough to answer Q-08? Partly. Preview (T-11), headless rendering (T-08),
  warnings in CI (T-07) and sca2d (T-09) are covered. The version comparison
  (F7) and the installation route (F8) are not, and both are the core of
  Q-08 and of D-03. The answer may also supersede ADR-0003 (base image),
  which the plan should expect.
- `spike.md` says the plan was "committed, with its review, before any
  trial", but it is not committed yet. The sentence becomes true at the
  commit the skill prescribes (section 2, step 3), so it is not a finding.
- `docs/00-framing/README.md` and `CHANGELOG.md` are also modified in the
  working tree. They were not reviewed here.
- The thresholds are maintainer-owned estimates (Q-04), so the maintainer
  should see F4, F6 and F10 before the go: they add or change thresholds
  (25 mm in the models, time per step, 50 N).
