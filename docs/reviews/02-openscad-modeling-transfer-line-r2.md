# Review: transfer line, selector and handle, 2D model, round 2 (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling` (conventions from
  `project-conventions`)
- Inputs: the uncommitted changes on top of c157d11.
  - `cad/lib/transfer.scad` (new shared geometry).
  - `cad/assemblies/transfer-line-2d.scad` (rewritten model).
  - `cad/lib/parameters.scad`: the section "Transfer line, selector and
    handle", `crank_radius`, `transfer_efficiency`,
    `shaft_bearing_efficiency`, `crossed_mesh_efficiency` and the other
    efficiencies of the line.
  - `cad/parts/shaft-plate.scad` (includes transfer.scad and reserves the
    line's zones), `cad/assemblies/drive-train-2d.scad` (header and one
    check message), `cad/lib/colours.scad`.
  - Read against, only to check the model: `docs/02-design/transfer-line.md`,
    ADR-0042 to ADR-0046, S-101 to S-103 and R-41 to R-43 in
    `docs/00-framing/risks.md`, AS-08 in `scope.md`, and the round-1 report
    `docs/reviews/02-openscad-modeling-transfer-line.md`.
- Verdict: **changes required**: one blocking finding, five major and six
  minor.
  - **What passes.**
    - All four files pass the `--hardwarnings` gate with no WARNING and no
      ERROR line: `transfer-line-2d` 32 checks, `shaft-plate` 40,
      `drive-train-2d` 7, `transfer.scad` (library) none.
    - All 22 breaking runs in the header stop with an ERROR, each on the
      check it names.
    - I redid the sense of all four loops by hand, with vector products at
      the pitch points and the helix tangents of the crossed pair, in the
      cabinet's global axes. Every loop turns at −0.5 of the top shaft about
      the global width axis, as check 30 prints. The bevel formula
      −ω₁ d₂ / d₁, the crossed pair's −hand · ω₁ z₁ / z₂ and the mirror of
      side B's large bevel are right. Both right-hand H1 gears are required
      by a 90° pair of 45° gears, and they keep the sense on side B.
    - The ratios (2 on all four loops), the path efficiencies
      (0.772, 0.608, 0.730, 0.590), `transfer_efficiency`, the Lewis values
      as the model computes them, the webs, and the drive-train figures
      (15.4 N, 14.4 N, 67.3 s) are right and match transfer-line.md, the
      ADRs and CHANGELOG.
    - The catalogue data match S-101 and S-103: H1-10/H1-20 pitch radii
      7.07/14.14, bore 6, boss Ø 11/15, face 12, boss 8; DB1-15/DB1-30 bores
      8/10, mounting distances 24/18; the 16/16 miter's outside diameter
      (17.41 mm computed) and bore 5, its 16 mm mounting distance marked as an
      estimate.
    - The shaft plate keeps its holes out of the new zones. Its carcass
      screws fall from 32 to 24 (checked against HEAD), against at least 20.
  - **Blocking.**
    - The bottom shaft runs 11.2 mm under lug 0's back column loop with a new
      chain. ADR-0042's tension block lowers that loop by up to 20 mm (17.4 mm
      at the wear limit). Past 11.2 mm of take-up, the loop runs through the
      shaft (F1).

## Checks run

All runs use the image `carousel-dev`, from the repository root, with
`--hardwarnings`. Outputs and probes are in `build/review-tl-r2/` (never
committed).

1. **Gate.** `-o build/review-tl-r2/<name>.echo` on transfer-line-2d.scad,
   shaft-plate.scad, drive-train-2d.scad and transfer.scad. Every run exits 0.
   No `.echo` file or log holds an ERROR or WARNING line.
2. **Renders.**
   - The header's whole view: `whole.png`, camera 660,500, distance 3600.
   - The two zooms: `top.png` (400,770, distance 900) and `bot.png`
     (400,190, distance 900), with `-D show_legend=false`.
   - shaft-plate.scad's assembly view: `shaft-plate.png`, with the camera of
     scripts/render-parts.sh.
   - What they show: the side view, the front view at the flap, the
     legend, the end axles, the dogs' bands along the straights, and P-14's
     zones outlined. In `bot.png` the bottom shaft passes about 22 mm under
     the pitch line of lug 0's back loop. In `shaft-plate.png` that loop's
     relief, which runs over the tension travel, reaches down into the
     bottom shaft's box (F1).
