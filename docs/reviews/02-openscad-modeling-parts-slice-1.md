# Review: part models of slice 1, lugs, side frames and transfer rails (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where the checklist refers to it)
- Inputs: the uncommitted changes on top of 4be2379.
  - New part models: `cad/parts/lug.scad` (P-01), `frame-bracket.scad`
    (P-02), `top-lug-rail.scad` (P-03), `runner-rail.scad` (P-04) and
    `side-frame.scad` (P-05).
  - New assemblies: `cad/assemblies/tray-side-3d.scad` and
    `bill-of-materials.scad`, with `scripts/bom.sh`.
  - Changed: `cad/lib/parameters.scad` (parts and materials,
    `a2_layers_from_tray`, `lug_share`, `lug_rest_load`),
    `cad/lib/kinematics.scad` (plate outline, windows, bosses, body band),
    `side-strip-plan-2d.scad` (A2 stack from the parameters) and
    `side-view-2d.scad` (draws the plate and checks its body band).
  - Read against ADR-0031 and `docs/02-design/parts.md` (for
    traceability only), ADR-0026, ADR-0028, ADR-0029 and ADR-0030, K-04,
    K-06, K-08, K-11 and K-15, the reference fablab table, R-12 and R-31,
    S-23 and S-83 to S-85, and the scenarios in `features/`.
- Verdict: **changes required**: two blocking findings, eleven major and
  seven minor.
  - **What passes.** Every file passes the `--hardwarnings` gate. All 18
    breaking runs in the headers stop with the stated ERROR, and so do two
    side-view runs I added. The parts and the plan view use the same layer
    positions, and the window, groove and bracket fit is exact (touching
    faces only, no overlap). My own calculation reproduces every figure
    that ADR-0031 quotes.
  - **Blocking.** The lug model leaves out the 4 mm lead-in chamfer that
    ADR-0028 requires (P1). Fabrication clearances and material data are
    typed as literals in the part files, against B5 and SC-27 (P2).
  - **Major: the stiffness and strength checks are less sure than they
    read.**
    - The lug's sag and the tab give are worked out as two separate load
      cases. Both leave out the compliance that carries the lug's root
      couple: the short leg's bending, the tray wall's bending out of its
      plane, and the countersunk heads pressing into the plywood (P3).
    - The near-screw check cannot fire before the other checks. The part
      that limits, the countersunk head bearing in the plywood, is not
      checked, and under the model's own load case it bears 6.7 N/mm²
      against the 5 N/mm² allowed (P4).
  - **Major: geometry the model does not see.**
    - Only 0.8 to 1.6 mm of tray wall is left above the front lug's slot
      (P5).
    - The root fillets of the steel angles clash with the wall and with
      the plate (P6).
    - The runner rail's brackets reach the bottom shaft bracket and the
      path of the bottom transfer dogs (P7).
  - **Major: margins and budgets.**
    - The frame's fit play takes the lip margin below its limit, while the
      side-view check still prints "ok". Widening the lip play to recover
      it breaks the tilt allowance (P8).
    - Two checks cannot fail (P9).
    - The sag shares are not tied to their budget, and the standoffs' share
      looks out of reach (P10).
    - Nothing checks that a front-loaded tray stays on both pins at rest
      (P11).
    - This slice alone already needs four screw sizes, over the three of
      K-08 (P12).
    - In the side view the new plate hides the trays and the column-loop
      strands (P13).

## Checks run

All runs use the image `carousel-dev`, from the repository root. My
outputs are in `build/review/ps1/` (never committed). I also ran
`scripts/bom.sh`, which rewrote `build/bom.md` from the current model. The
copy it replaced was stale: it still held earlier alternatives for H-01
and H-03.

1. **Gate.** `openscad --hardwarnings -o build/review/ps1/<name>.echo` for
   the five parts, `tray-side-3d.scad`, `bill-of-materials.scad`,
   `parameters.scad`, `kinematics.scad`, `side-strip-plan-2d.scad` and
   `side-view-2d.scad`.
   - Every run exits 0. There is no `WARNING` and no `ERROR` in the output
     or in the `.echo` files.
