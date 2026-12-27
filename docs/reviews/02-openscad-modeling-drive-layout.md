# Review: drive layout model, part 1 of the drive (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where its checklist applies)
- Inputs: the uncommitted changes on top of 29dd0ba.
  - New model: `cad/assemblies/drive-layout-2d.scad`.
  - Libraries: the changes to `cad/lib/parameters.scad` (drive section,
    side-strip section, new "Drive layout" section) and
    `cad/lib/colours.scad` (`colour_drive`).
  - Models touched by the parameter changes: `drive-train-2d.scad`,
    `side-strip-plan-2d.scad`, `side-view-2d.scad`.
  - Read against, only to check the model: `docs/02-design/drive-layout.md`,
    ADR-0039, `docs/00-framing/README.md` (K-01, K-02, K-03, K-05, K-16),
    `docs/00-framing/risks.md` (R-37, S-97), and for context
    `kinematics.scad`, `mechanism.md` and ADR-0027.
- Verdict: **changes required**: one blocking finding, twelve "should"
  and nine nits.
  - **What passes.**
    - All seven files pass the `--hardwarnings` gate, libraries included,
      with no WARNING and no ERROR.
    - The new model's 30 checks run, print "ok" and are listed. My probes
      reproduce every CHECK and INFO value I recomputed by hand.
    - All 13 breaking runs in the header stop with the ERROR they name.
      The 10 runs in `drive-train-2d.scad`'s header still stop as stated.
    - `side-strip-plan-2d` and `side-view-2d` print exactly what they
      printed at 29dd0ba: the changes do not move them.
    - The decided parts match ADR-0039:
      - the worm shaft runs along the depth at y 802.5;
      - the wheel sits at (126.5, 775);
      - an 8-tooth 05B link chain runs down the front corridor to C1;
      - couplers of 13, 37 and 13 teeth sit in the column layer;
      - the cross chains run at x 549;
      - the clips face the carcass side, so the rollers sit 8.5 mm from
        the layer's tray edge;
      - the crank is 135 mm.
    - The width reasoning holds against the A2 stack for the parts it
      places (C1, link chain, wheel, worm, chain planes). F8 and F11 list
      its caveats.
    - Most numbers in the study, the ADR and R-37 match the model output:
      6.4, 4.2, 4.6, 875 N, 30.7, 4.7, 24.2, 44.7, 19.2, 9.5, 10.7, 8.5,
      16, 11.6, 5.7, 8.6, 37.8, 97.2, 385–655, 16.67, 13.22, 14.27, 9.15,
      64.2 s, 79 s and 23.69 %. I reproduced 23.69 % with a strip of
      87.05 mm.
  - **Blocking.**
    - The proposed top transfer shaft runs through the top transfer loop's
      back axle, at the same height, in the column layer. No check covers
      it, and the study says the shaft fits (F1).
  - **Should.**
    - Nothing checks that a coupler or a middle sprocket meets the rollers
      of both its strands in phase. As placed, C3 is 2.05 mm out along the
      strand and Mb and Mt 2.13 mm; C1 and C2 are 0.1 mm out. Moving them
      by about 1 mm fixes it (F2).
    - Two checks measure against the wrong envelope (F3).
    - The transfer dogs' sweep is neither drawn nor checked. The study
      calls the back region free in every layer, but the top transfer's
      dogs reach x 536.3 (F4).
    - The fixed parts that cross the column layer are not drawn and not
      checked against the drive (F5).
    - "2.5 couplers on average" is not the worst case that K-03 asks for
      (F6).
    - The column step at 125 mm is 18.00 N, not 17.73 N, in ADR-0039,
      ADR-0030's amendment and the study (F7).
    - The link chain's width counts only the riveted pins (F8).
    - `handle_y` is measured from the floor, not from the carcass, so K-16
      is not checked over AS-07's plinth range (F9).
    - The crank's top passes 3.3 mm under the flap's bottom edge, and no
      model reports it (F10).
    - The "attachments face inward" constraint is only stated in the
      study (F11).
    - `drive-train-2d.scad`'s header, diagram and turn count still
      describe the old drive (F12).
    - The header cites no scenario, and K-01's row in the framing still
      says 125 mm (F13).

## Checks run

