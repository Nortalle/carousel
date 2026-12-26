# Review: Q-04 framing figures in the models (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes on top of 5b3995c to
  `cad/lib/parameters.scad` (`front_wall_height` 15, `carrier_allowance` 0,
  `strip_framing` 84, new `framing_inner_depth` and `k02_target`),
  `cad/assemblies/side-strip-plan-2d.scad` (usable-volume check against K-02
  for SC-11, check that A2 fits the framing strip, volume INFO lines, header)
  and `cad/assemblies/side-view-2d.scad` (item-height INFO line; SC-07 and
  side-wall checks with the new parameters). Read against ADR-0029 (new,
  untracked), D-16 and D-15 in `docs/00-framing/scope.md`, K-02 and the
  target cabinet table in `docs/00-framing/README.md`, "Usable volume" in
  `docs/00-framing/glossary.md`, SC-11 (`features/store-items.feature`),
  SC-07 (`features/hold-a-tray-at-the-front.feature`) and the changed parts
  of `docs/02-design/mechanism.md`.
- Verdict: **changes requested**, for one major finding. All four files
  pass the gate. The 9 plan-view and 31 side-view checks run and pass. The
  two new checks fail when broken. Every figure that ADR-0029, D-16 and
  mechanism.md quote matches the log. The major point is the base of K-02
  (Q1). The check divides by the framing's 0.201 m³, which uses a usable
  depth of 520 mm. The framing table defines that depth as the carcass
  depth less the back panel and the front clearance, and with the 3 mm
  front clearance of D-15 the model's own `usable_depth` is 537 mm. Against
  537 mm the unit stores 23.9 %, and the K-02 check fails. Neither the
  parameter nor ADR-0029 says which base is meant. The other findings are
  minor.

## Checks run

1. Gate in the image `carousel-dev`, `openscad --hardwarnings -o
   build/rm/<name>.echo`, for `side-strip-plan-2d.scad`, `side-view-2d.scad`,
   `parameters.scad` and `kinematics.scad`. The library logs are empty, as
   expected. No `WARNING` and no `ERROR` line in any output.
2. Plan-view log: 9 CHECK lines, all "ok" (7 at HEAD, plus the two new
   ones):
   - usable volume of A2 in the reference cabinet (K-02, SC-11):
     0.246934 ≥ 0.24;
   - A2 fits the framing strip (ADR-0029): 83.8 ≤ 84.

   The volume INFO lines give, with items of 125.7 mm: A 25.0 % (strip
   81.8 mm, tray 350.4 mm), A2 24.7 % (83.8 mm, 346.4 mm), A2 with belts
   everywhere 27.1 % (68 mm, 378 mm).
3. Side-view log: 31 CHECK lines, all "ok", the same set as at HEAD. With
   the new parameters:
   - SC-07: 151.7 ≤ 154.7 (125.7 mm item, 6 mm over the floor to clear the
     15 mm front wall, 20 mm hand allowance);
   - lugs stand on the tray side walls: 2.116 ≥ 0;
   - item height INFO: 125.7 mm.
