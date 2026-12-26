# Review: part models of slice 1, corrected (openscad-modeling, second review)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where the checklist refers to it)
- Inputs: the uncommitted changes on top of 20f7750.
  - Part models: `cad/parts/lug.scad` (P-01), `frame-bracket.scad` (P-02),
    `top-lug-rail.scad` (P-03), `runner-rail.scad` (P-04, P-06) and
    `side-frame.scad` (P-05).
  - Assemblies: `cad/assemblies/tray-side-3d.scad`,
    `bill-of-materials.scad`, and the changes to `side-view-2d.scad` and
    `drive-train-2d.scad`.
  - Libraries: `cad/lib/parameters.scad`, `kinematics.scad` and the new
    `colours.scad`.
  - Scripts: `scripts/render-parts.sh` (new) and `scripts/bom.sh`
    (unchanged).
  - Read against ADR-0028, ADR-0030, ADR-0031 (proposed), ADR-0033,
    `docs/02-design/parts.md`, `tray-support.md` and `mechanism.md`, the
    scenarios in `features/` and `docs/01-scenarios/README.md`, and the
    framing criteria (K-02, K-05, K-08, K-09, K-11, K-15). The previous
    review is `02-openscad-modeling-parts-slice-1.md` (P1 to P20).
- Verdict: **approved with corrections**: no blocking finding (two are
  lowered from blocking, with the reason given), eight major and seven
  minor.
  - **What passes.**
    - Every file passes the `--hardwarnings` gate, libraries included.
    - All 30 breaking runs in the part, assembly and BOM headers stop with
      their stated ERROR. So do the five side-view runs, three side-view
      runs of my own and the new drive-train run.
    - My hand calculations reproduce every CHECK value.
    - Of the twenty earlier findings, eleven are resolved, seven partly,
      and P11 is deferred, as the deliverable says openly.
    - The side view is readable again. The parts share one colour file.
      The parts render from a clean `build/`.
  - **Major: the stiffness checks.**
    - The short leg's bending is computed with a wrong support model. With
      it corrected, the lug's steel sags 0.058 mm, over its 0.05 mm share
      (the check prints 0.045). The side frame's tab give leaves this term
      out, and the plate's lever too (N1).
    - The side view's tilt check passes on the budget shares. The models'
      own figures, the wall left out, already give a front drop of about
      4.6 mm against 4.1 mm. The open plywood figures use the rail load
      alone. The combined top-transfer load is about a fifth of that
      moment at the back lug's root, which matters for the corner test
      (N2).
  - **Major: geometry.**
    - The root-fillet checks use the wrong condition. In fact the lug's
      fillet presses 0.40 mm into the wall and the bracket's 0.15 mm into
      the plate. Neither fillet is drawn (N3).
    - The lead-in chamfers are drawn with 5.66 mm legs, not 4 mm (N4).
    - The side view counts the chamfered end of the lug as bearing length.
      At the hand-over only about 0.5 mm of flat lug lies on the rail
      (N5).
    - The rail bracket's floor screw does not fit its 9 mm foot. Its
      4 × 16 rail screw comes 5 mm out of the 8 mm rail, through the guard
      layer (N6).
  - **Major: records.** The tilt allowance (4 → 4.1 mm) and the mat move
    the tray and item heights. `mechanism.md` still gives 134.7 and
    125.7 mm (N7). Screw lengths and stock names are still typed in the
    BOM and the part files (N8).

## Checks run

All runs use the image `carousel-dev`, from the repository root. My
outputs are in `build/review/ps1r2/` (never committed).

1. **Gate.**
   - `openscad --hardwarnings -o build/review/ps1r2/<name>.echo` for the
     five parts, `tray-side-3d.scad`, `bill-of-materials.scad`,
     `side-view-2d.scad`, `drive-train-2d.scad` and
     `side-strip-plan-2d.scad`, and for the three libraries.
   - Every run exits 0. No `WARNING` and no `ERROR` appear in the output
     or in the `.echo` files. The libraries print nothing.