2. **Check logs.** All CHECK lines end in "ok":
   - `lug.scad`, 6 checks:
     - long leg 96.4 ≤ 100 mm and floor gap 3 mm;
     - on its pin 18.30 N/mm²;
     - on the rail with the fork's push 39.10 N/mm²;
     - at the groove 16.59 N/mm²;
     - sag 0.0453 ≤ 0.05 mm;
     - bearing 1.44 and 2.53 ≤ 5 N/mm², near screw 531 ≤ 7718 N.
   - `frame-bracket.scad`, 2 checks:
     - fill 3 against 3 mm;
     - window edge on the bracket 0.69 N/mm².
   - `top-lug-rail.scad`, 3 checks:
     - bar and tape;
     - 142.3 ≤ 156.7 N/mm²;
     - sag 0.0707 ≤ 0.08 mm over a free span of 75.07 mm.
   - `runner-rail.scad`, 3 checks:
     - board 9 ≤ 9.5 mm;
     - bearing 0.27 N/mm²;
     - brackets 153 ≤ 208.5.
   - `side-frame.scad`, 3 checks:
     - windows clear of the runner and the tab;
     - window edge on the groove 1.18 N/mm²;
     - tab give 0.0753 ≤ 0.08 mm.

     INFO: the plate's boss rises 12.6 mm, the front lug is pulled up by
     65.1 N, and the plate weighs 0.107 kg.
   - `tray-side-3d.scad`: stack 108.3 ≤ 109 mm.
   - `bill-of-materials.scad`: 14 rows.
   - Side view: 31 CHECK lines. I diffed them against HEAD, rendered from
     `git show HEAD:` copies in `build/review/ps1/head/`. Only two lines
     differ: the flat-bar standoff (4 → 3.7 mm) and the renamed check of
     the plate's body band (7 ≥ 5 mm, the same value as HEAD's stems).
   - Plan view: the A2 strip goes from 83.8 to 83.3 mm and the tray from
     346.4 to 347.4 mm; the lug reach is 79.4 mm.
3. **Breaking runs.**
   - All 18 header runs, repeated. Each stops with its stated ERROR:
     - lug: `load_factor=8`, `sag_share_lug=0.02`, `plywood_bearing=1`,
       `lug_angle_long=90`, `lug_angle_short=60`, `lug_groove_depth=6.5`;
     - side frame: `frame_fit_play=0.2`, `plywood_bearing=1`,
       `laser_bed=[200,100]`;
     - frame bracket: `frame_bracket_thickness=2`,
       `frame_bracket_length=40`, `frame_screw=5`;
     - top lug rail: `rail_bar=5`, `sag_share_rail=0.05`, `load_factor=2`;
     - runner rail: `runner_rail_board=12`, `plywood_bearing=0.05`;
     - tray side: `frame_bracket_thickness=4`.
   - The side-view runs, mine and the header's:
     - `runner_thickness=3` (mine): the body-band check fires at 4 mm.
     - The header's `rail_posts=[...]`: still fires, at −10.175 mm.
   - My own runs on the parts:
     - `plywood_modulus=4000`: the sag check fires.
     - `tab_give_share_frame=0.07`: the tab-give check fires.
     - `frame_window_play=1.2`: the fill check fires.
     - `slide_tape=2` and `post_height=60` on `top-lug-rail.scad`: pass
       (P9).
     - `lug_lead_in=8` on `lug.scad`: passes, because the part ignores the
       parameter (P1).
     - `load_factor=13`: the pin-stress check fires first, with the near
       screw at 4.6 kN of its 7.7 kN (P4).
     - `runner_rail_brackets=1`: stops on a `WARNING` (nan in
       `translate`), not on a check (P18).
4. **Interference.** In `build/review/ps1/clash.scad` I intersected the
   parts as `tray-side-3d.scad` places them.
   - Lug with guard, plate with guard, and plate with wall: empty.
   - Lug with plate, plate with bracket, and lug with wall: zero-thickness
     faces only, at the groove bottom, the window edge and the wall's inner
     face.
   - With the sharp corners as drawn, the parts fit exactly. P6 is about
     the real corners.
5. **Probe** (`build/review/ps1/probe.scad`):
   - Wall above the front lug slot: 1.62 mm at the lug's front end, 33.2 mm
     at its middle.
   - Lowest dog tip of the bottom transfer loop: 7.90 mm above the carcass
     bottom. The loop spans x 28.7 to 425.3 mm.
   - Bottom shaft brackets: x 60.25–76.25 and 377.75–393.75 mm.
   - Combined centre of gravity: 59.83 mm from the front, with lug shares
     0.964 and 0.036. With the load against the front wall it is 25.7 mm,
     a share of 1.29.
6. **Renders** (header commands, output in `build/review/ps1/`). I looked
   at each:
   - `lug.png`: the angle with its groove, the wall slot and the screws.
     The corners are sharp and there is no lead-in chamfer.
   - `side-frame.png`: the plate with its windows, the front boss, the
     screw holes and the lugs. No legend, which is acceptable for one part.
   - `frame-bracket.png`: the sawn L.
   - `top-lug-rail.png`: the rail on its flat bar and post.
   - `runner-rail.png`: the board on the carcass bottom with three bracket
     legs; the horizontal legs and the screws are not drawn.
   - `tray-side-3d.png`: cropped at the top and the right, and no legend.
   - The DXFs of the side frame and the runner rail export without a
     warning.
   - Side view, `cycle=0`, `phase=0.75`, with zooms against HEAD
     (`sv-zoom.png`, `head-sv-zoom.png`): see P13.
   - `wall2d.png`: the front lug's slot breaks into the sloping edge (P5).