All runs use the image `carousel-dev`, from the repository root. Outputs
and probe files are in `build/review/dl/` (never committed).

1. **Gate.**
   - I ran `openscad --hardwarnings -o build/review/dl/<name>.echo` on
     `parameters.scad`, `colours.scad`, `kinematics.scad`,
     `drive-layout-2d.scad`, `drive-train-2d.scad`,
     `side-strip-plan-2d.scad` and `side-view-2d.scad`.
   - Every run exits 0, and no `.echo` holds an ERROR or WARNING line.
   - CHECK counts: 0, 0, 0, 30, 7, 10 and 31.
2. **Effect of the parameter changes.**
   - I rendered `drive-train-2d`, `side-view-2d` and `side-strip-plan-2d`
     from `git archive HEAD cad` in the scratchpad and diffed the logs.
   - `side-view-2d` and `side-strip-plan-2d` are identical.
   - In `drive-train-2d`:
     - wheel torque 9.0573 → 9.1483 N·m;
     - column step 16.767 → 16.666 N;
     - transfers 12.759 → 13.217 N;
     - handle power 13.17 → 14.14 W;
     - K-01 unchanged at 64.2 s.
   - `-D crank_radius=125` gives **18.00 N** and stops on the K-03
     assert (F7).
3. **Breaking runs.**
   - `drive-layout-2d`: 13 of 13 stop with the ERROR the header names.
     - The worm run gives a 9.2 mm notch.
     - The `hub_gap` run gives a 5.8 mm track.
     - The `transfer_pair` run stops on the link sprocket's 3.4 mm.
   - `drive-train-2d`: 10 of 10 still stop as stated.
4. **Probes of my own** (`build/review/dl/s/*.scad`, including the model):
   - `probe.scad`: the transfer loops' centres and end axles. The top
     loop's end axles are at x 174.25 and 491.75, y 774.85 (F1). It also
     gives the top lug rail and its standoffs, the loops, the strands, the
     wraps and the efficiencies.
   - `phase.scad`, `phase_c.scad`: the column chains' joints are taken
     from `front_loop_point` and `back_loop_point`, with the pins at link
     centres as in `pin_on`. Each coupler's mesh is tested by point
     reflection through its centre, with half a pitch for an odd tooth
     count. Results: C1 0.10 mm, C3 2.05 mm, C2 0.10 mm out along the
     strand (F2).
   - `phase_t.scad`: the same test on Mb and Mt, using `transfer_local`,
     with the joints placed from the dogs (`fork_s`, `fork_half`). Both
     are 2.13 mm out (F2).
   - `side-strip-plan-2d -D shaft_plate=9.75`: a strip of 87.05 mm, K-02
     0.2369, which confirms T2's 23.69 %.
