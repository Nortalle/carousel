# Review: transfer line, selector and handle, 2D model (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes on top of c157d11.
  - Model: `cad/assemblies/transfer-line-2d.scad` (new).
  - Changes: `cad/lib/parameters.scad` (the section "Transfer line, selector
    and handle", `spur_mesh_efficiency`, `bevel_mesh_efficiency`,
    `transfer_efficiency`), `cad/lib/colours.scad` (four colours,
    `colour_flap` moved from `side-view-2d.scad`).
  - Every other model in `cad/assemblies/`, `cad/parts/` and `cad/lib/`,
    gated because shared files changed.
  - Read against, only to check the model: ADR-0043, ADR-0044,
    `docs/02-design/transfer-line.md`; for the fixed parts the line must
    clear, ADR-0042, `cad/parts/shaft-plate.scad` and ADR-0040.
- Verdict: **changes required**: two blocking findings, seven major and six
  minor.
  - **What passes.**
    - All 20 files pass the `--hardwarnings` gate with no WARNING and no
      ERROR line. `transfer-line-2d` prints 29 checks, all "ok", and 5 INFO
      lines.
    - All 15 breaking runs in the header stop with an ERROR, each on the
      check the header names.
    - The ratios are right: 2 on the top and bottom loops of both sides. I
      redid the direction by vector products at the contact points: the top
      middle drive turns at −ω/2 about z, the back stub at −ω, the
      countershaft at +ω/2, and the bottom middle drive at −ω/2. Both loops
      turn the same way, as both need (working strands +x at the bottom, −x
      at the top). The mirror argument for side B's idler holds.
    - The figures in transfer-line.md, ADR-0043, ADR-0044 and CHANGELOG
      match the log: 774.75, 87.5, z 75–81, 530.5, 7.1, 9.9, 2.29, 159.45,
      16, 5.45, 390, 740, 5.7, 50.9, 30.1, 0.21 and 0.722.
      `drive-train-2d` gives 12.5 N. Its 12 breaking runs still stop.
    - K-16 at both plinth ends, the handle chain in the front region and
      the parked crank beside the flap are computed correctly.
  - **Blocking.**
    - The back stub runs through the top transfer loop's back axle (F1).
    - The bottom stub's small bevel reaches into the transfer layer, where
      the bottom loop's return strand and its dogs run (F2).

## Checks run

All runs use the image `carousel-dev`, from the repository root. Outputs
and probes are in `build/review/` (never committed).

1. **Gate.**
   - `openscad --hardwarnings -o build/review/all-<name>.echo` on the 4
     libraries, the 8 assemblies and the 8 parts.
   - Every run exits 0. No `.echo` or log holds an ERROR or WARNING line.
   - CHECK counts: `transfer-line-2d` 29, `drive-layout-2d` 30,
     `drive-train-2d` 7, `side-view-2d` 31, `side-strip-plan-2d` 10,
     `shaft-plate` 40, `bill-of-materials` 4, `tray-box` 8, `lug` 9,
     `top-frame` 6, `top-lug-rail` 4, `runner-rail` 3, `side-frame` 3,
     `frame-bracket` 2, `tray-3d` 1, `tray-side-3d` 1.
2. **Renders.**
   - The header's PNG command gave `build/review/transfer-line-2d.png`. The
     echo run gave `build/review/tl.echo`.
   - I added two zoomed views: `tl-zoom-top.png` (camera 400,780, distance
     700) and `tl-zoom-bot.png` (380,180).
   - The PNG shows the side view, the front view at the flap, a legend and a
     title. In the zoomed top view, the back stub visibly crosses the
     centre of the top loop's back end sprocket (F1).
3. **Breaking runs.** I ran all 15. Each stops with an ERROR on its stated
   check. Examples:
   - `top_line_lift=0` gives 1.53 against 2 on check 15;
   - `lock_notches=6` gives 0.857 against 0.5 on check 5b;
   - `side_b_train=[13, 15, 13]` gives 1 against 0 on check 12b.

   14 checks have no breaking run (F11): 2, 3, 4, 7, 9, 10, 11, 12c, 16,
   17, 18, 22, 23 and 25.
