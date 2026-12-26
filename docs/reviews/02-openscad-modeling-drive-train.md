# Review: drive-train model and drive parameters (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes on top of 538e727. These are the new
  `cad/assemblies/drive-train-2d.scad` (handle forces against K-03 for the
  column step and the transfers, time to bring the farthest tray forward
  against K-01, cycles counted from the state machine, diagram and time
  bar), `cad/lib/parameters.scad` (drive parameters; derived loads
  `top_rail_force`, `top_lip_force`, slide forces, column imbalance) and
  `cad/assemblies/side-view-2d.scad` (sliding-force and lug-load INFO lines
  at the worst load position). Read against ADR-0030 (new, untracked),
  ADR-0021, ADR-0022, ADR-0027 and ADR-0028. Also read against K-01, K-03,
  K-16 and K-18 in `docs/00-framing/README.md`, D-13 and D-17 in
  `docs/00-framing/scope.md`, R-03, R-27, R-28 and R-30 and sources S-72
  and S-81 in `docs/00-framing/risks.md`, SC-03, SC-04 and SC-05 in
  `features/bring-a-tray-to-the-front.feature`, and the time budget and
  side-view results in `docs/02-design/mechanism.md`.
- Verdict: **approved with corrections**: one major finding and seven
  minor ones. All four files pass the gate. The six drive-train checks run
  and pass. Each of the header's six breaking runs stops with the stated
  ERROR. My own calculation reproduces every figure that ADR-0030, D-17,
  K-01, R-27, R-30 and mechanism.md quote. The major point is the physics
  of the top transfer (D1). The moment balance that gives the rail and lip
  forces leaves out the friction at the lip, which acts about 58 mm above
  the rail. When the top tray moves backward (the drive turned in reverse,
  which SC-05 and the "shorter way" of K-01 both need), that friction
  raises the lip and rail forces. The transfers then need about 21.1 N at
  the handle, over the 20 N of K-03. Even without that effect, the
  transfer check has only 0.7 N of margin. It fails if the load's centre
  of gravity sits 7 mm nearer the front (43 mm), or if the friction is
  0.16 instead of 0.15.

## Checks run

1. Gate in the image `carousel-dev`, `openscad --hardwarnings -o
   build/rv-dt/<name>.echo`, for `drive-train-2d.scad`,
   `side-view-2d.scad`, `parameters.scad` and `kinematics.scad`. Every run
   exits 0, with no `WARNING` and no `ERROR` line in the output or the
   `.echo`.
2. Drive-train log: 6 CHECK lines, all "ok":
   - cycles: forward counts `[4, 5, 0, 3, 2, 1]`, 3 the shorter way and 5
     the longer way;
   - whole shaft turns `[1, 2]` and a worm ratio of 15;
   - worm running efficiency 0.45 ≤ 0.45;
   - column step 19.178 N ≤ 20;
   - transfers 19.2913 N ≤ 20;
   - K-01 59.7 s ≤ 70, made of 45 + 7.5 + 7.2 s.

   The INFO lines give 15 turns and 8.6301 N·m on the wheel, 12.7853 N
   running, 2.5 turns and 2.0497 N·m on the transfer shafts, a margin of
   10.3 s (14.7 %), 99.5 s the longer way, and 12.05 W.
3. Side-view log: 31 CHECK lines, all "ok". They are identical to those of
   HEAD, which I rendered from `git show HEAD:` copies in `build/rv-dt/head/`.
   Only the two changed INFO lines differ. They give 17.658 / 82.0887 N
   (rail 332.489 N, lip 214.769 N), 166.244 N per lug and 6.01353 N·m per
   side; HEAD gave 51.0821 N, 229.134 / 111.414 N, 114.567 N and 3.11958
   N·m. `top_rail_force(tray_depth / 2)` gives HEAD's 229.134 N again, so
   the new function reduces to the old formula for a centred load.
