# Review: Step 0 framing, second review (framing)

- Date: 2026-12-25
- Reviewer: subagent, skill `framing`
- Inputs: `docs/00-framing/README.md`, `scope.md`, `concept-study.md`,
  `glossary.md`, `risks.md`, the five `concept-*.svg` sketches (uncommitted
  working tree); `docs/decisions/README.md` and ADRs 0001 to 0017 (for B7 and
  M3: existence, status, decision-makers and links); the first report
  `docs/reviews/00-framing.md` (F1 to F18); `CLAUDE.md`; the `framing` and
  `project-conventions` skills; the previous provisional list
  (`git show HEAD:docs/decisions/README.md`).
- Checks run: sources checked on the web on 2026-12-25: S-26 Hettich shop,
  FurnSpin M, article 9349288 (bounding box 440 × 440 to 515 × 515 mm, 100 kg,
  180°, "Warnung vor Klemm- und Quetschkanten": confirmed); S-27 ISO 13854:1996
  preview (scope limited to crushing, "not applicable to ... impact, shearing,
  drawing-in"; Table 1 finger 25 mm: confirmed; the iso.org page of the 2017
  edition answered HTTP 403, and search results describe the 2017 edition as a
  minor revision that replaces the 1996 one, so "values to confirm" is
  correct); S-23 Riga Ply datasheet (12 mm: 11.5–12.5 mm, 18 mm:
  17.1–18.1 mm, 2500/2440 × 1250/1220 mm sheets: confirmed); S-20 Fab
  Foundation inventory, CSV export (PRSstandard96 "96x48x8in", 1/4 in router
  bits, Speedy 400 "39 x 24 in bed", sheet marked obsolete: confirmed);
  S-24 Kesseböhmer corner units (25 kg per shelf for REVO 90 and the
  three-quarter circle: confirmed); S-58 VS Code Marketplace `Antyos.openscad`
  (version 1.3.2 confirmed; the page states no date, the icon timestamp
  corresponds to 2025-01-30). Estimates redone: inner volume, usable volume of
  A1, A2, B, C and D, the A1 handle force, and the fit of the A1 loop in the
  reference plan (method in "Notes outside the checklist").
- Verdict: approved with corrections

## Status of the first review's findings

