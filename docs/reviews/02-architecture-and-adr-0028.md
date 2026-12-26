# Review: ADR-0028 (transfer supports: fixed rails and an anti-tip guide) (architecture-and-adr)

- Date: 2026-12-26 (system clock; the ADR and the related texts are dated
  2026-12-26, see the notes)
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted changes:
  `docs/decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md`
  (new), `docs/decisions/README.md` (index row),
  `docs/decisions/0026-step-the-columns-with-two-offset-loops-per-side.md`
  (Confirmation), `docs/02-design/mechanism.md`; for checking, the
  uncommitted diffs of `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
  `cad/assemblies/side-view-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`,
  `CHANGELOG.md`, and the logs `build/side-view-2d.echo` and
  `build/side-strip-plan-2d.echo`; review
  `02-openscad-modeling-two-lug-side-view.md` (T2); ADR-0021 to ADR-0027;
  `docs/00-framing/risks.md`, `scope.md`; `docs/02-design/README.md`.
  Maintainer decision in chat: "Oui, ces appuis".
- Verdict: **approved with corrections**. The decision is one decision, the
  options are real, and the model checks it cites exist and pass. One
  blocking gap (R1): the main reason for the choice, "no fixed part a column
  tray crosses", is checked only at nominal tray heights, while the anti-tip
  guide sits 1 mm above a tray that the model's own pins may place up to
  0.73 mm (modelled) or 2.5 mm (allowed) higher. Two major consequences are
  missing (R2: the top tray's load roughly doubles on the lug rail and adds
  a guide reaction, so friction and the handle force rise; R4: the SC-07
  claim on the guide is an INFO line, not a check), and the context does not
  record the maintainer's decision (R3).

## Checks run

1. Read the ADR against the MADR template and the checklist; resolved its
   links: ADR-0021, 0025, 0026, 0027, review
   `02-openscad-modeling-two-lug-side-view.md` (T2 is there and asks for "two
   support points per side at every sample of phase 2"), `SC-07` via
   `../01-scenarios/README.md#scenarios` (anchor exists). All resolve.
2. OpenSCAD is not installed on the reviewer's machine (`which openscad`
   fails), so the models were not re-rendered. The logs are newer than every
   source they depend on (`side-view-2d.echo` 13:02:11 after
   `side-view-2d.scad` 13:00:40, `kinematics.scad` 12:55:48.17,
   `parameters.scad` 12:50:55; `side-strip-plan-2d.echo` 12:55:48.47 after
   `side-strip-plan-2d.scad` 12:55:32), and each CHECK line matches an
   `assert` in the diff, so the logs were taken as the current output.
3. Matched every figure of the ADR and mechanism.md to the logs:
   hand-over bearing 5.51449 ≥ 5; rails clear other lugs 5 ≥ 5; tray on floor
   rail or under guide 139.299 ≥ 50; no tray enters floor rail or guide
   [0, 1] ≥ [0, 1]; tilt 1.02303°; rails clear shaft brackets 55.39 ≥ 5;
   strip A2 73.8 mm, tray 366.4 mm, volume 0.764 (items 99.7 mm) and 0.994
   (items 129.7 mm), so −24 % / −1 %; tray loses 474 − 366.4 = 107.6 mm
   ("108"); lug reach 69.9 mm ("70"); bracket-and-rail layer
   max(8, 8) = 8 mm. All match.
4. Recomputed the tilt: `tip_lever = tray_depth − lugs[1][0] = 218 − 162 =
   56 mm`; `atan(1 / min(56, 162 − side_full_x))` with `side_full_x ≈ 79` gives
   atan(1/56) = 1.02°. The model takes the smaller of the forward lever
   (guide at the tray back) and the backward lever (guide over the
   full-height wall in front of the back lug), so both tilt directions are
   covered.
5. Read the check code: `min_guide_gap` and `min_floor_gap` use
   `slot_position()` (nominal tray heights), not the heights given by the
   actual pins under the lugs, which the pin check finds up to ±0.727 mm off
   (limit `pin_support_error_max = 2.5`). See R1.
6. Load estimate at the top transfer (reviewer's, uniform load, tray centre
   at 109 mm from the front, back lug at 162 mm, guide reaction at the tray
   back, 56 mm behind the lug): guide force F_g = W × 53 / 56 ≈ 0.95 W, lug
   force W + F_g ≈ 1.95 W, total normal force ≈ 2.9 W against W at the
   bottom. With 12 kg (118 N) and μ ≈ 0.2 (the value mechanism.md uses in F5):
   about 68 N of sliding force at the top against about 24 N at the bottom
   (estimate). With the load packed in the front half (centre at 55 mm):
   F_g ≈ 1.9 W, total ≈ 4.9 W, about 115 N (estimate). See R2.
7. Looked for stale figures (`72 mm`, `370 mm`, `68 mm`, `23 %`) over
   `docs/` outside the reviews, and for ADR-0028 in `docs/02-design/README.md`.