4. My own calculation (Python, in `build/`, not committed):
   - **Ring of states.** `next_state` maps slots 1→4→5→6→3→2→1, one ring
     of 6. Backward therefore takes 6 − n cycles. A tray arrives at slot 3
     only at the end of a cycle, in either direction, and a cycle cannot be
     cut short: from rest, the front top slot is full, so neither motion
     can start out of order. The farthest tray is 3 cycles away the
     shorter way and 5 the longer way, as the model says.
   - **Column step.** Imbalance 3 × 10 × 9.81 = 294.3 N, plus chain losses
     0.03 × 6 × 117.72 = 21.19 N. The 13-tooth pitch radius is
     12.7 / (2 sin(180/13)) = 26.534 mm. The torque is
     315.49 × 26.534 / 0.97 = 8630 N·mm. At the handle that is
     8630 / (15 × 0.30) / 100 = 19.18 N, or 12.79 N at 0.45. Energy check:
     19.18 N × 2π × 0.1 m × 15 = 181 J at the handle, against
     (294.3 + 21.2) N × 0.1651 m / (0.97 × 0.30) = 179 J. The two agree.
   - **Transfers.** Weight 117.72 N. Rail force
     (98.1 × 168 + 19.62 × 109) / 56 = 332.5 N, lip 214.8 N; together
     547.3 N. Slide forces 82.1 + 17.66 = 99.75 N. The 10-tooth pitch
     radius is 20.549 mm, so the torque is 2049.7 N·mm. At the handle:
     2049.7 / (1.25 × 0.85) / 100 = 19.29 N. Ratios: 2.82 and 1.82 times
     the weight, 166 N per lug, 214.8 / 2 × 56 = 6.01 N·m per side.
   - **Time.** 3 × 15 + 3 × 2.5 + 6 × 1.2 = 59.7 s; 5 × 15 + 5 × 2.5 +
     10 × 1.2 = 99.5 s.
   - **ADR-0030 options.**
     - 80 mm crank: the worm needs 8630 / (0.3 × 80 × 20) = 17.98, so at
       least 18. The transfers need 2049.7 / (0.85 × 80 × 20) = 1.507.
       With 1:20 and 1:1.6 that is 60 + 9.6 + 7.2 = 76.8 s.
     - 125 mm crank: 15.34 N for the column step and 19.29 N for the
       transfers; 58.2 s.
     - At 100 mm, at least 14.38 for the worm and 1.206 for the transfers.
     - The 20 N limit is reached at a starting efficiency of 0.2877.
     - A handle 1 % slower takes 60.23 s, over 60 s.
     - Margin to 70 s: 14.7 %.

     All match the ADR.
   - **Load case left out (D1).** I took moments about the rail contact
     (x 162 mm from the tray front, lug bottom 77 mm above the tray
     bottom). The lip bears on the tab top at the tray back (x 218 mm,
     134.7 mm high; the lip spans the whole swept depth, `hold_down` in
     `kinematics.scad`). The fork pushes at mid-lug (81 mm). With
     friction 0.15 at the rail and the lip, a tray moving backward gives a
     lip force of 246.3 N, a rail force of 364.0 N and 91.5 N at the top
     forks. The total is 109.2 N, which needs **21.1 N** at the handle
     with the 1:1.25 stage. A ratio of at least 1.32 is needed. A tray
     moving forward gives 74.9 N at the top and 17.9 N at the handle.
     Forward, the top transfer carries the tray from the back column to
     the front one (`next_state`). Backward, it runs the other way.
   - **Lowering through the worm.** A self-locking worm with η = 0.45 at
     a 4°6′ lead has a friction angle of 4.95°. Lowering needs
     tan(ρ − γ)/tan γ = 0.21 of the load torque, against 2.22 for
     lifting. At η = 0.30 it is 1.28 against 3.33. Lifting stays the worst
     case, as the model assumes.
5. Breaking runs (`-D`, `ERROR` grepped in output and `.echo`):
   - `worm_ratio=12` (header): K-03, column step 23.97 N.
   - `transfer_ratio=1` (header): K-03, transfers 24.11 N.
   - `handle_speed=0.8` (header): K-01, 72.825 s.
   - `worm_efficiency_run=0.5` (header): R-28, 0.5 above 0.45.
   - `worm_ratio=14.5` (header): the worm ratio is not a whole number.
   - `transfer_sprocket_teeth=9` (header): shaft turns (1, 2.222).
   - `load_cog_front=43` (mine): K-03 transfers 20.003 N; at 42 mm,
     20.10 N.
   - `slide_friction=0.16` (mine): K-03 transfers 20.58 N.
   - `worm_efficiency_start=0.28` (mine, R-30): K-03 column 20.55 N.
   - `tray_count=7` (mine): stops on a `WARNING` (undefined operation in
     `min`, line 41), not on the cycles check's own message. The
     `--hardwarnings` gate still fails.