| ID  | Status | Evidence |
| --- | ------ | -------- |
| F1  | Addressed | S-26 now cites the Hettich shop FurnSpin M page; checked, it supports the sizes and the crushing warning used in `concept-study.md` and R-13. |
| F2  | Addressed | K-03 is now 20 N, labelled an estimate; R-03 explains that the EN 1005-3 values are basic capacities before reduction, seated, and that 0.8 × 28 N = 22.4 N. |
| F3  | Mostly addressed | K-13 lists the items of DIN SPEC 3105-1 sections 5.1 to 5.3 and keeps the bill of materials and instructions as TsDC documents. It still does not name which TsDC applies (see N5). |
| F4  | Addressed | K-05 has a 25 mm threshold sourced to ISO 13854 (S-27, checked), as an estimate to confirm in Step 2. |
| F5  | Addressed | Tray walls of 9 mm stated; A2 computed with inner dimensions, 45–50 %; recommendation now says A2 "comes close". Redone: 47 %. |
| F6  | Addressed | A1, B and D have a written method; A1 is labelled a judgement. (The A1 layout itself does not fit, see N1.) |
| F7  | Addressed | The rotating carcass is rejected for the swing diagonal (515 × √2 ≈ 728 mm > 564 mm), being a bought unit (G-08), and the crushing warning. |
| F8  | Addressed | Tray mass added (34.5 kg, 3.4–17 N); one handle per level, or coupling only when needed; spike measures it. Redone: confirmed. |
| F9  | Addressed | C-05 removed (ID kept); hand drive and metric fasteners are now open question Q-10. The wording of OUT-02 still presents Q-10 as answered (see N4). |
| F10 | Addressed | C-07 states the extension is provisional (ADR-0004, proposed, Q-08). |
| F11 | Addressed | D-06 is marked removed. |
| F12 | Addressed | Carousel, column, place, cross move, guide, runner, full extension, pull-out, frame, basket, shelf and release added; "slide" no longer used. A few terms remain (see N3). |
| F13 | Addressed | R-11 and R-19 are rephrased as events that may happen. |
| F14 | Addressed | The A1 sketch shows three rounded trays. Minor drawing remark in the notes. |
| F15 | Addressed | S-58 added. |
| F16 | Addressed | S-21 removed; the CNC router cites S-20 (checked) with the cutting area marked **unconfirmed**. A related consistency issue on the sheet size is N6. |
| F17 | Partly addressed | S-xx and OUT-03 are now links; the Goals column of `scope.md` and one Q-03 in `risks.md` remain bare (see N7). |
| F18 | Addressed | Ploopy is placed as OUT-14. |

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| N1  | M7 | major | `concept-study.md:15-19`, `concept-study.md:106`, `concept-a1-continuous-carousel.svg` | The A1 layout used for the volume and force estimates does not fit the reference plan. With trays 267 mm across the column (as for A2, columns 277 mm apart), the tray-turn radius to the tray centre is 138.5 mm, and at the apex of each tray turn the tray reaches 138.5 + 133.5 = 272 mm from the turn centre along the depth. A front and a back tray turn therefore need at least 2 × 272 = 544 mm of depth even with no straight between them, more than the 520 mm usable depth. In general, trays of width w on a loop with straights of length L fit only if 2(w + 5) + L ≤ 520 mm, so w ≤ 255 mm with no straight at all, which turns the loop into a turntable with wedge-shaped trays rather than the stadium loop of the sketch. The "25–30 %" and "simpler to drive" rest on an unchecked geometry. | Redo A1 with a layout that satisfies the depth constraint (narrower trays and the straight length that remains, or the turntable case), give the volume as a range, and add the depth constraint to spike hypothesis 1 and R-01. |
| N2  | B6 (accuracy of S-27 use) | minor | `README.md:53` (K-05), `risks.md:24` (R-13) | ISO 13854 section 4.1 b) asks the designer to consider children's body dimensions when children are among the people at risk; the household of a kitchen may include children, and 25 mm is the adult finger value. The framing does not say whether children are considered. Lowered from major: the value is already marked as an estimate to confirm in Step 2. | Add to R-13 (or to AS-06) whether children are in the population at risk, and if so that the Step 2 threshold accounts for it. |
| N3  | M1 | minor | `scope.md:74` (Q-03), `scope.md:50` (AS-01), `concept-study.md`, `risks.md` | Remaining vocabulary gaps: Q-03 proposes "a short pull-out frame that carries nothing", while the glossary defines frame and pull-out as the concept-D structure that carries baskets (one term with two meanings); AS-01 says "cabinet floor" for the carcass bottom, while the glossary lists "floor" as a synonym to avoid (for level); "spike", "hanger" (concept B), "closing gap" (K-05, Q-04, R-13) and "tensioner" are used with a specific meaning but are not defined. Lowered from major: no decision depends on these words. | Reword Q-03 (for example "a short front carrier on runners"), write "carcass bottom" in AS-01, and add spike, hanger and closing gap to the glossary (tensioner only if it stays). |
| N4  | M2 | minor | `scope.md:32` (OUT-02) | OUT-02's reason says hand drive is "confirmed for every concept by Q-10", but Q-10 is open; the reason is not true as written. Lowered from major: Q-10 is linked and openly open. | Write "to be confirmed for every concept by Q-10". |
| N5  | none (accuracy of K-13) | minor | `README.md:61` (K-13) | K-13 requires "the TsDC applied" without naming which; the first review asked to name it (from Annex A of DIN SPEC 3105-1 and the OSEGermany TsDC list). As written, the release checklist cannot be completed. | Name the TsDC to follow (for the made parts and the assembly), or add it to an open question answered before the first release. |
| N6  | M8 | minor (lowered from major: the README states the cutting area is unconfirmed) | `README.md:118,122`, `README.md:59` (K-11), `glossary.md:44` | The reference stock sheet is 2500 × 1250 mm (also the glossary example), but the reference CNC router is a 96 × 48 in (2438 × 1219 mm) class machine, which cannot take that sheet, and K-11 counts sheets of 2440 × 1220 mm. "So a whole 2440 × 1220 mm sheet" is also 1.6 mm larger than 2438 mm nominal. | Make 2440 × 1220 mm the reference stock sheet (2500 × 1250 mm trimmed or as an alternative), align the glossary example, and keep the router's cutting area **unconfirmed** until Q-05. |
| N7  | m2 | minor | `scope.md:11-25` (Goals column), `risks.md:32` (R-21, mitigation) | IDs referenced across files are still bare: the 25 `G-xx` in the Goals column of the in-scope table, and "Q-03" in the mitigation of R-21. The source IDs also have unexplained gaps (S-09, S-19, S-28, S-29, S-32 to S-39, S-53, S-54), while only S-21 is marked removed. | Link the goal IDs (`[G-01](README.md#goals)`) and Q-03; mark the missing S-xx as removed, or say in the Sources heading that IDs are grouped by topic and blocks are left free. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Five files; README links to each, each links back; a script checked every relative link and anchor in the framing and the ADRs: none broken. |
| B2 | pass | Every goal has an in-scope item and a criterion; every in-scope item lists goals. |
| B3 | pass | K-05 now has a threshold (F4); every criterion has a unit or a yes/no test and a check method. |
| B4 | pass | No item in and out of scope; no assumption contradicts a constraint; the A1 sketch now matches the text. Sheet-size inconsistency handled as N6. |
| B5 | pass | Q-01 is the only "Blocks Step 1: yes" question, answered by the end of the spike. |
| B6 | pass | Six sources spot-checked, all support their claims (see "Checks run"); unconfirmed values are marked. N2 is a minor accuracy remark. |
| B7 | pass | Provisional list replaced by "None"; each of the 11 former provisional items maps to ADR-0001 to 0011, 0013 or 0014 (bundled entries split into 0002/0003 and 0007/0008); ADR-0015 (documentation) and ADR-0016 (scripts) exist and weigh CERN-OHL-S-2.0, OSHWA and DIN SPEC 3105-1. |
| M1 | fail | N3. The glossary is alphabetical, with no duplicate concepts. |
| M2 | fail | N4. Assumptions, decisions and questions are complete. |
| M3 | pass | Every constraint names a source; C-04 no longer claims "metric"; C-01, C-02, C-07, C-08, C-10 and D-03, D-04, D-05 link their ADRs; maintainer-decided ADRs are `accepted` with the maintainer as decision-maker. |
| M4 | pass | Nothing in scope beyond the goals. |
| M5 | pass | Every risk complete; R-11 and R-19 now real risks; every spike topic maps to a risk. |
| M6 | pass | Every expected capability is in IN-02 to IN-14. |
| M7 | fail | N1. Every candidate has a sketch and a method; the study ends with Q-01 and three spike hypotheses. |
| M8 | fail | N6 (minor). Dimensions, range, front type, machines, sheets, loads and cost are given with origins. |
| M9 | pass | G-05, K-07, K-08, K-09; every "Proposed, to confirm" item is placed. |
| M10 | pass | R-13, R-14, R-15, R-16. |
| M11 | pass | Every earlier input carried over; no placeholder left. |
| m1 | pass | Two-sentence vision, no tool or material; household, maker, repairer. |
| m2 | fail | N7. |
| m3 | pass | Every listed reference placed, Ploopy as OUT-14. |
| m4 | pass | This report has a "Checks run" line. |

