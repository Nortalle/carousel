# Review: tray roll, flat-bar standoff and tipping in the models (openscad-modeling)

- Date: 2026-12-27
- Reviewer: subagent, skill `openscad-modeling` (with `project-conventions`
  where the checklist refers to it)
- Inputs: the uncommitted changes on top of 5f1732e, restricted to the
  OpenSCAD models and what they claim.
  - `cad/lib/parameters.scad`: the tray roll model (`tray_roll_stiffness`,
    `plywood_creep`, `roll_*`), and the changed `runner_rail_drop`,
    `hold_down_gap`, `top_support_sag` and `tilt_allowance`.
  - `cad/assemblies/side-view-2d.scad`: the runner margin, lip margin and
    front drop with the roll; new INFO lines for the roll, the hang test and
    tipping at places 1 and 2; a new breaking run.
  - `cad/parts/lug.scad`: the open wall-bending INFO replaced by the roll
    estimates.
  - `cad/parts/top-lug-rail.scad`: the flat-bar standoff becomes a CHECK.
  - Read against `docs/02-design/top-transfer-stiffness.md` and
    ADR-0034, with ADR-0028, ADR-0030, ADR-0031, ADR-0033,
    `docs/02-design/mechanism.md` and `tray-support.md` for context.
- Verdict: **approved with corrections**: no blocking finding, three
  major and seven minor.
  - **What passes.**
    - Every model passes the `--hardwarnings` gate, libraries included, with
      no warning and no ERROR.
    - Every figure that the study and ADR-0034 quote from the models matches
      the log. That covers the runner margin 0.317 mm, the lip margin
      0.264 mm, the front drop 5.245 mm, the lead-ins 3.92 and 2.53 mm, the
      flat bar 0.106 of 0.11 mm, K-02 24.2 %, items 123.45 mm, the tipping
      threshold 40.1 mm and 3.56 kg/l, and the hang-test predictions.
    - 34 of the 35 breaking runs in the three changed headers stop with
      ERROR. The one that does not was made stale by this change (S5).
    - My own hand calculation reproduces the roll model: the frame lever at
      the top transfer, its signs, the creep superposition, the pitch at
      rest, the lead-in argument and the tipping density.
  - **Major.**
    - The hang test's predictions and its stiffness formula use the root
      moment with the tray's own weight. The gauges are zeroed with the
      empty tray hanging, so they read the load alone. A tray of 0.88e6
      would read as 1.0e6 and pass the ladder (S1).
    - The study's floor estimate takes the load on the floor as a relief.
      It adds to the roll. So the range quoted in ADR-0034 and R-36 is too
      stiff, and a per-root linear law cannot carry that term into the top
      transfer (S2).
    - The documents say the side strips can take a tray down to about
      0.74e6. With today's plays the model fails below 0.97e6, or with a
      creep factor above about 0.88. The 0.74e6 holds only after re-tuning
      the plays (S3).

## Checks run

All runs use the image `carousel-dev`, from the repository root. My outputs
are in `build/review/tts/` and `build/probe/` (never committed).

1. **Gate.**
   - `openscad --hardwarnings -o build/review/tts/<name>.echo` for the
     three libraries: exit 0, empty output, no warning.
   - `build/probe/gate.sh` for every file in `cad/parts/` and
     `cad/assemblies/`. Results: frame bracket 2 checks, lug 8, runner rail
     3, side frame 3, top lug rail 4, bill of materials 4, drive train 7,
     side-strip plan 9, side view 31, tray side 1. All OK, with no `WARNING`
     or `ERROR` in the logs.
