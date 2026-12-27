# Review: part models of slice 2, the tray box and its top frame (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where its checklist applies)
- Inputs: the uncommitted changes on top of f11cf46.
  - Part models: `cad/parts/tray-box.scad` (P-07 to P-10, new) and
    `cad/parts/top-frame.scad` (P-11 to P-13, new).
  - Assemblies: `cad/assemblies/tray-3d.scad` (new), and the changes to
    `tray-side-3d.scad`, `side-strip-plan-2d.scad` and
    `bill-of-materials.scad`.
  - Libraries: the changes to `cad/lib/parameters.scad`, `kinematics.scad`
    and `colours.scad`.
  - Scripts: `scripts/tray-roll-grillage.py` (new) and the change to
    `scripts/render-parts.sh`.
  - Read against ADR-0036, ADR-0034 (and its new note), ADR-0029, ADR-0031,
    ADR-0032, `docs/02-design/parts.md` (slice 2),
    `docs/02-design/top-transfer-stiffness.md` (section 9),
    `docs/01-scenarios/README.md`, `features/`, the framing criteria (K-02,
    K-04, K-05, K-08, K-09, K-11) and D-19.
- Verdict: **changes required**: two blocking findings, ten "should" and
  five nits.
  - **What passes.**
    - Every `.scad` file of `cad/` passes the `--hardwarnings` gate,
      libraries included, with no WARNING and no ERROR.
    - Every claimed check runs, prints "ok" and is listed. My hand
      calculations reproduce the CHECK values.
    - The grillage runs and prints exactly the figures of section 9. Its
      inputs match `parameters.scad`, and the four loads that
      `parameters.scad` quotes match its output.
    - Nineteen of the twenty-one breaking runs in the headers stop with
      their stated ERROR.
    - The geometry matches ADR-0036 and slice 1:
      - the slots are 37.8 × 9 mm, the M8 holes 12 and 28 mm under each lug;
      - the relief pockets are on the inner face;
      - the side wall keeps the slope's line up to the lowered top
        (knee at 76.34 mm, before `side_full_x` = 78.70 mm);
      - the walls are cut 4 mm lower for the bar, and 4 mm more under the
        plates;
      - the box screws do not cross each other or the lug screws.
    - The renders show the parts as the headers say.
  - **Blocking.**
    - The two M8 countersinks of each lug touch on the side wall (16 mm
      heads at 16 mm centres). The ISO 10642 heads that the bill of
      materials names are up to 17.92 mm wide, so the two heads cannot both
      seat (F1).
    - The grillage brings in Python, numpy and scipy, run in an unpinned
      image outside the devcontainer, with no ADR (F2).
  - **Should.**
    - The grillage makes the back lug's rigid patch 23 mm too tall. With
      it corrected:
      - the bare box falls to 0.70e6 to 0.79e6 N·mm/rad (not 0.89e6 to
        1.06e6);
      - the framed tray falls to 1.50e6 to 1.66e6;
      - the corner moment rises to 4.0 N·m.
      ADR-0036's claim "bare box above the design value" no longer holds
      (F3).
    - The most loaded box screw is in withdrawal, not loaded across (F4).
    - The corner's preload is overestimated for a countersunk head (F5).
    - The hand drill for the pilot holes is an assembly and repair tool
      under D-19, but K-08 does not count it (F6).
    - The plate notches have no fit play and no corner relief (F7).
    - The DXF cannot drive the router as it is (F8).
    - The dog-bones lower the plywood over the front slot, and that check
      holds by construction (F9).
    - Two breaking runs do not test what their headers say (F10).
    - The mass check duplicates its formulas and types its estimates (F11).
    - The bars' countersinks are cut to the heads' nominal diameter or
      less. A proud head on the top tray eats into K-05's gap to the
      carcass, which has no margin (F12).

## Checks run

All runs use the image `carousel-dev`, from the repository root. My outputs
are in `build/review/ps2/` (never committed).

1. **Gate.**
   - `openscad --hardwarnings -o build/review/ps2/<name>.echo` ran on all 16
     files:
     - the three libraries;
     - the seven parts: `frame-bracket`, `lug`, `runner-rail`,
       `side-frame`, `top-frame`, `top-lug-rail` and `tray-box`;
     - the six assemblies: `bill-of-materials`, `drive-train-2d`,
       `side-strip-plan-2d`, `side-view-2d`, `tray-3d` and `tray-side-3d`.
   - Every run exits 0, with no `WARNING` and no `ERROR`. The CHECK counts
     are 2, 8, 3, 3, 5, 4 and 6 for the parts, and 4, 7, 10, 31, 1 and 1
     for the assemblies.