7. **My own calculation.** Hand formulas, checked against the logs:
   - **Loads.** Rail 364.0 N and lip 246.3 N (tray moving backwards), so
     182.0 N per back lug. Fork push 45.8 N per side. Rest 56.73 N, with a
     share of 0.9638.
   - **Layers, from the inner face of the tray wall.** Guard 34–36,
     plate 38–44.5, groove 37.9–44.6 and bracket legs 44.5–47.5. The rail
     contact is at 52.5, the fork at 67.95 and the pin at 84.4. The lug
     ends at 88.4.
   - **Lug section.** I = 1570 mm⁴ and W = 392.5 mm³; at the groove,
     W = 220.8 mm³. The formula F·u³/(3EI) gives 0.0266 mm; the root
     compression adds 0.0187 mm (0.00962 mm under the band over a lever
     of 27 mm). The total is 0.0453 mm.
   - **Top lug rail.** M = FL/4 gives 1.5 × 182 × 75.07 / 4 / 36 =
     142.3 N/mm², and FL³/(48EI) gives 0.0707 mm. A point load at
     mid-span on a simple span is conservative, since the lug spreads over
     36.8 mm.
   - **Side frame.** The lever share is 162 / 106 = 1.528. Window load
     282 N on 6.5 × 36.8 mm, or 1.18 N/mm². Tab give: 0.0134 + 0.0119 +
     0.05 = 0.0753 mm.
   - **Every figure** in ADR-0031 and `parts.md` matches the logs.
   - Further hand calculations are given in the findings: P3, P4, P6,
     P8, P10 and P11.

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| P1 | B4 (ADR-0028), M3 | blocking | `cad/parts/lug.scad` `module lug()` (line 143); P-01 process in `parts.md` | **The lug has no lead-in chamfer.** ADR-0028 (line 41) says that "the lugs need a 4 mm lead-in chamfer". The side view checks a lug arriving low at its pin against `lug_lead_in = 4` (3.34 mm used, `side-view-2d.scad:445`). P-01 neither draws the chamfer nor lists it in its process, and `-D lug_lead_in=8` passes `lug.scad` unchanged. A 4 × 4 mm chamfer on the leading undersides reduces the section if it runs across the whole width: I = 1436 mm⁴ instead of 1570 (−8.6 %) and W_top = 373 mm³ instead of 392 (stress +5 %, sag about +0.0025 mm, which leaves the sag at 0.048 of 0.05 mm). It also removes 4 mm of underside at each end of the lug, where the bracket and the pin bear. | Draw the chamfer in `lug()` from `lug_lead_in`, limited to the width where the lug meets pins and the rail (the pins layer, and the rail layer for the back lug). Add it to P-01's process ("file a 4 mm chamfer on both leading undersides at the outer end"). Use the chamfered section, or the unchamfered length, wherever the stress, sag and bearing checks and the bracket length check (`frame_bracket_length <= lug_length - 2`) cross it. |
| P2 | B5, SC-27, project-conventions §4 | blocking | `lug.scad:51` (`2 * 0.1` groove fit play), `lug.scad:89` (`20.1 * 640 * 0.6`), `lug.scad:94` and `side-frame.scad:62` (`plywood_modulus / 10`), `side-frame.scad:67` (density 680), `side-frame.scad:41` and `frame-bracket.scad:33` (screw spacing `±8`, typed twice), `frame-bracket.scad:34-35` (M4 length 10, sink 0.5), `runner-rail.scad:31-32` (H-07 size `[20, 15, 2]`, inset 30), `top-lug-rail.scad:44,66` (inset 10, hole 3.4), `bill-of-materials.scad:20` (`saw_kerf = 2`) | **Fabrication and material values are typed in the part files.** SC-27 asks that "every slot cut for those sheets is the real thickness plus the clearance set in the parameters"; the groove takes its clearance from a literal 0.1. The kerf is the convention's own example of a parameter, and the BOM types it. The two files that must agree on the bracket's screw spacing each type their own 8 mm, and the screw drop is derived twice (`side-frame.scad:40`, `frame-bracket.scad:32`). Changing one silently misaligns the holes. | Move each value into `parameters.scad` with its source or the word "estimate": `groove_fit_play`, `saw_kerf`, `frame_screw_spacing`, `frame_screw_drop`, `frame_screw_length`, M6 8.8 stress area and proof stress (ISO 898-1), `plywood_density` (S-23), `plywood_modulus_across` (estimate), H-07 dimensions, rail screw inset and M3 clearance hole. Derive the frame's holes and the bracket's tapped holes from the same two parameters. |
| P3 | M3, B2 ("root rotation included"), ADR-0028 stiffness requirements | major | `lug.scad:93-96`; `side-frame.scad:54-63` | **The sag and tab-give models leave out the compliance that carries the lug's root couple, and split one coupled system into two load cases.** <br>(a) **Short leg.** The couple (bearing band against near screw, lever 27 mm) bends the short leg itself. Between the corner and the screw the moment is M = 182 × 52.5 = 9555 N·mm. The end slope over the 27 mm to the band, ML/(3EI), comes to 2.9e-4 + 2.6e-4 = 5.5e-4 rad, or **+0.029 mm** at the rail (+64 %, 0.074 mm in all against the 0.05 share). <br>(b) **Tray wall.** The wall receives that couple as a pair of opposed forces 27 mm apart, outward at the band and inward under the countersunk head. Only the compression through its thickness is modelled (0.0096 mm). A strip estimate of the wall's bending out of its plane (9 mm plywood, E = 9000 N/mm², a cantilever from the floor joint, effective width 100 to 400 mm) gives **0.09 to 0.37 mm** at the rail for the back lug. The back wall, 56 mm away, stiffens this by an unknown factor. The countersunk heads pressing into the plywood (P4) add more. <br>(c) **The split.** The model applies the rail load alone (9555 N·mm at the root) for the sag, and the frame load alone for the tab give. In fact the lip load enters the same back lug at the groove: 188 N down at 41.25 mm by the plate's lever. That leaves 1792 to 4481 N·mm at the back lug's root, depending on how the plate shares it, while the front lug's root takes about 2684 N·mm. The tab-give formula also leaves out the plate's lever. The tab moves by δb + (δb + δf) × 56 / 106, so the front lug's pull and the 0.05 mm play count 1.5 times, or twice. Depending on which window holds the play, I get 0.07 to 0.15 mm, against 0.075 modelled. The split therefore does not reliably err on either side, and it does not compute what the side view needs, the tray's tilt. That tilt has 0.089 mm of front drop in hand, or 0.023 mm of extra support sag. | Replace the two share checks with one calculation of the tray's tilt at the top transfer. Model the lug roots as rotational springs: the short leg's bending, the wall's bending (from a plate estimate, marked as such), and the bearing under the band and the heads. Treat the plate as a rigid lever on the two windows. Apply the rail, lip and fork loads together, and compare the front drop with `tilt_allowance` in the same terms as `side-view-2d.scad:435`. Record the wall stiffness as an estimate and measure it on the mock-up (R-31). If it is too soft, carry the couple into the tray floor, for example by letting the short leg's toe bear on the floor or on a floor block, rather than into the free wall. |
| P4 | M3 (the check guards nothing) | major | `lug.scad:86-89,124` | **The near-screw check cannot fire, and the limiting bearing is not checked.** `bearing_force_max = 531 N` is compared with `screw_capacity = 7718 N`. At `load_factor=13` the pin-stress check fires first, with the screw at 4.6 kN, so the comparison can never stop a render. What limits is the M6 countersunk head pulled into the 9 mm plywood. ISO 10642 M6 has a head of about 12 mm, which bears on a projected annulus of π/4 (12² − 6.6²) = 78.9 mm². Under the model's load case, 531 / 78.9 = **6.7 N/mm²**, against `plywood_bearing = 5`. The head also sits in a countersink that takes 3.3 of the 9 mm. The physical cases are lower: 3.4 N/mm² at rest, and at most about 3.2 N/mm² at the top transfer with the plate's lever (P3c). Still, the model's own load case fails its own criterion. The "proof stress" of 640 N/mm² is also the 8.8 yield; ISO 898-1 gives a proof stress of 580 N/mm². | Replace the steel check with the head's bearing in the plywood, with the load cases of P3. If the criterion is not met, use a cup square or a steel strip under the heads (flush, if the K-05 gap allows) or a larger head. Correct the label to 580 N/mm². |
| P5 | M3, B4 (ADR-0026, ADR-0031: the lug "passes through a slot in the tray side wall") | major | `tray-side-3d.scad:42-43`; `lug.scad:159`; `side-view-2d.scad:491` | **The front lug's slot nearly breaks out of the sloping edge of the tray wall.** At the front end of the front lug the wall stands 1.62 mm above the slot (probe). At the slot's front corner, 0.5 mm further forward, it is about 0.8 mm (slope 1.72 mm/mm). `wall2d.png` shows the corner of the slot on the edge. The side-view check "lugs stand on the tray side walls" only asks for a margin ≥ 0 (2.12 mm, slot play not counted). `frame_edge_min` protects the plate's window, which gets its 12.6 mm boss, but not the tray wall. A sliver under 1 mm of 9 mm plywood will break off, and the slot then becomes an open notch at the top of the wall. | Add a check: the wall above each lug slot, slot play included, is at least a named edge minimum (for example `frame_edge_min`). Fix the geometry, for example by moving the front lug back or down (`a2_lug_front_x` and `a2_lug_low` are estimates), by starting the slope later, or by giving the wall a local boss like the plate's, checked against the gap and the forks. |
| P6 | B4, M3 (fit) | major | `lug.scad` `lug()`, `frame-bracket.scad` `frame_bracket()`, `tray-side-3d.scad` | **The root fillets of the hot-rolled angles are not modelled, and they clash.** In the EN 10056-1 tables an L 100 × 50 × 8 has a root radius of about 8 mm and a toe radius of about 4 mm; an L 20 × 20 × 3 has about 3.5 mm and 2 mm. To confirm against S-83. <br>**Lug.** Its inner corner sits exactly on the wall's inner face at the slot's lower edge. With the slot 0.5 mm below the lug, the fillet stops the short leg about 5 mm off the wall, unless the lower inner edge of the slot is relieved by a 45° chamfer of at least **4.2 mm**: c + 0.5 ≥ 16 − 8√2 = 4.69 mm. The toe radius rounds the lower 4 mm of the 10 mm bearing band, which leaves about 6 mm of bearing (2.4 N/mm² instead of 1.44) and a lever of about 25 mm instead of 27. <br>**Bracket.** Its inner corner sits on the plate's outer edge at the window's bottom, so the fillet needs a chamfer of about 1.5 mm there, or the bracket stands off the plate and the window fill no longer holds. None of this is drawn or in the processes. The clash check (item 4) passes only because the corners are sharp. | Add the root and toe radii (from H-01 and H-03, as parameters) to `lug()` and `frame_bracket()`. Draw and dimension the reliefs: the chamfer on the lower inner edge of the wall slot (from the tray-side model or the tray part to come), and the chamfer on the window's bottom outer edge in `side_frame_2d()`. Then make the clash check of `tray-side-3d.scad` a CHECK with intersection volumes. Recompute the bearing band and the lever with the toe radius. |
| P7 | M3 (collisions), B4 (layers) | major | `runner-rail.scad:31-51,62` | **The runner rail's brackets are checked against the lugs only.** <br>(a) **Collisions.** The brackets sit "on the rail layer's side of the board" at x = 76, 280 and 484 mm (each 66–86 mm wide). The bottom front transfer shaft has a bracket in that rail layer at x 60.25–76.25 mm, from the carcass bottom up, so it overlaps x 66–76 mm. The bottom transfer loop spans x 28.7–425.3 mm. Its return-strand dogs pass **7.9 mm** above the carcass bottom in the transfer layer. A 2 mm bracket leg on the floor with H-08 pan heads (about 2.5 mm) leaves about 3.4 mm, under the 5 mm `part_clearance`, if the floor leg points outboard as it must to clear the guard. <br>(b) **Not drawn.** The model draws only the vertical leg: no floor leg and no screw heads. <br>(c) **Width.** `runner_rail_board <= runner_width` (9 ≤ 9.5) ignores the 2 mm leg and the heads: 9 + 2 + 2.5 = 13.5 mm against 9.5 + 2 mm of clearance. <br>(d) **Size.** `bracket_size = [20, 15, 2]` makes the bracket 15 mm high, while H-07 is "20 × 15 × 20", meaning 20 mm legs, 15 wide. | Draw the whole bracket and its screws. Check them against `bracket_rects` and the envelope of the bottom transfer loop (dogs included), across the layers they cross. Move the brackets out of the loop's x range and away from the shaft brackets: for example, two brackets behind x 430 mm and one in front of the front shaft bracket. Or fix the board with screws from under the carcass bottom, or in a shallow groove, with no bracket at all. Correct the bracket's dimensions to H-07. |
| P8 | M3, M6 (B2: "ok" for a margin the deliverable says is not met) | major | `side-view-2d.scad:416-419`; `side-frame.scad:86`; R-31 | **The lip margin with the frame's fit play is under its limit, while the check prints "ok".** The side view checks a lip play over the worst pin error of 0.2726 ≥ 0.25 mm, without `frame_fit_play`. ADR-0031 and R-31 themselves say the frame's play brings it to about 0.22 mm (0.2726 − 0.05 = 0.2226). The side frame's INFO line prints no number. The obvious fix fails the tilt check: 0.05 mm more lip play makes the front drop (1.05 + 0.15) × 162/56 + 0.15 × 218/56 = **4.06 mm**, over the 4 mm `tilt_allowance` (3.91 now). R-31's mitigation, setting the lip's height at assembly, removes the lip's tolerance but not the pin error, so it does not recover the 0.03 mm either. | Put `frame_fit_play` into the lip-margin check, so that the model shows the real state. Then resolve it before committing. Options: make the frame's fit play zero by design (for example a bracket that clamps the plate up against the groove with its screws, or a wedge); reduce the worst pin error; or adjust `hold_down_margin_min` or `tilt_allowance` through the framing and ADR process. Until then, report the failed margin in mechanism.md as the skill asks (M6). |
| P9 | M3, B2 (checks that cannot fail) | major | `top-lug-rail.scad:48-50`; `side-frame.scad:72-74` | **Two checks are true by construction.** <br>**Top lug rail, check 1.** `rail[1][1] == rail_bar + slide_tape` holds because `rail_thickness` is defined as that sum. "Standoffs under its ends" holds because `rail_posts` sets the post's end to the rail's end and the flat bar's start to the rail's start. `-D slide_tape=2` and `-D post_height=60` both pass. <br>**Side frame, check 1.** Its first two asserts compare `tray_runner` and `tray_tab` with the values they are built from. The bound `runner_thickness <= tray_height - lugs[1][1]` is unrelated to the frame. The window and boss asserts in the same check are meaningful. | Remove the tautologies, or replace them with checks that can fail: the rail's top at the lug's resting height, the tape within the lug's lead-in, the post and the flat bar long enough to take the screws (H-09 into a 3.7 mm flat bar). Keep the window and boss asserts as their own CHECK. |
| P10 | M3 (room budgets), M1 | major | `parameters.scad:139-143`; `top-lug-rail.scad` | **The sag shares are not tied to their budget, and one share looks out of reach.** `sag_share_lug + sag_share_rail + sag_share_standoffs` (0.05 + 0.08 + 0.02) equals `top_support_sag` only by typing. No assert links them, nor `tab_give_share_frame` (0.08) to `tab_give` (0.15). Raising one share to pass a check would silently exceed the 0.15 mm that the side view's tilt check assumes. The 0.02 mm left to the standoffs is also probably out of reach. The side view sizes the flat bar at 3.7 mm thick and 111.6 mm long, and it crosses from the rail layer to the shaft plate, about 59 mm. Taken as a steel cantilever under the rail force when the lug is over it: 182 × 59³ / (3 × 210000 × 111.6 × 3.7³ / 12) ≈ **0.12 mm**, six times its share. The post (16.5 × 10 mm) gives about 0.04 mm under the full load. | Assert the sums in `parameters.scad`. Do a sizing check of the standoffs now, even if they are drawn in the next slice, before freezing a budget split that may be impossible. Otherwise hang the rail from the carcass top rail or the bracket layer rather than cantilevering it from the shaft plate. Feed the result into P3's tilt calculation. |
| P11 | M3 (R-01, SC-14) | major | `parameters.scad:321-326`; `lug.scad` load case A | **Nothing checks that a front-loaded tray stays on both pins.** `lug_share` puts 96.4 % of the tray on the front lug with the load's centre of gravity at 50 mm. The combined centre of gravity reaches the front lug (x = 56) when the load's centre of gravity is at (12 × 56 − 2 × 109) / 10 = **45.4 mm**, only 4.6 mm from the estimate. In front of that, the back lug lifts off its pin: nothing holds it down in the columns, and the tray tips forward. With the load against the front wall the share is 1.29. The model would then compute a larger rest load and stay silent about the tipping. The message "load against a wall" also describes the 50 mm estimate, not a load at the wall. | Assert 0 ≤ `lug_share` ≤ 1 for the extreme load positions the framing allows, and report the margin on the load's centre of gravity. If 45 mm is plausible (a single heavy item against the front wall), move the lugs apart (front lug forward, which P5 makes harder) or add a hold-down. Say in the message that "against a wall" means a centre of gravity at `load_cog_front`. |
| P12 | M3 (SC-21, K-08; SC-23, K-15) | major | `bill-of-materials.scad:44-48,55-57` | **This slice already needs four screw sizes, and the BOM does not check K-08.** H-09 (M3), H-06 (M4), H-05 (M6) and H-08 (3.5 mm chipboard screw) make four sizes, against K-08's three, before the drive, chains, standoffs, lip and carcass are added. ADR-0031 lists only M3, M4 and M6. SC-21 is tagged `@automated`, a check of the BOM. The fablab processes of K-15 (SC-23) are a hand-typed INFO list that includes a metal saw, which K-15 does not count. | Add a CHECK in `bill-of-materials.scad`: count the screw sizes (and the tool types, when the instructions exist) from columns of the rows, against K-08, and count the K-15 processes from the rows. Remove H-08: either fix the runner rail another way (P7) or use one of the three metric sizes. |
| P13 | M4 | major | `side-view-2d.scad:126-129` | **The plate hides the trays and the column loops in the side view.** The plate is drawn opaque at layer 4.2, over the tray side wall (2.5) and the item space (2.6). The tray colours (the legend's "trays 1-6") and the column-loop strands behind each tray are no longer visible. The zoom against HEAD shows this: HEAD shows the tray colour, the item space and the chain strand around the stems, while now only the plate, the lug and the pin show. | Draw the plate as an outline with a light fill, or below the tray layers, so that the trays stay identifiable by colour and the strands show. Check the legend against the render. |
| P14 | M1 | minor | `parameters.scad:134-144`; `bill-of-materials.scad:38-41` | **Sources.** <br>- `steel_modulus = 210000` cites nothing; EN 1993-1-1 would do. <br>- `laser_bed` cites "reference fablab: Epilog Mini 24" rather than the framing's reference fablab table (S-20). <br>- The yield strength used for the rail (235 N/mm²) assumes S235, but H-02 names only EN 10278, a tolerance standard, and H-03 names only EN 10056-1. No grade is given for either. <br>- The plywood density lives in a comment of `side-frame.scad`. | Cite EN 1993-1-1 and the framing table. Name the grade in H-02 (for example S235JRC+C to EN 10277) and in H-03. Move the density into the parameters with S-23. |
| P15 | M6 | minor | `docs/02-design/mechanism.md:22,216` | **The design document gives stale figures.** The mechanism table still gives a strip of 83.8 mm and a tray of 346.4 mm. The plan view now gives 83.3 and 347.4 mm, with the lug reach at 79.4 mm. | Update both places (the rounded 346 mm becomes 347 mm). |
| P16 | M5 | minor | headers of the five parts, `tray-side-3d.scad` and `bill-of-materials.scad` | **Traceability gaps.** <br>- **Missing scenarios.** The part headers cite SC-01, SC-05 and SC-09 but not the scenarios their checks serve: SC-40 (the tray calculation for the design load) and SC-12/SC-13 (K-04) for the lug's strength; SC-44 (the reference machine) for `laser_bed`; SC-17 for the DXF exports; SC-27 for the groove and the slots; SC-28 for the tape as a wear part. The BOM model does not cite SC-19, SC-21, SC-23 or SC-31. <br>- **Wrong risk.** `top-lug-rail.scad` cites R-28 (the worm's self-locking), probably instead of R-31. <br>- **`tray-side-3d.scad`.** It cites no SC and no risk. <br>- **Wrong comment.** The `frame-bracket.scad` header says u starts at "the frame's guard-side face", but the geometry puts u = 0 on the frame's outer face, as `tray-side-3d.scad` assumes. | Add the IDs. Correct the risk and the coordinate comment. |
| P17 | m2 | minor | `parameters.scad:64-67,77,142,179-181`; `side-view-2d.scad:460` | **Unused or outdated items.** <br>- `chain_breaking` and `chain_safety` are not used anywhere, and `sag_share_standoffs` is not used by any check. <br>- `runner_rail_height = 10` (estimate) still sets the side view's rail, but the board is now 23.7 mm high on the carcass bottom, so the header's run `runner_rail_height=30` no longer tests anything real. <br>- The parameters comment still describes "stems". The side view's INFO line still says "runner rail on posts from the floor". | Remove the unused parameters, or use them in a check. Derive the runner rail's rectangle from the board (bottom at `bottom_y`). Update the two texts. |
| P18 | m3, M4 | minor | headers of the five parts; `tray-side-3d.scad:16-17`; `runner-rail.scad:32`; `side-view-2d.scad` header | **Renders and robustness.** <br>- **Output folder.** The part commands write to `build/parts/`. From a clean `build/`, OpenSCAD prints "is not a directory ... Skipping" and exits 0, so nothing is rendered and nothing fails. No script renders the parts. <br>- **Assembly render.** The `tray-side-3d` render is cropped and has no legend. <br>- **`runner_rail_brackets=1`.** This divides by zero and stops on a WARNING. <br>- **Side-view header.** It lists no breaking run for the new body-band check; `runner_thickness=3` works. | Add `scripts/render-parts.sh`, which makes the folder, renders the PNGs and DXFs and fails on ERROR. Use `--viewall --autocenter` and a legend in the assembly. Guard the bracket spacing for n = 1. Record the body-band breaking run. |
| P19 | m1 | minor | `side-frame.scad:92`, `runner-rail.scad:56`, `top-lug-rail.scad:61-62` against `side-view-2d.scad:82-83` | **Colours.** The parts use material colours: plywood tan for the plate and the runner rail, steel grey for the rail. The side view uses kind-of-part colours: the plate light blue, the supports dark blue. The same kind of part changes colour between models. | Use the side view's kind-of-part colours in the parts, or move one shared palette into a library file. |
| P20 | outside the checklist (fabrication, R-12) | minor | `parameters.scad:166-168`; `top-lug-rail.scad:44,56-57` | **Fits that hand fabrication may not reach.** <br>- **Window ends.** The window clears the lug by 0.25 mm at each end along the depth. The lugs are sawn by hand to 36.8 mm, sit in wall slots with 0.5 mm of play, and are located only by their screws, so the plate may not slide onto both lugs. <br>- **Bracket fit.** `frame_fit_play = 0.05` is reached "by filing the bracket", which works only if the stock is at least its nominal 3 mm. The groove depth is the dimension that can be adjusted. <br>- **Rail screws.** An M3 countersunk head (about 5.5 to 6.7 mm) is as wide as the 6 mm bar, so it breaks the bar's top edges. The three holes lie on the lug's sliding path, under the tape. | Derive the end play from a tolerance parameter (about 1 mm). Saw the groove to depth after measuring the bracket stock, and say so in P-01's process. Fix the rail from below (holes tapped in the rail, screws through the standoffs) so that the sliding face stays whole. The `fabrication` skill can take these over. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All 11 files: no warning, no ERROR |
| B2 | pass, P8, P9 | Every claimed check runs and passes and is listed. P9: two always pass. P8: an "ok" margin that the deliverable says is not met |
| B3 | pass | All 18 header runs repeated, each with its stated ERROR, plus two side-view runs |
| B4 | fail: P1; P5, P6, P7 | The lead-in chamfer of ADR-0028 is missing. The slot, the fillets and the bracket contradict the fit that ADR-0031 describes |
| B5 | fail: P2 | Fabrication and material literals in the part files and the BOM; SC-27 |
| M1 | P10, P14 | Every other new parameter cites ADR-0031, an H-xx or an S-xx, or is marked as an estimate. Figures: P15 |
| M2 | pass | The parts are static. The side view's sampling is unchanged, and its new body band is sampled like the stems were |
| M3 | P3, P4, P5, P7, P8, P9, P10, P11, P12 | |
| M4 | P13, P18 | The part renders show what their headers say |
| M5 | P16 | |
| M6 | P8, P15 | R-31 records the lip margin, but the model and mechanism.md do not |
| m1 | P19 | |
| m2 | P17 | The removed `stem_width` and `tray_stems` leave no use behind |
| m3 | P18 | `scripts/bom.sh` runs from a clean state; the part renders do not |