2. **Check logs.** All CHECK lines end in "ok":
   - `lug.scad`, 8 checks:
     - long leg 96.4 ≤ 100 mm and floor gap 3 mm;
     - stresses: on its pin 18.30, on the rail with the fork's push 40.22,
       at the groove 16.59 and at the chamfers 8.84 N/mm²;
     - fillet clearance 0.81 mm;
     - steel sag 0.0272 + 0.0182 = 0.0454 ≤ 0.05 mm;
     - bearing: band 2.89, head 4.64 and screws 1.94 ≤ 5 N/mm².
     INFO: with the root give, 0.089 mm; the wall would add 0.638 mm.
   - `frame-bracket.scad`, 2 checks:
     - fill 3 against 3 mm and fillet clearance 0.45 mm;
     - window edge 0.69 N/mm².
   - `side-frame.scad`, 3 checks:
     - windows clear of the runner and the tab;
     - window edge 1.22 N/mm²;
     - tab give 0.05 + 0.0138 = 0.0638 ≤ 0.08 mm.
     INFO: the root adds 0.028 mm, to 0.092 mm.
   - `top-lug-rail.scad`, 3 checks:
     - screws 8.27 and 5 ≥ 4 mm;
     - 145.6 ≤ 156.7 N/mm²;
     - sag 0.0723 ≤ 0.08 mm.
     INFO: flat bar 0.101 mm against 0.02 mm.
   - `runner-rail.scad`, 3 checks:
     - board 8 within 6.5 and 9.5 mm;
     - bearing 0.27 ≤ 4 N/mm²;
     - brackets: foot 17 ≤ 17.5 mm, 9.75 mm from the shaft brackets, and
       158 ≤ 188.45 mm in height.
   - `tray-side-3d.scad`: stack 108.3 ≤ 109 mm.
   - `bill-of-materials.scad`: 16 rows, no glue, screw sizes
     [M8, M4, wood 4], and processes [CNC router, laser].
   - Side view: 31 checks.
     - The lip and runner margins are 0.2726 ≥ 0.25 mm.
     - The tilt is 4.055 ≤ 4.1 mm, with a tray gap of 25.72 mm.
     - The wall above the slots is 6 ≥ 6 mm.
   - Plan view: K-02 at 24.45 %, items 124.6 mm.
   - `scripts/bom.sh` writes `build/bom.md` with 16 rows.
3. **Breaking runs.**
   - All header runs, repeated:
     - lug 10, frame bracket 4, side frame 4, top lug rail 4, runner
       rail 5;
     - tray side 1 and BOM 2;
     - side view `runner_thickness=3`, `hold_down_gap=0.5`,
       `runner_rail_drop=0.5`, `tilt_allowance=1` and
       `top_support_sag=0.3`;
     - drive train `uhmw_friction=0.2` (17.07 N).
     Each stops with its stated ERROR. Note that `lug_lead_in=12` fires on
     the depth limit, not on the stress.
   - My own side-view runs:
     - `frame_fit_play=0.08`: the runner margin fires.
     - `tab_give=0.17`: the tilt fires at 4.113 mm, so 0.02 mm of tab give
       is left.
     - `wall_above_slot_min=60`: fires only through the cap at the tray
       height (N10).
4. **Renders.** `rm -rf build/parts`, then `scripts/render-parts.sh` in the
   image: it makes the folder and writes six PNGs and two DXFs. I looked
   at each:
   - **`lug.png`:** the angle with its groove and its underside chamfers.
     No root fillet is visible. The screws z-fight with the transparent
     wall.
   - **`frame-bracket.png`:** the sawn L with two tapped holes, and no
     root fillet.
   - **`side-frame.png`:** the plate, the boss at the front window, the
     windows with the lugs and brackets, and the screw holes.
   - **`top-lug-rail.png` and `runner-rail.png`:** thin strips in a wide
     image. The tapped holes and the screws are not visible (N11).
   - **`tray-side-3d.png`:** the whole tray side, no longer cropped, but
     with no legend (N11).
   - **Side view, `cycle=0`, `phase=0.75`, with a zoom:** the plate is now
     an outline, and the tray colours and the strands show (P13
     resolved). The legend matches.
5. **Probes.**
   - `probe-lug.scad`:
     - The section at u = 80 mm has chamfer vertices 5.657 mm from the
       corner along both faces (N4).
     - The u-w section at mid-length has a sharp inner corner at (0, 0).
       The drawn fillet lies inside the long leg (N3).
   - `clash.scad`: I intersected the lugs, the plate, the brackets and the
     wall as `tray-side-3d.scad` places them. Every intersection has zero
     volume (faces only), which is right for sharp corners.
