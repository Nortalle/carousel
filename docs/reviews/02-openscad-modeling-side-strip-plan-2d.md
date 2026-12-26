# Review: plan-view model of the side strips (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the untracked `cad/assemblies/side-strip-plan-2d.scad` and the
  uncommitted change to `cad/lib/parameters.scad` (`git status`, `git diff`);
  read against `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad`
  and its log, `docs/02-design/mechanism.md` (F1, F2), ADR-0023, ADR-0025.
- Verdict: **changes required**. The gate passes, the A2 checks run and can
  fail, and the width arithmetic is right. But the model leaves out a
  collision that undermines the A2 claim: A2's second (upper) lug runs into
  the top transfer loop (P1). The transfer-shaft bracket logic is computed
  with option A's geometry for both options (P2). The column chain is 06B,
  which is inconsistent with the 08B sprocket and pitch the rest of the model
  uses (P3). The guard layers of ADR-0023 are not counted (P4). Once these
  are fixed, the strip figures will move by several millimetres.

## Checks run

- Gate, in the `carousel-dev` image, with `openscad --hardwarnings -o
  build/review-plan/<name>.echo` on `cad/lib/parameters.scad`,
  `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad` and
  `cad/assemblies/side-strip-plan-2d.scad`. All four exit 0, with no
  `WARNING` and no `ERROR` line in the logs or the .echo files.
- Log of the plan view: 4 CHECK lines, all "ok". A2 loop spacing 118 ≥ 69.44;
  rise 30 ≥ 21; forks clear the second lug [118, 129] ≥ 47; loops within the
  usable depth [14.56, 40.56] ≥ 0. The INFO lines give the strips, tray widths
  and volumes for 2 options × 2 × 2 drives. The shafts blocked are
  [true, true, false, false].
- PNG rendered with the header's command to
  `build/review-plan/side-strip-plan-2d.png` and looked at: two panels (A and
  A2), with labelled bands, lugs, pins, the gap and the trays.
- Breaking runs repeated (B3): `-D 'a2_lug_rise=15'` gives `ERROR: Assertion
  ... (rise 15 < 21)` in the .echo. `-D 'a2_lug_front_x=90'` stops at the
  first check. `-D 'a2_lug_front_x=10'` stops at the depth check. Note that
  the ERROR line goes to the .echo file, not to stderr.
- Sensitivity run: `-D 'dog_height=37'` clears all four transfer shafts
  ([false, false, false, false]). With it, the strips drop to 57.8 mm (A) and
  47.8 mm (A2).
- Probe file `build/review-plan/probe.scad` (scratch, in build/). It computes:
  - the top transfer loop's envelope against A2's upper lugs;
  - the transfer-shaft test with A2's four loops, for three transfer
    placements;
  - the room left under the top rail;
  - the tooth count and links per pitch for 06B and 08B.
- S-74 (iwis BS table) fetched and read with `pdftotext`. 06B-1: pin length
  13.5 mm, +3.3 mm at the connecting link, plate height 8.26 mm. 08B-1:
  17.0 mm, +3.9 mm, plate height 11.81 mm. 04B-1: 3 kN. These match the
  model's comment and S-74.
- Layer order checked by hand against the side view:
  - The transfer loops cross the column sprockets, so they cannot share the
    chain layer.
  - The pins sweep the column path, which crosses the transfer loops, so the
    pins cannot sit inboard of the transfer layer either.
  - The forks must reach the lugs, so the lugs must cross the transfer layer.
  - The order shaft plate | chains | pins | transfer | brackets | guides | gap
    is therefore right for A.
