# Review: column line models, ADR-0040 (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where its checklist applies)
- Inputs: the uncommitted changes on top of c71d999.
  - Models: `cad/assemblies/drive-layout-2d.scad` (rewritten for the
    column line), `cad/assemblies/drive-train-2d.scad`.
  - Libraries: `cad/lib/parameters.scad` (drive layout section, the column
    torque block after `column_carried`, `a2_lug_low`, `a2_lug_rise`,
    `standoff_flat_bar`, `crank_radius`), `cad/lib/kinematics.scad`
    (`rail_posts`), `cad/lib/colours.scad`.
  - Every other model in `cad/assemblies/` and `cad/parts/`, gated because
    shared parameters changed.
  - Read against, only to check the models: `docs/02-design/column-line.md`,
    ADR-0040, and for context `drive-layout.md`, `risks.md` (R-37, R-38)
    and the previous report `02-openscad-modeling-drive-layout.md`.
- Verdict: **changes required**: three blocking findings, one major and
  seven minor.
  - **What passes.**
    - All 17 files pass the `--hardwarnings` gate, libraries included,
      with no WARNING and no ERROR line.
    - `drive-layout-2d` prints its 29 checks and `drive-train-2d` its 7, all
      "ok". Every figure that column-line.md and ADR-0040 quote matches the
      model output, except the two in F1 and F7 and the one in F10.
    - All 14 breaking runs of `drive-layout-2d` and all 12 of
      `drive-train-2d` stop with an ERROR. The reason is the one stated,
      but two of them fire on the faulty phase measure (F1).
    - The torque model is right as a torque balance on C3: each mesh's
      loss multiplies the force through it, and the falling column's weight
      comes back through its meshes. I reproduced the S3 figure (10.16 N·m)
      by hand. I also reproduced the P and S1 rows of the study's table
      (11.75 and 11.63 N·m), which the repository cannot recompute.
    - `wheel_turns_per_step` and `wheel_lever` are consistent. Their
      product matches the step length over 2π to within 0.12 %, the gap
      between a pitch radius and N·p/2π.
    - The worm-over-link-chain formula is right: the worm's lowest point
      over the chain's width is at the chain's tray edge,
      √(14.5² − 9.7²) = 10.78 mm under its axis.
    - The width stack and the link chain's corridor (32.5 mm with the
      25-tooth sprocket) are computed correctly.
  - **Blocking.**
    - The phase check measures the wrong quantity. The right one puts
      today's design out of phase, while the committed design was nearly in
      phase. The lug change and C3's even count rest on that error (F1).
    - The link chain runs through the top lug rail's flat-bar standoff in
      the column layer (F2).
    - The torque assumes each column hangs half on each loop. That is not
      the worst case: with the load at the front wall, the column step needs
      17.57 N, over the 17 N margin (F3).

## Checks run

All runs use the image `carousel-dev`, from the repository root. Outputs
and probes are in `build/review/cl/` (never committed).

1. **Gate.**
   - `openscad --hardwarnings -o build/review/cl/<name>.echo` on the 3
     libraries, the 7 assemblies and the 7 parts.
   - Every run exits 0; no `.echo` or log holds an ERROR or WARNING line.
   - CHECK counts: `drive-layout-2d` 29, `drive-train-2d` 7,
     `side-view-2d` 31, `side-strip-plan-2d` 10, `bill-of-materials` 4,
     `tray-3d` 1, `tray-side-3d` 1, `frame-bracket` 2, `lug` 9,
     `runner-rail` 3, `side-frame` 3, `top-frame` 6, `top-lug-rail` 4,
     `tray-box` 8.
2. **Effect of the shared changes.**
   - I rendered `side-view-2d`, `side-strip-plan-2d`, `bill-of-materials`,
     `top-lug-rail` and `lug` from `git archive HEAD cad` and diffed the
     logs. The bill of materials is unchanged.
   - The lug change moves:
     - the transfer margins from 1.90 and 1.60 to 0.50 and 0.60 mm;
     - the lug's short-leg margin from 3 to **1.6 mm** (`lug.scad`, limit 1);
     - the top transfer loop rises **24.4 mm** into the 25 mm gap under
       the top rail, up from 23.4 (`side-view-2d` INFO);
     - the top transfer loop's overlap with the back top column sprocket
       from 11.5 to 9.1 mm;
     - the top lug rail's stress and sag by less than 0.3 %.