6. **My own calculation** (EI of the 36.8 × 8 mm section =
   210000 × 1570.1 = 3.297e8 N·mm²):
   - **Loads.** Rail 186.19 N per back lug and lip 127.33 N per side.
     The groove takes 1.528 × 127.33 = 194.6 N down, and the front lug is
     pushed up by 67.3 N.
   - **Lug.**
     - Cantilever: 186.19 × 52.5³ / (3 EI) = 0.0272 mm.
     - Short leg as the model has it: M·35/(3 EI) × 52.5 = 0.0182 mm.
     - Short leg on its real supports (near screw at 12 mm, band at
       35 mm): M (12 + 23/3) / EI × 52.5 = 0.0306 mm, with M = 9775 N·mm.
     - Root give: 425 N on 36.8 × 6 mm, at 900 N/mm² across the plies:
       0.0192 mm at the band, × 52.5/23 = 0.0439 mm.
     - Head bearing: 637.5 / (π/4 × (16² − 9²)) = 4.64 N/mm².
   - **Top lug rail.** 1.5 × 186.19 × 75.07 / 4 / 36 = 145.6 N/mm², and
     186.19 × 75.07³ / (48 × 210000 × 108) = 0.0723 mm.
   - **Tilt.** Front drop = (1.05 + 0.15) × 162/56 + 0.15 × 218/56 =
     4.055 mm. Each 0.1 mm of support sag adds 0.389 mm, each 0.1 mm of tab
     give 0.289 mm.
   - **Fillets.**
     - Lug, slot chamfer c = 5 mm, play 0.5 mm, r = 8 mm: where the chamfer
       meets the face (0.5 + c = 5.5 mm under the corner), the arc stands
       8 − √(64 − 2.5²) = 0.40 mm out of the leg.
     - Bracket, c = 2.5 mm, r = 3.5 mm: 3.5 − √(12.25 − 1) = 0.15 mm.

## Status of the first review's findings