2. **Check logs (changed lines).**
   - **Side view.**
     - Runner margin: [0.7274, 0.05, 0.0972, 0.5757, 0.0324] gives
       0.3173 ≥ 0.25.
     - Lip margin: [0.7274, 0.05, 0.1587] gives 0.2639 ≥ 0.25.
     - Tilt: 5.2452 ≤ 5.25, with a tilted gap of 25.68 mm.
     - Lead-in: [3.919, 2.527] ≤ 4.
     - INFO roll: lug turns [6.884, 2.243] mrad, front drop 0.483 mm,
       front lug rise 0.224 mm.
     - INFO hang test: 4.995 mrad, front window 0.215 mm, front end
       0.320 mm, back end up 0.088 mm.
     - INFO tipping: 40.1 mm and 3.555 kg/l.
   - **`lug.scad`.** INFO estimates: wall [1.215e6, 0.804e6], floor
     0.727e6 per side, transfer root moment 1933.6 N·mm, rest 4995 N·mm.
   - **`top-lug-rail.scad`.** Flat bar [111.6, 4, 58.8] gives
     0.1063 ≤ 0.11 mm.
   - **Plan view.** K-02 at 0.2422, items 123.45 mm.
3. **Breaking runs.**
   - **Side view, all 18 header runs.** Every run stops with ERROR except
     `front_wall_height=20` (S5).
     - `hold_down_gap=0.5` now fires on the new lip margin.
     - `tray_roll_stiffness=0.8e6` fires on the runner margin, which is
       asserted first (0.173 mm).
   - **`lug.scad`, all 12 runs:** each stops with ERROR. As before,
     `lug_lead_in=12` fires through the depth condition.
   - **`top-lug-rail.scad`, all 5 runs:** each stops with ERROR.
     - `top_support_sag=0.18` fires on the new flat-bar check (0.106 against
       0.07).
     - `rail_bar=5` fires on the screw check, not on stress or sag as its
       header says. This was so before the change.
   - **My own side-view runs:**
     - `tray_roll_stiffness=0.9e6`: the lip margin fires (0.2463 mm), and
       the runner margin passes.
     - `tray_roll_stiffness=0.95e6` and `0.97e6`: the tilt fires (5.271
       and 5.260 mm).
     - `tray_roll_stiffness=1.2e6`: passes.
     - `plywood_creep=1.0`: the lip margin fires (0.2463 mm).
     - `plywood_creep=0`: passes.
     - `front_wall_height=20.5`: fires (154.95 > 154.7), so 20 mm now
       passes.
   - So each of the three roll-affected checks can fail on its own.
4. **Renders.**
   - `rm -rf build/parts`, then `scripts/render-parts.sh` in the image. It
     writes seven PNGs and two DXFs, with no error.
   - **`top-lug-rail.png`:** the rail with its flat bar and post in grey.
   - **`lug.png`:** unchanged. The screws still z-fight with the transparent
     wall, as before.
   - **Side view at `cycle=0`, `phase=0.75`:** it matches its legend.
     Visually the change is only the shorter trays. The roll is a budget,
     not drawn, which is right for a 2D view.
5. **Probe** (`build/review/tts/probe.scad`, including `kinematics.scad`).
   - Gaps per wall over the cycle [front, back, bottom, top]:
     [28, 44, 25, 30.25] mm.
   - `side_full_x` 78.70, `lug_u_pin` 84.4, `lug_u_groove` 41.35,
     `lug_u_rail` 52.5, `groove_up_front` 69.85 N, `groove_down_back`
     202.07 N, `transfer_rail_side` 195.98 N.