5. **Renders.**
   - `build/review/drive-layout.png` (1100 × 1500), made with the command
     of the task, and `build/review/dl/drive-train-2d.png`.
   - The layout render shows what the header says, with a legend and the
     labels C1 to C3, W, Mt and Mb. On it, the light top transfer shaft
     visibly crosses the top transfer loop's back sprocket centre (F1).

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | M3 (collision), B2 remark | blocking | `drive-layout-2d.scad:99-102, 174-177, 272`; drive-layout.md F4 ("runs back to x 535, 8 mm over the back loops' pins") | **The proposed top transfer shaft runs through the top transfer loop's back axle.** <br>- The bevel pair puts the top transfer shaft at Mt's height, y 774.85 ± 5, along the depth from x 433.5 to 535, at the worm's axis across the width (z 83.5 to 93.5, column layer). <br>- The top transfer loop's back end sprocket turns on an axle at (491.75, 774.85). <br>- `side-strip-plan-2d` reports the top transfer shafts as not blocked by a column loop ([true, true, false, false]), and mechanism.md gives brackets only to the bottom ones. So that axle runs from the transfer layer through the pins and column layers to the shaft plate, and the shaft meets it head on. <br>- The model draws neither axle. Its only check on this shaft (`top_shaft_gap`) compares it with the back loops' pins, which pass. <br>- ADR-0039 leaves the transfer line undecided, but the study presents F4 as fitting and the model as checking "the shafts against the bands". | Add the top (and bottom) transfer end axles to the model, as fixed shafts across the layers they cross, and check every shaft and gear along the depth against them. Then change the proposal, for example: <br>- hold the top back axle from the tray side on a bracket in the rail layer, then check that bracket against the lug paths; <br>- or take the drive from Mt with a crossed (screw) pair as at the bottom, so that the shaft runs above or below the axle; <br>- or put the middle sprocket on the end axle itself. <br>Correct F4 in the study. |
| F2 | M3 (a coupler must mesh), M1 | should | `drive-layout-2d.scad:122-138, 98-99`; `parameters.scad` `coupler_y`; ADR-0039 L1; study F2, F4 | **No check that a coupler or a middle sprocket meets the rollers of both its strands.** <br>- The two strands of a coupler move in opposite directions, so the mesh condition is fixed at rest. Reflecting a roller of one strand through the coupler's centre must land on a roller of the other strand, shifted half a pitch for an odd tooth count. <br>- This depends on the coupler's height (or, for Mb and Mt, its depth) and on the pins' places, which fix every joint (pins at link centres, `kinematics.scad`). <br>- With the model's own kinematics: <br>  - C1 and C2 at y 650 are 0.10 mm out along the strand; <br>  - **C3 at y 470 is 2.05 mm out**; <br>  - **Mb and Mt are 2.13 mm out** (the 60-link loops wrap a whole 5 links per end). <br>- A sprocket that cannot seat in both strands forces one loop's chain to shift against its pins, which shows as a lug height error. Or it does not mesh at all. <br>- The fix is cheap: the condition repeats every half pitch (6.35 mm) of the coupler's position. C3 moves about 1.03 mm, Mb and Mt about 1.07 mm along the depth. <br>- Also for the mock-up: chain wear moves the joints against the pins, so the phase drifts with elongation. | Add a CHECK per coupler and per middle sprocket: the phase mismatch along the strand, at most about 0.2 mm (a named estimate). Compute it from the loop functions, as my probe does. <br>Derive `coupler_y` and Mb's and Mt's depth from the condition: the nearest position to the wanted one that meets it. Add a breaking run (for example `coupler_y=[650, 473, 650]`). <br>Add "phase drift with chain wear" to R-37's mock-up watch list. |
| F3 | B2 remark, M3 | should | `drive-layout-2d.scad:156-159, 174-177` | **Two checks measure against the wrong envelope.** <br>- **"Top transfer shaft over the back loops' pins".** The shaft runs in the column layer, where the chain plates reach 6 mm (`chain_half_width`), not the pins' 4 mm. The true gap is **6.0 mm**, not 8.0, and the study and render quote 8 mm. <br>- **"Worm shaft over the top transfer's middle shaft".** The check uses Mt's 4 mm shaft. Mt's gear (tip radius 16.5) sits in the column layer, where the worm shaft runs. The real gap is **6.15 mm**, not 18.65. <br>- Both still pass. | Use `r + reach` for the back loop's top, and Mt's gear tip (and the bevel pinion) for the worm shaft. Rename the messages and correct the study's "8 mm over the back loops' pins". |
| F4 | M3 (moving part not checked), M4, M1 (study figure) | should | `drive-layout-2d.scad:179-183, 212-213, 258-263`; drive-layout.md section 2 ("Back region, x 519 to 558: every layer, nothing") | **The transfer dogs' sweep is neither drawn nor checked.** <br>- The model draws the transfer loops as bare chains (x 153.7 to 512.3 at the top). With the dogs, the top loop reaches **x 129.7 at the front** (`top_loop_front_x`) and about **x 536.3 at the back**, from y about 735 to 814, in the transfer layer. <br>- **Back chain (x 530.7 to 539.3).** It overlaps that sweep in the side view. It is kept off it only across the width (5.05 mm). The check that guards this is named "the handle chain clear of the transfer layer". It covers the back chain only because both share `z_plane`. <br>- **Cross chains (x 544.7 to 553.3).** They cross every layer of both strips, the transfer layer included, and pass **8.4 mm** behind the dogs. Nothing checks it. <br>- **Other layers.** The cross chains also cross the guard sheets of ADR-0023 and the rail and runner layers of both strips. Only the trays (K-05) and the back allowance are checked. <br>- **Study.** Section 2 calls the back region free in every layer. | Draw the dogs' sweep (a stadium grown by `dog_height` and `dog_length / 2`) in the transfer colour. Check the cross chains against it along the depth (≥ `part_clearance`). Name the back chain in the width check, or check the back chain's plane on its own. Say how the cross chains pass the guards. Correct the study's table. |
| F5 | M3, M4 | should | `drive-layout-2d.scad` (drawing, checks); `kinematics.scad` `rail_posts`, `bottom_shaft_brackets` | **The fixed parts that cross the column layer are not drawn and not checked against the drive.** <br>- These parts are: the top transfer's two end axles (F1); the top lug rail's post and flat bar (`rail_posts`, from the shaft plate through the column layer, y 719 to 729); the bottom shaft brackets (rail layer); and the bearings or standoffs that the worm shaft, the transfer shafts and the handle shaft need from the shaft plate. <br>- I measured them: today they clear the drive, apart from F1 (Mt's gear is 29 mm over the post, C2 39 mm under it). But the model cannot tell. | Draw them in the fixed colour, and add one check of "drive parts against fixed parts in the column layer". At least list the shaft supports as an open point beside the tensioners. |
| F6 | M1 (estimate vs worst case), M3 (K-03 worst case) | should | `parameters.scad` `column_drive_efficiency`; study section 4; R-37 | **"2.5 couplers on average" is not the worst case.** <br>- K-03 and the check are worst cases. With the back column loaded and the load towards the tray back, most of the torque reaches the back lug's loop through C1, C3 and C2: three couplers. <br>- With 0.98³: <br>  - efficiency 0.913, not 0.922; <br>  - column step **16.83 N** (still ≤ 17, margin 0.17 N instead of 0.33); <br>  - wheel 9.24 N·m; <br>  - link chain 884 N. | Take the exponent from the worst lug share (`lug_share` of `side-view-2d`), or use 3. Carry the figures into the study, ADR-0039 and R-37. |
| F7 | M1 (numbers vs model), M6 | should | ADR-0039 ("At 125 mm the column step would need 17.73 N"); ADR-0030's amendment note; drive-layout.md section 4 table; drive-layout.md "ADR-0030 and ADR-0033" column | **The 125 mm figure is wrong.** <br>- `drive-train-2d -D crank_radius=125` gives **18.00 N** (16.666 × 135 / 125). The text gives 17.73. The conclusion stands. <br>- The study's "ADR-0030 and ADR-0033" column mixes ADR-0030's older 8.99 N·m with the HEAD model's 16.77 and 12.76 N. The HEAD model prints 9.06 N·m. | Write 18.00 N in the three places. Use 9.06 N·m in the "before" column, or say that 8.99 is ADR-0030's own figure. |
| F8 | M1 (value vs source), width reasoning | should | `parameters.scad` `link_chain_width`; `drive-layout-2d.scad:113, 206-211`; ADR-0039 T3 | **The link chain's width counts only the riveted pins.** <br>- S-97 gives 8.6 mm over the riveted pins. A connecting link is wider: for 08B and 06B, S-74 adds 3.9 and 3.3 mm. A 05B one is likely near 3 mm (to look up). <br>- The link chain wraps a sprocket inside C1's pitch circle, so a clip facing C1 would meet C1's body. Facing the carcass, it takes the track to about **4.8 mm, over half the 6 mm plate**. <br>- The model and the ADR do not say how the link chain is closed. | Close the link chain by riveting in the fablab (with the chain tool, as for 08B in ADR-0027) and say so in the parameter, the ADR and the BOM. Or add the connecting link's width from a catalogue, with its source, and re-check the track. |
| F9 | M3 (K-16 for AS-07), M1 | should | `parameters.scad` `handle_y`; `drive-layout-2d.scad:224-226` | **`handle_y` is measured from the floor, but the handle is fixed to the carcass.** <br>- With AS-07's lowest plinth (100 mm), a handle at the same place on the carcass sweeps down to **365 mm**, under K-16's 380. K-16 holds only for plinths of 115 mm or more. <br>- The model cannot show this: `-D plinth_height=100` moves the carcass, not the handle. <br>- AS-07 says K-16's heights are to be recalculated for the real plinth. | Define the handle's height from `bottom_y`. Print K-16's margin at AS-07's two ends, or check the low end (100 mm), and report it in the study and in R-37. |
| F10 | M3 (traced decision ADR-0024), M6 | should | `drive-layout-2d.scad:223-226`; study F5 ("its clearance from the open flap is to check") | **The crank's path ends 3.3 mm under the flap.** <br>- The crank's top is at 655 mm; the flap's bottom edge (`flap_bottom_y`) at 658.3 mm. The hand on the knob rises above it, in front of the front. <br>- The model has both numbers but prints neither. | Print an INFO line with this gap (and the knob's reach), so that part 2 starts from it. Say in the study that the crank's top is level with the flap's hinge line. |
| F11 | M3, B4 remark | should | study F2 ("pin attachments face inward"); ADR-0039 consequences; `drive-layout-2d.scad` header; `parameters.scad` | **The "attachments face inward" constraint lives only in the study.** <br>- The model's corridor and coupler clearances use the 6 mm plate envelope. They hold only if no K2 tab (8.9 mm off the joint line, S-78, on every outer link, both sides) faces the corridor. <br>- Facing inward, the carcass-side tabs pass r − 8.9 ≈ **17.6 mm from each column sprocket's axis**. That limits the column sprockets' hubs (and any spacer) on that side to under about 32 mm across. <br>- The A2 stack's 20.9 mm column layer does not count the tabs' width beyond the outer plates. The link chain beside C1 and the shaft plate's face at z 102.3 depend on it. | State the constraint in the model header and in a parameter comment. Add the hub limit to ADR-0039's consequences. When the pin-bracket slice draws the K2 outline, check the tabs' width against the stack and the shaft plate. |
| F12 | M5, M4, M1 | should | `drive-train-2d.scad:7-9, 13, 56, 169-170` | **`drive-train-2d.scad` still describes the old drive.** <br>- Its header says "the worm wheel sits on a column sprocket shaft" and does not cite ADR-0039. <br>- The transfer box still reads "Chain 1:2", now a screw-gear pair. Its label prints `transfer_efficiency` unformatted ("eta 0.759777"). <br>- `column_turns` divides by `sprocket_teeth`. Under ADR-0039 one wheel turn is one C1 turn through 8:8 link sprockets. It equals one step only because C1 has 13 teeth like the column sprockets, and nothing asserts that. | Update the header (ADR-0039, the link chain and C1), the transfer box, and `fmt()` the efficiency. Compute the turns through `link_sprocket_teeth` and `coupler_teeth[0]`, or assert `coupler_teeth[0] == sprocket_teeth`. |
| F13 | M5, M6 | should | `drive-layout-2d.scad:14-16`; `docs/00-framing/README.md` K-01 row | **Traces.** <br>- The header cites no scenario. The model serves SC-05 and SC-06 (the link chain's pull, the column drive) and SC-04 (the transfer line), and K-02's width argument serves SC-11. <br>- K-01's row in the framing still says "a 125 mm crank"; D-17 was updated. | Add the SC-xx IDs to the header. Update K-01's row through the `framing` skill (the crank is now 135 mm, 64.2 s unchanged). |
| F14 | M3 (OpenSCAD naming), m2 | nit | `drive-layout-2d.scad:74` | `reach = max(chain_half_width, pin_radius)` overrides `parameters.scad`'s `reach` (R-25, the tray's reach at the front top place) for the whole file. No library uses it today, so no value changes, but the name now means two things. | Rename it, for example `strand_reach`. |
| F15 | B5 (minor), M1 | nit | `drive-layout-2d.scad:76`; `parameters.scad` `transfer_pair_tip` | `sprocket_tip = 0.3 * chain_pitch` is a hardware estimate typed in the model. `transfer_pair_tip = 3` hides a module of 1.5 that has no name. | Move `sprocket_tip` to `parameters.scad` as an estimate. Add `transfer_pair_module = 1.5` and derive the tip as `2 * transfer_pair_module`. |
| F16 | M3 | nit | `drive-layout-2d.scad:189-192` | The handle chain's gap to the front is a gap along the depth between a fixed and a moving part, but it is checked against `width_clearance` (2 mm, across the width). It passes `part_clearance` anyway (5.7 mm). | Use `part_clearance` for both sides. |
| F17 | M4, M1 (study figure) | nit | `drive-layout-2d.scad:251-257`; study section 2 and ADR-0039 T1 ("lug 0 to x 118.4") | `lug_paths()` centres the lugs on the strands. In `side-view-2d` (`lug_rect`) a tray sits `fork_play` behind the front reference and in front of the back one. So the real paths are 2 mm further back in the front column (lug 0 reaches **x 120.4**) and 2 mm further forward in the back column. No check uses them along the depth. | Draw the bands from `slot_position` as `side-view-2d` does. Write 120.4 in the study and the ADR. |
| F18 | B2 remark | nit | `drive-layout-2d.scad:214-215` | "The wheel within the column layer" is a stand-in limit. In the top band the pins layer is free, and the real limit is the worm against the transfer layer, checked next. The breaking run `worm_wheel_width=16` would fail that check too. | Keep it, but say in the message that it is a stand-in, or drop it. |
| F19 | M1, m2 | nit | `parameters.scad` | **Parameter comments.** <br>- `coupler_teeth` gives neither a source nor "estimate" (cite ADR-0039). <br>- `link_chain_half_height` says 7.11 mm where S-97 says 7.1. <br>- `drive_widths` still types `17.0` instead of `chain_pin_length`. <br>- `wheel_tip_diameter` (34) is the throat diameter; a worm wheel's outside diameter is larger (no check is near its limit). <br>- The "Drive layout" section sits after the part-design parameters, away from the drive section. | Correct the comments, use `chain_pin_length` in `drive_widths`, and move the section next to "Drive, functions F3 and F4". |
| F20 | m1, M4 | nit | `drive-layout-2d.scad:57-61, 273-279` | `colour_carcass`, `colour_lugpath`, `colour_band` and `colour_drive_light` are local. The first is copied from two other models; `colour_lugpath` is `colour_lug` with alpha. The chain planes seen edge on (handle chain, back chain, cross chains) and the worm shaft carry no label, so the render is hard to read on its own. | Put the shared ones in `colours.scad`. Add short labels (H, B, X, worm shaft). |
| F21 | M3 (message) | nit | `drive-layout-2d.scad:209-211` | The shaft-plate check names three tracks. The back chain and the cross chains need the same 1.25 mm pockets where their sprockets sit (same `z_plane`). | Name them in the message and in the study's open point 6. |
| F22 | M1 | nit | `drive-layout-2d.scad:229` | `handle_from_edge` assumes the shaft plate lies on the carcass side. The A2 strip is 83.3 mm against the framing's 84, so there is 0.7 mm between them: 38.5 mm, and a 96.5 mm overhang. | Add `max(strip_framing - a2 strip, 0)`, or say the plate is shimmed against the side. |