| ID | Status | Note |
| --- | --- | --- |
| P1 | partly | The chamfer is modelled and its section checked; P-01's process files it. But it is drawn 5.66 mm (N4), and the side view's bearing length still counts it (N5) |
| P2 | mostly | Clearances, kerf, density, modulus, screw spacing and lengths are now parameters. Left: a screw drop typed twice, H-05's length, the BOM's stock text (N8) |
| P3 | partly | (a) The short leg's bending is added, with a wrong formula (N1). (b) The plywood terms are INFO "OPEN", deferred to tray-support.md §3 and stated in ADR-0031 (proposed). (c) The coupled load case and the plate's lever are not addressed (N1, N2) |
| P4 | resolved, residue | The head bearing is checked (4.64 ≤ 5 with M8). The steel assert still cannot fire, and its label says 640 (N13) |
| P5 | resolved, residue | Wall bosses and a check. The check holds by construction (N10) |
| P6 | partly | Radii are parameters and the reliefs are in the processes, but the clearance formula is wrong, the fillets are not drawn and there is no clash CHECK (N3) |
| P7 | mostly | The brackets clear the shaft brackets and stay in their layers, and P-06 is cut from H-03. The screws are not drawn and do not fit (N6) |
| P8 | resolved | The fit play is counted in both margins (0.273 mm). The plays and the tilt allowance moved to make it pass, unreported (N7) |
| P9 | resolved | Both checks can now fail |
| P10 | partly | The sums are asserted. The standoffs are 0.10 mm against 0.02 mm, stated in ADR-0033 (N2) |
| P11 | deferred | No check yet. Stated in R-32 and in parts.md's open points (N9) |
| P12 | resolved | Three screw sizes, and K-08, K-09 and K-15 checked in the BOM |
| P13 | resolved | The plate is drawn as an outline |
| P14 | resolved | One label is left (N13) |
| P15 | resolved | New stale figures (N7) |
| P16 | resolved | One gap is left (N14) |
| P17 | resolved | New unused items (N12) |
| P18 | mostly | Render script, n = 1 guard and side-view run. No legend in the assembly (N11) |
| P19 | resolved | `colours.scad`. Residue (N12) |
| P20 | partly | Window end play 1 mm and rail screws from below. The bracket stock tolerance is not addressed (N15) |

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| N1 | M3, B2 (a check passes on a wrong formula), P3 | major | `lug.scad:127-129`; `side-frame.scad:57-67` | **The short leg's bending is computed on the wrong supports, and the side frame leaves it out.** <br>**Lug.** `leg_slope = F·u_rail·band_centre / (3EI)` treats the leg as a beam pinned at the corner and at the band, 35 mm apart. The corner is not held: the slot leaves 0.5 mm of play. The supports are the near screw (12 mm down) and the band (35 mm). Over the 12 mm overhang the moment M = 9775 N·mm is constant, so the corner turns by M (a + L/3)/EI = M (12 + 7.67)/EI. That gives 0.0306 mm at the rail, against the model's 0.0182. The steel then sags 0.0272 + 0.0306 = **0.058 mm**, over its 0.05 mm share, while the check prints 0.0454 "ok". `tray-support.md` §3 itself gives "about 0.03 mm for the short leg's own bending". <br>**Side frame.** `tab_give_frame = give_bend + frame_fit_play` has the cantilever but not the short leg, which `lug.scad` counts. It also has no lever: the plate pivots on the back groove, the front lug is pushed up by 67 N, and the tab's contact is 56 mm behind the back lug. The frame hangs in its grooves, so under the lip the play opens at the front window only, which gives 0.05 × 56/106 = 0.026 mm at the tab, not 0.05. Corrected: δb = 0.0138 + 0.0198 = 0.0336 mm and δf = 0.0116 mm. The tab moves 0.0336 + (0.0336 + 0.0116) × 56/106 + 0.026 = **0.084 mm**, against the 0.08 share. | Use M·(lug_screw_near + lever/3)/EI in `lug.scad`. Compute the tab give in `side-frame.scad` with the same short-leg term, both lugs and the plate's lever, and the play at the front window only. Then re-split the shares or stiffen the steel (a thicker short leg, or the near screw higher). Correct ADR-0031's "0.045 mm" and "0.064 mm". |
| N2 | M3, M6, P3(c), P10 | major (open items stated in ADR-0031 and ADR-0033; the combined view is not) | `side-view-2d.scad:435-454` against the INFO lines of `lug.scad`, `side-frame.scad` and `top-lug-rail.scad` | **The tilt check rests on budget shares that the models' own figures exceed. The open figures use a load case that overstates the root moment about five times.** <br>(a) **Budget against figures.** The side view takes 0.15 mm of support sag and 0.15 mm of tab give. The parts compute, the wall's bending left out: <br>- Support sag: lug steel 0.058 (N1), lug root 0.044, rail 0.072 and flat-bar standoff 0.101. That makes 0.275 mm, or +0.125 mm. <br>- Tab give: 0.084 (N1) and root 0.028, plus the lip's 0.07. That makes 0.182 mm, or +0.032 mm. <br>The front drop becomes 4.055 + 0.125 × 3.89 + 0.032 × 2.89 ≈ **4.64 mm**, over the 4.1 mm allowance. The tilt check has 0.045 mm in hand, and `tab_give=0.17` already fails it. With the INFO wall estimate (0.638 mm) the drop is about 7.1 mm, and the tray gap about 22.6 mm, under K-05. <br>(b) **Load case.** The INFO lines and tray-support.md §3 take the rail load alone at the back lug's root (9775 N·mm). The plate has no other support, so at the top transfer the lip always pushes the tab down at the same time. The back lug's groove then takes 194.6 N down at 41.25 mm, and the root moment falls to 9775 − 8027 ≈ **1750 N·mm**, about 18 %. On that moment the wall's bending and the root's give scale to about 0.11 and 0.008 mm, while the front lug's root (67 N up) takes about 2800 N·mm. This was P3(c). It cuts both ways: it may remove most of the "wall" problem, but only a tilt computed from the combined loads shows it. <br>(c) **At rest.** The runner margin (0.273 mm) leaves out the lugs' static sag. The front lug under 56.7 N gives about 0.05 mm of steel and 0.035 mm of root give, which takes the margin under 0.25 mm. | Replace the shares in the tilt check with the parts' computed gives, or assert in each part model that the sum of its computed figures stays within the share the side view uses. Do P3's single tilt calculation with the rail, lip and fork loads together, and run the corner test of tray-support.md §3 under the combined moment, not the rail-alone one. Add the lugs' static sag to the runner margin. Keep the wall term as INFO until the test. |
| N3 | M3, B4 (ADR-0031 "so the short leg bears flat on the wall"), P6 | major | `lug.scad:115-117, 202-206`; `frame-bracket.scad:39`; `tray-side-3d.scad` | **The fillet clearance checks use the wrong condition, and neither fillet is drawn.** <br>**Condition.** `fillet_clear = c + play − r(2 − √2)` asks only that the chamfer clear the arc's mid-point on the diagonal. But the fillet runs tangent down the face for its whole radius. Where the chamfer meets the face, the arc still stands 8 − √(64 − 2.5²) = **0.40 mm** out of the lug's short leg (c = 5, play 0.5, r = 8). The bracket stands **0.15 mm** out (c = 2.5, r = 3.5), three times its 0.05 mm fit play. No contact needs c + play ≥ r: 7.5 mm at the slot and 3.5 mm at the window. A 7.5 mm slot chamfer reaches 8 mm down the face and meets the near screw's 9 mm clearance hole, whose top is at 7.5 mm. Moving that screw down shortens the lever and breaks the head-bearing check: at 14 mm, about 5.1 N/mm². <br>**Drawing.** The lug's "root fillet" is unioned at u 0–8, w 0–8, inside the long leg, so it adds nothing; the section probe shows a sharp corner. The bracket has no fillet. Neither the slot chamfer nor the window chamfer is drawn, and there is no intersection CHECK (P6). | Use the condition c + play ≥ r, or a radius relief (a round file of radius ≥ r), or accept the crush and say so: 0.4 mm of plywood face, and 0.15 mm at the bracket, counted in the fit play. Draw the fillets in the concave quadrant (u > 0, w < 0 for the lug; u < 0, w < −3 for the bracket), draw both reliefs in `tray-side-3d.scad`, and make the intersections a CHECK. Correct ADR-0031's wording. |
| N4 | B4 (ADR-0028's 4 mm lead-in), M4 | major (lowered from blocking: no check or decision uses the drawn geometry; the cut list and the checks use 4 mm) | `lug.scad:209-210` | **The lead-in chamfers are drawn 5.66 mm, not 4 mm.** A cube 2a × 2a centred on the edge and turned 45° cuts a triangle with legs a√2. The probe section at u = 80 mm has vertices 5.657 mm from the corner, so 71 % of the 8 mm lug's thickness is chamfered at each end. The render shown to the maintainer does not match the cut list or the checks. | Cut with a cube of side `lug_lead_in * sqrt(2)`, centred on the edge, or with a `linear_extrude` of the triangle. Drop the stray `/ 1`. |
| N5 | M3 (ADR-0028 bearing), P1 | major | `side-view-2d.scad:323-331` (`lug_on_rail`, `lug_on_pin`); `rail_support_min` | **The back lug's bearing length counts its chamfered end.** `lug_on_rail` measures the overlap of the full 36.8 mm lug with the rail, and `lug_on_pin` the distance from the pin to the lug's end. At the hand-over the check prints 5.51 ≥ 5 mm. Leading underside chamfers of 4 mm and the rail's 1 mm end chamfer leave about **0.5 mm** of flat lug on the rail, or 1.5 mm from the pin to the chamfer. With the chamfer as drawn (N4) the lug would ride on its slope. P1 asked to use the unchamfered length wherever a check crosses it. | Subtract `lug_lead_in`, and for the rail its end chamfer (a parameter), in both functions. Then restore the 5 mm by moving the rail end or the post, or accept a smaller named minimum with a reason. |
| N6 | M3 (collisions, fit), P7 | major | `runner-rail.scad:77-87`; BOM H-08 and H-09 | **The rail bracket's screws do not fit.** <br>**Floor screw.** The foot is sawn to 9 mm, so 6 mm stands free of the upright. The Ø5 hole is centred 3 mm from the upright, leaving 0.5 mm to each edge. A countersunk head of about Ø8 for a 4 mm wood screw spans 2 to 10 mm: past the foot's edge, into the upright and into its 3.5 mm root fillet. <br>**Rail screw.** The H-08 4 × 16 goes through the 3 mm upright and comes 16 − 3 − 8 = **5 mm** out of the 8 mm rail's guard-side face. That is through the 2 mm clearance and the 2 mm guard layer, and 1 mm into the gap. <br>**Not checked.** Neither screw is drawn or checked. <br>**H-09.** M4 × 16 through the 10 mm post stands 6 mm proud, into a 5 mm blind hole. No standard ISO 10642 length (12 or 16) fits without a counterbore (next slice). | Draw the screws and check their length against the parts they join and the layers they enter. Use a shorter rail screw, for example 4 × 10, still the same size for K-08. Move the floor hole or turn the bracket, or fix the rail from under the carcass bottom (P7's alternative). Size the post's screw with the post, and split H-09's quantity by length. |
| N7 | M6, M1 (derived values against mechanism.md) | major | `parameters.scad:79-80, 96, 275`; `docs/02-design/mechanism.md:25`; `tray-support.md:62, 68`; R-29 | **Moved framing figures are not reported.** The lip play and the runner drop went from 1 to 1.05 mm, and to fit them `tilt_allowance` went from 4 to 4.1 mm. That makes the tray 134.6 mm high instead of 134.7. With the mat (ADR-0032), the items are 124.6 mm instead of 125.7. <br>- `mechanism.md` still gives 125.7 and 134.7 mm and "4 mm kept for the tilt". <br>- `tray-support.md` quotes 125.7. <br>- R-29 gives a tilt of 1.3°, while the side view now gives 1.38°. <br>- Neither the CHANGELOG nor ADR-0031 mentions the 4.1 mm. <br>Item height is a framing figure (skill §6). | Update the mechanism table (tray 134.6, items 124.6, tilt 4.1 mm, K-02 24.4 %), tray-support.md and R-29. Record the 4.1 mm where the tilt allowance is decided (ADR-0028's figure, or ADR-0031's consequences), and report it to the maintainer as a Q-04 value. |
| N8 | B5, SC-27, SC-31, P2 | major (lowered from blocking: no check consumes these literals today, so no decision rests on them yet) | `lug.scad:134, 226`; `frame-bracket.scad:35, 75`; `side-frame.scad:43`; `top-lug-rail.scad:83`; `runner-rail.scad:83`; `bill-of-materials.scad:48-63` | **Hardware dimensions are still typed.** <br>- **H-05.** Its length, 16 mm, is a literal in `lug.scad`'s drawing and in the BOM text, with no parameter and no check of thread engagement. With S4's 12 mm walls (tray-support.md), an M8 × 16 would keep 4 mm in the leg, silently. <br>- **BOM text.** It types "M4 x 10" although `frame_screw_length` exists, and "L 100 x 50 x 8", "L 20 x 20 x 3", "4 x 16" and "1 mm" although `lug_angle_*`, `frame_bracket_*`, `wood_screw` and `mat_thickness` exist. The breaking run `frame_screw=3` changes the size column but not the item's name. <br>- **Screw drop.** `screw_w` and `screw_drop` derive it twice, each with a literal `+ 1`. <br>- **Other literals.** The 0.85 tap-drill ratio appears in two files. The 100 mm strip of `sag_wall_estimate` is an estimate typed in a part file. | Add `lug_screw_length` and a check of its thread in the leg against `tray_wall`. Build the BOM names with `str()` from the parameters. Put `frame_screw_drop`, `tap_drill_ratio` and `wall_strip_width` (estimate) in `parameters.scad`. |
| N9 | M3 (R-01, R-32, SC-14), P11 | minor (lowered from major: R-32 and parts.md state it openly) | `parameters.scad:358-359` | **Tipping is still unchecked.** Nothing asserts 0 ≤ `lug_share` ≤ 1 for the extreme load positions. The side-view checks that R-32 lists (the tab reaching the lip and the runner its rail within the tilt allowance, both ways) do not exist yet. | Add them in the slice that R-32 names, or as INFO now with the margins of R-32 (45.4 mm and 172.6 mm). |
| N10 | M3 ("a check must be able to fail"), M5 | minor | `kinematics.scad:197-200`; `side-view-2d.scad:502-509` | **The wall-above-slot check holds by construction.** The boss's height is built from `wall_above_slot_min`, so the margin equals the limit, as the log shows (6 ≥ 6). It fails only when the boss reaches the tray height (my run with 60 mm). The header gives no breaking run for it. | Check the boss against what it can meet instead: the tray height with a named margin, and the slope near the front at the front top place. Or say in the header that it guards the construction, and record a breaking run. |
| N11 | M4, P18 | minor | `tray-side-3d.scad`; `scripts/render-parts.sh:27-28`; `runner-rail.scad` | **Renders.** The assembly has no legend, which P18 asked for, so the guard, wall, frame and bracket colours are not named. The two rail renders are 1400 × 500 orthographic strips in which the tapped holes, brackets and screws are barely visible. The runner rail's screws are not drawn. | Add a legend, or a text panel, to the assembly. Render the rails with an oblique camera, or with a section showing the holes. Draw the screws (N6). |
| N12 | m1, m2 | minor | `parameters.scad:141, 158`; `lug.scad:193-195`; `top-lug-rail.scad:88`; `side-view-2d.scad:469-470` | **Leftovers.** <br>- `steel_shear_modulus` and `screw_small_head` are unused. <br>- `lug.scad` defines its own `colour_lug`, `colour_wall` and `colour_screw` instead of including `colours.scad`; the values are the same. <br>- The standoffs' colour is a literal. <br>- The side view's sliding-force INFO still prints a single "friction 0.15". | Remove or use the two parameters. Include `colours.scad` in `lug.scad`. Name the context colour. Print both friction values. |
| N13 | M1, P4 residue | minor | `parameters.scad:163-164`; `lug.scad:114, 176`; `side-frame.scad:96` | **Values against their sources.** <br>- `screw_proof_stress = 640` is labelled "ISO 898-1, class 8.8 proof stress". 640 N/mm² is the least yield; the proof stress Sp is 580. <br>- The near-screw steel assert (637 N against 14 kN) still cannot fire. <br>- `screw_clearance = 0.5` is applied per side, so the M4 holes of the side frame are Ø5, against the comment's ISO 273 medium 4.5 mm. | Correct the label and the value, or drop the assert. Give the clearance hole per size (4.5 and 9 mm, ISO 273 medium). |
| N14 | M5, project-conventions M8 | minor | `parameters.scad:40`; `bill-of-materials.scad:15` | **IDs.** <br>- `mat_thickness` cites H-10 for the silicone mat. H-10 is the UHMW-PE sheet; the mat is H-12 (BOM, parts.md). <br>- The BOM header leaves out SC-20, which its K-09 check prints. | Cite H-12 and add SC-20. |
| N15 | outside the checklist (fabrication, R-12), P20 residue | minor | P-02 process in `parts.md`; `frame-bracket.scad:53` | **The bracket's push fit depends on the stock thickness.** P-02 is "filed to a push fit". That works only when the angle is at least 3 mm thick. Hot-rolled L 20 × 20 × 3 may come thinner: EN 10056-2 allows about ±0.5 mm on the thickness (to confirm). A thin bracket then leaves the window loose, beyond the 0.05 mm of `frame_fit_play`. | Measure the bracket stock first and saw the groove to suit (P20), or give the fit a shim. Say so in P-01's or P-02's process. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All 13 files: no warning, no ERROR |
| B2 | pass | Every claimed check runs, passes and is listed. Remarks: N1, N3 and N5 are checks that pass on an incomplete or wrong formula |
| B3 | pass | All 30 header runs, 5 side-view runs and 1 drive-train run repeated, plus 3 of my own |
| B4 | fail, lowered (N4); remarks N3 | The drawn chamfer does not match ADR-0028's 4 mm. The fillet reliefs do not give the flat bearing ADR-0031 states |
| B5 | fail, lowered (N8) | Screw length, stock text and a duplicated screw drop |
| M1 | N7, N13 | The other new parameters cite a standard, an S-xx or an ADR, or say "estimate" |
| M2 | pass | The parts are static. The side view's sampling is unchanged. The wall check samples each slot's ends and middle, which covers its boss |
| M3 | N1, N2, N3, N5, N6, N9, N10 | |
| M4 | N4, N11 | The side view is readable (P13) |
| M5 | pass | Every header cites P-xx, SC-xx, ADRs, risks and the render command. Nits: N10, N14 |
| M6 | N2, N7 | |
| m1 | N12 | One kind-of-part palette in `colours.scad` |
| m2 | N12 | |
| m3 | pass | `scripts/render-parts.sh` runs from an empty `build/parts`, and `scripts/bom.sh` from a clean state |