4. **Probes** (`build/review/probe.scad`, `probe2.scad`, `probe3.scad`,
   `probe4.scad`).
   - **Layers:** transfer z 48.5–69.4, pins 71.4–79.4, column 81.4–102.3,
     plate 102.3–108.3.
   - **Top loop:** its end axles are at (174.25, 774.85) and
     (491.75, 774.85). The back stub spans x 395–539.1, at y 774.75 and
     z 82.5–92.5.
   - **Bottom:** the stub's small bevel spans z 67.9–84.9, y 151.0–168.0,
     x 310–315. The bottom loop's return strand spans y 158.9–170.9, and
     its dogs reach down to y 145.9.
   - **Distances:**
     - the drop chain's top sprocket to the top shaft: 6.70 mm;
     - the drop chain's bottom sprocket over the carcass bottom: 6.16 mm;
     - the top shaft's spur: 2.00 mm off the transfer layer, 5.80 mm under
       the top;
     - the drawn handle shaft's end to lug 0's front loop: 1.37 mm.
   - **Transfer travel:** 63.5 mm a handle turn, so 1.32 mm for half a
     notch of 24.
   - **Fix trial:** `probe4.scad` sets
     `z_bottom_stub = a2_end("transfer") + width_clearance + bevel_tip[0]`.
     All 29 checks then pass, and check 22 reads [5.5, 7, 2.9] (F2).

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B4, M3, B2 | blocking | `transfer-line-2d.scad` `transfer_line()` (back stub `shaft_x(bevel_b_x, drop_chain_x + link_chain_width, y_top_line)`), checks section; ADR-0043 "Consequences"; transfer-line.md §1 | **The back stub runs through the top transfer loop's back axle.** <br>- The stub lies along the depth at y 774.75, z 82.5 to 92.5, from x 395 to 539.1. <br>- The loop's back end sprocket turns on an axle at (491.75, 774.85). <br>- That axle crosses the strip along the width to its bearing on the shaft plate. ADR-0042 gives it 11.3 mm of room outside the column chain's wrap. `shaft-plate.scad` reserves the zone "top transfer shaft, back" for it, radius 35.5 mm. <br>- So the axle crosses the pins and column layers, where the stub runs, 0.1 mm off its centre line. This is the very fault that ended the first sketch (drive-layout.md F4: "the top transfer shaft ran through the top loop's back axle"). <br>- ADR-0043 says "no shaft passes a transfer loop's axle". transfer-line.md §1 says the axles block shafts only "in that layer". Neither holds. <br>- No check covers the transfer loops' axles, and the side view does not draw them. | <br>- Add the four transfer axles to the model as they really run: the top ones to the shaft plate (ADR-0042), the bottom ones as ADR-0042 and R-37 leave them, carried from elsewhere. Add a check of every part along the depth against them, in each layer they cross. That check fails today. <br>- Then re-route and record the choice in ADR-0043. For example: <br>  - carry the top loop's back sprocket from the tray side only (a bracket in the rail layer), so its axle stops before z 82.5 − part clearance, and drop P-14's zone for it; <br>  - or take the drop chain off the line in front of x 491.75 − axle radius − clearance, if a plane can be found there. <br>- Draw the axles and P-14's reserved zones in the side view. |
| F2 | B4, B2, M3 | blocking | `transfer-line-2d.scad` `z_bottom_stub`, check 22 (`bottom_width[0]`) | **The bottom stub's small bevel reaches into the transfer layer.** <br>- The stub's axis is at z 76.4. Its small bevel (15 teeth, tip radius 8.5) therefore spans z 67.9 to 84.9, 1.5 mm into the transfer layer (end 69.4). It should stay 2 mm clear of it. <br>- The bevel stands at x 310 to 315, y 151.0 to 168.0. That is inside the bottom loop's straight (x 68.25 to 385.75). There the return strand (y 158.9 to 170.9) and its downward dogs (to y 145.9) pass in that layer. <br>- Check 22 tests only the stub's shaft (z 76.4 − 5 = 71.4, exactly 2 mm clear). It never tests the bevel's tip. <br>- The render does not show it. Dogs are drawn only round the end sprockets, never along the straight strands. | <br>- Set `z_bottom_stub = a2_end("transfer") + width_clearance + bevel_tip[0]` (79.9). Make check 22 test the small bevel's tip, not the shaft. <br>- Probe 4 shows that every check still passes, with check 22 at [5.5, 7, 2.9]. The drop chain slants less (check 15 becomes 2.45). <br>- Update the figures in transfer-line.md and ADR-0043. <br>- Draw the dogs' bands along the straight strands (y 145.9 to 164.9 under the bottom loop, 795 to 814 over the top one). |
| F3 | M3, B4 | major | check 5b (`lock_play`); ADR-0044 "Lock"; transfer-line.md §5 | **The handle lock's check covers the column but not the transfers.** <br>- The latch holds the handle shaft upstream of both clutches (ADR-0023, ADR-0044). The flap is most often opened after a full cycle, with the lever still on "transfers". <br>- A stroke is 4 whole handle turns, so it ends at the angle the last column step left. That angle can be anywhere relative to the notches. <br>- Half a notch of 24 is 1/48 of a turn. On the transfers that is 63.5 / 48 = **1.32 mm** of fork travel, against the 0.5 mm limit (a quarter of the fork play) that check 5b applies to the column. <br>- The waiting fork then sits 1.32 of its 2 mm play off. ADR-0044's "at most 0.21 mm" leaves this out. | <br>- Check both motions. Either: <br>  - give the disc at least 64 notches (63.5 × 0.5 / 64 ≤ 0.5 mm), and record that in ADR-0044; <br>  - or set and justify a transfer limit, for example the play the next column step needs at the waiting fork, and check against it. <br>- Add a breaking run. |
| F4 | M3, B4 | major | `side_b_train`, checks 12b and 12c; ADR-0043 "Side B" | **Side B's idler train cannot be built on its shafts.** <br>- A 13-tooth module 1 gear has a root diameter of 10.5 mm. The model's top shaft is 10 mm (`drive_shaft_radius`). <br>- Side B's 13-tooth gear must also idle on that shaft on a bush, and carry the clutch's jaw hub. That is not possible. The front shaft's 13-tooth gear has the same problem. <br>- A gear that can be bored for 10 mm plus a bush (about 20 teeth or more in module 1) does not fit in line over 27 mm: t0 + t1 = 27. <br>- An idler out of line moves about 12 mm across the width. It would then reach the transfer layer, where the top loop's upper strand and dogs run (y 789 to 814), or the shaft plate. <br>- Checks 12b and 12c test the geometry of the pitch circles correctly, but not whether the gears can be made. <br>- The same applies, more mildly, to the 15-tooth bevel pinions on the drawn 10 mm shafts. Those shafts can be stepped at their ends (open point 6). | <br>- Add a gear-bore parameter or rule (least root diameter for a shaft and its bush or hub), and check every gear of the line against it. Side B's train fails. <br>- Revisit side B's reversal in ADR-0043. Options: a short 05B chain in place of side B's top spur pair, which keeps the sense, with its z extent checked against the top loop's dogs; or a reversal elsewhere in side B's line. <br>- Step the front shaft and the stubs at their bevel pinions, and say so. |
| F5 | M3, M6 | major | checks 7 and 16; `shaft-plate.scad` `reserved` | **The line ignores the zones that P-14 keeps for later slices.** <br>- **The wheel's axle and its bridge** (radius 48 mm about (280, 773.2)): <br>  - the front shaft starts 35.0 mm from the wheel's centre; <br>  - its spur and the top shaft's spur stand 38 to 40.5 mm from it, in z 71.4 to 102. <br>  Check 7 tests only the wheel's tip (20 mm). <br>- **The pockets of check 16:** P-14 must be pocketed under the drop chain's top sprocket and the front shaft's spur. Neither pocket is in `shaft-plate.scad`. The drop sprocket's pocket (x from about 526) overlaps the "top transfer shaft, back" zone, which ends at x 527.25. | <br>- Check the line against `shaft-plate.scad`'s `reserved` circles, moved into `drive.scad` so that both models share them, in the layers each zone's later part uses. <br>- Or shrink a zone, recording why the wheel's bridge stays clear. <br>- Add check 16's pockets to P-14's model, or list them in parts.md's open points for P-14. |
| F6 | M3 | major | checks section | **Several clearances that pass have no check.** <br>- **The drop chain's top sprocket against the top shaft: 6.70 mm.** It is set only by `top_spur_cd − link_out − drive_shaft_radius`. Raising `link_sprocket_teeth` to 11, which the wheel shares, brings it to 4.2 mm, and nothing would fail. This was the first sketch's other fault ("the chain's top sprocket ran into the worm shaft"). <br>- **The top shaft's spur:** <br>  - 2.00 mm off the transfer layer, only because `gear_tip(27)` equals the worm's tip radius; <br>  - 5.80 mm under the carcass top (`top_y`). <br>- **The drop chain's bottom sprocket:** 6.16 mm over the carcass bottom. Check 19 tests only the bevel and the countershaft's spur. <br>- **Check 25** leaves out the top small bevels (z 79 to 96) and side B's idler (z 78.7 to 94.7), both in the pins layer. Both are far from the lugs today. | Add checks of: the drop sprocket against the top shaft; the top shaft's spur against the transfer layer and `top_y`; the drop sprocket over `bottom_y`; the small bevels and the idler against the lug paths. Give the first a breaking run, for example `-D 'link_sprocket_teeth=11'`. |
| F7 | M6, B4 | major | `transfer_drive_offset_max` comment; transfer-line.md §2; ADR-0043; risks.md | **The middle drives are unbacked meshes on straight strands.** <br>- A middle drive meets each strand with no wrap. For the couplers that is exactly the mesh for which ADR-0040 added a backing guide behind each strand, against the separating force (R-38). <br>- The parameter comment says the strands take the offset "as the couplers' push", but the couplers are backed. <br>- The dogs face outward, so no guide can back the transfer strands at the drive. <br>- About 132 N of chain pull (2.71 N·m on a 20.55 mm radius) must be held in the teeth only by the strands' tension, between end sprockets 112 and 206 mm away (top loop). <br>- Neither ADR-0043 nor the risk register records this. Open point 4 names the tensioners only. | <br>- Record the risk (a new R-xx, or extend R-38): the strand pretension needed to keep the rollers seated against the separating force. <br>- Add an INFO line that estimates it, from the strand spans either side of each drive, the transfer torque and a separating factor as in R-38. <br>- Plan a trial on the mock-up. If the pretension is too high, consider a drive that wraps (an idler pair that bends each strand over the drive), with its room checked. |
| F8 | M6, M3 | major | INFO line 1; ADR-0044 "Consequences"; R-41; scope.md assumptions | **The crank's sweep sets an installation constraint that nowhere records, and an unparked crank blocks the flap.** <br>- **Beside side A:** while cranking, the crank passes 109.6 mm beyond side A's outer side, 25 mm in front of the fronts. With the arm's half-width and the hand, that is about 120 to 130 mm. <br>- A wall, a tall unit, an end panel or a neighbour's handle in that band (390 to 740 mm, standing out more than `crank_plane`) stops the crank turning at all. <br>- The design has the handle on side A only, so a unit whose side A ends a run cannot be driven. R-41 covers only a crank left out in front of a door. <br>- **The flap:** the flap swings about its bottom edge through the crank arm's plane (x −25 to −29) over the whole band y 480 to 837. A crank left at any angle whose arm reaches over the flap's width (z ≤ 25) stops the flap from opening, or gets hit by it. The unfolded grip reaches to x −125. <br>- Check 5 and check 5c cover only the parked crank. transfer-line.md says "a crank left out sweeps nothing while the cabinet is idle", but opening the flap is not idle. | <br>- Record an assumption (AS-xx): side A's neighbour leaves the crank's sweep free. Or make the handle's side a build-time choice (mirror), with a note in ADR-0044. <br>- Print the arm's and grip's real reach beyond the outer side. <br>- Add to R-41 the flap blocked by an unparked crank. Add the range of rest angles at which that happens as an INFO line. Weigh the spring that swings a released arm down (R-41's mitigation) for both. |
| F9 | M3, B4 | major | `handle_drive()` (`shaft_x(-crank_plane, handle_chain_x + link_chain_width, handle_y)`); check 3; ADR-0044 "Lock" | **The handle's parts along the depth are not budgeted in the front region.** <br>- The drawn handle shaft ends at x 39.57. That is 1.37 mm from the plates of lug 0's front loop (x 40.93), in the same column layer (z 85.9). Check 3 tests only the chain. <br>- The 24-notch lock disc and the latch of ADR-0044 have no place on the shaft. There are 8.7 mm between the front's inner face (18) and the sprocket (26.7), and 5.6 mm behind the sprocket. <br>- The latch must reach from the flap (z ≤ 25, y ≥ 658) to the shaft (z 85.9, y 560), across the front region that the chain fills. | <br>- Give the shaft's bearing, the lock disc and its latch, the sprocket and the shaft's end their lengths as parameters (estimates). Add a check of the x budget from the front's inner face to lug 0's front loop. <br>- Draw the shaft only to the sprocket's back face if the sprocket overhangs, and say so. <br>- Or move the lock disc outside, in front of the front behind the indexing hub, and record that it is then exposed. |
| F10 | M3 | minor | checks 1, 2, 22, 24 | **Some checks are true by construction, or read oddly.** <br>- Check 1 equals `handle_margin ≥ 0`, because `handle_y` is derived from K-16. Check 2 (740 against 1200) cannot fail with these inputs. <br>- Check 22's second term, `z_bottom_bevel[0] − a2_start("chain") + width_clearance`, is the gap to the pins layer: 3.5 mm. It reads as a gap to the column layer. <br>- Check 24 uses one tooth count for both gears of each pair (`top_spur_teeth / top_spur_teeth`), so a mismatched pair cannot be expressed. | <br>- Say in the check names that 1 and 2 bound the margin, which is what they test. <br>- Write check 22 as `z_bottom_bevel[0] − a2_end("pins")`. <br>- Give each pair a driver and a driven count where a pair might differ. Or note that the pairs are 1:1 by decision. |
| F11 | B3, M6 | minor | ADR-0043 "Confirmation" | **The ADR claims more than the breaking runs show.** <br>- ADR-0043 says "its breaking runs show that each check can fail". 14 of the 29 checks have no breaking run (checks 2, 3, 4, 7, 9, 10, 11, 12c, 16, 17, 18, 22, 23 and 25). <br>- The skill asks for at least one run per model, which is met. | Reword the ADR ("15 breaking runs, one per decided figure"), or add runs for the checks that guard a decided figure, at least 9, 22 and 23. |
| F12 | B5 (remark), M3 of `project-conventions` | minor | `transfer_line()`, `handle_drive()`, `front_view()`; `crank_plane` | **Literal part sizes in the modules.** <br>- The clutch is drawn 24 mm across (`worm_y - 12`, `24`). The crank arm is 4 mm thick, the grip 12 mm across (`-6`, `12`), the hub 12 mm in radius. <br>- The presentation widths and offsets (2.5, 1.5, 40, 20, 60) are not named constants. <br>- `crank_plane` is called "drawn only", but it sets the arm's gap to the front, a 25 mm closing gap that the user's hand passes. | <br>- Name the part sizes as estimates in parameters.scad, for example `clutch_diameter`, `crank_arm_thickness`, `crank_grip_diameter`, `crank_hub_radius`. Name the presentation values at the top of the model. <br>- Check `crank_plane ≥ gap` (K-05). |
| F13 | M4 | minor | render; `legend()`; header | **The side view is too small to read and leaves out the parts that clash.** <br>- At the header's camera, the side view fills about 400 × 500 px of 1600 × 1000. The bevels and spurs are a few pixels across. <br>- The render leaves out the transfer loops' axles, P-14's reserved zones and the dogs along the straight strands. Each would have shown F1, F2 or F5. <br>- The legend says "crank and its folded grip", but the drawing labels "grip unfolded". | Add zoomed renders of the top and bottom bands to the header (cameras as in Checks run, item 2). Draw the axles, the zones and the dogs' bands. Make the legend match the drawing. |
| F14 | M1, M6 | minor | `transfer_efficiency`; mechanism.md line 123 | **The efficiency estimate and one design figure lag behind.** <br>- The 0.722 leaves out each middle drive's mesh with its loop: one sprocket in two strands, 0.98 per mesh like `coupler_mesh_efficiency`. Counting it gives about 0.708 to 0.694. <br>- The 0.95 now covers about 20 more bearings than the handle shaft's. <br>- mechanism.md, Transfers row, still says "11.9 N … stages 0.76 (handle chain, screw gears, cross chain)". The model now gives 12.5 N and 0.722. | Count the middle drive's mesh, or say why not. Split the bearings' share, or note it. Update mechanism.md's row. |
| F15 | M5, M1, m3 | minor | header; `plinth_range`; `clutch_x`, `spur_x` | **Leftovers.** <br>- The header does not cite R-42 (the bevels' mounting distances), which ADR-0043 opened. <br>- No assert keeps `plinth_height` within `plinth_range`. <br>- The top shaft's chain of lengths leaves out the jaw hubs on the worm and on the spur (S-101), which the clutch meets. `spur_x`, check 7 and check 8 shift with them, and check 8's 35 mm margin probably covers it. <br>- The header's commands need `build/` to exist. OpenSCAD skips the output otherwise. This is the same for every model. | Cite R-42. Add the assert. Add a `clutch_hub_length` estimate to the chain. Add `mkdir -p build` to the header's command, or leave it to a render script. |

## Checklist results

### openscad-modeling

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 20 files: no warning, no ERROR |
| B2 | fail (F2) | The 29 checks run, pass and are listed. Check 22 claims to keep the bottom stub off the transfer layer, but measures only its shaft |
| B3 | pass, remark F11 | 15 of 15 stop with an ERROR on the stated check. 14 checks have none |
| B4 | fail (F1, F2) | The back stub crosses the top loop's back axle, which ADR-0042 carries to P-14, against ADR-0043's own claim. The bottom bevel breaks the A2 layers |
| B5 | pass, remark F12 | No cabinet, material, fabrication or framing dimension is a literal. Drawn part sizes are |
| M1 | remarks F4, F14, F15 | Every new parameter cites ADR-0043, ADR-0044 or AS-07, or is marked an estimate. The values match the study and the ADRs |
| M2 | pass | Static model at rest. The lugs' paths and the dogs' sweeps are full-travel envelopes. F13 asks for the dogs along the strands |
| M3 | fail (F1 to F3, F5, F6, F9) | No check covers the transfer axles, the bevel's tip, the transfer lock, P-14's zones, the drop sprocket against the top shaft, or the handle shaft's length budget |
| M4 | remark F13 | Legend, title and front view are readable. The side view is small and leaves out the axles and dogs |
| M5 | pass, remark F15 | Cites SC-, F-, ADR-, K-, AS-, R-, S- IDs, the estimates and how to render. R-42 is missing |
| M6 | F7, F8, F14 | Unbacked middle drives, the side A installation constraint and the flap; mechanism.md's transfer row |
| m1 | pass | Four new colours in `colours.scad`, distinct from the others. `colour_flap` is now shared, and `side-view-2d` is unchanged |
| m2 | pass | Each of the 25 new parameters is used. No unused module |
| m3 | n/a, remark F15 | No render script for this model. The header's commands work once `build/` exists |

## Notes outside the checklist

- **Side B's sense.** The reasoning is right: the worms of one hand turn
  both wheels the same way, and a mirrored spur and bevel line turns its
  loops the other way. F4 is about whether the gears can be made, not about
  the kinematics.
- **The middle drive's phase play.** `transfer_drive_play = chain_pitch / 2`
  is conservative. Both strands' rollers meet the 10-tooth drive's opposite
  teeth when x ≡ (a + b) / 2 modulo half a pitch, so ±p/4 = 3.2 mm is enough.
  Keep it, but the study's "within half a link either way" could say so.
- **Width clearance of the handle chain.** The handle chain's inner strand
  and its sprockets (z 70.6) are 1.2 mm from the transfer layer, less than
  `width_clearance`. Nothing occupies the transfer layer in the front region
  above y 230, so it is safe. A comment beside check 3 would say why no
  width check is needed.
- **The pins layer under the top line.** The large top bevel (z 75–81) and
  the small bevels (z 79–96) lie partly in the pins layer. They are 15.5 mm
  or more above lug 1's top transfer path. That is fine. Keep check 25 when
  F1 moves the line.

## Producer's corrections

The model was rewritten with the redesigned line; the new version was reviewed in [round 2](02-openscad-modeling-transfer-line-r2.md).

| ID | Correction |
| --- | --- |
| F1 | The back stub starts behind the top back end axle; the end axles are drawn and checked (now check 22). |
| F2 | No bottom bevel remains; the bottom shaft's parts are checked out of the transfer layer (check 13). |
| F3 | The flap opens only in "columns" (ADR-0046); check 9 covers the columns within a notch, and the spurs' pins hold the transfers. |
| F4 | Side B's reversal is an extra 20-tooth idler inside the loop; webs checked (check 30). |
| F5 | The line's zones are shared with `shaft-plate.scad` through `transfer.scad`; the front spur's pocket is checked outside the wheel's zone (check 16). |
| F6 | The drop chain is gone; the spurs, the stub, the drop shaft and the miters have their own checks (checks 12, 20, 21). |
| F7 | The drive enters at the wrapped back end sprocket; the sag guide over the inner train is checked (check 28). |
| F8 | AS-08 and R-41; the flap catch released by the parked crank; check 6 and an INFO line for the sweep. |
| F9 | Checks 3, 7 and 8 place the handle chain and the lock disc along the depth and across the width. |
| F10 | K-16 checks read the grip's surface at both plinths; checks rewritten so that each has a breaking run or a stated reason. |
| F11 | 25 breaking runs, each stopping with its stated ERROR; the end axles' check is noted as met by construction. |
| F12 | Part sizes named in parameters; check 5 tests `crank_plane` against K-05. |
| F13 | Zoom commands in the header; axles, zones and the dogs' bands drawn. |
| F14 | Efficiencies counted path by path; mechanism.md updated. |
| F15 | R-42 cited, `plinth_range` asserted, the jaw hubs in the top shaft's lengths. |