## Notes outside the checklist

- **What is right.**
  - The formulas: cantilever F·u³/(3EI), simply supported FL/4 and
    FL³/(48EI), bearing on projected areas, combined bending stresses
    added at a corner.
  - The rail-alone load case is an upper bound for the back lug's
    strength, so the stress checks err on the safe side.
  - The point load on the rail is conservative.
  - The lever share in `side-frame.scad` takes the worst lip contact.
  - The lug's lever arms come from the same layers as the plan view.
  - The window is 9 mm, the lug 8 mm and the groove 2 mm, so the frame
    drops 2 mm and the bracket fills exactly 3 mm. The assembly order of
    `parts.md` matches this.
  - The section at the near screw hole (about 42 N/mm² with the load
    factor) and the groove under the fork's push (+1.4 N/mm²) are not
    checked, but both are far below the limit.
- **The tray's position across the width is not defined.** The plate
  straddles the guard, 2 mm outboard of it. The tray's sideways float is
  therefore limited by the plate touching the guard on one side. At that
  limit, the other side's lug ends (flush with the far side of the pins)
  reach the 2 mm clearance to the column chain, and the bracket legs reach
  the rail layer. No locator is decided, and the stack assumes a centred
  tray. Worth a decision and a check before the pin brackets are designed.
- **K-06 and SC-16** (a tray out without tools in 10 s) were already
  constrained by ADR-0028's frame outboard of the guard. The plate and its
  bolted brackets make the removal path a question for the guard slice.