6. **My own calculation** (k = 1.0e6 N·mm/rad, creep 0.8; lugs at x = 56
   and 162, span 106, tab lever 56, lever 43.05 mm).
   - **At rest, load at the front.**
     - The front lug's moment is 59.18 × 84.4 = 4995 N·mm, and the back
       lug's 388 N·mm.
     - Crept, the turns are 8.991 and 0.698 mrad, so the grooves drop 0.387
       and 0.030 mm.
     - Frame at x = 0: 0.387 + 0.357 × 56/106 = 0.576 mm. At x = 218 it is
       0.387 − 0.357 × 162/106 = −0.159 mm, a rise.
     - Both agree with the model. With the load at the back, the tab (from
       x = 78.7) only drops.
   - **Top transfer.**
     - Turns: θ0 = (2888 + 0.8 × 4995)/k = 6.884 mrad and
       θ1 = (1934 + 0.8 × 388)/k = 2.243 mrad.
     - The back groove drops 11.15 θ1 = 0.0250 mm about the rail contact.
     - The frame pivots on the lip at x = 218, so the front groove drops
       0.0250 × 162/56 = 0.0724 mm.
     - Roots: front 0.0724 + 41.35 θ0 = 0.357 mm, back 52.5 θ1 = 0.118 mm.
       The tray front then drops 0.357 + 0.239 × 56/106 = 0.483 mm.
     - In closed form, the front drop is 63.19 θ0 + 21.55 θ1 and the front
       lug's rise is 43.05 θ0 − 32.25 θ1. Both scale with 1/k, so the rise
       is positive for any stiffness. Leaving it out of the lead-in check is
       conservative whatever the tray gives.
     - The signs are right. The lug turns with its end up relative to the
       tray under a pin, rail or frame-pull load. The tray does not roll as
       a whole, by symmetry. The frame and the lip close the loop.
   - **Creep superposition.** The rest turn's creep part, 0.8 M_rest/k, is
     kept, the elastic part recovers, and the transfer's elastic part is
     added. Creep recovery is neglected, which is conservative. The load at
     the front is the worst rest case for θ0, and it is the same load as at
     the transfer. This is consistent.
   - **Tipping.**
     - The tray's moment about the front lug is 3 × (109 − 56) = 159 kg·mm.
       So 10 kg tips the tray if centred at x < 56 − 15.9 = 40.1 mm (from
       the tray's outer front face).
     - A load against the front wall over depth d, full width (328 mm) and
       item height has the moment ρ·W·H·d·(47 − d/2). Its maximum is at
       d = 47, so the threshold is ρ = 159e6/(47 × 23.5 × 328 × 123.45) =
       3.555 kg/l. That load weighs 6.8 kg, under the design load, so it is
       possible. The model is right.
   - **Limits of today's plays** (solved from the margins, confirmed by the
     runs above):
     - runner margin: k ≥ 0.895e6;
     - lip margin: k ≥ 0.919e6;
     - tilt: k ≥ 0.970e6;
     - creep: the lip margin fails above a factor of about 0.88.
   - **The 0.74e6 limit.** The lead-in allows a lip play up to
     (4 − 0.727 − 0.22 × 162/56)/(106/56) − 0.15 = 1.243 mm. That leaves
     1.243 − 0.727 − 0.05 − 0.25 = 0.216 mm for the tab's rise, so
     k ≥ 0.1587/0.216 = 0.736e6. Confirmed, but only with that lip play
     (S3).

## Findings