- A2 height clearances checked by hand for both transfers (bottom backwards,
  top forwards) and both lugs, against the resting pins of all four loops.
  The binding case is the one the model checks (the lower lug under the other
  loop's end pin): 30 − 8 − 2 × 4 = 14 mm ≥ 5 mm. Every other pin clears by
  30 mm or more.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| P1 | B4, M3 | Blocking | `side-strip-plan-2d.scad`, A2 checks | The rise check covers only the resting pins. A2's upper lug (65 + 30 = 95 mm above the tray bottom) is outside the range of lug heights that fit both transfer loops, which the side view prints (53 to 78.75 mm). The probe confirms three conflicts. (1) At the front top place, the upper lug (x 155–185 mm from the front column reference, y +30 to +38 mm over `support_y(3)`) sits inside the top transfer loop's envelope (x 55.8–409, y +25 to +55). The lug crosses the transfer layer, so to get there it must pass the loop's lower strand. (2) A back-column tray rising into the top place brings its upper lug (x 398–428) through the loop's end pulley. (3) During the top transfer, that lug crosses the top back transfer shaft (x 394, y +36 to +44). The claim "both loops share one layer, no guides", which the A2 recommendation rests on, is therefore not shown. | Add a check of each A2 lug against both transfer loops, their dogs and their shafts, at rest and during both phases. Define which lug each transfer drives. Making the bottom loop drive the lower lug and the top loop drive the upper lug, with the top loop raised by `a2_lug_rise`, looks feasible: the probe leaves 14.75 mm under the top rail, before guards and brackets. Then rerun the strip figures. |
| P2 | B4, M3 | Major | `shaft_hits_column`, `stack()` | The shaft test uses option A's loops (`front_loop_cx`, `back_loop_cx`, one height) and A's transfer position (centred on `lug_x`, where A2 has no lug). It then applies the result to both stacks. With A2's four loops: a transfer loop centred on `lug_x` blocks no shaft; one tied to the front lug blocks the two bottom shafts; one tied to the back lug blocks the two top shafts. The bracket layer in A2 (8 mm) is right only by coincidence, if at all. The doc's "the top ones too, kept for symmetry" has no support in the model. | Compute the blocked shafts per option, from that option's loops and from transfer loops placed at the lug each one drives (see P1). Print both results. |
| P3 | B4, M1 | Major | `parameters.scad` `drive_widths`, `column_drive = 0` | Several values in the model are 08B values: the 52.5 mm sprocket (12.84 teeth of 08B, about 13; 17.20 teeth of 06B, not a whole number), `chain_half_width = 6` (08B plate height 11.81 mm; 06B is 8.26 mm) and the pitch (164.75 mm = 12.97 links of 08B, 17.30 of 06B). The column width uses 06B (16.8 mm). With 08B (17.0 + 3.9 = 20.9 mm), the strips are 69.9 mm (A) and 59.9 mm (A2), and the trays 374 mm and 394 mm. | Add 08B (20.9 mm) to `drive_widths` and use it for the columns. Alternatively, re-derive the pitch, sprocket and plate height for 06B. Either way, keep the side and plan views on one chain. |
| P4 | B4, M3 | Major | `stack()` | ADR-0023 calls for fixed guards over every loop and sprocket. The side view's INFO says the guard discs "cover the sprockets from the outer side, in their own width layer", and the next step listed guards. The stack has no guard layer: `guard_thickness` is unused here and `colour_guard` is defined but never drawn. One guard layer adds at least `guard_thickness + width_clearance` = 4 mm. | Add the guard layer or layers: an inner strip guard with slots along the lug paths, and sprocket covers if they need their own layer. Or state in the header and the doc why the guards take no width. |
| P5 | M5 | Major | header | The header cites F1, F2, ADRs, K-05, Q-09, R-01 and R-22, but no scenario. The side view cites SC-01, SC-02, SC-07, SC-08, SC-09 and SC-46. | Cite the scenarios that the strip width and the tray width serve (for example SC-01, SC-02, and the volume scenario for K-02). |
| P6 | M1 | Minor | `parameters.scad` lines 57–58 | `carcass_width = 600` and `strip_framing = 20` cite "framing target cabinet" and "mechanism working figures" with no ID. | Cite the framing table or the S-xx of the 600 mm cabinet. Cite the framing row that sets the 20 mm strip, or mark it as the mechanism document's working figure. |
| P7 | m2 | Minor | `side-strip-plan-2d.scad` lines 32, 41; `parameters.scad` line 56 | `fn` and `colour_guard` are unused. The `// --- Derived ---` heading was deleted, so the derived values now follow the A2 inputs with no heading. | Remove the unused constants (or use `colour_guard` for P4) and restore the heading before `usable_height`. |
| P8 | M3 | Minor | strip results | The question of the model (does the stack fit the strip?) is printed as INFO. That is acceptable while the answer is "no", but nothing will guard the strip once Q-04 sets a new width. | When Q-04 fixes the strip, turn it into a CHECK against that value. |
| P9 | M3 | Minor | `dog_height`, bracket layer | The bracket layer (8 mm) depends on estimates. With `dog_height = 37` (12 mm more), every transfer shaft clears the column loops and the layer goes away: 57.8 mm (A), 47.8 mm (A2). | Report this sensitivity in the doc as an option, and check its height cost in the side view. |
| P10 | M4, m1 | Minor | render | The bands are labelled but there is no colour legend. The labels (5.5 mm text) are small at 1200 × 900. In panel A, the red framing line falls inside the column band and reads as a thin dark line. The plan view cannot show A2's height offset, so nothing in the render hints at P1. | Add a legend, make the labels larger, draw the framing line above all bands, and note in the render title that heights are checked in the log. |

## Checklist

| Item | Result |
| --- | --- |
| B1 | Pass (four files, no warning, no ERROR) |
| B2 | Pass (4 CHECK lines, all listed) |
| B3 | Pass (rise and lug position breaking runs fire) |
| B4 | Fail (P1, P2, P3, P4) |
| B5 | Pass |
| M1 | Partial (P3, P6) |
| M2 | Partial: static at rest, which is valid for transfers in phase 2, but the column step (phase 1) of the second lug is not checked (P1) |
| M3 | Fail (P1, P2, P4) |
| M4 | Partial (P10) |
| M5 | Fail (P5) |
| M6 | Pass: the failed strip check is reported in `mechanism.md` |
| m1 | Pass (same kinds and colours as the side view) |
| m2 | Fail (P7) |
| m3 | n/a (no render script for this model) |

## Producer's corrections (2026-12-27)

- P1: A2 lugs at 54 and 78 mm, inside the 53 to 78.75 mm range; the bottom
  loop drives the lower front lug, the top loop the upper back lug; checks
  added for the range and for the dogs of the loop that does not drive a lug.
  The second lug's motion past pulleys and shafts stays for the side view
  with two lugs (INFO line, recommendation provisional).
- P2: blocked shafts computed per option, transfer loops at the lug they
  drive: A needs brackets, A2 none.
- P3: columns use 08B, the chain of the pitch and sprocket.
- P4: a guard layer (2 mm plus clearance) added to both stacks.
- P5, P6, P7, P10: scenarios cited, sources of the two framing inputs, unused
  constants removed, the Derived heading restored, legend and larger labels,
  framing line on top.
- P8: the strip stays INFO until Q-04 sets it (recorded in mechanism.md).
- P9: the strip without brackets is printed for A.