3. **Breaking runs.**
   - `drive-layout-2d`: 14 of 14 stop with the ERROR named in the header.
     For example, `coupler_teeth=[12, 36, 13]` gives −1.93 mm,
     `worm_diameter=40` −2.18 mm and `coupler_link_gap=3.5` a 4.3 mm track.
   - `drive-train-2d`: 12 of 12 stop as stated. `backing_friction=0.15`
     gives 11.46 N·m and `backing_friction=0.09` 17.17 N.
     `handle_speed=0.9` gives 70.69 s, where the header says 70.5 s (F10).
4. **Probes of my own** (`build/review/cl/probe/`).
   - `phase.scad` includes the model and moves both loops' chains by d
     along their paths:
     - The model's measure `fold(b − a − h)` changes as the chains run:
       0 at d = 0, **6 mm at d = 3 mm**, −1.6 mm at d = 50 mm.
     - The point-reflection measure `fold(a + b − 2·y − h)` stays fixed:
       C1 and C2 −0.5 mm, C3 +3.9 mm (F1).
   - `phase2.scad` runs the kinematics alone, so it can run at HEAD's lugs:
     - with a 23 mm rise, a 54 mm lower lug and 37 teeth, the reflection
       measure gives C1 and C2 −0.10 mm and C3 −2.05 mm, exactly the
       figures of the ADR-0039 review;
     - moving C3 to y 468.975 brings it to 0.
     - With today's lugs, C1 and C2 at y 649.75 and C3 at 471.95 bring all
       three to 0.
   - `rp.scad`: `rail_posts` gives the flat-bar standoff at x 231.4 to 343,
     y 726.3 to 730.3. The link chain's strands cross y 728 at x 265.2 and
     294.8, ± 3.6 (F2).
   - `torque.scad` recomputes `column_wheel_torque` with `lug_share`:
     - the far loop's share is 0.915 when the load sits 50 mm from the
       front wall in the front column, or from the back wall in the back
       column;
     - that gives **10.72 N·m and 17.57 N**, against 10.16 N·m and 16.66 N
       at half and half (F3).
     - With the pitch radii in place of the tooth ratio, the lever is
       26.70 mm, not 26.23 (F9).