- **The pin's contact** is taken at the middle of the pins layer. If the pin
  bends as a cantilever from its bracket, the contact moves to the lug's end
  (88.4 instead of 84.4 mm, +5 %). That is small, but it belongs with the
  pin brackets.

## Producer's corrections

Status on 2026-12-26: on hold. P3 (lug root stiffness), P11 (tipping) and the
architecture review's F1 (tray removal) put the way the tray is held in
question. The producer wrote the design study `docs/02-design/tray-support.md`
and proposed ADR-0032 for the maintainer. ADR-0031 is back to proposed, and
the corrections wait for that decision. Planned, whatever the decision:

- P1: lug lead-in chamfer modelled and checked against `lug_lead_in`.
- P2: every fabrication and material value moved to `parameters.scad`, each
  with its source or marked estimate; one screw layout shared by the lug,
  the bracket and the frame.
- P4: the near-screw check replaced by the head's bearing in the plywood; a
  screw size and a washer that pass it (an M4 countersunk head would bear
  about 15 N/mm², so the size follows from P4 and K-08 together).
- P5, P6: wall above the front lug's slot and the angles' root fillets
  checked, with the slot chamfer.
- P7: runner rail brackets moved clear of the bottom shaft bracket and the
  dogs, drawn whole, sized as in the bill of materials.
- P8: the frame's fit play counted in the side view's lip and runner
  margins, the plays set so that both pass with the tilt allowance.
- P9, P10: tautological checks replaced; the sag shares asserted to sum to
  their budget; the standoffs' share checked in their slice.
- P12: K-08 and K-15 checked in the bill of materials.
- P13 to P20: side-view drawing, stale figures and texts, traceability,
  unused parameters, render commands, colours and fits, as listed.

Depends on ADR-0032 and the study: P3 (the lug root: a corner test, then a
steel path, a floor couple or thicker walls), P11 (tipping: checks that the
lip and the runner rail stop it both ways, SC-14's hand load as a design
load), and the tray's sideways location.