8. Checked the rejected options against the code: the "rail under each lug"
   result (37 sample hits each) has no `-D` switch or comment in the model to
   reproduce it.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| R1 | B3, M1, M2 | Blocking | ADR-0028 outcome and first driver; `parameters.scad` `hold_down_gap = 1`; `side-view-2d.scad` `min_guide_gap` | The outcome rests on "the only option whose fixed parts no column tray crosses". At the top, a back-column tray rises into the back top place and stops 1 mm under the guide. The model checks that 1 mm at nominal heights, but the same model lets a pin carry a lug up to 0.73 mm high (found) and 2.5 mm (allowed limit), leaving 0.27 mm or less than nothing. Chain wear (an 08B chain is usually replaced at about 2 to 3 % elongation, not sourced here) and any overtravel of a column step add to it. If the tray meets the guide, the pins push it into a fixed part while the worm gear (ADR-0022) multiplies the handle force: a jam (R-01). At the bottom the floor rail sits at zero gap under the bottom place; that is benign (a descending tray is set down on it, and a rising one is lifted off it), but it should be said. | Make the guide gap at least the allowed lug height error plus a clearance (for example 2.5 + 1 = 3.5 mm, estimate), check it against the pin heights rather than `slot_position()`, and restate the tilt (atan(3.5 / 56) ≈ 3.6°, estimate) and what it does to the dogs and lugs. Or keep 1 mm and give a reason the error cannot occur at the top place. State in the consequences that the rising tray's clearance to the guide is the critical gap, and add it to the confirmation. |
| R2 | M1, M5 | Major | ADR-0028 drivers, consequences ("friction to measure on the mock-up"); `mechanism.md` F2 ("against friction only") | At the top the tray hangs on one lug per side and leans on the guide, so the lug rail carries about 1.95 W and the guide about 0.95 W (check 6, estimate): about three times the sliding friction of the bottom transfer, more with the load at the front, plus wear on the top edges of the side walls. The handle force cap (K-03, 20 N; R-03 friction risk) separates the options (a cradle carries without sliding) but is not a driver, and neither K-03 nor R-03 is linked. The top lug rail fixed to the slotted guard sheet also makes that guard load-bearing (ADR-0023 sized it as a guard). | Add K-03 / R-03 as a driver; add a Bad consequence with the estimate ("the top tray loads its lug rail with about twice its weight and the guide with about its weight; sliding force about 70 N for a 12 kg tray at μ 0.2, estimate, more with the load at the front") and say the guard sheet that holds the top rail carries it. Add the same rough figure to mechanism.md next to "against friction only". |
| R3 | M3 | Major | ADR-0028 context | Front matter says `accepted` and `decision-makers: maintainer`, but the context does not say the maintainer decided, nor when. | Add one sentence: "The maintainer chose these supports on 2026-12-26 (\"Oui, ces appuis\")." (with the date actually used, see the notes). |
| R4 | B3, M2 | Major | ADR-0028 drivers (SC-07) and confirmation; `side-view-2d.scad` INFO "guide leaves the item opening free" | The driver "the item opening stays free (SC-07)" is supported only by an INFO line. In plan, the guide must lie over a 9 mm side wall (`tray_wall`) with the tray's lateral play, inside the tray width, and over the front top tray behind `side_full_x`, where the user takes items. The plan-view model does not draw it. | Add to the confirmation: "the plan view places the guide over the side walls, overlapping them with the lateral play and leaving the item opening free". Until then, write it as still to confirm. |
| R5 | M9 | Major | `docs/02-design/README.md`, "Decided" list | The F2 line cites ADR-0025 only; the transfer supports are now decided by ADR-0028 and the README does not list it. Pre-existing and stale in the same file: the table says mechanism.md "F1 open", the side view "Done for one lug per side", the plan view "F1 choice for the maintainer". | Add "; transfer supports: lug rails, a floor rail and an anti-tip guide ([ADR-0028](…))" to the F2 line, and update the three statuses. |
| R6 | M6, m2 | Minor | ADR-0026 line 34 and ADR-0027 line 42 ("about 72 mm", "about 370 mm", "23 %"); ADR-0026 Confirmation edit | With the shared bracket-and-rail layer the figures are now 74 mm, 366 mm and 24 % (mechanism.md is updated, both ADRs are not). Also, the ADR-0026 Confirmation is edited in place in an accepted, committed ADR; it changes no decision, but the skill only allows typos and links in place. | Add a dated note line to each ("Note 2026-12-26: ADR-0028 widens the strip to about 74 mm, tray about 366 mm, 24 %"), and mark the ADR-0026 confirmation change as a dated note rather than a rewrite. |
| R7 | B2, m3 | Minor | ADR-0028 considered options; pros and cons of the chosen option | Two well-known variants are not named: rollers on the lugs (bought ball bearings rolling on the rails) and low-friction sliding strips (for example UHMW-PE) on the rails and guide. Both bear on the friction cost (R2). The chosen option's cons list neither the friction nor the load on the lug rail. | One line in the outcome on why sliding parts were chosen over rollers (driver "no moving part added") and that the sliding material is a Step 2 choice; add the friction con to the option. |
| R8 | m4 | Minor | ADR-0028, "A fixed rail under each lug" ("37 sample hits each") | The figure has no reproduction path in the model (no `-D` override, no comment). | Name the run (a throwaway override, or the `-D` that reproduces it) or drop the count and keep "the side-view model shows the crossing". |
| R9 | M9 | Minor | `mechanism.md`, transfer supports bullet ("tilts at most about 1 degree") | Rough figure without inputs and not marked as an estimate (the ADR marks the 1 mm play as an estimate). | "about 1 degree: atan(1 mm play / 56 mm from the back lug to the tray back), estimate". |

