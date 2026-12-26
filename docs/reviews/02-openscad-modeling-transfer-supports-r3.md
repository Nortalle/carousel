# Review: transfer supports in the side strips, round 3 (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes on top of 68026be to
  `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
  `cad/assemblies/side-view-2d.scad` and
  `cad/assemblies/side-strip-plan-2d.scad` (top lug rail on two standoffs,
  side frame of runner, stems and tab, runner rail drop, new checks), the
  side-view results and side-strip notes of `docs/02-design/mechanism.md`,
  ADR-0028, and the "Producer's corrections" of
  `02-openscad-modeling-transfer-supports-r2.md`. Read against ADR-0023,
  ADR-0026, ADR-0027, ADR-0028, D-10, K-05 and the two earlier reviews.
- Verdict: **changes requested**, for one major finding. All four files pass
  the gate. All 31 side-view and 6 plan-view checks run and pass. The figures
  in the docs match the log. R1 to R10 are resolved. The two standoffs lie
  outside every loop and clear every moving part. A probe confirms this part
  by part, and the check fails when a standoff is moved. The remaining major
  point is the tilted top tray (S1). Its K-05 check assumes rigid supports
  and a tray below that sits at its nominal height. Taking the pin error of
  the tray below into account, the gap reaches 25 mm after only 0.2 mm of
  sag at the back lug, and the 3 mm tilt allowance is used up after 0.03 mm.
  The support path that this change completes is a 4 mm flat-bar cantilever,
  a 75 mm rail span and a 52 mm tab cantilever. Rough beam estimates for it
  in aluminium give about 24 mm. The other findings are minor.

## Checks run

1. Gate in the image `carousel-dev`, `openscad --hardwarnings -o build/rv/<name>.echo`:
   - `side-view-2d.scad`;
   - `side-strip-plan-2d.scad`;
   - `parameters.scad` and `kinematics.scad`: empty logs, as expected for
     libraries.

   No `WARNING` and no `ERROR` line in any output.
2. Side-view log: 31 CHECK lines, all "ok". That is 29 in round 2, plus 3
   new checks, less the removed bracket check. The new or changed ones:
   - standoffs `[5, 16.532, 4] >= [5, 10, 3]`;
   - back lug bears whenever the front lug is off its pin: 11.5 ≥ 5;
   - runner and tab on their supports: `[218, 139.299] >= 50`;
   - runner and tab gaps: `[1, 1] >= [1, 1]`;
   - runner rail drop over the pin error: 0.2726 ≥ 0.25;
   - lip play over the pin error: 0.2726 ≥ 0.25;
   - lugs and stems to the runner rail and the lip: 7 ≥ 5;
   - tilt: `[2.89286, 26.5071]` within `[3, 25]`;
   - lugs arriving low: `[2.62021, 1.72735] <= 3`.

   INFO lines:
   - standoffs: post x 418.068 to 434.6, flat bar x 231.4 to 343, 4 mm
     thick, 75.068 mm unsupported span;
   - each back lug carries 114.567 N;
   - rail 229.134 N, lip 111.414 N, sliding force 17.7 N and 51.1 N.

   Plan view: 6 CHECK lines, all "ok". The A2 strip is 83.8 mm and the tray
   346.4 mm wide.
3. Full frame set: `scripts/render-side-view.sh` from the host. It removes
   `build/side-view-2d/` first, so it starts from a clean folder. It exits 0
   and writes 105 files (96 frames, 7 flap frames, `checks.echo`,
   `index.html`). Apart from the INFO lines, its `checks.echo` is identical
   to my gate log.
4. Renders looked at:
   - `frame-012.png`: legend with "top lug rail and its standoffs" and
     "side frame: runner, stems, tab".
   - Zoomed frames of the top place at phases 0.4, 0.55 and 0.75
     (`--camera=340,730,0,0,0,0,450`, scratch files in `build/rv/`). They
     show:
     - the flat bar under the front part of the rail and the post under its
       back end;
     - the front lug 5 mm under the flat bar;
     - the back lug on the rail between its two dogs;
     - the tab 1 mm under the lip;
     - the post 5 mm in front of the back lug's path, and behind the top
       sprocket of the front lug's back loop.
   - Plan view with the header's command: `build/side-strip-plan-2d.png` is
     pixel-identical to my render (R9). I also made a 3600 × 2700 render for
     the labels. The A2 stack reads, from the tray: 25 mm gap, guard, clear,
     runner layer (fixed runner rail below, moving runners above), clear,
     bracket and top-lug-rail layer, transfer, pins, column loop, shaft
     plate.
5. Probe `build/rv/probe-r3.scad` (scratch), which includes the side view:
   - Least gaps of each standoff over the cycle, all seven pin cycles:

     | Standoff | Lugs | Pins | Dogs | Chains and sprockets |
     | --- | --- | --- | --- | --- |
     | Post | 5.0 | 7.02 | 6.0 | 6.58 |
     | Flat bar | 5.0 | 7.24 | 6.0 | 8.67 |

     Both lie outside every column loop: the post is behind the front lug's
     back loop, and the flat bar is between the back lug's front loop and
     the front lug's back loop.
   - The tilt-order check gives 11.5 mm in every pin cycle. The front lug
     leaves its pin after 20.5 mm or 23 mm of travel, depending on the cycle
     (S5).
   - Tilted gap less the worst pin error of the tray below: 25.78 mm. Sag at
     the back lug that brings it to 25 mm: 0.200 mm (0.387 mm without the
     pin error). Sag that uses up the tilt allowance: 0.0275 mm (S1).
6. Breaking runs (`-D`, `ERROR` lines grepped):
   - `post_width=20` (header): fails on the standoff check.
   - `post_flat_min=5` (header): fails on the standoff check.
   - `runner_rail_drop=0.5` (header): fails with its own message, "the
     runner rail drop 0.5 mm is not over the pin error".
   - My runs on the clearance part, which the header runs do not touch:
     - `rail_posts=[[[400, 719.3], [16.5, 10]], [[231.4, 725.3], [111.6, 4]]]`
       (post moved forward onto the top sprocket): fails, "passes −10.175 mm
       from a moving part".
     - `rail_posts=[[[418.068, 719.3], [16.5, 10]], [[231.4, 723.3], [111.6, 6]]]`
       (flat bar 2 mm thicker): fails, "passes 3 mm".
7. Docs against the log. These match:
   - post x 418 to 435, flat bar x 231 to 343, 4 mm thick, 75 mm span;
   - runner 218 mm, tab 139 mm;
   - 1.95 and 0.95 times the tray weight, 229 N, about 115 N per side;
   - 0.27 mm over 0.73 mm;
   - 5.5 mm hand-over;
   - 2.9 mm front drop, 26.5 mm tilted gap, 2.6 mm low front lug;
   - 18 N and 51 N;
   - an overhang of about 180 mm with one standoff (186.6 mm).

   Stale text: S7.

## Status of the second-round findings

| ID | Status |
| --- | --- |
| R1 | Resolved. Runner and tab form a side frame hung from the lugs by stems (`tray_stems`). The plan view shows the runner layer outboard of the guard, with only the lugs crossing the gap and the guard. The stems are checked against the runner rail and the lip (7 ≥ 5). ADR-0028 and mechanism.md describe the frame. |
| R2 | Resolved: the list names the runner landing, the tab under the lip and at the lip ends, the back lug at the rail ends, and the front lug under the flat bar. See S4 for the slot-edge nips. |
| R3 | Resolved. The drop is 1 mm. A separate check, with its own message, asserts 0.27 ≥ 0.25 over the pin error, which rules out a zero or negative drop. The header's breaking run fails as recorded. The runner-gap check still compares the gap with the drop, but the new check now bounds that drop. |
| R4 | Resolved. Two standoffs are derived in `rail_posts` and placed outside every loop. One check covers lugs, pins (all seven pin cycles), dogs, column and transfer chains, and sprockets. A moved standoff fails (item 6). ADR-0028, mechanism.md and the mounting INFO line are updated. See S2 for the breaking runs and S3 for the plan view. |
| R5 | Resolved: 11.5 ≥ 5. The check samples pin cycle 0 only, but all seven cycles give 11.5 (S5). |
| R6 | Resolved: `[218, 139.299]`; mechanism.md gives the runner and the tab apart, and 1.95 and 0.95. |
| R7 | Resolved. The header cites ADR-0026 to ADR-0028 and lists `rail_width` and `runner_width`. The runner layer has its own kind and colours, and both are in the legend. The top lug rail and its standoffs are still not drawn (S3). |
| R8 | Resolved: the bracket check is gone (31 = 29 + 3 − 1). |
| R9 | Resolved: the PNG in `build/` is pixel-identical to a render with the header's command. |
| R10 | Resolved: there is an INFO line, and mechanism.md states about 115 N per back lug. See S1 for the tipping moment the side frame adds at the lug. |

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| S1 | M3 (K-05, D-10, SC-08; ADR-0028 tilt) | Major | `side-view-2d.scad` tilt block (`tilt`, `front_drop`, the "tilted top tray" CHECK); ADR-0028 Consequences; mechanism.md | **What the check assumes.** The tilted-tray check takes `min_tray_gap − front_drop = 26.51 ≥ 25`, with nominal positions and rigid parts. The tray below the transferring tray sits on its pins, which may be up to 0.73 mm high (the model's own worst pin error), so the gap is really 25.78 mm (probe). **How sag adds to the drop.** The tray pivots on its back lug, 162 mm behind its front, until its tab meets the lip 56 mm further back. A sag δ of the back-lug support therefore adds about 3.89 δ to the front drop. A give ε of the tab or the lip adds about 2.89 ε. Taking the pin error into account, δ = 0.20 mm brings the gap to 25 mm, and δ = 0.03 mm already exceeds `tilt_allowance` (2.89 + 0.107). **Rough beam estimates (reviewer's, at the model's loads).** In aluminium: <br>– flat bar, 111.6 × 4 mm, cantilevered about 60 mm from the shaft plate to the rail layer (plan stack), under 115 N: about 0.20 mm; <br>– tab, 8 × 6 mm, cantilevered 52 mm behind the back stem, under 56 N: about 0.26 mm; <br>– back lug, with the rail reaction about 43 mm from the side wall: about 0.03 mm. <br>Together these give a front drop of about 4.5 mm and a gap of about 24.1 mm. Steel gives about 25.2 mm. These figures leave out the 75 mm rail span (about 0.1 mm at mid-span in aluminium), the lip hangers, the joints and the UHMW-PE strips. **Effect on the lugs.** Through the side frame, the back-lug joint also takes the tray's tipping moment: the lip reaction, about 56 N per side, acts on a 52 mm tab arm, so about 2.9 N·m per side. The INFO line on the lug load gives only the 115 N. **Effect on Q-04.** The item height of 127 mm, which the coming Q-04 ADR uses, rests on these 3 mm of tilt allowance. | **In the model.** Subtract `worst_pin_error` in the tilted K-05 check: 25.78 still passes. Add a named estimate for the give of the top support path, for example `top_support_sag` at the back lug and `tab_give` at the tab and lip. Use them in `tilt`, `front_drop` and `front_lug_low`, and size `tilt_allowance` from the result: each 0.1 mm of give costs about 0.3 to 0.4 mm of height. **In the docs.** Alternatively, record a stiffness requirement in ADR-0028 and mechanism.md for Step 2 part design and the mock-up: 3.89 δ + 2.89 ε within the remaining margin, about 0.78 mm of front drop, so δ ≲ 0.2 mm under the loads above. Add the tipping moment to the lug-load INFO line. **To the maintainer.** Report that the 127 mm item height (Q-04) assumes rigid top supports. |
| S2 | B3 | Minor | `side-view-2d.scad` header, breaking runs | The header's two runs for the standoff check, `post_width=20` and `post_flat_min=5`, break only its size bounds. The clearance part, the main claim of the check, equals `part_clearance` by construction against the lugs (5.000 for both standoffs), and no recorded run breaks it. It can fail: my `rail_posts` runs give −10.2 mm and 3 mm (item 6). The single assert also has one message for four conditions. That message prints every value, so it can be read, but it is the pattern that R3 split for the runner. | Record a clearance-breaking run in the header, for example `-D 'rail_posts=[[[400, 719.3], [16.5, 10]], [[231.4, 725.3], [111.6, 4]]]'`. Optionally split the clearance and the size bounds into two asserts. |
| S3 | M4, M3 | Minor | `side-strip-plan-2d.scad` `band_parts`, legend | The plan view is where the width layers are shown. It still draws the "shaft brackets and top lug rail" layer as a fixed band over the whole depth, and it does not draw the top lug rail or its two standoffs. The standoffs cross the transfer, pins and column-loop layers to the shaft plate (x 231 to 343 and 418 to 435), and that is why the strip works. The labels of the 2 mm guard and the 8 mm runner layer overlap ("guards (slotted for lugs) 2" touches "tray runners and tabs, runner rail, lip 8"). | Draw the top lug rail over its depth (x 231.4 to 434.6) in the rail colour. Draw the standoffs as fixed bars across the outboard layers at their depths, with a legend entry. Offset the labels of thin layers. |
| S4 | M3 (ADR-0023, K-05) | Minor | `side-view-2d.scad` INFO "closing gaps of the transfer supports…" | Two of the new closing gaps lie right at the edge of a lug slot in the guard: the back lug meeting the rail end, and the front lug under the flat bar. The rail layer begins only about 12 mm outboard of the guard's outer face (guard 2, clear 2, runner 8, clear 2 in the plan stack). That is much shallower than the pin nips, about 45 mm deep. At the back top place the front lug also **rises** to 5 mm under the flat bar, a vertical approach, and the list calls it only "passing under". With a pin 0.73 mm high, that gap is 4.27 mm, below `part_clearance`, although the lip stops a rising tray at 1 mm. Saying the guard "covers them" depends on the slot width, which is not set. | Name the vertical approach. Record the depth of each slot-edge nip behind the guard, and the slot width to keep, as an input to the guard design (ADR-0023, Step 2). Alternatively, take `worst_pin_error` off the lug clearances to fixed parts. |
| S5 | M2 | Minor | `side-view-2d.scad` `tilt_order` | `tilt_order` uses pin cycle 0 only, while `bearing` loops over all seven. The probe shows that the point where the front lug leaves its pin depends on the cycle (20.5 mm or 23 mm of travel). All cycles give 11.5 mm today. | Loop `c` over `[0 : run_checks ? pins_per_loop - 1 : 0]`, as in `bearing`. |
| S6 | M1, B5 (estimates) | Minor | `kinematics.scad` `post_height = 10`; `side-view-2d.scad` `strip_reach = 55`; side-view header estimate list | `post_height` is a literal dimension outside `parameters.scad`, and nothing marks it as an estimate. In the side view the free strip between the front lug's back loop and the back lug's path runs the whole column height (x 418 to 434.6), so the value is arbitrary. `strip_reach` (55 mm, from before this change) repeats a figure that the plan view derives: lugs reach 79.9 mm. The header list says "transfer supports (rails, runners, lip, …)" but does not name `post_width` and `post_flat_min`. | Move `post_height` to `parameters.scad` as an estimate, or derive it. Derive `strip_reach` from the A2 stack, or cite the plan view. Name the standoff estimates in the header. |
| S7 | M1, M6 | Minor | mechanism.md, side-strip notes ("In A2 that layer also carries the lug rails (ADR-0028)"); ADR-0028 Confirmation | The plural "lug rails" is stale: only the top lug rail is left, which R8 removed a check for. The ADR-0028 Confirmation lists the lip-play check but not the new runner-rail-drop check (0.27 ≥ 0.25, pins carry at rest). | Write "the top lug rail". Add the runner-drop check to the Confirmation. |
| S8 | M3 (from before this change) | Minor | `side-view-2d.scad` INFO "… transfer loop crosses the … column sprocket" | The loop takes `k` from 0 to 3 of the 8 `column_sprockets`, so it reports only the front lug's sprockets. It misses at least three crossings: the top transfer loop (box x 128.7 to 537.3, y 729.3 to 820.4) crosses the back lug's front top sprocket (centre x 179.5) and back top sprocket (x 486.5), and the bottom loop crosses the back lug's front bottom sprocket. The plan view already separates these layers, so nothing breaks. | Loop over all `column_sprockets`, and name each one by lug and loop. |

## Checklist

| Item | Result |
| --- | --- |
| B1 | Pass: all four files, no warning, no ERROR; the render script exits 0 |
| B2 | Pass: 31 side-view and 6 plan-view checks run, pass and are listed |
| B3 | Pass: the three new header runs repeated, and they fail; two extra runs on the standoff clearance fail too; S2 |
| B4 | Pass: the side frame is outboard of the guard, with only the lugs crossing it (ADR-0028, ADR-0023); the standoffs are outside every loop; the two-lug and 08B geometry are unchanged. S1 qualifies the K-05 claim under tilt; it is not a contradiction of a decision |
| B5 | Pass, with S6 (a design estimate as a literal in a library) |
| M1 | S6, S7 |
| M2 | Pass: same samples, all pin cycles for the standoffs and the bearing; S5 |
| M3 | S1, S4, S8 |
| M4 | Side view: pass (legend; rail, flat bar, post and frames visible on the zoomed frames). Plan view: S3 |
| M5 | Pass: both headers cite ADR-0028 and list their breaking runs; S6 for the estimate names |
| M6 | S7; S1 (the item-height figure for Q-04) |
| m1 | Pass: the same rail and runner colours in both models |
| m2 | Pass |
| m3 | Pass: `scripts/render-side-view.sh` runs from a clean output folder |

## Producer's corrections

The maintainer let Claude decide on its own recommendations (ADR-0028).

| Finding | Action |
| --- | --- |
| S1 | Two named estimates are added in `parameters.scad` as stiffness requirements for part design and the mock-up: `top_support_sag` (0.15 mm, back lug's support path) and `tab_give` (0.15 mm, tab, lip and hangers). The tilt is now a linear drop: the lip play plus the tab give turn the tray about its back lug, and the sag turns it about its tab. The tilted K-05 check subtracts `worst_pin_error` for the tray below. `tilt_allowance` goes from 3 to 4 mm, and `lug_lead_in` from 3 to 4 mm. Results: front drop 3.91 ≤ 4 mm, gap to the tray below sitting high 25.76 ≥ 25 mm, front lug 3.34 ≤ 4 mm low. Each condition has its own assert. Breaking run: `top_support_sag=0.3` (drop 4.49 mm). The lug-load INFO line adds the tipping moment, 3.1 N·m per side. The item height drops by 1 mm: 125.7 mm with the drive in the strips, 95.7 mm without. ADR-0028 and mechanism.md record the requirements and the new figures. The maintainer is told that the Q-04 item height assumes these stiffnesses. |
| S2 | The clearance and size conditions of the standoff check have their own asserts. The header records a clearance-breaking run that puts the first standoff back at its old position (−10.2 mm), and the support-give run. |
| S3 | The plan view draws the bracket and rail layer with its own kind: the bottom transfer shaft brackets at their depths and the top lug rail over its depth. The A2 panel draws the two standoffs across the outer layers to the shaft plate, with a legend entry. Labels of thin bands are pushed apart (`label_ys`). |
| S4 | The gap list names the front lug rising to 5 mm under the flat bar (4.27 mm with a high pin; the lip stops the tray first). It gives the depth of the slot-edge nips behind the guard's outer face (14 mm), and records the slot width along the lug paths as a guard design input (ADR-0023, Step 2). |
| S5 | `tilt_order` loops over all seven pin cycles (11.5 mm). |
| S6 | `post_height` moved to `parameters.scad` as an estimate. `strip_reach` is replaced by the estimate `lug_reach` (80 mm), which the plan view checks against the A2 stack (79.9 mm, within 1 mm). The header's estimate list names the standoff, stiffness and reach estimates. |
| S7 | mechanism.md says "the top lug rail". ADR-0028's Confirmation lists the runner-rail-drop check and the tilt check with the support give and the tray below sitting high. |
| S8 | The crossing INFO loops over all eight column sprockets and names each one by lug: six crossings are reported. Nothing breaks, since the plan view already separates these layers. |