6. Renders:
   - `drive-train-2d.scad` with the header's command
     (`build/rv-dt/drive-train-2d.png`, 1600 × 700). Every label can be
     read. It shows the handle, the selector lever, the worm and chain
     branches, the shafts with turns and peak forces, and the time bar
     (45 / 7.5 / 7.2 s) with the red K-01 line at 70 s.
   - `side-view-2d.scad`, frame `cycle=0`, `phase=0.75`, with the header's
     command: unchanged geometry.
   - `scripts/render-side-view.sh` from the host clears
     `build/side-view-2d/`, exits 0 and writes 105 files; its
     `checks.echo` has 31 CHECK lines.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| D1 | M3 (SC-05, K-03, D-12), B4 | major | `parameters.scad` `top_rail_force`, `top_lip_force`, `top_slide_force`; `drive-train-2d.scad:90`; ADR-0030 "Transfers" | **Friction couple at the lip left out; the backward top transfer exceeds K-03.** The rail and lip forces come from a static moment balance of gravity alone. During the transfer, friction acts at the lip on the tab top, 134.7 mm above the tray bottom, and at the rail, at the lug bottom (77 mm). The fork pushes at mid-lug, about 81 mm. The lip friction therefore sits about 58 mm above the rail and the push, and its moment adds to or subtracts from the forward tipping moment. The sign depends on the direction of travel. A tray moving backward (the reverse cycle, which SC-05 asks "in each direction" and which the shorter way of K-01 uses) gives a lip force of 246 N and a rail force of 364 N. The top forks then push 91.5 N, 109.2 N with the bottom transfer, and the handle needs **21.1 N**, over K-03 though under the 22.2 N of K-18. Even as modelled, the check passes by only 0.7 N: it fails at `load_cog_front=43` (the 50 mm is an estimate) or `slide_friction=0.16`, and starting friction may well be above 0.15. The lug loads grow too: 182 N per back lug and 6.9 N·m per side, against 166 N and 6.0 N·m. | Put the friction moments into the load functions. Use the lip contact height (`tray_height`), the rail contact height (`lugs[1][1]`) and the push height (`lugs[1][1] + lug_thickness / 2`), with a direction argument, and solve for the lip force (it is linear). Take the worse direction for `rail_force_max`, `lip_force_max` and `top_slide_force`, and print both directions in an INFO line. Raise `transfer_ratio` to at least 1.32. I recommend 1:1.5 (for example 10 teeth driving 15): 3 turns a stroke, about 17.6 N, with 12 % margin for the centre-of-gravity and friction estimates. K-01 then takes 61.2 s, still within 70 s (102 s the longer way). Update ADR-0030, D-17, K-01, R-27, the mechanism time budget and the side-view lug-load figures. Record `-D 'load_cog_front=30'` or `-D 'slide_friction=0.2'` as a breaking run near the limit. |
