# Review: parts slice 3, the shaft plate and the column line's mountings (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where its checklist applies)
- Inputs: the uncommitted changes on top of 7e538e1.
  - Models: `cad/parts/shaft-plate.scad` (new, P-14 to P-20),
    `cad/lib/drive.scad` (new, the drive geometry moved out of
    `drive-layout-2d.scad`).
  - Changes: `cad/lib/parameters.scad` (`shaft_plate`, `backing_depth`, the
    block "Shaft plate and the column line's mountings"),
    `cad/lib/colours.scad`, `cad/assemblies/drive-layout-2d.scad`,
    `cad/assemblies/bill-of-materials.scad` (P-14 to P-20, H-16 to H-28,
    H-08), `scripts/render-parts.sh`.
  - Every other model in `cad/assemblies/` and `cad/parts/`, gated because
    shared files changed.
  - Read against, only to check the models: ADR-0042,
    `docs/02-design/parts.md` (slice 3), `docs/02-design/column-line.md`.
- Verdict: **changes required**: four blocking findings, eight to fix and
  four minor.
  - **What passes.**
    - All 19 files pass the `--hardwarnings` gate with no WARNING and no
      ERROR line. `shaft-plate` prints 31 checks, all "ok".
    - All 13 breaking runs stop with an ERROR. Twelve stop for the reason
      the header gives (F14).
    - Moving the geometry to `drive.scad` changes nothing else.
      `drive-layout-2d` gives the same log as at HEAD, except the two guide
      lines that follow the new `backing_depth` (14.3 to 34.3 mm, 32.8 to
      12.8 mm). `side-view-2d` and `side-strip-plan-2d` are unchanged.
    - Every figure in parts.md's "Figures per part" table matches the
      model output.
    - The BOM quantities follow the model: 20 H-17 (8 idlers, C1 and C2
      on each side), 24 H-18, 24 H-25 and H-27, 24 H-23, 4 H-20 and H-26,
      2 H-21. H-08 rises by 20 a plate. H-16 is 1.3 m² (0.39 m² a side over
      a nesting share of 0.6). One exception: the C3 washer in H-24 (F9).
    - The stub bending, the bearings' static ratings, the top idler's
      thread, the track's floor and the bridge's portal moment are correct
      for the loads the model assumes. The C3 loads are conservative (F15).
  - **Blocking.**
    - The loads on C1, C2 and two of the bottom idlers are too low. With
      the right load paths, the coupler blocks and two tension blocks slip
      (F1).
    - Each block's first clamp screw head sits inside its sprocket (F2).
    - C1's and C2's shoulder-screw heads are in a lug's path (F3).
    - The ISO 7379 threads are longer than what they screw into (F4).

## Checks run

All runs use the image `carousel-dev`, from the repository root. Outputs
and probes are in `build/review/sp/` (never committed).

1. **Gate.**
   - `openscad --hardwarnings -o build/review/sp/gate/<name>.echo` on the
     4 libraries, the 6 assemblies and the 9 parts.
   - Every run exits 0. No `.echo` or log holds an ERROR or WARNING line.
   - CHECK counts: `shaft-plate` 31, `drive-layout-2d` 30,
     `drive-train-2d` 7, `side-view-2d` 31, `side-strip-plan-2d` 10,
     `bill-of-materials` 4. The other parts are unchanged.
2. **Against HEAD.** I rendered `drive-layout-2d`, `bill-of-materials`,
   `side-view-2d` and `side-strip-plan-2d` from `git archive HEAD cad` and
   diffed the logs (results above).
3. **Breaking runs.** I ran all 13. Each stops with an ERROR:
   - `clamp_preload=1500` gives "a C1 block slips: 825.5 N against 600";
   - `chain_pretension=400` gives "a top idler's bearing is over its
     static rating";
   - `bridge_span=120` puts a sleeve −2 mm from a strand;
   - `bridge_spacer=10` stops on another check (F14).
4. **Renders.** `scripts/render-parts.sh` writes
   `build/parts/shaft-plate.png` and the 8 DXF files: plate, relief, track,
   pads, coupler-block, tension-block, disc, bridge. `scripts/bom.sh`
   writes `build/bom.md`. The PNG shows the plate, the reliefs, the
   blocks, the discs, the guides, the bridge, the track and the reserved
   zones. It has no legend or title, and it leaves out the idler
   sprockets, the screw heads and the lug paths (F13).