| ID | Checklist item | Severity | Location | Finding and evidence | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| S1 | M3 (the check that confirms the design value measures something else), M6 | major | `side-view-2d.scad:487-493` (hang-test INFO); `top-transfer-stiffness.md` §7, "Reading" and step 1 | **The hang test's predictions and its stiffness formula use the wrong moment.** <br>**The moment.** Step 1 zeroes the gauges with the empty tray hanging, so every reading is the 10 kg load's increment. The INFO line and §7 use the root moment with the tray's own 3 kg: `tray_weight / 2 * lug_share(...) * lug_u_pin` = 4995 N·mm. The load alone gives 49.05 N × (162 − 50)/106 × 84.4 = **4374 N·mm** at the front lug, and −234 N·mm at the back lug (it unloads). <br>**The predictions at 1.0e6, read at once:** <br>- front window 0.188 mm, not 0.215; <br>- frame front end 0.233 mm, not 0.320; <br>- back end up 0.115 mm, not 0.088. <br>**The formula.** "The stiffness is the root moment, 4995 N·mm, over that turn" overstates k by 4995/4374 = 1.14. A tray of 0.88e6 would read 1.0e6 and "stand as modelled", while today's plays fail below 0.97e6 (S3). <br>**The load's place.** "Centred about 50 mm from the wall" does not say which face. `load_cog_front` is from the tray's outer front face. 50 mm from the inner face moves the front lug's moment by about 8 %. | Compute the predictions from the load alone (`tray_load * gravity / 2`, with the share of the load alone). Or zero the gauges before hanging the tray, and say which. Give the stiffness as (increment of root moment)/(measured turn), with the figure. Write the load's place from the tray's outer front face (50 mm, so 41 mm from the wall's inner face), and the same for the 40.1 mm of the tipping INFO. |
| S2 | M1 (estimates behind a design value), M6 | major (affects the range quoted in ADR-0034 and R-36, and the transfer case; the model's checks themselves are right for the k they use) | `top-transfer-stiffness.md` §2 (floor row, "Stiffest"); ADR-0034 context; R-36; `parameters.scad` roll model (one linear law per root) | **The load on the floor adds to the roll, not "the other way".** <br>**Statics.** The pins are simple supports outboard of the walls, so the tray's cross-section is a statically determinate frame. Along the lug, down the wall and across the floor the bending moment is sagging everywhere: F·u_pin at the corners, plus the contents' parabola on the floor. A 10 kg row on the floor therefore turns the floor's edges, and so the walls and the lugs, in the same sense as the lug moments. The walls lean in at the top in both cases. The 3.7 mrad adds to the 7.4 mrad. <br>**Re-estimate.** With the study's own numbers, the front lug at rest is: <br>- softest: 4.11 + 7.41 + 3.7 = 15.2 mrad, about **0.33e6**; <br>- stiffest: 1.64 + 7.41 + 3.7 = 12.8 mrad, about **0.39e6**; <br>- without the contents' sag: 0.43 to 0.6e6. <br>All of these are before any give in the joints. "0.43e6 to 0.94e6" in ADR-0034 and R-36 is too stiff, and S5 becomes very likely. <br>**The model.** The contents' floor sag depends on the load across the width, not on the root moment. It stays at the top transfer, where the front lug's root moment is only 2888 N·mm. A k measured at rest and applied as M/k then under-predicts the transfer turn. Step 6 of the hang test measures this case, but the study gives no expected value or limit for it. | Correct the sign in §2, the softest, stiffest and central estimates, and the range in ADR-0034 (context, R1's rationale) and R-36. Report to the maintainer that the estimates now sit well under 0.74e6, which weighs for R2 (S5 now) or for building S5 into the hang-test tray from the start. Give step 6 its predicted readings, from the static loads of the rig (no friction), and an acceptance limit: the measured extra front drop within what the tilt allowance leaves. Or model the contents' floor turn as a separate term that stays at the transfer. |
| S3 | M6 (what the model shows against what the documents state), M3 | major | ADR-0034 decision outcome ("the value at which the side strips keep a margin; they can take a tray down to about 0.74e6") and consequences; `top-transfer-stiffness.md` §3 ("The limit"); R-36; `parts.md:131` | **The plays are sized to pass at the design value, with no margin, and the 0.74e6 needs re-tuning.** <br>**Limits of today's plays.** With the values in `parameters.scad`, the side view fails for k < 0.97e6. My runs: 0.97e6 and 0.95e6 fail the tilt, 0.9e6 fails the lip margin. Solved from the margins, the runner margin holds down to 0.895e6, the lip down to 0.919e6 and the tilt down to 0.970e6. A creep factor above about 0.88 also fails the lip margin (my run at 1.0). <br>**The 0.74e6.** It is the limit after S2, with the lip play raised to its lead-in limit of 1.243 mm, a runner drop of about 2.0 mm and about 0.3 mm more tilt allowance. §4's S2 row says so, but ADR-0034, §3 and R-36 read as if today's design takes it. <br>**Creep of the joints.** `plywood_creep` cites kdef for plywood. EN 1995-1-1 §2.3.2.2(3) takes 2·kdef for connections between members of the same creep behaviour (to confirm in S-90's source). If the screwed joints are a large share of the roll (S2), the final factor may approach 2.6, not 1.8. | Say in ADR-0034, §3, R-36 and parts.md: "with today's plays the design holds for k ≥ 0.97e6 and a creep factor ≤ 0.88; re-tuned (S2), down to 0.74e6 at about 0.3 mm of item height". Make the hang-test ladder's first rung "≥ 1.0e6 measured as S1 corrects it". State that the 7-day ratio of 1.4 also checks the joints' creep, or add a longer hold. Check S-90's clause on connections. |
| S4 | outside the checklist (a CHECK at 97 % of its share, on an idealised root) | minor | `top-lug-rail.scad:81-83`; `top-transfer-stiffness.md` §5 | **The flat-bar check assumes a fixed root, and leaves 0.004 mm for the joint.** The bar is checked as a cantilever built in at the shaft plate: 0.1063 against 0.11 mm. Its root moment is 196 × 58.8 = 11.5 N·m. Keeping within the 0.0037 mm left at the tip allows 6.3e-5 rad at the root. That needs a joint stiffness of about **1.8e8 N·mm/rad**, which a screwed joint of a 4 mm bar to a vertical plate is unlikely to reach. The label is honest ("as a cantilever"), but the next slice inherits a budget that is already spent. | Record in the check's comment and in §5 the root rotation the next slice may use (6e-5 rad at 11.5 N·m), so that the shaft-plate slice checks its joint against it. Or say now which way out the next slice takes (a gusset, or the post moved under the flat bar's end). |
| S5 | B3 (a recorded breaking run no longer breaks), M5 | minor | `side-view-2d.scad:39` | **The SC-07 breaking run is stale.** `-D 'front_wall_height=20'` no longer stops: the item height fell 1.15 mm, so 20 mm now passes (149.45 + 5 = 154.45 ≤ 154.7), and 20.5 mm fails. The comment "19 mm is the highest wall that passes" is now 20 mm. | Change the run to `front_wall_height=21`, and the comment to "20 mm is the highest wall that passes". |
| S6 | M5 | minor | headers of `side-view-2d.scad:8-22`, `lug.scad:23-25`, `top-lug-rail.scad:1-3, 14-15` | **Header traces lag the change.** <br>- The side view's "Traces to" lacks ADR-0033, ADR-0034, R-31, R-32 and R-36, although its checks cite them. Its "Estimates used" lacks `tray_roll_stiffness` (an estimate) and `load_cog_front`'s role in the roll. <br>- `lug.scad` and `top-lug-rail.scad` do not cite ADR-0034 or R-36. <br>- `top-lug-rail.scad` still says the rail is "greased with the chain's food-grade lubricant". `parameters.scad` and its own cut list now say an NSF H1 grease (H-11). | Add the IDs and the estimate. Correct the grease wording. |
| S7 | M1, M3 | minor | `side-view-2d.scad:507-517` (tipping INFO); `top-transfer-stiffness.md` §6; `parameters.scad:108` | **Tipping assumptions.** <br>**Backwards.** "Backwards is the same" holds only for a tray's centre of gravity at mid-depth. The front wall is 15 mm high, the back wall full height, and the side walls slope at the front. By my estimate the plywood box's own centre sits about 135 mm from the front, which puts the 3 kg tray's at about 118 mm. Backwards then needs about 2.9 kg/l, not 3.56, within about 43 mm of the back face. P0 still stands. <br>**Reference faces.** 40.1 mm is from the tray's outer face, and 23.5 mm from the wall's inner face; the text mixes the two. <br>**`load_cog_front`.** The 50 mm is said to be the nearest the load comes to the front. The study's own row of 75 mm tins is centred at 46.5 mm, which raises the front lug's moment about 3 %. | Compute `tray_cog_x` from the tray's parts, or mark the mid-depth centre as an estimate in the INFO and give the backward figure. Name the reference face in each figure. Re-state `load_cog_front` as a design case, not the nearest possible. |
| S8 | M3 (a check's label against what it counts) | minor (behind the fixed front, so K-05 may not apply there; the deficit predates this change but grows with it) | `side-view-2d.scad:222-225` | **The bottom K-05 gap counts neither the runner drop nor the roll.** The probe shows that the "tray to carcass" check's 25.0 mm is the bottom gap, at the nominal tray height. At the bottom transfer the tray sits 1.8 + 0.73 mm lower on the runner rail: 22.5 mm. At rest, the crept roll lowers a tray's front edge about 1.13 mm (my calculation), and the lugs' sag and the pin error add to that. | Either count those drops in the bottom term, or state in the check that the bottom gap lies behind the fixed front and is not a K-05 gap. If so, assert only the reachable walls, as the study §6 reasons for the bottom places. |
| S9 | M1 (figures in the design documents against the models) | minor | `top-transfer-stiffness.md` §1 table and §6; `mechanism.md:25, 309`; study §7 rig | **Small mismatches.** <br>- §1 gives 70.2 N and 2901 N·mm for the frame's pull on the front lug. The model gives 69.85 N and 2888 N·mm (`side-frame.scad` INFO). <br>- §6's "it was 1.77°" is the figure for the 1 mm runner drop of tray-support.md. With the previous 1.2 mm it was about 1.97°. <br>- `mechanism.md` gives "30.4 mm between stacked trays at rest" and "grow to 30.4 mm". The side view checks 31.65 mm nominal (about 30.5 mm with the crept roll). <br>- §7's two lug gauges "30 mm apart between the wall and the side frame" do not fit: there are 29 mm from the wall's outer face (u = 9) to the frame (u = 38). <br>- The hang-test INFO types "10 kg" instead of printing `tray_load`. <br>- The tilt INFO (1.6°) and mechanism.md's "about 1.6 degrees" leave out the roll's 0.48 mm. | Correct the figures. Place the lug gauges outboard of the frame, or closer together. Print `tray_load`. Say that the tilt angle excludes the roll, or include it. |
| S10 | m2, outside the checklist | minor | `parameters.scad` (`lug_rest_sag` beside the roll); study §7 "Reading" | **The hang test reads the plywood root give twice.** `lug_rest_sag` includes the root's give in the plywood (`lug_root_give`), which is also part of what a hang test measures as roll. §7 subtracts `lug_rest_sag` "at the pin" (0.097 mm). At the groove the steel and root give amount to less, and the root give belongs to the roll. The effect is a few per cent of the turn. | In the reading, subtract only the steel's share at the reading's position, and let the root give count in the measured k. Or keep it, and say that the runner margin counts the root give twice (conservative). |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 13 files, libraries included: no warning, no ERROR |
| B2 | pass | Every claimed check runs and is listed. The changed lines are the runner margin, lip margin, tilt and lead-in (side view), and the flat bar (top lug rail) |
| B3 | pass, remark S5 | 34 of 35 header runs in the changed files stop with ERROR. Six runs of my own show each roll-affected check failing on its own |
| B4 | pass | The values match ADR-0034's decision: 1.0e6, 0.8, 1.8, 1.2, 0.22 and 5.25 mm. ADR-0028's checks are kept |
| B5 | pass, nit S9 | The new values are in `parameters.scad`. "10 kg" is typed in an INFO string |
| M1 | S2, S7, S9 | `plywood_creep` cites S-90. `tray_roll_stiffness` is marked as an estimate. The derived figures match mechanism.md except the stacked-tray gap (S9) |
| M2 | pass | The roll terms are closed-form and linear along the depth, evaluated at the extremes. The motion sampling is unchanged |
| M3 | S1, S3, S4, S8 | The roll is counted in every margin it touches, with the right sign. The lead-in argument holds for any k |
| M4 | pass | The side view and part renders show what the headers say. The roll is not drawn (a budget) |
| M5 | S5, S6 | |
| M6 | S1, S2, S3 | |
| m1 | pass | Unchanged palette |
| m2 | pass, remark S10 | `lug_wall_estimate` and `sag_wall_estimate` are gone. `wall_strip_width` is used again. No new unused value |
| m3 | pass | `scripts/render-parts.sh` runs from an empty `build/parts` |

## Notes outside the checklist

- **Creep load factor.** EN 1995-1-1 applies (1 + ψ2·kdef) to variable
  loads. A stored kitchen load is quasi-permanent, ψ2 about 0.8, so its
  factor is about 1.64, not 1.8. Using 1.8 for the whole load is
  conservative, and it partly offsets S3's doubling for connections.
- **The model's lead-in check at the bottom transfer is also conservative
  with the roll.** On the runner rail, the frame holds the lug at its
  groove, so the lug's end rises relative to the frame.
- **The decision itself.** With S2's corrected estimates, R1 (budget and
  test) still keeps its value: it measures before cutting. But the
  likelihood of S5 is now high. The maintainer may prefer to build the
  hang-test tray with S5 ready to fit, or to test both builds at once.