| D2 | M1 (R-28, R-30) | minor | `parameters.scad:107-108` | **Worm efficiencies and their source.** `worm_efficiency_start = 0.30` is described as "lower guide value of S-72". S-72 gives 0.30 as the guide efficiency of a different worm, with a 2°9′ lead; it gives no starting value for the 4°6′ lead. `worm_efficiency_run = 0.45` is S-72's value for one Mädler set at a 4°6′ lead. The 1:15 set is not chosen yet: ADR-0030 expects module 2 (S-81 rates module 1.5 too low), and its lead, and so both efficiencies, are unknown. R-30 and ADR-0030 do record the starting value as a risk. | Comment the start value as "estimate: starting efficiency under load, taken equal to S-72's running guide value for a 2°9′ lead; no source for starting values (R-30)". Comment the run value as "S-72 guide for a 4°6′ lead; replace it with the chosen set's value (H-xx, Step 2)". |
| D3 | B5 (spirit), M3 | minor | `drive-train-2d.scad:84-85` | **R-28 limit as a literal, and a check that cannot catch a worm choice.** The self-locking guide value 0.45 (R-28, S-72) is typed in the model, while K-01 and K-03 are named in `parameters.scad`. The check compares an input with the limit that the input was set to. It cannot tell whether a chosen worm is self-locking. | Name it in `parameters.scad`, for example `worm_efficiency_self_locking_max = 0.45; // R-28, S-72`. In the CHECK text, say that it checks the assumed efficiency. Once the set is chosen, check its lead angle against its friction angle (γ < ρ) or the maker's self-locking statement. |
| D4 | M3, B4 (ADR-0021) | minor | `drive-train-2d.scad:52-54`; diagram | **No losses between the handle and the worm.** The transfer path carries 0.85 for "chain stages and bearings from the handle". The column path goes from the handle straight into the worm, with no efficiency for the handle bearings, the selector's dog clutch or any stage. The diagram does draw the selector lever between them. With 4 % margin, a stage of 0.95 takes the column step to 20.2 N; up to 0.96 still passes. The assumption that the handle sits on the worm shaft is not written anywhere. | Either state it, in the header and ADR-0030: the handle and the dog clutch sit on the worm shaft, and the worm's 0.30 includes its bearings. Or add `handle_to_worm_efficiency` (estimate, for example 0.98: 19.6 N) and report its effect. |
| D5 | M6 | minor | ADR-0028 line 40; `parameters.scad:81-86`; mechanism.md "side-view model results" | **Stale tipping moment, and stiffness requirements without their loads.** ADR-0028 still says that the back-lug joint takes "about 3.1 N·m per side" (centred load). The model, ADR-0030 and mechanism.md now give 6.0 N·m, and 6.9 N·m after D1. The stiffness requirements (0.15 mm of sag at the back lug, 0.15 mm of give at the tab and lip) are stated "under the top transfer loads". Those loads have risen from 229 / 111 N to 332 / 215 N, which roughly doubles the lip stiffness needed, but no document says which loads apply. | Update ADR-0028 line 40 to the worst-case moment. In the `parameters.scad` comment, mechanism.md and ADR-0028, state the loads under which the sag and give allowances apply (the worst-case rail and lip forces from `parameters.scad`). |
| D6 | M5 | minor | headers of `side-view-2d.scad` and `drive-train-2d.scad` | **Traceability gaps.** The side-view header's "Traces to" does not cite ADR-0030, although its INFO lines now give ADR-0030's worst case. The drive-train header does not cite D-17, the decision that sets the 70 s it checks against, nor sources S-72 and S-81, which its efficiency and rating comments rely on. | Add ADR-0030 to the side-view header. Add D-17, S-72 and S-81 to the drive-train header. |
| D7 | m1, M4 | minor | `drive-train-2d.scad:108-146` | **Drawing conventions.** The column path is green and the transfer path blue. In the side view, dark green (`#1f6f3f`) means the transfer loops and dark grey the column loops, so green means opposite things in the two models. The `arrow` module draws plain lines with no heads. The box positions and widths and the bar width 1580 are unnamed literals inside the modules; the producer guide (§3) wants presentation values as named constants at the top. | Use the side view's colours (transfer loops `#1f6f3f`, column chain grey), or move both into a shared colour list. Add arrowheads or rename the module `link`. Name the layout constants (column x positions, box widths, bar length) at the top of the file. |
| D8 | outside the checklist (project-conventions m1) | minor | `docs/00-framing/README.md`, K-01 row | **Broken link.** The new K-01 text links ADR-0030 as `./decisions/0030-…`. From `docs/00-framing/` that does not resolve. | Write `../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md`. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All four files: no warning, no ERROR; the render script exits 0 |
| B2 | pass | 6 drive-train and 31 side-view checks run, pass and are listed |
| B3 | pass | All six header runs repeated; each stops with its stated ERROR. My own runs on `load_cog_front`, `slide_friction` and `worm_efficiency_start` also fail |
| B4 | pass | The worm on a column sprocket shaft with the transfers outside it (ADR-0022), 13- and 10-tooth sprockets, a 13-link step and a 20-link stroke (ADR-0027), rail and lip at the top transfer (ADR-0028), 1:15, 100 mm and 1:1.25 (ADR-0030). D1 and D4 are about physics the decisions leave unsaid, not about a contradiction |
| B5 | pass | Every drive and framing value is in `parameters.scad`, except the R-28 limit (D3, not a dimension) |
| M1 | D2 | Every other new parameter cites its source or is marked as an estimate. The derived figures match mechanism.md (checks run, item 4) |
| M2 | pass | No motion; the cycles come exactly from the model's state machine; the forces and time are closed-form |
| M3 | D1, D3, D4 | SC-05 in each direction is not covered for the top transfer (D1) |
| M4 | pass, D7 | The render shows what the header says and can be read; the labels serve as the legend |
| M5 | D6 | |
| M6 | D5 | K-01, D-17, R-27, R-30, the mechanism time budget and ADR-0021/0022 match the log |
| m1 | D7 | |
| m2 | pass | The removed `weight`, `cog_x`, `rail_force` and `lip_force` leave no use behind; every new parameter and function is used |
| m3 | pass | `scripts/render-side-view.sh` runs from a clean output folder; the drive-train model needs no script (one frame) |