5. **Probes** (`build/review/sp/probe/`).
   - `p1.scad` prints the coordinates, the layers and the loads.
     - Layers: pins z 71.4 to 79.4, chain 81.4 to 102.3. The rollers are at
       z 89.9. The stubs' seats are at 96.3, their heads at 74.3 to 84.3,
       the bridge at 76.3 to 82.3.
     - The top transfer shafts are 43.9 mm from the inner loops' top
       idlers (F10).
     - The bridge takes 581 of C3's 1525 N, which is 38 % (F15).
   - `p2.scad` measures each stub head against the lug paths. It draws
     the lug paths exactly as `drive-layout-2d.scad`'s `lug_paths()` does,
     with each lug ending at z 79.4 (`lug.scad`, `lug_end`).
     - C1 and C2: −1.93 mm, an overlap.
     - Top idlers: 2.13 mm. Bottom idlers: 2.89 mm.
     - C3's head: 45.6 mm. The bridge: 13.6 mm (F3).

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B2, M3, B4 | blocking | `shaft-plate.scad` "Loads" (`coupler_load`, `bottom_idler_load`), checks 4 and 5; ADR-0042 loads table and "a coupler block slips at 1000 N"; column-line.md G3 "C1 and C2" | **The loads on C1, C2 and two of the bottom idlers are too low.** <br>**C1 and C2.** <br>- C1 turns freely, so its two strand forces must have equal and opposite torques. <br>- f0r is on its left and f1f on its right, so both strands pull it downward. <br>- They therefore add on the stub, like the two sides of a pulley. They do not form a couple, and they do not cancel. <br>- So C1's load is F·(1 + 1/η) ≈ 2.06 × 366.9 = **755 N**, not 550 N. The separating forces of the two meshes push opposite ways and do cancel. <br>- Factored, that is 1132 N against the block's 1000 N slip limit: **the coupler block slips**. <br>**Bottom idlers of loops f1 and b0.** <br>- C3 holds f1r, the loaded strand, from below at y 472. C1 holds f1f, the return strand, at y 650. <br>- So the pull C3 sends to C1 runs down f1r, round f1's bottom idler and up f1f. <br>- The strand above C3 stays taut only if T_b ≥ F/η + W_above + the pretension, where T_b is the tension round the bottom idler. <br>- So f1's bottom idler carries at least 2 × (388 + 50) ≈ **876 N**, not 112 N. Loop b0 is the same through C2. <br>- Factored, that is about 1310 N against 1000 N: **those two tension blocks slip**. If they slip, the loop slackens above C3. <br>**Top idlers.** Their 834 N over-states the load: about 2 × (W_above + pretension). That is safe. <br>The comments "the other strand's mostly cancels" and "the trays hang from the couplers and the top idlers" are wrong. So is column-line.md G3 ("their pulls form a couple"). | <br>- Compute each stub's load from its loop's path: C1 and C2 at F·(1 + 1/η); the bottom idlers of f1 and b0 at 2·(F/η + W_above + pretension); the others as now. <br>- Then hold the blocks positively, not by friction alone. For example, a jack screw (M8) against each block's end in the direction of its load, threaded into a tapped tab or a small block screwed to the plate. Or add clamp screws and check the slip again. <br>- Check each block's slip and thread with the new loads. <br>- Correct column-line.md G3, ADR-0042's table and its slip consequence, and parts.md's figures. |
| F2 | M3, B4 | blocking | `shaft-plate.scad` `block_screws_coupler`, `block_screws_tension`; not drawn or checked | **Each block's first clamp screw head sits inside its sprocket.** <br>- An ISO 4762 M8 head (13 × 8 mm) on its washer, on the block face at z 96.3, spans z 86.7 to 94.7. <br>- The coupler and idler sprockets span z 86.3 to 93.5. <br>- The first screw is 30 mm from the stub: 26 mm with the coupler block's travel, 24 mm with the tension block's. The head (radius 6.5) therefore comes within 17.5 to 23.5 mm of the sprocket's centre. <br>- The 13-tooth sprocket's tip radius is 30.3 mm. The head is 7 to 13 mm inside it. <br>- A low head (DIN 7984, 5 mm) still reaches z 89.7: only 2.8 mm separate the block face from the sprocket. <br>- No parameter gives the head's size, and the render draws neither the heads nor the idler sprockets. | <br>- Put every clamp screw outside the tip circle with its travel: the first screw at least 30.3 + 6.5 + clearance + travel from the stub (about 43 mm on a coupler block, 45 mm on a tension block). Lengthen the blocks, and recheck the slots, the guides and the wood screws. <br>- Add the head's size to `parameters.scad` and a check of every head against the sprockets, in z and in the side view. <br>- Draw the idler sprockets and the heads. |
| F3 | B2, M3 | blocking | `shaft-plate.scad` check 4 ("stub heads out of the transfer layer (z) and inside the pins' path"); `drive-layout-2d.scad` `lug_paths()`; `lug.scad` `lug_end` | **C1's and C2's shoulder-screw heads are in a lug's path.** <br>- The heads span z 74.3 to 84.3. 5.1 mm of that is in the pins' layer (71.4 to 79.4), where each lug's last 8 mm sweeps its full 36.8 mm length. <br>- **C1:** the front tray's lug 0 sweeps x 83.6 to 120.4 from y 217 to 720. C1's head reaches x 118.5 at y 650: an overlap of **1.93 mm**. C2 and the back tray's lug 1 are the same. <br>- **The idlers' heads:** 2.13 mm from the paths at the top, 2.89 mm at the bottom, under `part_clearance` (5 mm). <br>- The check compares the head with the pins only (r − pin_radius). It does not see the lug's body, which reaches 20.4 mm past its pin toward C1. <br>- No ISO 7379 head fits: the pins' layer leaves 4.5 mm (z 81.4 to 85.9) for a 10 mm head and its washer. | <br>- Keep every stub's tray end out of the pins' layer at the couplers, and `part_clearance` from the lug paths at the idlers. For example: <br>  - a stub held by a retaining ring (DIN 6799 or DIN 471, about 1 mm) and turned from the tray side by a socket in its end; <br>  - or a lug shortened toward the coupler, if `lug.scad`'s checks allow it. <br>- Check every head and the bridge against `lug_paths()` in the pins' and transfer layers. The bridge is 13.6 mm clear today, but nothing checks it. |
| F4 | B4, M3 | blocking | `parameters.scad` ISO 7379 block (no thread length); `shaft-plate.scad` stub stack; H-17, H-21 | **The ISO 7379 threads are longer than what they screw into.** <br>- For d1 = 10, ISO 7379 gives an M8 thread **13 mm** long (to confirm on S-99). <br>- **Block stubs (C1, C2, bottom idlers):** the thread is tapped through the 6 mm block, so 7 mm sticks out of the block's back face into the plate. The block can neither seat nor slide. <br>- **Top idlers:** through the 6 mm disc and the 6 mm plate, the thread ends 1 mm into the carcass side, so the plate cannot lie flat. <br>- **C3:** seated on the track's 3.1 mm floor at z 105.2, the thread ends at z 118.2, **9.9 mm into the carcass side**. Only 3.1 mm of it is engaged. <br>- The model checks this case for the bridge screws ("a bridge screw comes through the plate"), but not for the stubs. | <br>- Add `stub_thread_length` (ISO 7379, S-99) and assert each stub's thread end. <br>- Resolve each case, and record it in parts.md's assembly steps: <br>  - a relief through the plate under each block stub, as long as its travel, plus a clearance hole in the carcass side; <br>  - or thicker blocks; <br>  - or threads cut to length, but a K-07 spare must then be cut too; <br>  - for the top idlers and C3, holes drilled into the carcass side through the plate at assembly. <br>- Also check C3's preload against its 3.1 mm of thread in the floor. |
| F5 | M3 | should fix | `shaft-plate.scad` `relief_path`, `tension_travel` | **The loops' reliefs ignore the tension travel.** <br>- The 1 mm relief, 7 mm each side of the path, is routed for the nominal bottom idler. <br>- A tension block moves the idler ±6 mm. That puts the chain's plates up to 5 mm off the relief at the bottom turn, where the clips reach the plate's face. | Route the bottom turn as a hull over the idler's whole travel. Add a check that the chain's clip band stays within the relief at both ends of the travel. |
| F6 | M3, M4 (cut files) | should fix | `shaft-plate.scad` `through_holes`, `block_2d`; `render-parts.sh` | **The cut files mix through-cuts and spot marks.** <br>- `shaft-plate-plate.dxf` holds the outline (cut through), the 6.8 and 3.3 mm tap-drill circles (spot-marked, then drilled by hand) and the 4 mm wood screw holes, all on one layer. <br>- The block files mix the through slots with the stub's tap-drill circle. <br>- The router operator cannot tell which is which. <br>- `tray-box.scad` already splits them (`op = cut, mark, pocket`). <br>- The depth files are right: relief 1 mm, track 2.9 mm, pads 0.6 mm. | Give each sheet part one `cut` file (outline and slots) and one `mark` file (hole centres), as the tray box does. Print each depth in its file name or the INFO line. |
| F7 | B5, M3 (skill) | should fix | `shaft-plate.scad` `wood_screws`, `reserved`, `track()`, `in_track`, `guide_screws`, `through_holes`, `block_2d`, `bridge_2d`, checks 4, 7 and 8; `bill-of-materials.scad` H-23 | **Literal dimensions outside `parameters.scad`.** <br>- **The 20 wood screws** are absolute coordinates. They do not follow `usable_depth` or the plate's size, so a smaller or larger cabinet (SC-26) moves them off the plate or onto parts. <br>- **Reserved zones:** the margins `+ 30` and `+ 15`. <br>- **Track:** the margin `+ 2`. <br>- **Guides:** the screw offset `8`. <br>- **Drill sizes:** 6.8, 3.3, 8.4 and `stub_shoulder + 0.2`. <br>- **Checks:** `/ 4` for M4 (that is `screw_small`), the shim limits 1 and 1.5, and `board_thickness - 3`. <br>- **BOM:** H-23's "x 20" is typed and checked nowhere. Its engagement, 6 + 10 − 0.6 = 15.4 mm through lip and pad, so 4.6 of 5.4 mm in the plate, is right today. <br>- **Presentation:** 0.75 and 1.5. <br>- No check result depends on these literals today. | <br>- Derive the wood screws from `plate_x`, `plate_y` and a pitch parameter, keeping the in_parts, in_track and in_reserved filters. <br>- Name the margins, the drill sizes and the guide screw's length in `parameters.scad`, and assert the M4 screw's engagement. <br>- Name the presentation constants at the top of the model. |
| F8 | M3, B4 | should fix | `shaft-plate.scad` check 6; column-line.md G3 "guides located by dowels"; ADR-0042 "Guides" | **Nothing checks how the guide is fixed.** <br>- The lip takes the separating force: about 0.5 × 1.5 × 367 ≈ 275 N at C1, more at C3. It also takes the rollers' friction along the strand. <br>- Two M4 screws in clearance holes hold the lip to the pad. Only the pad is located, by its 0.6 mm pocket. <br>- column-line.md lists "guides located by dowels, not slots alone" among the mitigations of the holding path: a loose guide frees the side's four loops. The model has no dowel and no check. | Add a check of the lip on its pad and of the pad in its pocket, in friction or shear and in bearing. Locate the lip on the pad positively (a dowel, or a step in the pad). Or record why the screws' clearance is acceptable for the mesh. |
| F9 | M3, BOM | should fix | `shaft-plate.scad` check 7 (C3's stack); `bill-of-materials.scad` H-24 | **C3's stack is incomplete.** <br>- Between the bridge (z 82.3) and the floor (z 105.2), the shoulder spans 22.9 mm for two 8 mm bearings. 6.9 mm of inner-ring spacers is therefore neither modelled nor in the BOM. <br>- The stack check counts shims under C3's head but no washer. Yet H-24 counts a washer for C3 (`stubs_per_side + 1`). <br>- With that 1.6 mm washer, the 30 mm shoulder is 0.5 mm short. The head would then clamp the bridge before the shoulder seats. | <br>- Model C3's stack as the others: inner-ring spacers, shims and the head's washer, or no washer. <br>- Add the spacers to the BOM, or leave them to the drive's slice with a note. <br>- Make H-24 match. |
| F10 | M3, M6 | should fix | `shaft-plate.scad` `reserved`, last INFO lines; header "the model draws their zones" | **The reserved zones protect holes only, and miss two constraints.** <br>- The circles drawn overlap the inner loops' top idlers, their discs and chain path, and the tension blocks of loops 0 and 1. <br>- **Top transfer shafts:** 43.9 mm from the inner loops' top idlers. The column chain's outer envelope ends at 32.5 mm, so only 11.3 mm is left: a shaft or boss of at most about 12.6 mm across, with 5 mm clearance. Only the bottom axles get an INFO line. <br>- **The top lug rail's standoff tabs:** column-line.md G3 puts them at x 231.4 to 343, y 726.3 to 730.3, beside the track. The header says the later slices' zones are drawn, but this one is not reserved. | Draw each zone as what the later part can really use: the free circle outside the column chain and its relief. Add the standoff tabs' footprint. Report the top shafts' 11.3 mm room as an INFO line and in parts.md's open points, next to R-37. |
| F11 | M1, BOM | should fix | `parameters.scad` `shim`; BOM H-22, H-24 | **The shims and washers are short in number and over-sized.** <br>- **Quantity:** each of the 20 block and disc stubs needs a 2.4 mm stack of shims, and C3 needs 1.1 mm: about 50 mm of shims. One assorted set "0.1 to 1 mm" will not cover it. <br>- **Description:** the parameter says 0.1 to 2 mm, H-22 says 0.1 to 1 mm. <br>- **Size:** the 16 mm shims and the 18 mm washers are wider than a 6000's inner-ring abutment, about 14 mm (to read on S-99). They overlap the seals of the 2RS. | Use a fixed 10 × 14 × 2 mm spacer under each bearing, with shims 10 × 14 for the last 0.4 mm. Count them. Pick a washer within the abutment diameter. Align the H-22 text with the parameter. |
| F12 | M1, M6 | should fix | `parameters.scad` `tension_travel`; parts.md "Repair: take a link out of the loop" | **Taking a link out breaks the pins' spacing.** <br>- A loop is `pins_per_loop × links_per_pitch` links with its pins evenly spaced. <br>- Taking one link out shortens one pin interval by a pitch (12.7 mm) against the other loops. The tray then racks (SC-06). <br>- So the end of the travel means a new chain, and the travel must reach the wear limit. At 3 % (column-line.md G4) that is about 17 mm, against the 12 mm estimated. | Size `tension_travel` on the replacement wear limit, and reword the repair step. |
| F13 | M4, m1 | minor | `shaft-plate.scad` drawing; `render-parts.sh` | **The render is incomplete.** <br>- It has no legend and no title. <br>- It does not draw the idler sprockets with their tip circles, the stub heads, the clamp screw heads or the lug paths. Any of them would have shown F2 and F3. <br>- The bridge is drawn in `colour_rail`, the top lug rail's colour. | Add a legend and a title. Draw those parts, and the lug paths in `colour_lugpath`. Give the bridge `colour_block` or a colour of its own. |
| F14 | B3 | minor | `shaft-plate.scad` header, breaking run `bridge_spacer=10` | The run stops on "a bridge screw comes through the plate into the carcass side", not on "C3's bridge reaches C3" as stated. | State the reason that fires, or pick a value that reaches the "bridge reaches C3" assert first. |
| F15 | M1, M6 | minor | ADR-0042 (C3, "the bridge takes about 45 %"); column-line.md G1 and section 5 | **The design documents lag the model.** <br>- The bridge takes 581 of 1525 N, **38 %**, not 45 %. <br>- C3's 1525 N adds the link chain's upward pull to the strands' downward pulls, which oppose it. The sum is conservative for every C3 check, but it is not a real load. <br>- column-line.md G1 still gives the guide as 10 mm deep, reaching 14.3 mm and leaving 32.8 mm. They are now 30 mm, 34.3 mm and 12.8 mm (`drive-layout-2d`'s log). <br>- column-line.md G3 still says 608. Open points 1 and 2 still put the guides on the coupler's slotted bracket and C1 and C2 on 608 stubs. | Correct the 45 %, and say the C3 sum is an upper bound. Update G1 and G3, and strike or amend open points 1 and 2 as ADR-0042 settled them. |
| F16 | M1, m2, M5 | minor | `parameters.scad`; `shaft-plate.scad` header and `part` | **Leftovers.** <br>- `stub_yield = 1080`: ISO 898-1 gives 1100 N/mm² for 12.9 (the model is conservative). <br>- `aluminium_modulus` is unused. <br>- `pad_pocket` has no source or estimate mark. <br>- `part = "blocks"` gives empty geometry while `block_pocket = 0`. <br>- The header cites no function F1 to F6. <br>- The pads' dog-bones reach x 7.07 from the strand, 0.07 mm from the loop relief's edge at 7 mm. | Fix the value or comment, remove or use the unused parameter, and mark the estimate. Drop "blocks" from the comment, or keep it with a note. Cite the functions. Move the pads 1 mm into the loop, or accept the merge in a comment. |