3. **Breaking runs.** I ran all 22. Each stops with an ERROR on its stated
   check. Examples:
   - `bevel_teeth=[16, 30]` gives [1.875, 2, 1.875, 2] against 2;
   - `inner_meshes=[[3, 2], [4, 2]]` gives −3.30 against 5 on the column
     loops;
   - `transfer_efficiency=0.7` fails check 32.

   I also ran three of drive-train-2d's: `transfer_ratio=1.2` (23.9 N),
   `slide_friction=0.3` (20.6 N) and `uhmw_friction=0.3` (21.6 N). All three
   still stop.

   12 of the 32 checks have no breaking run: 2, 3, 4, 11, 15, 18, 19, 20,
   22, 23, 24 and 26. The skill asks for at least one run, and ADR-0043 no
   longer claims more.
4. **Probes** (`probe.scad`, `probe2.scad`, both including the model).
   - **Column loops over the tension travel.** I lowered each loop's bottom
     by t, as `shaft-plate.scad`'s `loop_dist(q, l, t)` does. The bottom
     shaft's gap to the loops is 11.23, 6.23, 1.23, −3.77 and −8.77 mm at
     t = 0, 5, 10, 15 and 20. shaft-plate gives `tension_travel` 20 and
     `wear_take_up` 17.36 (F1).
   - **Bevel stress.**
     - Cone distance 16.77 and face 5 give a bevel factor (L − b)/L of 0.702.
     - The pinion has 16.8 virtual teeth.
     - Ft 111.3 N gives **109.3 MPa** with Y 0.29 (F2).
     - The miters give 28.2 MPa with the same correction.
   - **Idlers on plain bushes.**
     - An idler in line carries 2 Ft. Its friction loss is therefore
       2 μ r_stub / r_pitch = 0.8 μ.
     - With μ 0.1, the path efficiencies become 0.660, 0.481, 0.577 and
       **0.466**.
     - `drive-train-2d -D transfer_efficiency=0.466` stops: "the transfers
       need 18.18 N at the handle, over 17 N".
     - A sum of the four paths weighted by their loads gives 0.718 today and
       0.584 with the idlers' friction (F3).
   - **Lost motion.** Fork travel per millimetre of backlash in each mesh:
     8.30 (A top), 10.35 (B top) and 13.00 (bottom), counted downstream of
     the spurs' pins (F4).
   - **Lugs against the drive shafts** (not in check 18): 26.5 mm.
   - **Check 4 with the larger radius:** 312.0 mm (329.7 printed).
   - **The large top bevel against the column loops:** 22.0 mm. The 5.17 mm
     minimum of check 17 is the back stub's spur.
   - **Handle chain.** Its centre distance is 227.58 mm, so 65.9 links on
     9-tooth sprockets (F11).

## Round-1 findings