4. Hand calculation of K-02, against the glossary ("the sum of the inner
   volumes of all trays, up to the height items can have on each level")
   and the framing ("564 × 520 × 684 mm ≈ 0.201 m³"):
   6 × (346.4 − 18) × (218 − 18) × 125.7 = 49.54 × 10⁶ mm³, over
   200.60 × 10⁶ mm³ = 24.69 %. It matches the log. The model's
   `usable_height` (684) and `inner_width` (564) equal the framing table.
   With the model's `usable_depth` of 537 mm the base is 207.16 × 10⁶ mm³
   and the ratio 23.91 % (Q1).
5. ADR-0029 and D-16 against the log and my arithmetic. These match:
   - 83.8 mm strip, 346.4 mm tray, 125.7 mm items, 24.7 %;
   - 151.7 mm needed and 154.7 mm free for SC-07, 2.1 mm lug margin;
   - the framing's 28.1 % (6 × 456 × 204.5 × 100.75 mm);
   - the 28 %, 2 % and 25 % factors, and 12 % below the framing;
   - belts: 68 mm, 378 mm, 27.1 %;
   - 40 mm front wall option: items up to 103.7 mm, 20.4 %.
6. Breaking runs (`-D`, `ERROR` lines grepped in the `.echo` files):
   - `k02_target=0.25` (header): fails, "option A2 stores 0.246934 of the
     reference cabinet, under 0.25".
   - `strip_framing=80` (header): fails, "option A2 needs a strip of
     83.8 mm, over the framing's 80".
   - `strip_framing=83.7` (mine): fails the same way; the strip check has
     0.2 mm of margin.
   - `framing_inner_depth=537` (mine, Q1): fails, 0.239117 under 0.24.
   - `tray_wall=10` (mine): still passes K-02 at 24.1 %.
   - `front_wall_height=120` (header): fails SC-07, 256.7 > 154.7.
   - `front_wall_height=19` (mine): fails SC-07, 155.7 > 154.7; 18 mm is
     the highest front wall that passes.
   - `front_wall_height=12` (mine): passes, including the lug margin.
7. Renders:
   - Plan view with the header's command
     (`build/rm/side-strip-plan-2d.png`, 1200 × 900), and at 3600 × 2700
     for the labels. Each panel title reads "strip 83.8 mm (framing 84)".
     The red framing line lies just outboard of the A2 stack, inside the
     gap band, and the caption names it. At the header's size the labels
     are about 5 px high (Q6).
   - Side view, frames `cycle=0` at `phase=0` and `phase=0.75`, and a
     3000 × 2700 frame of the top place. The side walls now slope from the
     15 mm front wall. The front lug sits just under the slope. The item
     space is drawn to full height.
   - `scripts/render-side-view.sh` from the host. It clears
     `build/side-view-2d/` first, exits 0 and writes 105 files. Its
     `checks.echo` has the same CHECK lines as my gate log. I looked at
     `flap-180.png`.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| Q1 | M1, M6 (K-02, SC-11) | Major | `parameters.scad` `framing_inner_depth = 520`; `side-strip-plan-2d.scad` `reference_volume`; ADR-0029; framing target cabinet table | **Two depths for one quantity.** The K-02 base is `inner_width × framing_inner_depth × usable_height`, with 520 mm typed from the framing table. That table defines the depth as "carcass depth minus back panel and front clearance". 520 = 560 − 20 − 20 used the 20 mm front clearance that D-15 reduced to 3 mm. The same file derives `usable_depth` = 560 − 20 − 3 = 537 mm, and the trays and gaps use those 537 mm. **The pass depends on the choice.** Against 520 mm the unit stores 24.69 %. Against 537 mm it stores 23.91 %, and the check fails (`-D 'framing_inner_depth=537'`). K-02 has only 0.7 points of margin, so the denominator decides the result. Neither the comment ("usable inner depth (estimate), base of K-02") nor ADR-0029 says that the base is frozen at 520 mm whatever the design's front clearance. The parameter's name and comment also echo `usable_depth`, which has another value in the same file. The glossary adds a third wording: "compared with the carcass inner volume". | **Decide and record.** I recommend option (a): keep the base fixed. The reference volume is a property of the reference cabinet, so a design clearance should not move it. Rename the parameter, for example `reference_inner_depth`. Comment it as "framing target cabinet table, 520 mm (20 mm front clearance); fixed as the base of K-02, not `usable_depth`". Say so in ADR-0029 and in the origin column of the framing table. Align the glossary's wording with K-02. Option (b): base K-02 on the model's depth, which gives 23.9 %. Then K-02 or the design has to change. Either way, add an INFO line with the other ratio, and report the choice to the maintainer. |
| Q2 | M3 (K-02) | Minor | `side-strip-plan-2d.scad` `a2_volume = usable_ratio(tray_width("A2"))` | The checked volume uses the tray width of the strip the stack needs (83.8 mm, tray 346.4 mm). The framing reserves 84 mm, so its tray is 346.0 mm. The difference is small (24.66 % against 24.69 %). Still, the check certifies a tray 0.4 mm wider than the framing allows, and the two checks do not bound each other in that direction. | Check K-02 with the framing's tray, `inner_width - 2 * (strip_framing + gap)`, or with the smaller of the two widths. Print the width used. |
| Q3 | B3, M5 | Minor | `side-view-2d.scad` header, breaking runs; `side-strip-plan-2d.scad` header | SC-07 now has 3 mm of margin. The header's only run for it, `front_wall_height=120`, is far from the limit and does not show how thin the margin is. `front_wall_height=19` fails (155.7 > 154.7). K-02 counts every item to its full height only because the side view's SC-07 check holds at the front top place (ADR-0029 driver). The plan-view header does not say that this check depends on the other file. | Record `-D 'front_wall_height=19'` (SC-07, ADR-0029) in the side-view header. In the plan-view header, note that the item height counted for K-02 relies on the SC-07 check of `side-view-2d.scad`. |
| Q4 | M5 | Minor | headers of `parameters.scad`, `side-view-2d.scad`, `side-strip-plan-2d.scad` | `parameters.scad` "Traces to" stops at ADR-0027, but it now holds ADR-0028 and ADR-0029 (D-16) parameters. The side-view "Traces to" does not cite ADR-0029 or D-16, although its front wall, item height and SC-07 values now come from them. The plan-view list "Estimates used" leaves out `framing_inner_depth`, a framing estimate, and `k02_target`, an estimated criterion. | Add ADR-0028, ADR-0029 and D-16 to the `parameters.scad` header, and ADR-0029 and D-16 to the side-view header. List both new values in the plan-view header. |
| Q5 | M6 | Minor | `docs/02-design/README.md` "Decided" and "Open choices" | The page still says "low front wall of 40 mm (D-15)". It also lists "the framing figures that the side strips change (strip, tray width, item height, Q-04)" as open, but D-16 now answers them. | Write "15 mm (D-16)". Remove the strip, tray width and item height from the open choices and cite D-16. Leave K-01 there, and the rest of Q-04. |
| Q6 | M4 | Minor (from before this change) | `side-strip-plan-2d.scad` header, render command | At the header's `--imgsize=1200,900`, `--viewall` leaves the drawing in the middle third of the image. The layer labels and the legend are then about 5 px high and cannot be read; they can at 3600 × 2700. The new caption, "red line: framing strip 84 mm", is the only key to the line that the new strip check is about. | Raise the header's image size, for example to 3600 × 2700, or give a fixed camera that frames the panels and legend. Optionally add the red line to the legend. |

## Checklist

| Item | Result |
| --- | --- |
| B1 | Pass: all four files, no warning, no ERROR; the render script exits 0 |
| B2 | Pass: 9 plan-view and 31 side-view checks run, pass and are listed |
| B3 | Pass: both new header runs repeated and they fail; the SC-07 run fails too; Q3 |
| B4 | Pass: the parameters and checks implement ADR-0029 and D-16 (84 mm strip, 15 mm front wall, no carrier room, K-02 at 24 %, 25 mm gaps kept). Q1 is about which base the ADR means, which it leaves unsaid; the model does not contradict it |
| B5 | Pass: every framing value is in `parameters.scad` (`strip_framing`, `framing_inner_depth`, `k02_target`); the "0.201 m3" in the plan view is a comment |
| M1 | Q1. Each changed parameter cites its source (ADR-0029, K-02, the framing table), and its value equals that source |
| M2 | Pass: the new checks are closed-form; the side view samples as before |
| M3 | Q2 |
| M4 | Side view: pass. Plan view: Q6 |
| M5 | Q3, Q4 |
| M6 | Q1, Q5. mechanism.md, ADR-0029 and D-16 match the log (checks run, item 5) |
| m1 | Pass: no colour change |
| m2 | Pass: the removed `framing_tray_width`, `item_height_free` and `relative_volume` leave no use behind; `carrier_allowance = 0` stays in use in `item_height` and records the choice |
| m3 | Pass: `scripts/render-side-view.sh` runs from a clean output folder |

## Producer's corrections

The maintainer let Claude decide on its own recommendations.

| Finding | Action |
| --- | --- |
| Q1 | The K-02 base stays fixed at the framing's 0.201 m³, the volume every earlier figure used (choice; the maintainer is told). The parameter is renamed `reference_inner_depth`, and its comment says it does not follow `usable_depth`. ADR-0029, the framing's target-cabinet note and the glossary say the same. The plan view adds an INFO line with the ratio against the 537 mm usable depth (23.9 %). |
| Q2 | The K-02 check uses the tray of the wider of the needed and the framing strip: 84 mm, tray 346.0 mm, 24.66 %. |
| Q3 | The side-view header records `front_wall_height=19` (18 mm is the highest wall that passes; the run fails at 155.7 > 154.7). The plan-view comment says that items count at full height because the side view checks SC-07. |
| Q4 | `parameters.scad` traces to ADR-0028, ADR-0029, D-15, D-16 and K-02. The side-view header cites ADR-0029, D-15, D-16 and R-29. The plan-view estimate list names `reference_inner_depth`. `k02_target` is a criterion, not an estimate, and its comment cites K-02. |
| Q5 | `docs/02-design/README.md` is updated (15 mm wall, D-16 figures, what remains open). |
| Q6 | The plan-view header renders at 2400 × 1600, where the labels and the legend can be read. |