## Checklist results

### openscad-modeling

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 19 files: no warning, no ERROR |
| B2 | fail (F1, F3) | The 31 checks run and are listed. The slip checks use loads that are too low (F1). The head check ignores the lug bodies (F3) |
| B3 | pass, remark F14 | 13 of 13 stop with an ERROR; one stops for another reason than stated |
| B4 | fail (F1, F2, F4) | The geometry and loads contradict ADR-0042's own figures: the blocks slip, the screw heads clash, the threads do not fit |
| B5 | fail (F7) | Literal screw layout, margins and drill sizes; no check result depends on them today |
| M1 | F11, F12, F15, F16 | The estimates are marked; `aluminium_yield` and its source are explained |
| M2 | n/a | Static part model; the lug paths are full-travel envelopes |
| M3 | F1 to F5, F8 to F10 | |
| M4 | fail (F13) | No legend; the parts that clash are not drawn |
| M5 | pass, remark F16 | Header cites P-, H-, SC-, ADR-, K-, R- and S- IDs and how to render; no function IDs |
| M6 | F10, F12, F15 | |
| m1 | F13 | New colours are in `colours.scad`; the bridge borrows the rail's |
| m2 | F16 | `aluminium_modulus` |
| m3 | pass | `render-parts.sh` makes `build/parts/`; a stale `shaft-plate-blocks.dxf` from an earlier run is left in `build/` but the script no longer writes it |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English throughout |
| B2 | pass | `cad/lib/drive.scad`, `cad/parts/shaft-plate.scad`, ADR in `docs/decisions/` |
| B3 | pass | Renders and DXF only in `build/` |
| B4a | n/a | No scenario changed |
| B4b | pass | The model and BOM cite P-14 to P-20 and H-16 to H-28 |
| B5 | pass | ADR-0042 records the plate |
| B6 | pass | |
| M1 | pass | File names follow the rules |
| M2 | n/a | Nothing committed yet |
| M3 | F7 | mm, N, N/mm², kg; snake_case; repeated literals as listed |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG has an entry; its figures will follow F1 |
| M6 | pass | |
| M7 | n/a | |
| M8 | pass | P-14 to P-20 and H-16 to H-28 are new, none reused |
| M9 | pass | Every new H- row has an alternative |
| M10 | n/a | The matrix does not exist yet |
| m1 | pass | Links in parts.md and ADR-0042 resolve, apart from the reviews not written yet |
| m5 | pass | This report |