## Checklist

| Item | ADR-0028 | Notes |
| --- | --- | --- |
| B1 | pass | One decision (what carries a tray during a transfer); the title states it |
| B2 | pass with finding | Three real options; R7 |
| B3 | fail | R1 (the "no crossing" reason holds only at nominal heights); R4 (SC-07 claimed on an INFO line) |
| B4 | n/a | The outcome rests on model results, not on external claims; the model checks were matched to the logs |
| B5 | pass | Consistent with ADR-0021, 0023 (guards stay fixed; see R2 for the load on the guard sheet), 0025, 0026, 0027; the wider strip goes through Q-04 as before |
| M1 | fail | R1, R2 |
| M2 | pass with finding | The four model checks of the confirmation exist and pass in the logs; the mock-up part is future and stated; R1 and R4 add checks |
| M3 | fail | R3: maintainer decision and date missing from the context |
| M4 | pass | Index row with status; provisional list empty |
| M5 | pass with finding | Links ADRs, review T2, SC-07, ADR-0027; misses K-03 / R-03 (R2) and R-01 (jam, R1) |
| M6 | pass with finding | No decision rewritten; R6 |
| M7 | n/a | A mechanism decision; the rail material is left to Step 2 (R7) |
| M8 | pass (mechanism.md) | The open point is replaced by a decided bullet linking ADR-0028 |
| M9 | fail (design docs) | R5 (README), R9; strip table and lug reach updated correctly |
| m1 | pass | 58 lines, about one page |
| m2 | pass with finding | 0028 is the next free number; file name and title follow the conventions; R6 |
| m3 | pass with finding | R7 |
| m4 | pass with finding | R8 |

## Notes outside the checklist

- Dates: the ADR, mechanism.md ("Checked in the side view (2026-12-26)"),
  `parameters.scad` ("maintainer, 2026-12-26") and the earlier reports use
  2026-12-26, while the system clock and the file times say 2026-12-26. The
  producer should confirm the date of the maintainer's decision and use it
  everywhere (R3).
- Model, outside this skill: in `cad/lib/parameters.scad` the comment of
  `pin_level_band` ("a pin within this of the support error limit counts as
  at the lug's level") was moved to the end of the `tray_support_min` line,
  where it now describes the wrong parameter. For the openscad-modeling
  review.
- The rejected "rail under each lug" option and the cradle are argued from
  the model and from geometry, not as straw men; the choice of a guide above
  the top place uses the only free space there, which is sound once R1's
  clearance is settled.
- The CHANGELOG entry matches the change.

## Producer's corrections

The maintainer let Claude decide on its own recommendations; ADR-0028 was rewritten for a corrected layout (supports in the side strips) and renamed.

| Finding | Action |
| --- | --- |
| R1 | The guide became a lip in the guarded strip; its play is checked against the worst pin error found (0.27 mm margin, flagged as tight in the consequences and to measure on the mock-up). The runner rail's landing gap is stated as guarded. |
| R2 | Sliding forces computed in the model (about 18 N bottom, 51 N top, with the rail and lip loads) and K-03 and R-03 added as drivers; the guard sheet carrying the top lug rail is named. |
| R3 | The context now quotes the maintainer's choices with the date and says that the corrected layout is Claude's own recommendation. |
| R4 | Moot: no part over the item opening; the runner layer is placed in the plan view. |
| R5 | `docs/02-design/README.md` lists ADR-0028 on its F2 line; its three stale status cells are updated. |
| R6 | Left: ADR-0026 and ADR-0027 keep their figures of the day; mechanism.md and ADR-0028 carry the new strip (84 mm) and tray (346 mm). |
| R7 | Low-friction strips are part of the decision; rollers are named and set aside. |
| R8 | The unreproducible count is removed. |
| R9 | mechanism.md gives the tilt inputs (1 mm over 56 mm). |
| Date | All texts corrected to 2026-12-26. |
