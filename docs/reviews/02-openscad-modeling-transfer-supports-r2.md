# Review: transfer supports in the side strips, round 2 (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes to `cad/lib/parameters.scad`,
  `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad` and
  `cad/assemblies/side-strip-plan-2d.scad`, read against ADR-0028
  (rewritten), ADR-0023, D-10, K-05, the "Side-view model results" and
  side-strip sections of `docs/02-design/mechanism.md`, and the first-round
  review `02-openscad-modeling-transfer-supports.md` with its "Producer's
  corrections".
- Verdict: **changes requested**. Both files pass the gate. All 29 side-view
  and 6 plan-view checks run and pass, and the docs' figures match the log.
  The tilt is now applied and checked, and both tilt checks fail when they
  should, so T3 is resolved. T6 and most of T8 are resolved too. T1 is not:
  the runner and the tab are parts of the tray, but the runner layer lies
  **outboard of the guard sheet** (plan-view stack), and the guard is slotted
  only for the lugs. Nothing in the model or ADR-0028 explains how a 218 mm
  runner and a 139 mm tab cross the 25 mm side gap and the guard plane. A
  runner joined along its length would need a slot over the whole tray path,
  and that would remove the guard. The supports' closing gaps of 0.5 mm and
  1 mm, and the drive behind them, would then be open to the tray zone
  again (R1). The runner landing check still holds by construction: a runner
  sunk 1 mm into its rail prints "ok" (R3). The top lug rail's mounting, as
  ADR-0028 describes it, hangs on a part of the guard sheet that the lug
  slots cut free (R4).

## Checks run

1. Gate in the image `carousel-dev`:
   `openscad --hardwarnings -o build/rv3.echo cad/assemblies/side-view-2d.scad`
   and the same for `side-strip-plan-2d.scad` (`build/rv3-strip.echo`).
   Both exit 0. stderr is empty, and the logs have no `WARNING` and no
   `ERROR` line. The `.scad` files are dated 13:22–13:23 and the renders I
   looked at 13:32–13:33, so the renders are newer than the sources.
2. Side-view log: 29 CHECK lines, all "ok". The new or changed ones:
   - back lug borne over 5.51 mm ≥ 5, all seven pin cycles;
   - top lug rail clears the lugs it does not bear by 5 ≥ 5;
   - support length 139.3 ≥ 50;
   - runner and tab gaps [0.5, 1] ≥ [0.5, 1];
   - lip play over the pin error 0.273 ≥ 0.25;
   - lugs to the runner rail and lip 51.7 ≥ 5;
   - tilt: front drop 2.89 ≤ 3, and 26.5 ≥ 25 to the tray below;
   - lugs arriving low [2.62, 1.23] ≤ 3;
   - rails to the shaft brackets 543.8 ≥ 5.

   INFO lines: tilt 1.023°; sliding force 17.7 N at the bottom and 51.1 N at
   the top (rail 229 N, lip 111 N).

   Plan view: 6 CHECK lines, all "ok". A2 needs a 83.8 mm strip and gives a
   346.4 mm tray, with volume 0.720 (items of 96.7 mm) and 0.944 (items of
   126.7 mm).
3. Derived geometry from a scratch probe (outside the repo):
   - top lug rail: x 231.4–434.6, y 729.3–735.3;
   - back-lug paths in the columns centred at 208 and 458; front-lug paths
     at 102 and 352;
   - front lug at the top place: y 712.3–720.3, so 9 mm under the rail;
   - runner rail: x 46–514, y 152.5–162.5;
   - lip: x 124.7–514, y 795–803; usable top at 822.
4. Renders:
   - `frame-012.png` and `frame-072.png` show the top lug rail, the runner
     rail, the lip, and the runners and tabs on every tray, with legend
     entries. Mid-stroke, the top tray's back lug is on its rail and the
     bottom tray's runner is on the runner rail.
   - `build/side-strip-plan-2d.png` (13:33) is rendered at an oblique
     camera, and its labels cannot be read (R9). I rendered the plan view
     again with the header command
     (`--projection=o --camera=0,0,0,0,0,0,2000 …`). In that render the A2
     stack, from the tray, reads: 25 mm gap, guard "slotted for lugs",
     runner layer, bracket and top-lug-rail layer, transfer layer, pins,
     column loop, shaft plate. Only the lugs cross the gap and the guard.
     The runner layer is drawn as a fixed band over the whole depth.