## Notes outside the checklist

- **S-88 is in the wrong table.** `docs/00-framing/risks.md:50` adds it as
  a row of the risk register, between R-33 and R-34, not in the sources
  table.
- **The runner rail's expansion.** UHMW-PE expands about 1.5 to
  2 × 10⁻⁴ per K. Between the end brackets, 368 mm apart, a 10 K change
  moves it about 0.6 to 0.7 mm. Screwed at three points, a strip on edge
  will bow sideways or lift. Slotted holes, or one fixed bracket and two
  sliding ones, would avoid it. This is for the `fabrication` skill.
- **The frame's fit play in the lip margin is conservative.** The frame
  hangs in its grooves at rest, so the play does not lower the tab under
  the lip; it acts at the front window under load (N1). Keeping it in the
  margin is harmless.
- **tray-support.md §3 is stale.** It still gives 182 N, 9555 N·mm and a
  steel total of 0.08 mm, while the model gives 186 N, 9775 N·mm and
  0.045 mm (0.058 mm with N1).
- **K-08's tool count is a typed list.** It cannot fail, and it reads
  "building" as assembly only. Making the parts needs a metal saw, a file,
  a drill press, M4 and M8 taps and a countersink, which ADR-0031 and Q-05
  record against C-03. The framing should say which reading K-08 means.