## Notes outside the checklist

- Estimates redone. Inner volume 564 × 520 × 684 mm = 0.2006 m³ (confirmed).
  Plan area 0.564 × 0.520 = 0.2933 m²; height factor 2 × 280 / 684 = 0.819.
  A2: 3 × 0.249 × 0.227 = 0.1696 m², 57.8 % of the plan, × 0.819 = 47 %
  (inside 45–50 %); fit 2 × 267 + 10 = 544 ≤ 564 mm and 2 × 245 + 10 =
  500 ≤ 520 mm. A1: 3 × 0.249 × 0.182 × 0.7 = 0.0952 m², 32.5 %, × 0.819 =
  27 % (inside 25–30 %, arithmetic right, geometry see N1). B: 6 × 0.526 ×
  0.182 × 0.110 = 0.0632 m³ = 31.5 % (confirmed). C: 0.514 × 0.500 × 0.594 =
  0.1527 m³ = 76.1 % (confirmed). D: 0.518 × 0.500 × 0.594 × 0.85 =
  0.1308 m³ = 65.2 % (confirmed). A1 force: 3 × (10 + 1.5) kg × 9.81 m/s² =
  338 N × 0.01–0.05 = 3.4–16.9 N (confirmed). A1 fit: see N1.
- ISO 13854 covers crushing only (R-13 says so). The concept study names
  shear as the main hazard of A1 and A2; K-05's "cannot be reached by a
  finger" is the only part that addresses it. Step 2 may want a reach-distance
  reference (for example ISO 13857) for shear points.
- In the A1 sketch the two side trays are drawn 60 × 80 units and the back
  tray 60 × 60; one tray size would match the text.
- The Fab Foundation inventory names the Epilog Mini24 (24 × 12 in) as the
  standard laser and lists the Speedy 400 as an option; the reference fablab
  takes the larger option. Worth stating in Q-05 if parts are sized for the
  Speedy 400 bed.
- R-12 (slot fit against real thickness) could be tried on offcuts during the
  spike, together with the kerf test of R-18.
- ADR-0004, 0015, 0016 and 0017 are still `proposed`; the maintainer must
  accept the licence ADRs (or choose otherwise) before the framing is frozen,
  since IN-07, IN-15, K-13 and Q-06 rely on them.
- The working tree also changes `CONTRIBUTING.md` (installing
  `gh actions-lock`), which is not part of the framing; per
  `project-conventions` section 8 it belongs in its own commit.