2. **Check logs** (all "ok"):
   - `tray-box.scad`, 6 checks:
     - bite 11 ≥ 10.5 mm, heads [7, 8];
     - box screw 63 ≤ 250 N;
     - slots [37.8, 9] ≥ 6.35 mm, plywood above them [5.07, 38.62] ≥
       5.07 mm;
     - knee 76.34 before 78.70;
     - back notches [60, 97.67], end screws [31.26, 93.79];
     - router: 0.159 m² per tray, 1 sheet.
     INFO: 26 box screws, pitches 50 / 54.7 / 62.5 mm, box 0.971 kg.
   - `top-frame.scad`, 5 checks:
     - plate edges [8, 8, 10, 8] ≥ 5.4 mm;
     - slip 255 ≤ 375 N;
     - thread 4 ≥ 3.2 mm;
     - ligament 1 ≥ 0.5 mm, bite 16 ≥ 10.5 mm, 40.5 ≤ 250 N;
     - side screws [103.5, 153.2] within [78.7, 178].
     INFO: frame 0.518 kg.
   - `tray-3d.scad`: 3.304 ≤ 3.4 kg. The box term is 0.9735 kg, against
     0.9710 kg in `tray-box.scad` (F11).
   - `side-strip-plan-2d.scad`: frame [0.00397, 0.00157], 0.00554 ≤ 0.00594.
   - `bill-of-materials.scad`: 25 rows; screw sizes [M8, M4, wood 3.5];
     tools [hex key, screwdriver]; processes [CNC router, laser].
   - `scripts/bom.sh` writes `build/bom.md`: H-08 206, H-09 52, H-13 3.6 m,
     H-14 0.8 m.
3. **Breaking runs.**
   - **Header runs repeated: 21.**
     - Stop as stated:
       - `tray-box`: 4 of 5;
       - `top-frame`: 5 of 5, one on another assert;
       - `tray-3d`: 1;
       - `tray-side-3d`: 1;
       - BOM: 2;
       - `side-strip-plan-2d`: 7, including the new
         `top_frame_plate=[40, 90]` (0.00646).
     - **`tray-box -D 'top_frame_plate=[40,120]'` prints no ERROR**
       (F10).
     - `top-frame -D 'top_frame_plate=[30,60]'` stops on the H-14 width
       assert, not on the edge-distance check that the header names (F10).
   - **My own runs.**
     - `top-frame -D 'top_frame_plate_screw_spacing=30'`: the
       edge-distance check fires (5 < 5.4 mm).
     - `tray-box -D 'lug_screw_far=24'`: no ERROR. Heads 16 mm wide at
       12 mm centres pass (F1).
     - `tray-box -D 'router_bit=8'`: no ERROR. The limit follows the bit,
       down to 4.83 mm (F9).
4. **Renders.**
   - `rm -rf build/parts`, then `scripts/render-parts.sh`: it writes 11
     PNGs and 3 DXFs. I looked at `tray-box.png`, `top-frame.png`,
     `tray-3d.png` and `tray-side-3d.png`.
   - I also made three renders of my own:
     - a front orthographic view of a side wall (`wall-front.png`). The
       two M8 countersinks touch, as a figure 8 (F1);
     - the back corner with `explode=0` (`corner.png`);
     - the DXF layout (`flat.png`).
   - `build/parts/tray-box.dxf` holds 43 LWPOLYLINE entities, all on
     layer 0 (F8).
5. **Grillage.**
   - `scripts/tray-roll-grillage.py` reproduces section 9's tables.
   - A probe (`build/review/ps2/probe.scad`) confirms its inputs against
     `parameters.scad`:
     - E 9000 N/mm²; depth 218, width 346, height 133.05, front wall
       15 mm; `side_full_x` 78.701;
     - lugs [56, 54] and [162, 77];
     - rest moments [5077.9, 469.4] and [2773.7, 2773.7] N·mm;
       `roll_transfer_moments` [2931.5, 2015.4];
     - 98.1 N of contents;
     - frame screws [103.5, 153.2] and [97.7, 173, 248.3].
   - I ran three patched copies, in the scratchpad, outside the
     repository:
     - **Load components.** At the most loaded box screw, 41.7 of 42.1 N
       acts along the screw's axis (F4).
     - **The back lug's patch corrected to 35–85 mm** (F3).
     - **The contents placed in front of x = 100 mm**, instead of spread:
       about 1 % change (F15).