- **The tray's sideways location is still undefined**, as the first
  review noted. The plate and the brackets assume a centred tray.

## Producer's corrections

| ID | Correction |
| --- | --- |
| N1 | The short leg's turn is now taken as the root moment over the leg's lever (`lug_turn`, with the screw and band geometry), and the plywood's give at the root is a separate term (`lug_root_give`). The side frame computes the tab give from both lugs (steel and root), the play at the front window only, and the frame's lever between the lugs. |
| N2 | One combined load case at the top transfer: the rail pushes the back lug up while the frame, held down by the lip, presses its groove down (203 N) and pulls the front lug up (70 N). The root moment falls from 10 320 to about 1930 N·mm. The lug's sag (0.023 mm) is now within a 0.03 mm share, the tab give (0.013 mm) within 0.08 mm; the lug's rest sag counts in the runner margin. The wall's out-of-plane bending (0.13 mm) and the flat-bar standoff (0.11 against 0.04 mm) stay open, reported as INFO, for the stiffness study. |
| N3 | Conditions corrected: the slot chamfer plus a 0.6 mm relief routed in the wall take the lug's root fillet (protrusion 0.40 mm against the relief and the 0.5 mm play), and the frame window's chamfer is raised to 4 mm, at least the bracket's fillet radius. Both fillets are drawn. |
| N4 | The lead-in chamfers are drawn as extruded triangles of 4 mm legs. |
| N5 | `lug_on_rail` and `lug_on_pin` subtract the lead-in and the rail-end chamfer. The bearing is 2.51 mm; `rail_support_min` was lowered from 5 to 2.5 mm with its reason in `parameters.scad` (more than the fork play; a choice to confirm on the mock-up). |
| N6 | The rail brackets are gone. The runner rail stands in the groove of a 12 mm plywood base (P-06), screwed to the carcass bottom through the groove's floor (H-08 4 × 20, 13 mm into the 18 mm board, checked), with a stop screw at the front; H-09 is M4 × 8 for the flat bar only. |
| N7 | mechanism.md (item height 124.6 mm, tray 134.6 mm, tilt 4.1 mm, lip 1.05 mm, runner drop 1.2 mm, loads and drops), tray-support.md (§3 update, 124.6 mm), the ADR-0028 note and R-29 (about 1.4°) are updated. |
| N8 | Screw and stock names are built with `str()` from the parameters, in the bill of materials and the part models' cut lists. |
| N9 | The side view prints the lug shares at the extreme load positions as an INFO line (R-32); tipping stays open for the stiffness study. |
| N10 | The check's comment says it guards the boss's construction; a breaking run (`wall_above_slot_min=60`) shows it fails when the boss passes the tray height. |
| N11 | The tray-side assembly has a legend; the rail renders are oblique, and the runner rail has a close-up of its end (`runner-rail-end.png`). |
| N12 | Unused parameters removed; the models include `colours.scad`; the frame bracket's header wording updated. |
| N13 | `screw_proof_stress` removed with the near-screw assert it fed; clearance holes follow ISO 273 medium (4.5 and 9 mm); tapped holes use tap drills (3.3 and 6.8 mm). |
| N14 | `mat_thickness` cites H-12; the BOM header cites SC-20. |
| N15 | The bracket's cut list asks to measure the stock first and saw the lug's groove to suit (R-12). |

Further changes made with these: the tray mass is 3 kg (with its breakdown in `parameters.scad`); the transfer stage is 1:2 (ADR-0033), giving 12.5 N against 17 N for the transfers and K-01 64.2 s; the runner drop is 1.2 mm so that the runner margin (0.29 mm) also covers the lugs' rest sag and the strip's growth. Every model passes `--hardwarnings`, and every breaking run in the headers stops with an error.