5. Breaking runs on the side view (`-D`, `ERROR` lines grepped):
   - `hold_down_gap=0.5` (header): "the lip play 0.5 mm leaves only
     −0.227 mm over the pin error". This check works.
   - `tilt_allowance=1` (header): "the tilted top tray … leaving 24.5 mm".
     This check works.
   - `hold_down_gap=2`: "drops 5.79 mm at its front, leaving 23.6 mm". The
     tilt check follows the play, as it should.
   - `runner_rail_height=30` (header): it fails, but only on the
     usable-height bound, and the message prints "(0.5, 1)", the two
     unbroken gaps (R3).
   - **`runner_rail_drop=-1`: no ERROR.** The runner sits 1 mm inside the
     runner rail. The log prints `[-1, 1] >= [-1, 1] ok`, and the
     lug-arriving-low check shows −0.27 (R3).
   - **`runner_rail_drop=0`: no ERROR**, although the pins can then never
     carry at rest (R3).
6. Hand check of the tilt envelope. On a top transfer starting in the back
   column, the back lug's leading edge is 5 mm from the rail end, so it
   reaches the rail after about 5 mm of travel. Both lugs leave their pins
   at about 18 mm. The back lug is therefore always on the rail or on a pin
   when the front lug is free, and the nominal 1 mm / 56 mm tilt is the
   largest. If that order were reversed, a back pin 0.73 mm low would allow
   (1 + 0.73) / 56 and a front drop of about 5.7 mm, with 23.7 mm to the
   tray below. No check guards the order (R5).
7. Docs against the log:
   - These match: tray height 135.7, items 97 / 127 (96.7 / 126.7), stacked
     gap 29.4 at rest and 26.5 tilted, 1.02°, front drop 2.9, front lug
     2.6 mm low, lead-in 3, lip margin 0.27 over 0.73, hand-over 5.5 mm,
     strip 84 (83.8), tray 346 (346.4), −28 % / −6 %, lugs 80 mm (79.9),
     18 N and 51 N, 1.9× and 0.9× the weight (1.95 and 0.95).
   - This one does not: mechanism.md still says "the runner and the tab
     keep at least 139 mm". The runner keeps its whole 218 mm (R6).

## Status of the first-round findings