## Notes outside the checklist

- **Wood screws pulled out by the stubs' moments.** A top idler at the
  model's load puts 1.5 × 834 N × 12.4 mm ≈ 15.5 N·m into the plate. If the
  plate spreads it to screws about 100 mm away, each pulls about 155 N on
  14 mm of thread in particleboard. That is the order of a 3.5 mm screw's
  withdrawal strength. F1's lower top idler load eases this. The
  bottom idlers of f1 and b0, and C1, now carry it instead. Worth an INFO
  line next to the bite check, and a step in SC-42's protocol.
- **Clamp screw thread.** 4.4 mm of M8 engaged in O/H111 aluminium is
  about half a diameter. The check passes on estimates (2.5 kN preload,
  0.6 of the proof strength), and the assembly step already says "by
  hand, about 6 N·m". The mock-up should strip one on purpose to measure
  the real limit.
- **Tipping arm.** The clamp screws' tipping uses the stub-to-screw
  distance as its arm. The block really pivots about one of its ends. The
  preload dominates, so the result holds, but the comment should say it
  is an approximation.


## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | Loads recomputed from the load path: C1 and C2 `strand_max · (1 + 1/η)` = 755 N; the linked loops' bottom idlers `2 · (strand_max/η + pretension)` = 876 N, every tension block made for it; the others 112 N, printed. Each block is now held by four M8 clamp screws (2.0 kN against 1.31 kN factored). A jack screw was weighed: parallel to the 6 mm stock it has no thread to bear in, so it is listed in ADR-0042 as rejected. column-line.md G3, ADR-0040's amendment note, ADR-0042 and parts.md corrected. |
| F2 | Clamp screws now at 48 mm (coupler blocks) and 52 mm (tension blocks) from the stub and beyond; blocks 135 and 145 mm long. `clamp_head` parameter and a check against the sprocket's tips at the end of the travel (5.2 mm), with a breaking run; the render draws the heads and the idler sprockets. |
| F3 | Every idler, C1 and C2 stub is now a DIN 7984 low-head M8 screw (5 mm head) on a 10 mm sleeve, its head's face at z 81.4, out of the pins' layer; the bearing sits 0.5 mm off the roller plane, taken by the sprocket's bore. Checks: the head's z, the bearing's offset, and the bridge and C3's head against the lug paths (13.6 mm). The clamp screws' heads are checked out of the pins' layer too. |
| F4 | C3 keeps its ISO 7379 screw, its thread sawn to 5 mm (`c3_thread_length`, `c3_thread_gap`), its preload checked against that thread. The low-head stub screws are chosen from catalogue lengths: M8 × 16 in the blocks (its end 0.1 mm into a 1 mm relief routed under each block stub's travel), M8 × 20 for the top idlers (4.1 mm engaged, 1.9 mm short of the back face); checks on engagement and that none passes through. |
| F5 | The loops' reliefs now cover the bottom idler's whole travel (a union over the travel), and the hole checks use the same swept path. The travel is one-sided, from a new chain down. |
| F6 | Each flat part now has a cut file (outline and slots) and a mark file (a 1 mm circle at each hole), as `tray-box.scad` does; the pocket files are unchanged. |
| F7 | The wood screws are a grid (`wood_screw_pitch`, `wood_screw_edge`) filtered by every keep-out, at least `wood_screws_min`: 32 per plate. Reserved margins, track margin, guide screw inset, drill sizes (the existing `tap_drill_*`, `screw_large_hole`) and the guide screw's length moved to parameters. |
| F8 | Check added on the guide's two M4 screws (preload and tipping, 2.07 kN against 4.16 kN). The pad sits in its pocket and the countersunk heads centre the lip on the tapped holes; ADR-0042 and column-line.md say so in place of dowels. |
| F9 | C3's stack modelled: plate face, 3 mm of shims, two bearings, the bridge, a 25 mm shoulder exactly; no washer under C3's head. H-24 is now the top idlers' M8 × 20 low-head screws; no washers on the stubs. |
| F10 | The top lug rail's standoffs are now reserved zones (holes checked out of them). INFO lines on the top transfer shafts' 11.3 mm and on the zones overlapping the top idlers; open points in parts.md. |
| F11 | Shims are DIN 988 10 × 14, within the inner ring's abutment (`stub_abutment` 14, checked); the stack is computed from standard thicknesses and the BOM counts them (86 a unit). |
| F12 | `tension_travel` is 20 mm, checked against the longest loop's elongation at a 3 % wear limit (17.4 mm), with a breaking run. The repair now says to replace the chain at the end of the travel, never to take a link out. |
| F13 | The render has a title and a legend, draws the idler sprockets, every screw head, the carcass screws and the lug paths; the bridge takes the blocks' colour. |
| F14 | The breaking-run comments now give the reason each fails; all 15 checked. |
| F15 | ADR-0042 gives the bridge's share (38 %) and calls C3's load an upper bound; column-line.md G1, G3 and the open points updated. |
| F16 | `stub_yield` replaced (class 8.8 at 640 for the stubs, 12.9 at 1100 for C3); `aluminium_modulus` removed; `pad_pocket` marked an estimate; the dead `blocks` part removed; the header cites F1 and F4; the pads' dog-bones became T-bones along their length, checked 1 mm clear of the reliefs. |