5. **Renders.**
   - `build/review/cl/drive-layout-2d.png` (1100 × 1500) and
     `build/review/cl/drive-train-2d.png`, made with the commands in the
     headers.
   - The layout render shows what the header says: C1, C3 and C2 with
     their blue backing guides, the link chain from W to C3, a legend and
     the ADR-0040 title.
   - The drive-train diagram still reads "Column shafts, 13-tooth" and
     "15.0463 turns a step" (F8).

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B2, M2, M3, B4 | blocking | `drive-layout-2d.scad:120-125, 165-176`; `parameters.scad` `a2_lug_low`, `a2_lug_rise`, `coupler_teeth`; column-line.md G4; ADR-0040 (lugs, C3, "Phase" in the context); drive-layout.md F2 note | **The phase check measures a translation, but a coupler meshes its two strands by point reflection through its centre.** <br>- If the coupler turns by θ, its seat at the left tangent moves down by Rθ and its seat at the right tangent moves up by Rθ. A roller at y_c + h on one strand therefore needs a roller at y_c − h on the other, plus p/2 for an odd count. <br>- The invariant is `a + b − 2·y_c − h` (mod p). It depends on the coupler's height y_c. The model uses `b − a − h`, which does not. <br>- **The model's measure is not invariant as the loops run.** Both chains moved by d along their paths, it changes by 2d: 6 mm after 3 mm of travel. So the header's claim that "the misfit stays as they run" holds for the true measure, not for the one checked. The check passes only at t = 0. <br>- **The true misfit of today's design:** <br>  - C1 and C2 −0.5 mm, over the ±0.2 mm limit; <br>  - C3 +3.9 mm with 36 teeth. <br>- **The committed design (rise 23, lower lug 54, C3 37 teeth):** C1 and C2 −0.10 mm, C3 −2.05 mm. These are the ADR-0039 review's figures, so they were right. column-line.md G4, ADR-0040 and the new note in drive-layout.md F2 call them wrong. <br>- **The reasoning built on this fails.** <br>  - The 2 · y_c term lets any misfit be removed by moving the coupler up to p/4 (3.2 mm). <br>  - Neither a whole-link rise nor an even C3 is needed. <br>  - Lowering the lugs, which cut the transfer margins to 0.5 and 0.6 mm (F4), was unnecessary. <br>- The breaking runs `coupler_teeth=[13, 37, 13]` and `a2_lug_rise=23` fire on the faulty measure. | <br>- Change `coupler_phase` to `fold(a + b - 2 * y - (odd ? p / 2 : 0))`, and fix its comment and assert message. <br>- Derive each `coupler_y` from the wanted height as `y + misfit / 2` (the nearest in-phase height), rather than typing it. <br>- Then reopen G4 and ADR-0040's lug amendment: <br>  - Recommended: go back to the 23 mm rise and 54 mm lower lug (margins 1.9 and 1.6 mm, `standoff_flat_bar` filling the 4 mm band again); C1 and C2 stay at about y 649.95, and C3 with 37 teeth goes to y 468.975 (push +0.88 mm). <br>  - Or keep 36 teeth at y 471.95 (press-in 1.14 mm). Either way, choose C3's count on push against press-in, not on parity. <br>- Correct the "earlier figures were wrong" sentences in column-line.md, ADR-0040 and drive-layout.md, and the comments on `coupler_teeth` and `a2_lug_rise`. <br>- Replace the two breaking runs with one that moves a coupler off its in-phase height, for example `coupler_y=[653, 470, 650]`. <br>- Add a probe-style assert that the measure is the same at t = 0 and at a shifted chain position. |
| F2 | M3, B4 | blocking (the header lists the top lug rail standoffs as not checked, but this crossing is new and unreported) | `drive-layout-2d.scad` (link chain route, header "Not drawn or checked"); `kinematics.scad` `rail_posts`; column-line.md G3 "Room"; ADR-0040 "Link chain" | **The link chain runs through the top lug rail's flat-bar standoff.** <br>- ADR-0028 sets the standoff, and `side-view-2d` checks it, at x 231.4 to 343, y 726.3 to 730.3. In `side-strip-plan-2d` it crosses every outer layer, the column layer included, to the shaft plate at z 102.3. <br>- The link chain now runs from W (280, 774.2) down to C3 (280, 470). At y 728 its strands stand at x 265.2 and 294.8, ± 3.6 mm, at z 95.6 to 104.2. Both lie inside the standoff's footprint in the side view and in its z range. <br>- Under ADR-0039 the link chain ran down the front corridor (x ≈ 126), clear of it. The move to C3 creates the collision. <br>- G3 says the middle region is free in the column layer. That is not true at the top place. <br>- Related: `side-view-2d` also suggests further standoffs "through the gap between the columns too, at mid height", where C3 and the link chain now sit. | <br>- Draw `rail_posts` in `drive-layout-2d` (fixed colour) and check every drive part in the column layer against them, at least `part_clearance` in the side view where the layers overlap. <br>- Then resolve the crossing and carry it into ADR-0040 and the `top-lug-rail.scad` checks (cantilever, free span). Options: <br>  - split the flat bar either side of the link chain, x 231.4 to 256.6 and 303.4 to 343 with 5 mm clearance; <br>  - or hold that part of the rail from the rail layer; <br>  - or route the link chain round it. <br>- Drop the mid-height standoff suggestion in `side-view-2d`, or record the conflict. |
| F3 | B2 ("worst column step"), M3, M1 | blocking | `parameters.scad` `column_wheel_torque` ("each column hangs on its two loops, half on each"); `drive-train-2d.scad` K-03 and rating checks; column-line.md sections 2 to 3; ADR-0040 forces table; R-37, R-38 | **Half and half is not the worst share between the two loops of a column.** <br>- A tray rests on its two lugs per side in the ratio `lug_share` (`parameters.scad`). It is statically determinate, and the couplers tie the two loops. <br>- The far loop (three meshes) is lug 0 in the front column and lug 1 in the back column. <br>- With the load 50 mm from the front wall (`load_cog_front`, the model's own worst case), or from the back wall in the back column, the far loop carries **91.5 %** of the rising column. The empty falling column splits 0.5. <br>- Result: **wheel 10.72 N·m, column step 17.57 N**, over ADR-0030's 17 N. The link pull is 916 N. <br>- The previous review (F6 there) asked for the exponent to follow the worst lug share. The three-coupler fix covered it then, but S3's half-and-half split reopens it. <br>- The choice of S3 stands: S1's far loop is five meshes deep, so it is worse still. | <br>- Weight each loop's term by `lug_share` for the rising column: far loop `lug_share(load_cog_front, 0)` in the front column, `lug_share(tray_depth - load_cog_front, 1)` in the back. For the falling column, use the empty tray's share. Take the worse of the two columns. <br>- Then re-size: a crank of about 155 mm meets 17 N at these estimates, or the maintainer accepts a named, less extreme load case. <br>- Carry the figures into column-line.md (tables of sections 2 and 3, the μ_b·k thresholds), ADR-0040, R-37, R-38, D-17 and K-01. |
| F4 | M6 | major (moot if F1 reverts the lugs) | column-line.md G4 and "Consequence for the lug"; ADR-0040 consequences | **The lug change moves figures the study does not report.** <br>- The lug's short-leg clearance to the tray floor drops from 3 to 1.6 mm (`lug.scad`, limit 1). <br>- The top transfer loop now rises 24.4 mm into the 25 mm gap under the top rail (`side-view-2d` INFO; was 23.4). <br>- The study and ADR report only the transfer margins and the standoff band. | Report both in G4 and in ADR-0040's consequences, or revert the lugs (F1). |
| F5 | M1 | minor | `drive-layout-2d.scad:186-188`; column-line.md G1 "Room" ("leaves 12.6 mm to the loop's other strand") | **The guide-room check computes no real gap.** <br>- `2r − 2(roller_radius + backing_depth) − 2·chain_half_width` subtracts a guide and the plates on both sides. <br>- The gap from a guide to the loop's other strand's plates is 2r − 14.26 − 6 = **32.8 mm**. Between two facing guides it would be 24.6 mm. <br>- No loop has facing guides: f1 is guided at y 650 (C1) and 470 (C3), b0 at 470 and 650. <br>- Also unchecked: the guide (± 19.05 mm) is longer than the straight strand that `mesh_half` (± 12.7 mm) asks for around each coupler. | Check the guide against the other strand's plates, or against a facing guide only where one exists. Correct 12.6 to 32.8 mm in G1. Use `max(mesh_half, backing_length / 2)` in the "on the straight strands" check. |
| F6 | B2 remark, M3 | minor | `drive-layout-2d.scad:172, 249-251` | **The worm-to-transfer-layer check cannot fail.** <br>- `z_worm_axis` is defined as `a2_end("transfer") + width_clearance + worm_tip_diameter / 2`, so `worm_transfer` is 0 by construction. <br>- The cross chain's sprocket was dropped from that check. It now starts at z 70.6, 1.2 mm from the transfer layer, inside `width_clearance`. It is safe only because the side view puts it 8.4 mm behind the dogs, and no check message says so. | Turn the line into an INFO line (or assert the layer order instead). Say in the cross-chain-against-dogs message that it also covers the sprocket's 1.2 mm across the width. |
| F7 | M1 | minor | column-line.md G4 and section 4 table ("38 teeth push 2.87 mm") | The model gives 2.90 mm (`coupler_teeth=[13, 38, 13]`: 2.896). | Write 2.90. |
| F8 | M4, M5 | minor | `drive-train-2d.scad:1-3, 181-182` | **The drive-train diagram and first header line still show the old drive.** <br>- The header reads "worm to the column shafts". <br>- The box reads "Column shafts, 13-tooth", with "15.0463 turns a step" unformatted. <br>- The worm now drives C3 through a 9 to 25 link chain. | Rename the box ("Link chain 9:25 to C3, couplers 13/36/13") and `fmt()` the turns. Update the header's first sentence. |
| F9 | M1 | minor | `parameters.scad` `wheel_lever`; `drive-layout-2d.scad` `link_pull` | **Two levers are mixed.** <br>- `wheel_lever` takes the 05B stage at its tooth ratio (9/25, a turn's average). `link_pull` divides by the 9-tooth pitch radius. <br>- With chordal action, the peak pull at the 9-tooth sprocket's least effective radius (r·cos 20°) is about 925 N, against the 869 N quoted. <br>- Still within 1100 N. | Say in the comments which is an average, or compute the peak pull with `link_r * cos(180 / link_sprocket_teeth)`. |
| F10 | M1 | minor | `drive-train-2d.scad` breaking-run comment | `handle_speed=0.9` gives 70.69 s, not the 70.5 s stated. | Write 70.7 s. |
| F11 | M5, m2 | minor | both model headers; `parameters.scad` | **Traces and leftovers.** <br>- R-38, the new risk on the backed couplers, is cited in neither header. <br>- `attachment_face` is no longer used by any model. <br>- `coupler_loop_meshes = [3, 1]` holds only for `driven_coupler = 1`, and nothing asserts it. | Cite R-38 in both headers. Remove `attachment_face`, or keep it for the pin-bracket slice with a comment saying so. Assert `driven_coupler == 1`, or derive the meshes from it. |

## Checklist results

### openscad-modeling

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 17 files: no warning, no ERROR |
| B2 | fail (F1, F3) | The 36 checks run and are listed. The phase check measures a quantity the coupler does not see (F1). The "worst column step" is not the worst (F3). F6 cannot fail |
| B3 | pass, remark F1 | 14 of 14 and 12 of 12 stop as stated. Two runs fire on the faulty phase measure |
| B4 | fail (F2, F1) | The link chain route crosses ADR-0028's standoff. ADR-0040's amendment of ADR-0026's lug heights rests on F1 |
| B5 | pass | New dimensions are in `parameters.scad`. The model's presentation constants are named |
| M1 | F3, F5, F7, F9, F10 | Estimates are marked and sourced (ISO 606, S-74, S-78, S-82, S-97, ADR-0040) |
| M2 | fail (F1) | The phase is sampled at rest only, with a measure that varies with the phase; the other checks are static against full-cycle envelopes |
| M3 | F1, F2, F3, F6 | |
| M4 | pass, remark F8 | The layout render shows the couplers, guides, link chain, legend and labels |
| M5 | pass, remark F8, F11 | SC-05, SC-06, ADR-0040, R-37 and S-78 are cited; R-38 is not |
| M6 | F4 | |
| m1 | pass | `colour_column_line` and `colour_backing` are in `colours.scad`; `colour_drive_proposed` is gone and unused |
| m2 | F11 | `attachment_face` is unused |
| m3 | n/a | No render script changed |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English throughout |
| B2 | pass | Files in `cad/lib/`, `cad/assemblies/`, `docs/02-design/`, `docs/decisions/` |
| B3 | pass | Renders only in `build/`, which git ignores |
| B4a | n/a | No scenario changed |
| B4b | pass | SC-05 and SC-06 are cited in both models |
| B5 | pass | ADR-0040 records the column line |
| B6 | pass | |
| M1 | pass | ADR-0040's file name and this report's name follow section 3 |
| M2 | n/a | Nothing committed yet |
| M3 | pass | mm, N, N·m, degrees; snake_case |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG has the entry; its figures follow the model, so F1 and F3 will change them |
| M6 | pass | |
| M7 | n/a | No third-party material |
| M8 | n/a | No new P- or H- ID |
| M9 | n/a | No bill-of-materials change |
| M10 | n/a | The matrix does not exist yet |
| m1 | pass | Relative links resolve, except ADR-0040's links to this report (resolves once saved) and to `02-architecture-and-adr-0040.md` (not written yet) |
| m5 | pass | This report |

## Notes outside the checklist

- **Lopsided load.** The torque puts every tray's whole weight, rising and
  falling, on one side. That overstates one wheel's torque, since empty
  trays split between the sides. Because losses are linear, it does not
  change the handle force summed over both sides. It is conservative and
  can stay, but say so in the comment.
- **Strands that move.** C3 meshes the two loaded strands (f1r, b0f).
  Pressing them in by 1.14 mm, or pushing them out by 0.88 mm, shifts the
  pins near y 470 along the depth by that much as they pass. This is
  within the 2 mm fork play, but the `mechanical-review` skill should
  look at it together with the press-in's wear.
- **The top band.** The wheel now sits in the middle of the top band, at
  (280, 774.2), over the top transfer loop. Part 2's transfer line should
  start from that.

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | Accepted, and the model reviewer is right. The phase check now uses `fold(a + b - 2 * y - (odd ? p / 2 : 0))`. It is asserted the same with the chains moved 3 mm, and the model prints the nearest height in phase. The lugs go back to ADR-0026's 54 mm and 23 mm rise, and `standoff_flat_bar` is removed. The couplers are set at their heights in phase: C1 and C2 at 649.95, C3 at 472.15 with 36 teeth (the press-in chosen over the 0.88 mm push of 37 teeth, on the grounds given in column-line.md G4). The "earlier figures were wrong" sentences are gone from column-line.md, ADR-0040 and drive-layout.md. The two breaking runs that fired on the faulty measure were replaced by `coupler_y=[653, 472.15, 649.95]`. |
| F2 | `drive-layout-2d.scad` draws `rail_posts` and checks the couplers and the wheel against them (25.9 mm). The flat bar's root splits into two tabs either side of the link chain, 25.2 and 39.6 mm wide, checked against `standoff_tab_min` (20 mm, with a breaking run). The bar keeps its full width on the tray side, to z 93.6. The model prints the tab depth that keeps the root stiffness, 4.8 mm, for the shaft plate's slice. `side-view-2d.scad`'s mid-height standoff note now says they must keep clear of C3 and its link chain. Recorded in column-line.md G3 and ADR-0040. |
| F3 | `column_wheel_torque` weights each loop by `lug_share` for the loaded rising column, against the wall nearest the far loop, and by the empty tray's share for the falling column. It takes the worse of the two columns, with `loop_meshes` per column and an assert tying it to `driven_coupler`. The wheel then takes 10.72 N·m and the step 17.57 N at 1:15 and 150 mm. ADR-0041 sets a 1:16 worm, the PWG2.0-16-1 wheel rated 12.69 N·m, with the 150 mm crank: 16.47 N, K-01 67.3 s. The figures are carried into column-line.md, ADR-0040, ADR-0041, R-37, R-38, D-17 and K-01. |
| F4 | Moot: the lugs are reverted. |
| F5 | The guide-room check measures from a guide to the plates of the loop's other strand (32.8 mm), with a comment that no loop has facing guides. The straight-strand check uses `max(mesh_half, backing_length / 2)`. |
| F6 | The worm-to-transfer line is now an INFO line. The cross-chain message states the sprocket's 1.2 mm off the transfer layer and that the side view keeps it safe. |
| F7 | 2.90 mm in column-line.md. |
| F8 | Header first sentence and diagram box rewritten ("Link chain 9:25 to C3; couplers 13/36/13"), turns formatted. |
| F9 | `link_pull` is the peak, at the 9-tooth sprocket's least effective radius: 975 N within 1100 N. `wheel_lever` is commented as the 05B stage's average lever. |
| F10 | 74.0 s with the 1:16 worm, in the header. |
| F11 | R-38 and ADR-0041 are cited in both headers. `attachment_face` is kept with a comment for the pin-bracket slice. The assert on `loop_meshes` and `driven_coupler` is added. |
| Notes | The lopsided load is stated in the comment of `column_wheel_torque`. The press-in's shift of the loaded pins is in column-line.md G4 and ADR-0040, for the mechanical review. The wheel now sits at (280, 773.2) with the 16-tooth wheel. |