| ID | Status |
| --- | --- |
| T1 | **Not resolved, moved**: the supports left the tray zone, but the runner and the tab must cross the gap and the guard to reach their layer (R1); the new gaps are not in the guarded-gap list (R2) |
| T2 | Partly: the lip play now fails when broken, and the gap filters use each support's own overlap. The runner gap still holds by construction and accepts a negative drop (R3). The support-length checks are kept as layout guards, as the comment now says (accepted) |
| T3 | Resolved: tilt applied, two checks, both shown to fail; the unguarded order of hand-over is a residual (R5) |
| T4 | Changed into R1: the plan view now has the runner layer, and it shows the layer outboard of the guard |
| T5 | Partly: the bottom lug rail is gone, and the runner rail sits 0.5 mm low. That is less than the 0.73 mm pin error, so "the pins carry at rest" does not hold for a low pin (R3) |
| T6 | Resolved: `bearing` loops over all pin cycles |
| T7 | Partly: ADR-0028 is fixed; mechanism.md and the CHECK line still merge the two lengths (R6) |
| T8 | Mostly resolved in the side view; the plan-view header does not cite ADR-0028 or the new estimates (R7) |

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| R1 | B4, M3 (D-10, K-05, ADR-0023) | Blocking | `side-strip-plan-2d.scad` `stack("A2")`; `kinematics.scad` `tray_runner`, `tray_tab`; ADR-0028 Decision outcome | ADR-0028 says the runner and the tab "reach into a runner layer of the strip". The plan-view stack puts that layer outboard of the guard sheet, which is "slotted for lugs" only, and outboard of the 25 mm side gap. The runner (218 mm long) and the tab (139 mm) belong to the tray. If each is joined to the side wall along its length, the guard slot is the area that runner and tab sweep: the whole column height in both columns plus both transfers, so no guard is left over the inner layers. The runner-on-rail gap (0.5 mm), the tab-under-lip gap (1 mm) and the chains and pins behind them would then be open to a finger in the 25 mm gaps between trays. That is the T1 situation, or worse. The model draws runners and tabs as free rectangles and the layer as a fixed band, so nothing checks how they connect. | Decide how runner and tab reach their layer, then model it. One route that keeps the guard: hang the runner and the tab outboard of the guard from the lugs, which already cross it through their slots (for example a stem down from the front lug to the runner and a stem up from the back lug to the tab). Then check those stems in the side view against the runner rail, the lip and the top lug rail's mounting (R4), and check the lug bending. Otherwise, record in an ADR why the gaps are out of reach, since D-10 rules out "out of reach" as a reason. Then update ADR-0028 and the plan view. |
| R2 | M3 (ADR-0023) | Major | `side-view-2d.scad` INFO "nips and their guards" | The skill asks the model to list each guarded gap with its guard. The list was not updated. It leaves out the new closing gaps: runner landing on the runner rail (0.5 mm), tab rising under the lip (1 mm), back lug onto the top lug rail end, and the lip front end at the front top place. | Add each gap and its guard, once R1 settles which guard covers it. |
| R3 | B2, B3, M3 (R-01) | Major | `side-view-2d.scad` "no runner or tab enters…"; `kinematics.scad` `runner_rail`; `parameters.scad` `runner_rail_drop` | (a) The runner gap equals `runner_rail_drop` by construction, and the check compares it with itself. `runner_rail_drop=-1` (runner 1 mm inside the rail) and `=0` both pass. (b) The comment and mechanism.md say the 0.5 mm drop makes "the pins carry at rest". The model's own worst pin error is 0.73 mm, so a low pin leaves the tray on the runner rail, and the supports fight as in T5. (c) The header's breaking run `runner_rail_height=30` fails only on the usable-height bound, and its message prints the unbroken gaps. | Assert `runner_rail_drop > 0`. Then either check `runner_rail_drop - worst_pin_error >= ` a named margin, as for the lip, or drop the claim and say the rail may carry at rest. Split the assert so each condition has its own message. Record `-D 'runner_rail_drop=-1'` as a breaking run. |
| R4 | M3, B4 | Major | ADR-0028 Consequences ("fixed sideways to the slotted guard sheet"); `side-view-2d.scad` INFO "mountings" | Each lug traces a closed loop in the side view: down one column, across the bottom, up the other column, across the top. A guard sheet slotted along that loop has an island inside it that is held by nothing. The top lug rail (y 729–735) lies inside the back lug's loop, so the sheet it is said to hang from is that island. The rail carries about 229 N (1.9 W) on one lug per side. The rail, and the island too, can only be held from the shaft plate, through the chain, pins and transfer layers. That support has to fit at a point that no lug, pin, chain or fork crosses. Roughly, that is x 231 to 330 at the rail's own height, with the front lug only 9 mm below. The model does not show or check this. The same island problem applies to the guard sheet in general (from ADR-0023 and ADR-0026, out of this change's scope), but this change is the first to hang a load on it. | Name the mounting route in ADR-0028 and mechanism.md: posts from the shaft plate between the lug paths, with the island of the guard held by them. Add a side-view check that the posts clear lugs, pins, loops and forks by `part_clearance`, or list it as an open Step 2 item with this constraint. |
| R5 | M3 | Minor | `side-view-2d.scad` tilt block | The tilt bound assumes the back lug is on its rail, or on a pin, whenever the front lug is free. That holds today: the rail is reached after about 5 mm of travel, and the pins are left at about 18 mm. Nothing checks it. With the order reversed, a back pin 0.73 mm low gives a front drop of about 5.7 mm and 23.7 mm to the tray below. | Add a check over `transfer_samples` that, wherever the front lug bears on no pin, the back lug bears on the rail. Or take the worst pin error into `tilt`. |
| R6 | M1, M6 | Minor | mechanism.md "Side-view model results"; CHECK "a moving tray runs on its runner rail…" | The text still says "the runner and the tab keep at least 139 mm on their rail or under their lip". The runner keeps 218 mm, and 139.3 is the tab. The CHECK still prints the minimum of the two (T7). "About 1.9 and 0.9 times" are 1.95 and 0.95, which round to about 2 and 1. | Print the two values apart, and write "the runner its whole 218 mm, the tab 139 mm". |
| R7 | M5, M4 | Minor | `side-strip-plan-2d.scad` header and stack | The header cites ADR-0020, 0023 and 0025 only. It does not cite ADR-0028, nor the new estimates `rail_width` and `runner_width`. The runner layer is drawn as a fixed band over the whole depth, though it holds moving runners and tabs. | Cite ADR-0028 and the new estimates. Draw the runner rail, lip and moving runners and tabs apart, or use a mixed kind for the band. |
| R8 | m2 | Minor | `side-view-2d.scad` "lug rails clear the transfer shaft brackets" | With only the top lug rail left and the brackets at the bottom, this check gives 543.8 mm and cannot fail in practice. Its name still says "rails". | Keep it as a guard, under a singular name, or remove it. |
| R9 | M4, m3 | Minor | `build/side-strip-plan-2d.png` | The plan-view PNG in `build/` was rendered at an oblique camera, and its labels cannot be read. Rendered with the header's command, it is fine. | Render it with the header's command (or from the script) before showing it to the maintainer. |
| R10 | M3 (R-03) | Minor | mechanism.md side-strip notes ("lugs reach 80 mm… bending checked with the tray design") | At the top, each back lug now carries about 115 N on an 80 mm cantilever, instead of sharing the tray weight with the front lug. | State this load where the lug bending is deferred. |

## Checklist

| Item | Result |
| --- | --- |
| B1 | Pass: both files, no warning, no ERROR |
| B2 | Pass, with R3: all claimed checks run and pass; the runner-gap check compares a value with itself |
| B3 | Pass: the header runs `hold_down_gap=0.5` and `tilt_allowance=1` repeated and fail; `runner_rail_drop=-1` does not (R3) |
| B4 | **Fail**: R1 (runner and tab behind the guard they must cross; D-10), R4 (mounting as written) |
| B5 | Pass: the new dimensions are in `parameters.scad`; 0.01 tolerances only |
| M1 | Pass, with R6 |
| M2 | Pass: samples as before; `bearing` now over all pin cycles |
| M3 | R1, R2, R3, R4, R5, R10 |
| M4 | Side view: pass (legend, supports drawn). Plan view: R7, R9 |
| M5 | Side view: pass. Plan view: R7 |
| M6 | R6 |
| m1 | Pass: rail and runner colours added to the legend; the plan view uses the fixed colour |
| m2 | R8 |
| m3 | n/a (`scripts/render-side-view.sh` not run, as the brief said); R9 |

## Producer's corrections

The maintainer let Claude decide on its own recommendations (ADR-0028).

| Finding | Action |
| --- | --- |
| R1 | The runner and the tab form a side frame per tray side in the runner layer, hung from the lugs by stems (`tray_stems` in `kinematics.scad`): a stem down from the front lug to the runner, a stem up from the back lug through to the tab. Only the lugs pass the guard slots. The side view draws the stems and checks them, with the lugs, against the runner rail and the lip (7 mm ≥ 5 mm). ADR-0028 and mechanism.md describe the frame. Lug bending under the frame is left to the lug design (R10). |
| R2 | The guarded-gap list now names every closing gap of the supports and its guard: the runner landing on the runner rail, the tab rising under the lip and passing the lip ends, the back lug reaching the top lug rail ends, and the front lug passing under the rail's flat-bar standoff. All lie in the strip layers outboard of the guard sheet, which covers them. The "nips and their guards" line refers to that list. |
| R3 | `runner_rail_drop` is now 1 mm, and a new check asserts that it exceeds the worst pin height error by `hold_down_margin_min` (0.27 mm ≥ 0.25 mm), so the pins carry at rest. This also rules out a zero or negative drop. The usable-height bound has its own condition. The breaking run `-D 'runner_rail_drop=0.5'` is recorded in the header and fails as expected. |
| R4 | The single standoff under the rail's back end touched a pin (0 mm). A probe (`build/probe/post.scad`, not committed) found it was a pin of the front lug's back loop on its top sprocket: that loop lies behind its loaded strand and sweeps up to the rail. The rail now stands on two standoffs from the shaft plate, placed where no lug, pin, chain or dog passes in the side view. A post under the back end runs from x 418 to 435, between that sprocket and the back lug's path. A 4 mm flat bar under the front part runs from x 231 to 343, between the front lug crossing 9 mm below and the dogs that come down to the rail top. Both are derived in `kinematics.scad` (`rail_posts`). One check covers them against lugs, pins (all seven pin cycles), dogs, column chains, transfer chains and sprockets: 5 mm ≥ 5 mm, post 16.5 mm ≥ 10 mm, flat bar 4 mm ≥ 3 mm. Breaking runs: `post_width=20`, `post_flat_min=5`. A second standoff was added because a rail held at its back end only would overhang about 180 mm under about 115 N. ADR-0028 and mechanism.md are updated. The guard islands still need their own standoffs (part design, Step 2). |
| R5 | Added a check that the back lug bears, on a pin or its rail, whenever the front lug is off its pin during a top transfer (11.5 mm ≥ 5 mm). |
| R6 | The support CHECK prints the runner and the tab apart ([218, 139.3]). mechanism.md now says "the runner keeps its whole 218 mm on its rail and the tab at least 139 mm under its lip", and gives the loads as 1.95 and 0.95 times the tray weight (229 N on the lug rails, about 115 N per side). |
| R7 | The plan-view header cites ADR-0026, ADR-0027 and ADR-0028 and lists `rail_width` and `runner_width`. The runner layer has its own kind: the fixed runner rail is drawn over the swept depth, and the runners of the two trays are drawn apart in their own colour, both in the legend. |
| R8 | The check of rails against the shaft brackets was removed: the only lug rail left is at the top, and the brackets are at the bottom. |
| R9 | The plan view was rendered again with the header's command (`build/side-strip-plan-2d.png`). |
| R10 | The INFO line gives about 115 N per back lug on its 80 mm cantilever at the top transfer. mechanism.md states this load where the lug bending is deferred to the lug design. |