Outside this skill, for the `mechanical-review` skill: C1 and C2 push their
strands only 0.07 mm, so they mesh with almost no wrap and nothing keeps
the chain from jumping a tooth under load (R-37 names only C3). C1's
cantilevered 8 mm shaft carries the 875 N link pull plus both meshes. The
two self-locking worms form a closed loop with the trays and the cross
chain, so a timing error makes them fight. Items that fall into the 44 mm
back gap land on the bottom cross chain, 11 mm above the carcass bottom.

## Checklist results

### openscad-modeling

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 7 files: no warning, no ERROR |
| B2 | pass, remarks F1, F3, F18 | All 30 checks run, pass and are listed; two measure against the wrong envelope (F3) |
| B3 | pass | 13 of 13 header runs stop as stated; `drive-train-2d` 10 of 10 |
| B4 | pass, remark F11 | The decided parts match ADR-0039; the transfer line (F1) is a proposal |
| B5 | pass, remark F15 | No cabinet, material or framing dimension typed in the model; `sprocket_tip` is a hardware estimate there |
| M1 | F6, F7, F8, F9, F17, F19, F22 | The other new parameters cite S-82, S-97, S-74, ISO 606 or an ADR, or say "estimate" |
| M2 | pass | Static drive parts against full-cycle envelopes of the loops and lug bands, computed exactly; the dogs' envelope is missing (F4) |
| M3 | F1, F2, F4, F5, F9, F10, F11 | |
| M4 | F4, F5, F17, F20 | Legend, title and labels present; the render shows what the header says |
| M5 | F12, F13 | Header cites F, ADR, D, K and R IDs and the render command; no SC |
| M6 | F7, F10, F13 | The crank change is in ADR-0030, ADR-0039, D-17 and R-37, not in K-01's row |
| m1 | F20 | `colour_drive` added to `colours.scad` |
| m2 | F14, F19 | No unused parameter found: all new ones are used by the model |
| m3 | n/a | No render script changed |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English throughout |
| B2 | pass | The model is in `cad/assemblies/` |
| B3 | pass | Renders only in `build/` |
| B4a | n/a | No scenario changed |
| B4b | fail, lowered (F13) | The model cites no SC-xx |
| B5 | pass | ADR-0039 records the layout |
| B6 | pass | |
| M1 | pass | `drive-layout-2d.scad`, kebab-case; report name per §3 |
| M2 | n/a | Nothing committed yet |
| M3 | pass, remark F14 | mm, N, N·m; snake_case |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG has the entry |
| M6 | pass | |
| M7 | pass | S-97 records its sources (read from search summaries, flagged) |
| M8 | n/a | No new P- or H- ID |
| M9 | n/a | No BOM change |
| M10 | n/a | The matrix does not exist yet |
| m1 | pass | Relative links in the study and the ADR resolve (the link to this report resolves once it is saved) |
| m5 | pass | This report |

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | The transfer line is no longer drawn or checked: it stays a direction for part 2, and the study (F4) records this crossing and the back chain's sprocket against the worm shaft as the reasons. |
| F2 | Recorded as an open point of the coupler study, with your figures (C3 2.05 mm out, about 1.03 mm to move; the middle sprockets 1.07 mm). The couplers are a proposal now (ADR-0039 split). |
| F3 | Both checks went with the transfer line. |
| F4 | The dogs' sweep is drawn at both ends of each transfer loop. The cross chain is checked against it (8.4 mm); the worm, which overlaps it in the side view by 16.8 mm, is kept clear across the width, and the check says so. The study's map names the dogs. |
| F5 | Listed in the model's header and the study as not drawn yet, for the shaft plate's slice. |
| F6 | `column_drive_efficiency` takes three couplers, the worst case: 16.84 N, 9.24 N·m, link pull 790 N with 9 teeth. |
| F7 | 18.18 N at 125 mm (with F6), and the study's "before" column now prints HEAD's own figures (9.06 N·m). |
| F8 | The link chains are closed by riveting; said in the parameter and the study. |
| F9 | `handle_y` and the K-16 check removed: the handle's place is part 2. The study (F5) states the 515 mm and the plinth range. |
| F10 | Stated in the study (F5) as a fact for part 2. |
| F11 | The constraint is withdrawn; both orientations' costs are in the study (F2, item 3), with the 17.6 mm in an INFO line. |
| F12 | `drive-train-2d.scad`'s header describes the new drive and cites ADR-0039 and R-37; the label prints 0.76; `drive-layout-2d.scad` asserts that C1 has the column sprockets' 13 teeth. |
| F13 | SC-05 and SC-06 in the header; K-01's row updated. |
| F14 | `loop_reach`. |
| F15 | `sprocket_tip` named in `parameters.scad`; the transfer pair went with the transfer line. |
| F16 | Went with the handle chain. |
| F17 | The lug bands now start at each tray's place, `fork_play` included: lug 0 reaches x 120.4, in the study. |
| F18 | The worm against the transfer layer is now checked directly, with the cross chain's sprocket; the wheel check stays as the wheel's own limit. |
| F19 | `coupler_teeth` says it is a proposal chosen to match the strand gaps; 7.1 mm; `chain_pin_length` names its source as `drive_widths`; the section left where it is, after the parameters it uses. |
| F20 | Colours moved to `colours.scad`; the cross chain is labelled. |
| F21 | The check names the link chain, the worm and the cross chain's sprocket, the three tracks left. |
| F22 | Went with the handle. |
| Outside the skill | The wrap of C1 and C2, C1's cantilever, the closed loop of the two worms and debris on a bottom cross chain are in the study's open points and ADR-0039's consequences. |