## Notes outside the checklist

- The column-step check is conservative in two places. It counts chain
  losses with every tray loaded (21.2 N) in the same case where one column
  is empty (12.4 N for that load pattern). It also applies the spur-pair
  efficiency to the whole torque, including the column the worm drives
  directly. Together they overstate the handle force by about 0.5 N
  (18.6 N with consistent chain losses). This is acceptable as a bound,
  but the parameter comment could say that it is deliberate.
- The cycles check asserts the literal 3 of the design document. No
  parameter can break it, because `initial_state` is fixed in
  `kinematics.scad`, and `tray_count=7` stops on a warning first. As a
  regression guard on the state machine it is fine.
- The handle's height (K-16, 380 to 1200 mm, for every point of the
  200 mm sweep) is not checked. ADR-0030 defers it to Step 2. The front
  column's top sprocket shaft, about 710 mm above the floor, would allow
  a handle on the worm shaft; a bottom shaft would not.
- `handle_speed = 1` turn a second at 19 N on a 100 mm crank is 12 W:
  plausible for a fit adult, but untested for the users of G-09. SC-03
  measures it.

## Producer's corrections

The maintainer let Claude decide on its own recommendations. D1 changed the
decision (see ADR-0030): a 125 mm crank, a 1:1.5 transfer stage, and each
motion sized to 85 % of K-03 (`force_margin`).

| Finding | Action |
| --- | --- |
| D1 | `top_lip_force(load_x, v)` and `top_rail_force(load_x, v)` take the friction at the rail (lug bottom) and at the lip (tray top) and the push at mid-lug into the moment balance, with the direction `v`, and solve for the lip force. The worse direction sets `rail_force_max`, `lip_force_max` and `top_slide_force`: 364 / 246 N with the tray moving backwards, 308 / 191 N forwards (INFO line). The transfer ratio is 1:1.5: 14.1 N, 3 turns a stroke, K-01 61.2 s. Breaking runs `slide_friction=0.2`, `load_cog_front=10` and `transfer_ratio=1.2`. ADR-0030, D-17, K-01, R-27, the time budget, ADR-0028 and the side-view lug figures (182 N, 6.9 N·m) are updated. |
| D2 | The starting efficiency is computed from the lead angle and an estimated flank friction (`worm_friction_start` = 0.18); the running one from the friction angle that S-72's guide value gives. No comment attributes a starting value to S-72. |
| D3 | The literal 0.45 is gone: the model checks the chosen worm's lead angle (from `worm_module` and `worm_diameter`, S-82) against the running friction angle, and the wheel torque against its catalogue rating; breaking runs `worm_diameter=20` and `worm_wheel_rating=8`. |
| D4 | `handle_efficiency` = 0.95 (handle bearings, dog clutch) on the column path; the header and the parameters state that the handle sits on the worm shaft. |
| D5 | ADR-0028 gives 6.9 N·m worst case and the loads under which the stiffness requirements apply; the `parameters.scad` comment and mechanism.md say the same. |
| D6 | The side-view header cites ADR-0030 and lists the load position; the drive-train header cites D-17, R-30, S-72 and S-82. |
| D7 | The column path is tan and the transfer path green, as in the side view; the arrows have heads; the layout values are named constants. |
| D8 | The K-01 link is `../decisions/…`. |
| Notes | The column-step bound stays deliberately safe. The header says that no parameter breaks the cycles check. K-16 for the handle's height is listed as not yet modelled in ADR-0030 and the mechanism's next steps. |