| Round-1 ID | Status | Note |
| --- | --- | --- |
| F1 back stub through the top loop's back axle | resolved | The stub starts 5 mm behind the axle; the four end axles are drawn. The check that ADR-0043 claims is missing (F7) |
| F2 bottom stub's bevel in the transfer layer | obsolete | No bottom bevel now. Check 13 tests every part's tip, the H1-10's included (77.8 against 71.4) |
| F3 lock play on the transfers | resolved | 64 notches, check 9 covers both motions, breaking run `lock_notches=60` |
| F4 side B's idler cannot be built | obsolete | The reversal is an inner idler. 20-tooth gears bored to 10 keep 3.75 mm of web (check 28), and the shafts step down to the catalogue bores |
| F5 P-14's zones ignored | resolved, remark F7 | The zones are shared through transfer.scad. Check 16 keeps the pocket out of the wheel's zone, and the plate boxes reserve the line. The stub's box overlaps the "top transfer shaft, back" zone |
| F6 clearances without checks | resolved, remark F8 | The drop chain is gone. Checks 12 and 13 cover the top shaft's spurs against the transfer layer and `top_y`. Check 18 leaves out the drive shafts |
| F7 unbacked middle drives | obsolete | The drive enters at the wrapped back end sprocket. A related new issue: the strands' sag onto the inner gears (F5) |
| F8 crank sweep, flap | resolved, remark F9 | AS-08, R-41, a flap catch released only by the parked crank, and an INFO line for the sweep. The "about 140°" of rest angles is not printed |
| F9 handle parts along the depth | resolved in part | Checks 3 and 7 place the chain and the lock disc, and the shaft is drawn to the chain. The handle shaft's bearings are still unplaced (F11) |
| F10 checks true by construction | open in part (F8) | The spur pairs still use one tooth count (`top_spur_teeth / top_spur_teeth` in `spur_out` and check 11) |
| F11 ADR overclaims breaking runs | resolved | ADR-0043 now says "with breaking runs" |
| F12 literal part sizes | resolved in part (F10) | Part sizes are named, and check 5 tests `crank_plane` against K-05. Label offsets and the 0.95 efficiency are still literals |
| F13 render readability | resolved, remark F12 | Zooms in the header; axles, zones and the dogs' bands drawn; the legend matches "grip out" |
| F14 efficiency, mechanism.md | resolved | No middle drive now, and mechanism.md's rows are updated. The idlers' bushes are new (F3) |
| F15 leftovers | resolved | R-42 cited, `plinth_range` asserted, `clutch_hub_length` added, `mkdir -p build` in the header |

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B4, M2, M3 | blocking | `transfer-line-2d.scad` `column_loops`, check 17; `transfer.scad` `y_bottom`, `bottom_shaft_x`; transfer-line.md §1 (bottom band) and §3 (bottom shaft); ADR-0042 | **The bottom shaft lies in the path of lug 0's back column loop as the loop takes up wear.** <br>- `column_loops` uses only the loops' new-chain position (`loop_bottom_y`). <br>- ADR-0042 and `shaft-plate.scad` lower each bottom idler on its tension block by up to `tension_travel` = 20 mm. The 3 % wear limit takes 17.36 mm. <br>- The bottom shaft (y 164.2 ± 5, z 80.9–90.9, column layer) runs under that loop (x 348 to 413). The gap is 11.23 mm with a new chain, 1.23 mm at t = 10 and −3.77 mm at t = 15. At the end of the travel the gap is −8.77 mm. <br>- So the chain and its pins run through the shaft past about 1.9 % elongation, within the chain's service life. <br>- transfer-line.md §1 calls the bottom band "138–180, free in pins and column". With wear the loops' bottom wraps come down to about 160. <br>- The shaft plate's render shows the same overlap: the loop's relief over the travel against the box "bottom shaft and its bearings". | <br>- Model the column loops over their tension travel, as `shaft-plate.scad` does with `loop_dist(q, l, t)`. Check every line part against them at t = 0 and t = `tension_travel`. Add a breaking run (today's geometry fails it). <br>- Then re-route the bottom shaft and record the choice in ADR-0043. Options: <br>  - lower the bottom shaft below about y 150 (loop wrap at full travel, less reach, clearance and shaft radius), for example with a crossed pair of larger centre distance or a second miter stage under the loop, keeping 5 mm over the carcass bottom; <br>  - or take up lug 0's back loop's wear at its top idler, with an ADR-0042 amendment. <br>- Check the bottom shaft's bearings and box against that loop's tension block too. <br>- Correct the bottom band in §1. |
| F2 | M3, M1 | major | check 29 (`teeth_stress`, "top bevel pair"); transfer-line.md §5; R-43 | **The bevel pair's Lewis stress leaves out the bevel factor and is about 9 % over the limit.** <br>- The check divides Ft at the outer pitch radius by b m Y, as for a spur gear. <br>- The Lewis formula for a bevel gear adds the factor L / (L − b) for the tapering tooth, with L the cone distance. Here L = 16.77 and b = 5, so the factor is 1/0.702. The pinion's teeth are the weaker, with 16.8 virtual teeth. <br>- Result: **109.3 MPa** against the 100 MPa allowed (Y 0.29). Check 29 would fail. <br>- The top inner train's 95.9 MPa stays. Its form factor 0.29 is conservative for 20 teeth (about 0.32). | <br>- Compute the bevel and miter stresses with L / (L − b) and the virtual tooth count (Y about 0.30 for the pinion). <br>- If the bevel pair then fails, record it in R-43 and ADR-0043. Remedies: a wider bevel face, a hardened pair, or an allowed stress raised with a source (100 MPa is an estimate). <br>- Correct the 76.7 MPa in transfer-line.md §5. |
| F3 | M1, M3 | major | `path_eff` (`shaft_bearing_efficiency` for every shaft); `shaft_bearing_efficiency`; transfer-line.md §2 ("flanged bushes") and §5; drive-train-2d check "both transfers" | **The inner idlers turn on plain bushes but are counted as shafts on two bearings (0.995).** <br>- An idler in line takes both tangential forces in the same direction: a load of 2 Ft. Its friction on the 8 mm stub costs 2 μ r_stub / r_pitch = 0.8 μ of the torque: **6.4 to 12 %** for μ 0.08 to 0.15. <br>- With μ 0.1 the worst path (B bottom, 3 idlers) falls from 0.590 to **0.466**. Then `drive-train-2d` gives **18.2 N** for both transfers, over the 17 N of ADR-0030 (run with `-D transfer_efficiency=0.466`). <br>- The worst-path convention is itself very conservative: it charges both sides' top loops at side B's bottom path. A sum of the four paths weighted by their loads gives 0.718 today and **0.584** with the idlers' friction, about 14.5 N. | <br>- Add an estimate for the idlers' bush friction, and count each idler as 1 − 2 μ r_stub / r_pitch. <br>- Compute the handle force from the four paths weighted by their torques, which `drive-train-2d` can take as `transfer_efficiency`, and say so in check 32. Or keep the worst path and accept that it fails: move the idlers to ball bearings, which leaves no web on a 20-tooth gear, or accept a higher force with a new ADR-0030 margin. <br>- Update transfer-line.md §5 and ADR-0043's "Bad" line. |
| F4 | M3, M6 | major | checks 9 and 10 (limit `fork_play / 4`); ADR-0044, ADR-0046 "Consequences"; transfer-line.md §6–§7; risks.md | **The lost motion of the gear trains at the forks is not estimated, though it likely exceeds the 0.5 mm that the lock checks allow.** <br>- **In "columns"** the loops are held only by the pins in the spurs' discs, through the spur, bevel, miter, crossed and inner meshes. Per millimetre of backlash in each mesh, the forks move 8.3 mm on side A's top path, 10.4 mm on side B's and 13.0 mm on the bottom path. The inner meshes count most: they turn 1:1 with the sprocket. <br>- With a usual 0.05 to 0.1 mm per module-1 mesh, that is **0.4 to 1.3 mm**, before the pins' clearance in their holes. A lug leaving its fork during a column step drags its dogs through that play. <br>- **In "transfers"** the pawl holds the forks through the handle chain, the cross chain (side B), the jaws engaged "without the spider" and the trains. Jaws sized for a spider have a gap of the spider's thickness between them. At the top shaft's speed that can be several millimetres at the forks. <br>- Checks 9 and 10 compare the lock's travel against `fork_play / 4`, and they leave out all of this. ADR-0046 defers the "transfers" backlash to the mock-up. No risk records the "columns" case or the jaws' gap (R-42 is about the mounting distances). | <br>- Add estimates (per mesh, the jaws' gap without spider, the pins' clearance, the chains' slack). Add an INFO or a check of the forks' lost motion in each mode against a budget derived from `fork_play`. <br>- Record a risk with the mock-up measurement. Mitigations: lock nearer the loops (pins on the drive shafts in place of the spurs), jaws with a spider or a tight-fitting insert, or a spring that biases the trains. <br>- Say in ADR-0044 and ADR-0046 that the 0.43 and 0.50 mm leave this out. |
| F5 | M3, M6 | major | check 25 (`strand_play` = 1); `strand_play` comment; transfer-line.md §2, §9 point 5; risks.md | **The transfer strands' sag will reach the inner gears.** <br>- Check 25 keeps the inner gears 2.55 mm inside the plates' edge, if a strand sags only 1 mm into its loop. <br>- The upper strand of both loops sags into its loop under its own weight. Over the 317.5 mm span, an 08B chain (about 6.9 N/m, without the dogs) needs about **18 N** of tension to keep its sag at the drive gear (80 mm from the end) under 3.55 mm. <br>- In length that is only **0.19 mm** of slack per strand. Wear of 0.1 % (0.76 mm on the loop) gives about 6.7 mm of sag. <br>- The back end sprocket cannot move to tension the loop: the inner train fixes its centre distances. Only the front end sprockets can. The bottom one lies inside lug 0's front column loop's wrap. <br>- The study leaves the loops' tensioning open (§9 point 5). No risk records the strand riding on the turning gears. | <br>- Record the risk (a new R-xx). <br>- Add an INFO line with the pretension and the slack at which a strand meets the inner gears, from `strand_play`, the span and the chain's weight. Tie `strand_play` to that pretension. <br>- Plan a tensioner at each loop's front end sprocket, within the zones, and say so in ADR-0043's consequences. |
| F6 | M1, M3 | major | `gear_face` = 6 (estimate); checks 26, 28 and 29; `lock_disc_thickness`; ADR-0043 ("all inner gears are one catalogue part"); S-101 | **The inner train fits the transfer layer only with gears 6 mm wide, which S-101 does not give.** <br>- Check 26 leaves 1.8 mm: it fails for any face over **7.8 mm**. <br>- Module-1 steel spur gears in catalogue ranges are commonly 10 mm wide, often with a boss (to confirm on S-101). S-101 gives no face width for the spur gears. <br>- The Lewis check (F2 and check 29) also scales with this face. <br>- The same applies to the lock disc. "A 64-tooth module 1 spur gear would do", but the check allows 5 mm, and breaking run 18 shows 8 mm fails. <br>- No breaking run touches `gear_face`. | <br>- Name a catalogue gear with its face and boss, or record facing the gears down on the lathe as a fabrication step (with its cost). Cite the source in `gear_face`. <br>- Add a breaking run `-D 'gear_face=8'` (check 26). <br>- Do the same for the lock disc's thickness. |
| F7 | B2, M3 | minor (lowered: the geometry holds) | `end_axle_clear` (INFO only); ADR-0043 "Consequences"; transfer-line.md §1; `transfer_plate_boxes`, shaft-plate.scad `reserved` | **The end axles' check that the ADR claims does not exist, and the back stub's bearing shares the back axle's place on the plate.** <br>- ADR-0043 says "no part crosses a loop's end axle (the model checks both sides)". §1 says "no part of the line crosses one". The log has no such CHECK. `end_axle_clear` is an INFO line and equals `part_clearance` by construction. <br>- On P-14, the box "back stub and its bearings" (x 496.75–547.75) lies inside the "top transfer shaft, back" zone (to x 527.3). <br>- The stub's front bearing (x 501.75–509.75, on a bracket from the plate) stands 10 mm from the back axle's centre. That axle has its own bearing on the plate. Nothing checks the two seats against each other. | <br>- Add the four end axles to the checked parts, as circles with a bearing-seat radius (estimate) in each layer they cross. Print a CHECK for them. <br>- Check the line's boxes against the zones of other slices, or move the stub's front bearing behind its spur. <br>- Or reword ADR-0043. |
| F8 | M3, M2 | minor | checks 4, 11, 18, 19; `spur_out` | **Checks with gaps or slips.** <br>- Check 4 takes `min(link_out, lock_disc_diameter / 2)`. The lowest point is the larger radius: 312.0 mm, not 329.7. <br>- Check 18 leaves out `drive_shafts`. The bottom drive shaft crosses the pins layer where the H1-20 does not (26.5 mm today). <br>- Check 19 leaves out the handle's parts. <br>- `spur_out` and check 11 still divide `top_spur_teeth` by itself (round-1 F10). The top shaft's spurs turn with the top shaft, so check 11 needs no ratio. <br>- No check of the worm's locking disc: 24 holes on a 24 mm disc round a bushed 10 mm bore give a hole pitch of about 2.5 mm, so pins of about 1.5 mm. | <br>- Use `max` in check 4. <br>- Add the drive shafts to check 18 and the handle's parts to check 19. <br>- Give the spur pairs a driver and a driven count, or drop the factor and note that the pairs are 1:1 by decision. <br>- Add a hole-pitch check against a pin diameter (estimate), or enlarge the disc where check 20 allows. |
| F9 | M6, M1 | minor | transfer-line.md intro, §2, §3, §7; CHANGELOG; `bevel_hub_diameter`; drive-train-2d.scad line 3; colours.scad | **Figures and citations that do not match the model.** <br>- "23 breaking runs" (transfer-line.md, CHANGELOG): the header lists 22. <br>- §2 cites "check 21" and §3 "check 23" for the inner gears' tips and the bevel's hub. The log numbers them 25 and 27. <br>- §3 says the large bevel's rim is "5.2 mm from the column loops at the closest". The bevel is 22.0 mm away. The 5.17 mm belongs to the back stub's spur. <br>- `bevel_hub_diameter = [14, 25]` cites S-101, which gives no hub diameters. Check 27 rests on the 25 (1.05 mm left). <br>- "About 140°" of rest angles (§7) and "one notch: 0.16 mm, 0.99 mm" (§7, ADR-0046) are not printed by the model. <br>- drive-train-2d.scad's line 3 still says "chain ratio to the transfer shafts". <br>- colours.scad gives the clutch's ADR as 0043 (it is 0044) and the handle's as 0044 (it is 0045). | Correct the counts, the check numbers and the 5.2 mm. Mark the hub diameters as an estimate, to read on the sheet. Print the angle range and the one-notch travel as INFO lines. Fix drive-train's line 3 and the colour comments. |
| F10 | m2, B5 (remark) | minor | parameters.scad; `path_eff`; `side_labels()`, `front_view()`; `bottom_shaft_x`; `spur_bore` | **Leftovers.** <br>- `crossed_boss`, `crossed_bore`, `bevel_bore` and `miter_bore` are used nowhere. <br>- The 0.95 for the handle shaft's bearings and clutch is a literal in `path_eff`, and twice in parameters.scad. <br>- The label offsets and the front view's margins (24, 22, 52, 40, 20, 60) are not named presentation constants. <br>- The H1-10's 8 mm boss is not placed along the bottom shaft: the front bearing stands 1 mm from the gear's face. <br>- `spur_bore` 10 ignores the bush that the top shaft's idling spurs need. | <br>- Use the bores (a check of each shaft's stepped end, or the bill of materials), or note them as catalogue data. <br>- Name the 0.95, for example `handle_shaft_efficiency`. <br>- Name the presentation constants. <br>- Place the H1-10's boss on the side away from the bearing. <br>- Give the idling spurs a bushed bore. |
| F11 | M3 | minor | `handle_y`, handle chain; transfer-line.md §7 and §9 | **The handle chain's length is set by centres, and the handle shaft's bearings have no place.** <br>- The handle chain spans 227.58 mm between 9-tooth sprockets: 65.9 links, with no tensioner listed. ADR-0043 rejected the drop chain for exactly this ("set by gear centres … nothing to adjust"). Its slack also adds to the lost motion in "transfers" (F4). <br>- The lock disc fills the 8.7 mm between the front and the sprocket. So the handle shaft's only bearing can be in the 18 mm front, against about 210 N of chain pull. The open points do not list it. | <br>- Choose an even whole number of links: 66 lowers the handle 0.42 mm, which leaves 1.6 mm of K-16's margin. Derive `handle_y` from it, and give the shaft's bearing a slot to tension the chain. <br>- Add the handle shaft's bearings to the open points. |
| F12 | m1, M4, M5 | minor | `handle_drive()`; `legend()`; transfer.scad header | **Drawing and header details.** <br>- `handle_drive()`'s comment says "parked pointing down, its grip retracted", but it draws the grip out and labels it "grip out". <br>- `colour_dog_sweep` stands both for the dogs' band and for "the crank half an index step off". <br>- transfer.scad's header names its ADRs only: no SC-xx, function or gate command. | Make the comment match the drawing, or draw the grip retracted when parked and show its reach apart. Give the crank's off-index pose its own colour or line. Complete transfer.scad's header. |

## Checklist results

### openscad-modeling

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 4 files: no WARNING, no ERROR. CHECK counts: 32, 40, 7 and 0 (library) |
| B2 | fail, lowered (F7) | The 32 checks run, pass and are listed. ADR-0043 claims an end-axle check that the log does not hold. Check 29's bevel term passes on a spur formula (F2) |
| B3 | pass | 22 of 22 runs stop with an ERROR on the stated check. I also repeated three of drive-train-2d's |
| B4 | fail (F1) | The bottom shaft meets lug 0's back loop within ADR-0042's tension travel |
| B5 | pass, remark F10 | No cabinet, material, fabrication or framing dimension is a literal. A 0.95 estimate and the label offsets are |
| M1 | fail (F3, F6, F9) | The idlers' bushes at 0.995; `gear_face` load-bearing with no source; the hub diameters mis-cited |
| M2 | fail (F1) | Static model at rest. The column loops are taken only with a new chain, not over their tension travel |
| M3 | fail (F2, F4, F5, F8) | Bevel stress formula; lost motion at the forks; strand sag; check gaps |
| M4 | pass, remark F12 | The whole view and the two zooms are readable, with a legend. Axles, zones and the dogs' bands are drawn |
| M5 | pass, remark F12 | transfer-line-2d.scad cites SC-, F-, ADR-, K-, AS-, R- and S- IDs, the estimates, the render commands and the breaking runs. transfer.scad's header is thin |
| M6 | fail (F4, F5, F9) | Two risks unrecorded; stale figures in transfer-line.md, ADR-0046 and CHANGELOG |
| m1 | pass, remark F12 | `colour_transfer_line`, `colour_clutch`, `colour_handle` and `colour_flap` are shared in colours.scad, and side-view-2d uses the shared flap colour |
| m2 | fail (F10) | Four catalogue parameters unused |
| m3 | n/a | No render script for this model. The header's commands work once `build/` exists, as it says |

### project-conventions (spot check)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English throughout |
| B2 | pass | `cad/lib/transfer.scad` and the model sit where the layout puts them |
| B3 | pass | Renders in `build/` only |
| B4b | pass | Models cite their SC-xx. Bought items get H-xx IDs in the drive's parts slice, as §9 says |
| M1 | pass | kebab-case files, snake_case identifiers. This report is named `-r2` |

## Notes outside the checklist

- **Turning direction.** The model fixes each motion's sense from the
  top shaft, but not which way the handle turns for each motion. If the
  user is to turn the handle the same way for a column step and a transfer,
  a check could compare the two. Otherwise the instructions must say which
  way to turn.
- **Jaws after the nudge.** transfer-line.md §6 says the sleeve "finds the
  worm's jaws where it left them, since the transfers turn the top shaft whole
  turns". Engaging the spurs' jaws needs a free nudge of up to one jaw pitch
  (the 16.05-turn step leaves the top shaft out of phase with the pinned
  spurs). That nudge stays when the motion returns to the worm. A second
  nudge is needed, which the springs allow. The sentence overstates, but
  nothing breaks.
- **Load-weighted efficiency.** Beyond F3: once the idlers are counted, the
  weighted sum is a fair estimate, and the worst-path rule becomes too
  pessimistic to guide decisions.
- **Crossed pair rating.** R-43 already records that 0.36 N·m on the H1-20
  cannot be compared with HPC's 50-tooth figure. The axial thrust of the
  crossed and bevel pairs needs shoulders or collars on the bottom shaft,
  the drive shafts and the front shaft (bracket slice, open point 1).

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | Check 17 now tests the column loops with their chains worn to the replacement limit. Tensioning lug 0's back loop at its top idler was tried in `shaft-plate.scad`: its block cuts 22.7 mm into a coupler's backing guide. So the limit falls to 1 % (`chain_wear_limit`, ADR-0043, R-45): the bottom shaft keeps 5.4 mm. A breaking run at 2 % stops on check 17. |
| F2 | The bevels' Lewis stress takes the factor L / (L − b): 109.3 MPa. The limit becomes 138 MPa, Lobben's safe stress for steel teeth at low speed (S-104). |
| F3 | The inner idlers are pinned to stubs turning in two ball bearings each, so 0.995 holds; the worst path is 0.605. |
| F4 | The flap opens only in "columns" (ADR-0046), so no lock acts through the trains. The backlash over the trains, 0.4 to 1.3 mm at the forks, is R-44, to measure on the mock-up. |
| F5 | A UHMW-PE guide under the upper strand's rollers carries it over the inner train; new check 28 (2.3 mm to the gears' tips, within the sprocket's teeth). |
| F6 | `gear_face` = 8 from HPC G1 (S-101); the line refitted, all checks pass. |
| F7 | New check 22 on the end axles, across the layers each crosses. The header notes that it is met by construction for the back stub. The shared bracket is in the study §9. |
| F8 | Check 4 uses the larger radius (312 mm); checks 18 and 19 include the drive shafts and the handle's parts. `spur_out` keeps its ratio: the spur pairs are 27/27 by design, and the ratio is checked at the loops (check 33). |
| F9 | The study is rewritten with the model's figures and check numbers; drive-train-2d.scad line 3 and colours.scad corrected. |
| F10 | Unused bores removed; `handle_shaft_efficiency` named; the H1-10's boss placed and counted. The label offsets are kept as drawing literals. |
| F11 | The handle shaft's bracket is slotted to tension the chain (study §7); its slack is upstream of both lines. |
| F12 | The grip comment fixed; a separate `colour_handle_ghost` for the half-index crank; transfer.scad's header traces SC-04, SC-45, SC-51 and gives a gate command. |