## Producer's corrections

| ID | Correction |
| --- | --- |
| S1 | The hang test's predictions now come from the load alone, which is what gauges zeroed on the empty tray read: `roll_load_turns()` in `parameters.scad`, printed by the side view (front lug 6.25 mrad under 4374 N·mm at 0.7e6). The study's reading takes the root moment from the weighed load and its measured centre, and the load's position is "from the tray's front face". |
| S2 | Accepted: the contents add to the roll. `parameters.scad` adds `roll_contents_turn` (3.7 mrad), and `lug.scad` prints the bare box at 0.33e6. A plane frame of the cross-section gives 0.36e6 (0.42e6 without the contents). The bare box cannot be carried (at 0.35e6 the tilted top tray leaves 23.9 mm to the tray below), so ADR-0034 now fits every tray with a steel top frame (flat bar 20 × 4 on the walls' top edges, about 2.6e6 in the same frame model) and carries 0.7e6, a quarter of that. Step 6 of the hang test has predicted lug turns (1.6 and 3.4 mrad) and front drop (none). The contents' term is not carried as a separate term at the transfer: with the frame, the floor no longer carries the roll, and the hang test's step 6 measures what is left. |
| S3 | The plays are set for the design value with no margin, on purpose, and the documents now say so: runner drop 2.0 mm, lip play 1.26 mm, tilt allowance 5.65 mm hold at 0.7e6 and a creep factor of 0.8; breaking runs at 0.65e6 and at a creep factor of 1.0 fail. The 0.74e6 limit is gone from every document. The doubled kdef for joints is named in the study, R-36 and S-90, to confirm in the source; the hang test's 7-day reading and its ladder take the creep of the real tray. |
| S4 | The flat bar's root is stated as fixed in the study and parts.md, with the joint stiffness the next slice needs (about 1.8e8 N·mm/rad), or the share is taken from elsewhere. |
| S5 | The breaking run is now `front_wall_height=21`; 20 mm is the highest wall that passes. |
| S6 | The side view traces ADR-0033, ADR-0034, ADR-0035, D-14, R-31, R-32, R-36 and lists the roll's estimates; `lug.scad` and `top-lug-rail.scad` trace ADR-0034 (and R-36 for the lug); the grease wording in `top-lug-rail.scad` names H-11. |
| S7 | The tipping comment and INFO now say forwards and measure from the tray's front face; the backward case is stated as somewhat easier (about 3.3 kg/l with the 3.4 kg tray, scaled from your 2.9) in ADR-0035 and the study. The 46.5 mm row of tins is no longer used as a confirmation: ADR-0035 tests a tray actually tipped by hand. |
| S8 | A new INFO in the side view states the bottom drops (roll at rest, runner drop and pin error) and that the bottom places lie behind the fixed front (D-14), so that gap is not one a finger reaches. |
| S9 | Figures refreshed with the 3.4 kg tray: 70.9 N and 2931 N·mm in the study; the bottom tipping angle given as about 2.9° (scaled); 32.05 mm between stacked trays in mechanism.md; the hang-test gauges are 20 mm apart and the side frames are off during steps 1 to 5; the INFO prints `tray_load`; the tilt INFO also prints the front drop with the roll and its angle over the depth. |
| S10 | The reading no longer subtracts `lug_rest_sag`: two gauges 20 mm apart close to the wall read the lug's turn, and the lug's own bending between them is negligible. |