6. **My own calculations.**
   - **Corner slip.** 1.5 × (3600/24 + 40/2) = 255 N. With F3's 4020 N·mm
     it is about 281 N.
   - **M4 preload at 2 N·m** (VDI 2230, countersunk head, μ 0.14,
     DKm ≈ 6.25 mm). The torque per newton of preload is
     0.16·0.7 + 0.58·3.545·0.14 + 0.14/sin 45°·3.125 ≈ 1.02 mm, so the
     preload is ≈ 1.96 kN, not 2.5 kN (F5).
   - **Masses.** The frame is 584.6 mm of bar at 80 mm² plus two plates
     of 9600 mm³, at 7850 kg/m³: 0.518 kg. The box is 0.159 m² of 9 mm
     plywood at 680 kg/m³: 0.97 kg. The screws come to about 0.12 kg:
     8 M8 × 16 at ≈ 7 g, 16 M4 at ≈ 1.1 g and 33 wood screws 3.5 × 20 at
     ≈ 1.3 g (F11).
   - **Floor.** I take the floor simply supported across 328 mm under
     1.5 × 98.1 N. The bending moment is 6.0 N·m and the stress 2.2 N/mm².
     The sag is 0.6 mm, and 1.1 mm with kdef 0.8 (F14).

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | M3 (collision), M1, outside the checklist (wrong to fabricate) | blocking | `tray-box.scad:71, 140, 174`; `parameters.scad` `screw_large_head`, `lug_screw_near`, `lug_screw_far`; `lug.scad:157` | **The lug screws' countersinks touch on the side wall, and with ISO 10642 heads they overlap.** <br>- The two M8 holes of each lug are 16 mm apart (12 and 28 mm under the lug). <br>- `tray-box.scad` countersinks each one to `screw_large_head` = 16 mm on the outer face. The render shows a figure 8 with no plywood between the two countersinks. <br>- `screw_large_head` is labelled "ISO 10642 nominal", but 16 mm is DIN 7991's head. ISO 10642 M8, which H-05 names, has dk up to 17.92 mm. Two such heads at 16 mm centres overlap by up to 1.9 mm, so the second screw cannot seat. <br>- `lug.scad` checks only the thread spacing (2d = 16 mm). No model checks the countersinks against each other. `lug_screw_far=24` passes. <br>- Slice 1 set the positions, but this slice first draws the wall and its cut list ("lug screw holes 9 mm countersunk outside"). | Set `screw_large_head` (and `screw_small_head`, F12) to the ISO 10642 values that the bill of materials buys: 17.92 and 8.96 mm. Add a CHECK in `tray-box.scad` that adjacent countersinks keep a web of plywood (for example at least 2 mm), with a breaking run. On the 42 mm leg, vertical spacing alone barely fits: `lug.scad` caps the far screw at 30 mm, and the near countersink needs the near screw at 10.5 mm or more. So stagger the two screws along the lug (for example ±8 mm, about 22.6 mm apart), then re-run `lug.scad`'s leg, bearing and lever checks. |
| F2 | project-conventions B5 (§7: an ADR for any tool choice); CLAUDE.md ("All development inside the devcontainer") | blocking | `scripts/tray-roll-grillage.py:28-32` | **A new analysis tool without an ADR, outside the devcontainer.** <br>- The script needs Python 3.12, numpy and scipy, installed by `pip` (unpinned) in a `python:3.12-slim` image pulled for the run. <br>- No ADR records Python or these libraries, and the devcontainer has none of them. <br>- Four values in `parameters.scad`, the stiffness figures of ADR-0034, ADR-0036 and R-36, and CHANGELOG entries all rest on it. | Write an ADR for the analysis tool: Python with numpy and scipy, versions pinned, and where it runs. Then add them to `.devcontainer` with pinned versions (or a pinned image digest and a requirements file), and change the script's run line. Say whether CI runs it, or that it is a study tool only. |
| F3 | M1 (values against their source), M6, B2 remark | should | `scripts/tray-roll-grillage.py:152` (patch range), `:66` (`keyz`); `parameters.scad` (`top_frame_corner_moment`, `frame_wall_screw_load`, the `tray_roll_stiffness` comment); ADR-0036; ADR-0034's note; study §9; R-36; CHANGELOG | **The grillage makes the back lug's rigid patch 23 mm too tall.** <br>- The patch takes the side-wall nodes with `12 <= z <= lz + 8` for both lugs. 12 mm is the front lug's leg bottom (54 + 8 − 50). The back lug's 50 mm leg runs from 85 down to 35 mm, not to 12. `keyz` also holds 33, not 35. The comment says "z 12..62". <br>- With the patch at lz − 42 to lz + 8 (35 added to `keyz`), my run gives: <br>  - bare box, screws slipping: **0.70e6 / 0.79e6**, not 0.89e6 / 1.06e6; <br>  - framed: **1.50e6 / 1.66e6**, not 1.64e6 / 1.85e6; <br>  - corner moment: **4.02 / 4.00 N·m**, not 3.58 / 3.44; <br>  - frame screw: 29.4 / 30.0 N, not 26; <br>  - box screw: 29.5 / 41.6 N, unchanged. <br>- The decision stands: the framed tray is still more than twice the design value of 0.7e6. <br>- But ADR-0036's "Good: the bare box alone, at about 0.9e6, is above the design value" no longer holds. The corner screw load rises to about 281 N against 375 N (margin 1.33, not 1.47). <br>- Side note: `parameters.scad` says "1.5e6 to 1.9e6", the documents "1.6e6 to 1.9e6". | Fix the patch range per lug (and `keyz`). Re-run, then carry the new figures into `top_frame_corner_moment` (about 4050 N·mm), `frame_wall_screw_load` (about 30 N), section 9's tables, ADR-0036 (its context, consequences and slip margin), ADR-0034's note, R-36, the `tray_roll_stiffness` comment and the CHANGELOG. |
| F4 | M3 (the physics of a check), M1 | should | `tray-box.scad:99-101`; `parameters.scad` `box_joint_load`, `wood_screw_lateral`, `wood_screw_bite_min`; parts.md "Figures per part" | **The most loaded box screw pulls out of an edge. It is not loaded across, and its bite is half what timber rules ask.** <br>- **Direction.** The grillage reports `kser·‖d‖`, the vector load. I split it by the screw's axis. At the floor–side wall joint near x = 78 mm, where the side bar starts, 41.7 of 42.1 N acts along the screw (4.1 N across). The roll pushes the side wall's foot outwards, so the floor's edge screws are in withdrawal. <br>- **Limit.** The check compares 63 N with `wood_screw_lateral` (250 N, "across") and prints "load across". <br>- **Bite.** 11 mm is 3d. EN 1995-1-1 asks about 6d of threaded penetration for screws under 6 mm (the nail rules of 8.3.1.2 by 8.7.1, and 8.7.2 for axial loads), and gives no rule for plywood edges. The design load is small, but neither the type of load nor its limit is the one modelled. | Report the axial and lateral parts in the script and carry both. Add a named estimate for the withdrawal of a 3.5 mm screw from a birch-plywood edge, and check the axial part against it. Correct the CHECK label and parts.md. Consider 3.5 × 30 mm screws for the box: 21 mm of bite, the same size for K-08, a second length in H-08. Add a pull-out test of one floor joint to the hang test's mock-up. |
| F5 | M1, M3 (the corner's slip) | should | `parameters.scad` `clamp_preload_m4`, `clamp_friction`; `top-frame.scad:58-59`; parts.md assembly step 3 | **The corner's preload is optimistic for a countersunk head, and nothing controls the torque.** <br>- 2500 N at 2 N·m is T = 0.2·F·d. Under a 90° countersunk head the bearing friction acts at a larger radius and is raised by 1/sin 45°. VDI 2230 with μ 0.14 gives about **1.96 kN**. The slip capacity is then 0.15 × 1960 = 294 N, against 255 N (281 N with F3): a margin of 1.05 to 1.15. <br>- The assembly instructions say "tighten to about 2 N·m" with the hex key. By hand that scatters widely, and a torque tool would be a further tool type (K-08). <br>- `clamp_friction` = 0.15 is below EN 1090-2's 0.2 for untreated surfaces, which offsets part of this, but neither choice is argued. | Compute the preload in `parameters.scad` from the torque, with the countersunk-head formula and named friction estimates. Take the low end of the scatter, or argue μ = 0.2 by stating the surface (mill scale left, degreased). If the margin drops under about 1.3, add a third screw per bar or widen the spacing (the edge distances allow about 26 mm). Tighten the corner test's screws with the same hand key and by the same instruction as the assembly. |
| F6 | M3 (K-08, SC-21), D-19 | should | `bill-of-materials.scad` P-07 row (hand drill among the making tools); parts.md "Assembly of a tray" steps 1 to 3, "Repair"; ADR-0036 consequences | **The hand drill is an assembly and repair tool, so K-08 must count it.** <br>- The pilot holes are drilled at assembly: into the floor's and walls' edges through the walls' holes (step 1), and through the bars into the walls' top edges (step 3). <br>- A replaced part is drilled again at repair. <br>- D-19 counts "the tools ... needed to put the unit together and to repair it". The BOM files the hand drill under the making tools, so K-08 prints 2 tool types instead of 3, on a limit of 3. <br>- ADR-0036 also writes "adds a hand drill ... to the making tools". | Count the hand drill (with its 2 mm bit) as an assembly tool in the BOM's tool column: K-08 is then 3 ≤ 3. Say so in parts.md and ADR-0036, and note that K-08 has no margin left. Or drill the pilot holes before assembly with a drill-press jig, so that assembly needs only the screwdriver and the hex keys. |
| F7 | outside the checklist (fabrication), M3 (fit) | should | `tray-box.scad:131, 148` (notch outlines); `parameters.scad` `top_frame_plate`; parts.md P-13 | **The plate notches have no fit play and no corner relief.** <br>- **Play.** The side wall's notch is exactly the plate's 40 mm, and the back wall's is exactly 51 + 9 = 60 mm. The plate's 40 mm is the width of a hot-rolled bar, with its tolerance; its 60 mm is a hand-sawn length. A plate a little oversize does not drop into its notch, and then the bars do not lie flat. <br>- **Corners.** The router leaves a 3.175 mm radius in each notch's inside corner: the side wall at (178, 125.05) and the back wall at u = 51 and 277. The plate's sawn square corner cannot sit down in them. The slots have dog-bones; the notches do not. | Make the notch lengths the plate's size plus a named play (for example 1 mm), and add dog-bones to the notches' inside corners. Or give P-13's process a chamfer of at least 2 mm (r(2 − √2) = 1.86 mm) on the corners that meet them. Add a CHECK. |
| F8 | outside the checklist (DXF usability for the router), M4 | should | `tray-box.scad:206-212`; `scripts/render-parts.sh`; parts.md P-07 to P-10 | **The DXF cannot drive the router as it is.** <br>- All 43 polylines are on layer 0. <br>- **Marks.** The 4 mm box-screw holes, which parts.md says the router only marks, are closed 16-gons like the cuts. A CAM job either skips them or fails on a 6.35 mm bit. <br>- **Missing work.** The relief pockets (0.6 mm deep, inner face) and the countersinks are not in any file. Nothing says which face is inner on each of the two side walls, which are mirror images in their face work. | Write one file per operation (OpenSCAD writes no layers): outlines and through holes of at least the bit size; marks as points or small crosses with the plunge depth named; pockets with their depth and face. Name the face in each file name, list the files in `render-parts.sh` and parts.md, and give the operator the order of work. |
| F9 | M3 ("a check must be able to fail"), B4 (ADR-0031's 6 mm boss) | should (lowered from blocking: parts.md states the 5.07 mm openly) | `tray-box.scad:74, 103-105`; parts.md "Figures per part" | **The dog-bones eat into the plywood over the front slot, and the check follows them.** <br>- The bosses are built at `wall_above_slot_min` (6 mm) over the slot. The 45° dog-bones reach 0.93 mm past the slot's top edge, which leaves 5.07 mm. <br>- The check's limit is lowered by the same overcut, so it prints 5.07 ≥ 5.07. With `router_bit=8` it passes at 4.83 ≥ 4.83. <br>- It can fail only through the cap at the lowered top. | Put the reliefs along the slot's length (T-bones at its ends, where the lug's 0.5 mm end play is), so that the top edge keeps its 6 mm. Or raise the boss by the overcut. Then compare with the fixed 6 mm, and record a breaking run that fires. |
| F10 | B3, M5 | should | `tray-box.scad:34, 111-113`; `top-frame.scad:29` | **Two header breaking runs do not test what they say.** <br>- **The back-wall notch check holds by construction.** `top_frame_plate=[40,120]` passes: the back bar's wood screws are spread between the plates, so they move with the plate. <br>- **The plate's edge check is never reached.** `top_frame_plate=[30,60]` fires the H-14 width assert first. `top_frame_plate_screw_spacing=30` does reach it. | Check the back notches against what they can really meet: the back bar's M4 screws and the back lug, or a fixed minimum length of wall top. Record a run that fires it. Replace the top-frame run with `top_frame_plate_screw_spacing=30`. |
| F11 | B5, m2, M1 | should (lowered from blocking: the result moves by under 0.03 kg) | `tray-3d.scad:29-39`; `parameters.scad` `tray_mass` comment; `tray-box.scad:122` | **The mass check copies its formulas and types its estimates.** <br>- **Copies.** `tray-3d.scad` rewrites the box and frame masses instead of using the parts' own. Its box leaves out the back wall's notches: 0.9735 kg against 0.9710 kg. It takes the side frames at 85 % of their bounding box, while `side-frame.scad` computes 0.1055 kg each. <br>- **Literals.** The silicone density (1200 kg/m³), the 0.85 and the 0.1 kg screw allowance are typed in an assembly. <br>- **Screws.** By my count they weigh about 0.12 kg; the check's margin is 0.096 kg. <br>- **Stale comments.** `tray_mass` still describes "plywood box about 1.1 (0.18 m²)" and "0.78 m of flat bar", and `tray-box.scad`'s INFO says "about 1.1 kg". | Put the part masses in functions in a library (or in `parameters.scad`) that both the parts and `tray-3d.scad` call. Make `silicone_density`, the side frame's fill and the screw allowance named estimates in `parameters.scad`, and count the screws from the BOM's quantities. Update the comment and the INFO. |
| F12 | M1, M3 (K-05) | should | `parameters.scad` `screw_small_head`; `top-frame.scad:99-100, 106-108`; `side-view-2d.scad:225-228` | **The countersinks in the bars are cut to the heads' nominal diameter or less, so heads can stand above the tray's top, in K-05's gaps.** <br>- `screw_small_head` = 8 mm is DIN 7991's M4 head, not ISO 10642's 8.96 mm. Cut to 8 mm, an H-09 head stands about 0.5 mm proud of the bar, above `tray_height`. <br>- The 7.0 mm wood-screw countersinks equal DIN 7997's head exactly. <br>- **Margins.** The side view's gap from tray to carcass prints 25 ≥ 25 mm: no margin, since `tray_height` is derived to fill the height. The tilted top transfer keeps 25.63 mm. A proud head on the top tray therefore leaves less than K-05's 25 mm. | Use the ISO 10642 values (with F1), and cut each countersink a few tenths over the head so that no head stands above `tray_height`. Add a CHECK that the heads sit within the bar, against the countersink's depth. |
| F13 | M4, m1 | nit | `tray-side-3d.scad:63`; `tray-box.scad`, `top-frame.scad`, `tray-3d.scad` | **Legends.** <br>- `tray-side-3d`'s legend still shows the transparent `colour_tray_wall` for the wall, which is now drawn opaque in `colour_tray_box`. <br>- The three new renders have no legend, although slice 1's N11 asked for one in the assemblies. <br>- In `tray-side-3d` the box screws stick out of the wall's inner face, where no floor is drawn. | Correct the legend's colour. Add legends to `tray-3d` (and to the part renders, or name the colours in their headers). Pass a flag that leaves out the box screws in `tray-side-3d`. |
| F14 | M5, M3 (SC-40, K-04), K-11 label | nit | `tray-box.scad:21-23, 116`; `tray-3d.scad:11-12` | **The header traces claim more than the checks cover.** <br>- `tray-box` cites SC-19 and R-31, which it does not touch. <br>- It cites SC-40 and K-04 ("the tray calculation shows it carries the design load"), but checks only the screws, not the floor. My figures are 2.2 N/mm², and 0.6 mm of sag (1.1 mm with creep), so a check would pass easily. <br>- The router CHECK prints "(K-11)" and "1 sheet" for the 9 mm sheet only, while parts.md and ADR-0031 say K-11 fails for the unit (four thicknesses). | Drop SC-19 and R-31, or say what covers them. Add the floor's stress and sag (with `plywood_creep`) as a CHECK, or drop the SC-40 trace. Label the router check "9 mm sheet; K-11 fails for the unit, see parts.md". |
| F15 | M1, outside the checklist (the script's reproducibility) | nit | `scripts/tray-roll-grillage.py:40-44, 220-222, 249-264`; study §9 | **Some of section 9's figures cannot be reproduced from the script.** <br>- The Kirchhoff plate check (13 %), the 8 mm mesh (2 %) and the "corners as free as the box's joints" case (0.97e6 / 1.18e6) are not in its output. <br>- The inputs are typed copies of `parameters.scad`, with no check that they agree. The bosses are approximated (lz + 15 against lz + 14.5). <br>- The contents are spread over the whole floor, while the rest moments put the load at the front. My run with the contents in front of x = 100 changes the results by about 1 %. | Add the three cases as options of the script, and print them. Have a model echo the script's inputs so that a drift shows: for example a probe file under `scripts/`, or the script reading OpenSCAD's echo. Place the contents to match each load case. |
| F16 | outside the checklist (fabrication) | nit | `tray-box.scad:142-143` | **The end screws' countersinks come close to the side walls' edges.** The screws into the front and back walls' ends sit 4.5 mm from the side wall's front and back edges. Their 7 mm countersinks leave 1.0 mm of plywood to those edges, which can split while the head is driven. ADR-0036 names the 1 mm ligament in the bar, not this one. | Name it in ADR-0036 and in P-08's process: drill and countersink with a stop on the drill press, and drive the screw by hand. Or add the edge distance to the CHECK. |
| F17 | m2, M6 | nit | `parameters.scad:424` (`roll_inner_width`); `bill-of-materials.scad` (`box_screws`); parts.md P-05 row | **Duplicates and a stale figure.** <br>- `roll_inner_width` repeats `tray_outer_width − 2·tray_wall`. <br>- The BOM recomputes the box screw count with its own formula. <br>- The P-05 row still gives 218 × 134.6 mm, while `side-frame.scad` cuts 218 × 133.05. | Use `tray_outer_width` and one shared function for the screw count. Correct the P-05 row. |

## Checklist results

### openscad-modeling

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All 16 files: no warning, no ERROR |
| B2 | pass | Every claimed check runs, passes and is listed. Remarks: F3 (an input to four parameters is wrong), F4 (the load and its limit are of the wrong type), F9 and F10 (checks that hold by construction) |
| B3 | pass | 19 of the 21 header runs stop as stated. Two do not test their claim (F10). I added three runs of my own |
| B4 | pass, remark F9 | The geometry matches ADR-0036, ADR-0034, ADR-0029 and ADR-0031's slots and reliefs. The boss's 6 mm becomes 5.07 at the dog-bones |
| B5 | fail, lowered (F11) | Literals in `tray-3d.scad`. Small ones: `ligament >= 0.5` and `plate_screw_length == 8` in `top-frame.scad` |
| M1 | F1, F3, F4, F5, F11, F12 | The other new parameters cite a standard, the framing or an ADR, or say "estimate" |
| M2 | n/a | Static parts |
| M3 | F1, F4, F5, F6, F7, F9, F12, F14 | |
| M4 | F8, F13 | The renders show what the headers say |
| M5 | F10, F14 | Every new header cites its P-, H-, SC-, ADR-, K- and R- IDs and its render command |
| M6 | F3, F17 | |
| m1 | F13 | New colours in `colours.scad`, one kind-of-part scheme |
| m2 | F11, F17 | |
| m3 | pass | `scripts/render-parts.sh` runs from an empty `build/parts` |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English throughout |
| B2 | pass | Parts in `cad/parts/`, the assembly in `cad/assemblies/`, the script in `scripts/` |
| B3 | pass | `build/` is ignored |
| B4a | n/a | No scenario changed |
| B4b | pass | The models cite P-07 to P-13, H-08, H-09, H-13 and H-14 |
| B5 | fail (F2) | Python, numpy and scipy have no ADR |
| B6 | pass | |
| M1 | pass | kebab-case files; each part's module is named after its file (`tray_box`, `top_frame`) |
| M2 | n/a | Nothing committed yet |
| M3 | pass | mm, N, N·mm, kg. The documents give the torque in N·m |
| M4 | n/a | No skill changed |
| M5 | pass | The CHANGELOG has the slice and H-08's change |
| M6 | pass | |
| M7 | n/a | numpy and scipy are not vendored (see F2) |
| M8 | pass | New IDs P-07 to P-13, H-13 and H-14. H-08 keeps its ID with "(was 4 × 20)" |
| M9 | pass | 25 rows, each with an alternative |
| M10 | n/a | The matrix does not exist yet |
| M11 | n/a | |
| m1 | pass | The new relative links resolve |
| m4 | pass | LF, final newline, no trailing whitespace in the new files |

## Notes outside the checklist

- **No side bar between x = 76.3 and 78.7 mm.** The wall's top is already
  lowered to 129.05 mm there, and that 2.4 mm stays 4 mm below the tray's
  top. It is harmless, but the outline could meet the bar's front end
  exactly, with the knee at `side_full_x`.
- **The plate stands inside the tray.** Its inner 31 × 51 mm sits 8 mm
  below the tray's top (4 mm for the bar's overhang). An item of the full
  123.05 mm cannot stand under it. K-02 counts the volume. The item height
  in the framing is a maximum, so say in parts.md that the back corners
  are lower.
- **The bar is clamped only near the corner.** The corner's moment
  reaches the back bar as a constant moment between the two corners: the
  grillage shows ±3.58 N·m with only about 2 N on the back bar's wood
  screws. The slip check rightly takes the full moment at both screw
  groups. The side bar's group sits 15.5 mm in front of the grillage's
  corner node, where the moment is lower, so the check is on the safe side
  there.
- **The thread check is a nut rule.** `thread_engagement_min` = 0.8d.
  With 2 kN of preload against a stripping force of about 5 kN for 3.3 mm
  of usable thread in S235, the joint is fine. A check of stripping
  against preload would say so directly.
- **The hot-rolled flat bar** (EN 10058) has rounded edges and a thickness
  tolerance. The plate under the bars and the bar on the wall's top meet
  at the same height only if the plate is no thicker than the notch is
  deep. P-13's process could ask to measure the stock first, as P-02's
  does.

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | `screw_large_head` 17.92 mm and `screw_small_head` 8.96 mm (ISO 10642 dk max, S-94), countersinks cut 0.3 mm over (`screw_countersink_over`). The lug screws are staggered ±7.5 mm along the lug (`lug_screw_offsets`). `lug.scad` checks the web between the countersinks (3.7 ≥ 2 mm) and the holes' distance to the leg's ends (10.9 ≥ 10.8 mm), with two breaking runs. `tray-box.scad` and `lug.scad` draw the staggered holes. |
| F2 | ADR-0038: Python 3, numpy and scipy from the base image's Debian release, in a layer of the devcontainer's Dockerfile; CI checks the import. The script runs in the devcontainer. |
| F3 | The patch is now each lug's short leg, from `lz - leg` to `lz + lug_thickness`, and `keyz` comes from the lugs. The shear modulus is a parameter, 520 N/mm² (EN 12369-2 as quoted by S-95), and the box screws are spread at `box_screw_pitch_max`. New figures: bare 0.67e6 to 0.75e6, framed 1.46e6 to 1.61e6, free corners 0.65e6 to 0.74e6, corner moment 4.1 N·m, frame screw 31 N. They are carried into `parameters.scad`, section 9, ADR-0034's note, ADR-0036 and ADR-0037, R-36 and the CHANGELOG. |
| F4 | The script splits each box screw's load along and across its axis. `parameters.scad` carries `box_joint_axial` (45 N) and `box_joint_lateral` (37 N) against `wood_screw_axial` and `wood_screw_lateral`, combined as EN 1995-1-1, 8.7.3 combines them: 0.12 ≤ 1. The box takes 3.5 × 30 mm screws (new H-15) for a 21 mm bite, 6 d (`wood_screw_bite_min` = 6, S-91). A pull test of one floor joint joins the mock-up (ADR-0036). |
| F5 | `clamp_preload_m4` is computed from `clamp_torque_m4` (2 N·m) by VDI 2230 with the countersunk head's friction (S-93): 1876 N. The slip factor is 0.2, EN 1090-2 class D (S-92), for degreased surfaces as rolled. The spacing is now 28 mm. The check gives 253 N ≤ 375 N, a margin of 1.48. The instruction names the key's long arm and about 30 N; the corner test uses the same instruction (ADR-0037). |
| F6 | The P-07 row counts the hand drill with its 2 mm bit as an assembly tool: K-08 prints 3 ≤ 3. parts.md and ADR-0036 say K-08 has no margin left. |
| F7 | `top_frame_plate_play` = 1 mm lengthens both notches, and each notch's inside corner gets a dog-bone. P-13's process asks to measure the bar's thickness first. |
| F8 | Three router files, one per operation, laid out alike with every part inner face up (the left side wall mirrored): `tray-box-pocket.dxf`, `tray-box-mark.dxf` (1 mm circles at the box screws' holes), `tray-box-cut.dxf` (outlines, slots, M8 holes). The countersinks are drilled from the outer faces on the drill press. Listed in `render-parts.sh`, the header and parts.md. |
| F9 | The wall bosses in `kinematics.scad` rise by `router_dog_overcut`. The check compares the plywood past the dog-bones with the fixed 6 mm (6 ≥ 6), with the breaking run `wall_above_slot_min=40`, which fires on the lowered top. |
| F10 | The back bar's screws are now placed from the tray's middle at `top_frame_back_screw_pitch`, so `top_frame_plate=[40,120]` brings the notch to them and fires. `top-frame.scad` lists `top_frame_plate_screw_spacing=30` instead of `top_frame_plate=[30,60]`. |
| F11 | Each part file has a mass function (`tray_box_mass`, `top_frame_mass`, `lug_mass`, `side_frame_mass`, `frame_bracket_mass`), which `tray-3d.scad` calls through `use`. `silicone_density` and `screw_mass_head` are named estimates. The screws are counted from the parts' own counts: 0.18 kg. Total 3.34 ≤ 3.4 kg. The `tray_mass` comment and the INFO lines are updated. |
| F12 | ISO heads (F1), countersinks cut 0.3 mm over. `top-frame.scad` checks that the heads sit 0.15 mm below the bar's top (K-05) and that the cones stay within the bar. The 4 mm screw's breaking run shows why H-08 changed: 0.35 mm left at the bar's edge. |
| F13 | `tray-side-3d`'s legend shows the wall's opaque colour, and the wall is drawn without its box screws. `tray-3d` has a legend. The part renders keep none: each shows one or two kinds of part. |
| F14 | SC-19 and R-31 dropped from the headers. `tray-box.scad` checks the floor's stress and sag with creep (2.2 ≤ 12 N/mm², 0.74 ≤ 2 mm), so SC-40 and K-04 now have a check. The router check says that K-11 fails for the unit. |
| F15 | The script prints the plate check, the 8 mm mesh, a shear modulus of 620 and the free-corner case. It reads its inputs from `scripts/tray-roll-grillage-inputs.scad`, which echoes them from the parameters. The bosses come from `wall_bosses`, and the contents of the front cases lie in front of 100 mm. The plate check now uses an isotropic plate's shear modulus: grillage within 1 % of Kirchhoff. |
| F16 | Checked: 0.85 mm with the over-cut, at least 0.5 mm. The process drills with a depth stop, and the screws near the ends are driven by hand (parts.md, ADR-0036). |
| F17 | The bill of materials takes the screw counts and the plate screw's length from the part files (`tray_box_screws`, `top_frame_wood_screws`, `top_frame_plate_screw_length`). The P-05 row reads 218 × 133.05 mm. `roll_inner_width` is left: it predates this slice. |

Notes outside the checklist:
- The back corners' lower height is now stated in parts.md.
- The plate's thickness is measured before cutting.
- The knee at 76.3 mm is left as it is.

Breaking runs, after the corrections: every run in the new and changed headers stops with its ERROR. `top-frame`'s `-D 'wood_screw=4' -D 'wood_screw_head=8'` needs both definitions together.
