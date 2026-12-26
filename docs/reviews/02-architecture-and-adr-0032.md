# Review: tray support study and ADR-0032, a fixed tray with a removable bin, a captured back lug and a steel path to the back wall (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes: new `docs/02-design/tray-support.md`;
  new
  `docs/decisions/0032-hold-the-tray-on-a-fixed-skeleton-with-a-removable-bin-and-a-captured-back-lug.md`
  and its row in `docs/decisions/README.md`; Q-12 in
  `docs/00-framing/scope.md`; R-32 in `docs/00-framing/risks.md`; the status
  note of ADR-0031; `docs/02-design/README.md`; `docs/02-design/mechanism.md`;
  the status line of `docs/02-design/parts.md`; the "Proposed" entry of
  `CHANGELOG.md`; the "Producer's corrections" sections of
  `docs/reviews/02-openscad-modeling-parts-slice-1.md` and
  `docs/reviews/02-architecture-and-adr-0031.md`. For checking: the framing
  (`README.md`, `scope.md`, `risks.md`), `docs/01-scenarios/README.md`,
  `features/store-items.feature`, `features/use-the-front-and-the-trays.feature`,
  `features/use-the-unit-seated.feature`, ADR-0026, ADR-0028, ADR-0030,
  ADR-0031, `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
  `cad/parts/lug.scad`, `cad/assemblies/side-view-2d.scad`,
  `cad/assemblies/side-strip-plan-2d.scad`, the ADR template, `CLAUDE.md`,
  the `architecture-and-adr` and `project-conventions` skills.
- Verdict: **changes required**. The study is right that the tray, as held
  today, cannot come out without tools, and it is right to send the K-02
  and IN-06 changes to the maintainer as a proposed ADR. Most of its
  arithmetic checks out (45.4 mm, 3.6 %, 9.6 N·m, −4.4 % and −6.3 %,
  −1.8 %). But four points the recommendation rests on do not hold.
  (1) The bin must pass between the lugs' short legs, which stand 8 mm
  inside each side wall. That roughly doubles its volume cost: K-02 comes
  to about 22.0 to 22.4 %, under the 23 % proposed (F2). (2) The tipping
  problem is stated with the wrong load case. The lip and the runner rail
  of ADR-0028 already hold the trays at the top and bottom places. A
  keeper "two links up" lies on the sprocket arc at the top places. And T1
  does nothing against tipping backwards. So the claim "T1 removes the
  tipping failure for any load position" is false (F3). (3) The bin's flat
  pattern does not fit the reference laser, and the new material has no
  source (F4). (4) The ADR bundles three decisions, only one of which needs
  the maintainer (F1).

## Checks run

1. Rendered in `carousel-dev` with `openscad --hardwarnings`:
   `cad/assemblies/side-strip-plan-2d.scad` and
   `cad/assemblies/side-view-2d.scad` (output to `build/review32/`, which is
   ignored). No `ERROR` or `WARNING`. Figures used: K-02 = 0.246633 with the
   framing strip (tray 346 mm wide, 328 × 200 mm inside, items 125.7 mm);
   worst pin error ±0.727 mm; lip play and runner rail drop over it,
   0.2726 mm; top transfer tilt 1.330°, front drop 3.911 mm against 4 mm;
   a lug arriving low at its pin, 3.338 mm against the 4 mm lead-in;
   182.0 N per back lug at the top transfer. A short echo file gave
   tray_height 134.7, tray top at the front top place 793 mm, top_y 822 mm,
   sprocket radius 26.534 mm, 13 links per pitch, 7 pins per loop,
   lug_share(50, 1) = 0.0362 and lug_rest_load 56.73 N.
2. Tipping, recomputed:
   - the back lugs lift off when the combined centre of gravity reaches the
     front lug: (12 × 56 − 2 × 109) / 10 = **45.4 mm**, as stated. At 50 mm
     the back lug keeps (59.83 − 56) / 106 = **3.6 %**, as stated;
   - a load of mass m at x tips the tray when m (56 − x) > 2 (109 − 56)
     = 106 kg·mm. At x = 46.5 mm (a 75 mm tin against the 9 mm front wall:
     9 + 37.5, not 46) it needs **m > 11.2 kg**, more than the 10 kg of K-04;
   - one row of 75 mm tins across the 328 mm inside holds 4 tins, about
     1.6 kg (3 kg at most). For 3 kg to tip the tray, its centre must lie
     within 56 − 106 / 3 = 20.7 mm of the front, so the items could be at
     most about 23 mm deep;
   - a hand pushing down on the front wall (x ≈ 4.5 mm) of an empty tray
     tips it from 2 × 9.81 × 53 / 51.5 = **20 N**, and from 121 N with 10 kg
     at the middle;
   - the lugs are symmetric (56 and 218 − 56). The front lugs lift off when
     the combined centre of gravity passes the back lug, at a load centre
     beyond (12 × 162 − 218) / 10 = **172.6 mm**. The model already uses
     this symmetry (`lug_rest_load` takes both cases).
3. Restraints that exist today (`kinematics.scad`):
   - `hold_down` (the lip) runs from `support_span[0] + side_full_x` to
     `support_span[1]`, 1 mm over the tab, at the height of the **top
     places of both columns**. So at the front top place, a tray tipping
     either way lifts its tab, the top edge of the side frame held on the
     lugs, into the lip after hold_down_gap plus the pin error;
   - `runner_rail` runs under the whole `support_span` at the **bottom
     places**, 1 mm below the runner;
   - only places 1 and 2 of each column have no restraint, and no user
     reaches them.
4. Keeper geometry: `loop_top_y(lg) = support_y(top place, lg) − pin_radius`,
   so the pin at each top place sits at the top tangent of its loop. Two
   links further up the chain is 2 × 360 / 13 = 55.4° round the 26.5 mm
   sprocket: 21.8 mm up, 11.5 mm towards the loop's centre, and turned by
   55°. A lug tilted by the top transfer's 1.330° spans
   8 + 36.8 × tan 1.33° = **8.85 mm** vertically, against a slot of
   8 + 0.5 mm.
5. Volume: with the bin walls inside the tray's 328 × 200 mm and its floor
   on the tray floor, 1.5 mm sheet and 0.5 mm clearance give −4.35 %
   (24.66 → 23.59 %), and 2 mm sheet with 1 mm clearance gives −6.29 %
   (23.11 %), as stated. The lugs' short legs (`lug.scad`: 8 mm thick,
   36.8 mm long, 42 mm below the lug's underside, inside the tray against
   the wall, 3 mm above the floor at the front lug) narrow the clear width
   to 328 − 16 = 312 mm. A bin that passes them gives **−9.1 %
   (22.43 %)** and **−11.0 % (21.96 %)**. R2's 12 mm walls: 6 / 328 =
   −1.8 %, as stated.
6. Bin flat pattern: (324 + 2 × 124.2) × (196 + 2 × 124.2) =
   **572 × 444 mm**, against the reference laser's 610 × 305 mm (framing,
   reference fablab; `laser_bed`).
7. Lug root: 182.0 × 52.5 = 9555 N·mm (9.6 N·m), as stated. A 100 mm strip
   of 9 mm plywood (I = 6075 mm⁴, E = 9000 N/mm²), as a cantilever 68 mm
   long from the floor: θ = 9555 × 68 / (9000 × 6075) = 0.0119 rad, so
   0.62 mm at 52.5 mm. The order of magnitude matches the study. The front
   lug at rest: 56.7 × 84.4 = 4785 N·mm; scaled from the same range, it
   gives 0.07 to 0.56 mm at its pin.
8. S1 as a member: a member running along the depth from the lug's root to
   the back wall carries a moment about the depth axis as torsion. Its
   twist over 47 mm, seen at the rail (52.5 mm), is θ = M L / (G J), with
   G = 80000 N/mm²: L 30 × 30 × 3 angle (J = 540 mm⁴) **0.55 mm**; 40 × 8
   flat bar (J = 6827 mm⁴) 0.043 mm; 20 × 20 × 2 tube (J ≈ 11660 mm⁴)
   0.025 mm. These are estimates made here, joint slip not included.
9. S2: from `tilt_drop` in `side-view-2d.scad`, the front drop grows by
   218 / 56 = **0.39 mm per 0.1 mm** of support sag, and the front lug's
   arrival low at its pin by 162 / 56 = 0.29 mm per 0.1 mm.
10. Links and anchors of the eleven changed or new documents were checked
    with a script. All resolve, except a "…" placeholder quoted in the
    findings table of the old 0031 review, which is not a link.
11. Text: no trailing whitespace, and a final newline in both new files.
    The study has about 1800 words, the ADR about 1350.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B1, B2 | blocking | ADR-0032 title, "Considered options", "Decision outcome"; tray-support.md "Recommendation" | **Three decisions are in one record, and only one of them needs the maintainer.** The options vary along three independent axes: removal R1 to R4, tipping T1 to T3, and lug root S1 and S2. The title states two of them ("Keep each tray in the unit, lift out a bin … and capture the back lug") and leaves S1 out. The study's own argument for coupling holds only for R1 and S1: a tray that stays in the unit can take a bolted steel path. T1 appears unchanged in every combination ("R4 + T1 + S1", "R2 + T1 + S1"), so it is a separate decision. R affects framing values (K-02, K-06, IN-06) and must wait for the maintainer. T and S are design choices under the delegation, and they rest on geometry that is not yet modelled (keeper path, S1 member). Bundling them makes the maintainer decide engineering details along with the scope. One combination is not coherent: "R2 + T1 + S1". S1 bolts the lug's root to the tray's back wall, while R2 lets the tray slide off lugs that stay in the strip. The R2 row of the study itself says "the lug roots are still plywood". The ADR-0031 review (F4) already asked for this kind of split. | Keep ADR-0032 for the removal and cleaning decision only (R1 against R4 against R2 against R3), with its K-02 and IN-06 consequences, for the maintainer. Move T and S into their own ADRs, or into the revised ADR-0031 after the side view and part models check them. Drop "R2 + T1 + S1", or say what R2 would use for the lug root. Make the title state the single decision. |
| F2 | B3, M1 | blocking | tray-support.md "Options / Removal", R1 row; ADR-0032 outcome ("The cost is 1 to 1.5 points"), "Bad" consequences ("about 4 mm of width"); Q-12; CHANGELOG | **The bin's volume cost leaves out the lugs' short legs, so K-02 at 23 % is not reached.** Each lug's short leg hangs inside the tray against the side wall: 8 mm thick, 36.8 mm long, from 3 mm above the floor up to the lug (`lug.scad`; ADR-0031). The bin cannot be notched around them. A notch leaves a strip of bin wall under the leg, which stops the bin sliding forward. Lifting the bin clear would take a 59 to 85 mm lift, and there are 29 mm above the front top tray. So the bin must fit within 328 − 2 × 8 = 312 mm. Then the cost is −9.1 % (22.4 %) with 1.5 mm sheet and 0.5 mm clearance, or −11.0 % (22.0 %) with 2 mm sheet and 1 mm clearance (check 5), not −4.4 to −6.3 %. Items lose about 21 mm of width, not 4. The S1 brackets near the back corners also take room that the bin must clear, and they are not counted either. The figure is the main cost the maintainer is asked to accept, so the error changes the decision's terms. | Recompute the R1 cost with the bin clear of the short legs and of the S1 member, and state the clearances used. Propose the K-02 value that results (about 22 %), or change the lug fixing so that nothing stands inside the tray's side walls, and give its cost. Update Q-12, the ADR, the CHANGELOG entry and the "What changes" list. |
| F3 | B2, B3, B5, M1 | blocking | tray-support.md section 2 and T1 row; ADR-0032 problem 2, outcome ("T1 removes the tipping failure for any load position"), options T2 and T3; R-32 | **The tipping problem is stated with the wrong load case and misses the restraints that exist, and T1 as described does not do what is claimed.** <br>(a) **Items alone hardly tip a tray.** A row of tins at 46.5 mm (9 + 37.5) is behind the 45.4 mm threshold even at 10 kg. Tipping there needs m > 11.2 kg, while one row of tins is about 1.6 to 3 kg (check 2). R-32 and the ADR repeat "a row of tins … about 46 mm" as the cause. <br>(b) **The real case is a hand load,** at the front top place, which is the only place a user reaches. About 20 N on the front wall of an empty tray tips it. This is SC-14, R-14 and IN-03 ("stays in place when bumped or pulled"), and SC-49 puts an item at the back of the tray. None of them is cited. <br>(c) **The existing restraints are not mentioned.** At both top places the lip of ADR-0028 lies 1 mm over the tab, so a tray tipping either way meets it after about 1.7 mm (check 3). At the bottom places the runner rail lies 1 mm under the runner. The unrestrained places, 1 and 2 of each column, see item loads only. This status quo ("T0") is missing from the options. <br>(d) **Tipping backwards is symmetric:** the front lugs lift off when the load's centre passes 172.6 mm. A keeper on the back lug alone, which is a single point at the lug's x, is a hinge and does not stop that. <br>(e) **"Two links up" lies on the sprocket arc at the top places,** where the pin sits at the top tangent (`loop_top_y`). There the keeper is 21.8 mm up, 11.5 mm off and turned by 55°, so it holds nothing (check 4). <br>(f) **A keeper on the same bracket as the pin conflicts with ADR-0028 (B5).** Such a bracket would hold the lug at the top places, but the 1.33° tilt of the top transfer makes the 36.8 mm lug span 8.85 mm. It would wedge in a slot of 8.5 mm (0.5 mm of play), and it would enter the receiving slot only with play for the tilt and the ±0.73 mm pin error as well. | Restate problem 2 with the loads that can occur: hand loads at the front top place (SC-14, R-14, IN-03, SC-49), item loads in the column places, both directions. Count the lip and the runner rail as existing restraints, and check that their lengths cover the tab and the runner for both tipping directions. Add "T0: rely on the lip and the runner rail, plus a check that the densest plausible load cannot tip a tray in places 1 and 2" as the status quo option. Give T1 a geometry that works at every place where it is needed, and say how backward tipping is held. Size its play against the 1.33° tilt and the pin error. Correct R-32 to match. |
| F4 | B4, M7, B5 (K-11) | blocking | ADR-0032 outcome ("laser-cut from 1.5 to 2 mm polypropylene sheet … food-safe"), drivers, "More information"; tray-support.md R1 row | **The bin, a new material and process, has no source, and it does not fit the reference laser.** The outcome rests on four claims: 1.5 to 2 mm food-contact polypropylene sheet can be bought, it laser-cuts cleanly, it folds into a durable bin, and it is food-safe. None is sourced. "Laser-cut polypropylene is common" is the only support. The bin's flat pattern is about 572 × 444 mm (check 6), larger than the reference laser's 610 × 305 mm in its short direction, so it breaks K-11's first clause on that machine. The CNC router or a larger laser would do, but the ADR says "laser-cut". Availability and repairability of the bin (a spare, a second supplier, the sheet size sold) are not among the drivers, which the skill asks for a material. | Cite a supplier page for food-contact PP sheet of the thickness and size needed (with its food-contact declaration), and a source on cutting and scoring PP on a CO2 laser or a router. Assign the bin to a reference machine that fits it, or split it into pieces joined without glue, and check K-11. Add availability and repairability to the drivers. |
| F5 | B3, M9 | major | tray-support.md S1 row ("plain construction"), "Recommendation"; ADR-0032 outcome and "Bad" consequences | **S1 is called plain construction, but no figure shows that it meets the 0.05 mm share.** <br>(a) **It works in torsion.** A member along the depth from the lug's root to the back wall carries the moment about the depth axis as torsion, the weak mode of open steel sections. An L 30 × 30 × 3 twists 0.55 mm at the rail, a 40 × 8 flat bar 0.043 mm, a 20 × 20 × 2 tube 0.025 mm (check 8, estimates). <br>(b) **The steel lug is already over its share.** The study's own figures (0.03 mm for the lug, plus 0.03 mm for the short leg's bending, P3) exceed the 0.05 mm share before S1's twist and the slip of its bolted joints in plywood. <br>(c) **The front lug is left out.** It "keeps the side wall, its sag at rest budgeted against the runner and lip margins", with no figure. Scaled from the study's range it sags 0.07 to 0.56 mm at its pin under a permanent load (check 7), before plywood creep. The runner rail drop leaves 0.27 mm over the pin error. | Size S1 with a figure: section, length, torsion, joint slip and the short leg, against the share or the whole tilt budget. If it does not fit, say which budget changes. Give the front lug's sag at rest, with a creep factor for plywood under a permanent load, against the runner-rail and lip margins. Mark these as estimates, and name the model that will check them. |
| F6 | M9, M2 | major | tray-support.md section 3 ("an upper bound made here"); ADR-0032 problem 3 | **The wall stiffness range is not a bound, and S1 depends on it.** The 100 mm strip cantilevered from the floor ignores the back wall. Its corner is 47 mm from the back lug, nearer than the 68 mm to the floor, so the strip estimate is likely too soft. It also takes the floor joint as rigid, though the joint is screwed without glue (K-09), which makes it too stiff. So "up to 0.7 mm" is not an upper bound, and the reviewer's 0.09 mm is not a lower one. Whether the wall fails its share at all, the premise of S1, rests on an unmeasured stiffness. A 9 mm plywood corner offcut, a lug, a weight and a dial gauge would settle it in an hour. | Call the range an estimate with its assumptions, not a bound. Add a corner test on an offcut (or the mock-up) to the confirmation, before S1 is designed, and say what result would make S1 unnecessary. |
| F7 | M2 | major | ADR-0032 "Confirmation" | **The confirmation misses the cases that matter and does not say when its checks will exist.** None of the four automated checks exists today, and the ADR does not say in which slice they come. "A tipping check with the load's centre of gravity at the front wall" would test an unphysical load (F3) and neither the hand load nor the backward case. Nothing checks that the bin clears the short legs and the S1 member (F2), that the bin fits a reference machine (F4), or that the screw count and cost stay within K-08 and K-12. | List the checks per decision once F1 splits it, and say in which slice each comes: tipping under the hand loads of SC-14 at the front top place and the item loads in places 1 and 2, both directions; the keeper's path and play at every place; the bin's plan clearance to every part inside the tray; the bin's flat pattern against the reference machine; K-02 from the plan view with the bin. Add the wall corner test (F6). |
| F8 | M1, M5 | major | ADR-0032 context, drivers and consequences | **Consequences and links are incomplete.** <br>- **Repair, cost and mass.** The consequences do not name K-08, already broken by slice 1 (ADR-0031 review F2), though T1 and S1 add brackets and screws. Nor K-12, though T1 needs a keeper and bracket for each of 28 pins (7 pins per loop, 4 back-lug loops), S1 needs 12 steel parts, and R1 6 bins and spares. Nor the added mass: bin, S1 and keepers against `tray_mass = 2` kg, which feeds K-03 and the transfer forces of ADR-0030. <br>- **Missing links.** The context does not link R-32 (created for this ADR), SC-14, R-14, IN-03, SC-49 (removal by a seated user), K-07, K-08 or K-12. | Add K-08, K-12 and the mass change (with its effect on the top transfer's 91.5 N) to the consequences. Link R-32, SC-14, R-14, IN-03, SC-49, K-07, K-08 and K-12 in the context or the drivers. |
| F9 | M9 | major | `docs/02-design/README.md` "Decided" and "Open choices"; ADR-0031 body | **The design index lists an ADR on hold as decided.** "Decided" lists "Parts, slice 1: … (ADR-0031)", and "Open choices" says slice 1 "is set by ADR-0031". ADR-0031 is proposed and on hold until ADR-0032 is decided. The parts.md row in the table does not say "on hold" either. ADR-0031 itself keeps `decision-makers: Claude on its own recommendation` and "Decided by Claude on its own recommendation" under `status: proposed`. | Move slice 1 from "Decided" to "Open choices" ("ADR-0031, proposed, on hold for ADR-0032"). Mark the parts.md row "on hold". In ADR-0031, keep the delegation wording only for when it is re-accepted, or say "Proposed by Claude under the delegation". |
| F10 | M9 | minor | tray-support.md S2 row; ADR-0032 "S2" cons | **S2's scaling is too low.** The front drop grows by 218 / 56 = 0.39 mm per 0.1 mm of support sag, not "about 0.3 mm" scaled from 3.9 / 1.3 (check 9). So 0.3 to 0.7 mm of wall sag costs about 1.2 to 2.7 mm of item height, not 1 to 2. It also adds 0.29 mm per 0.1 mm to a lug arriving low, so the 4 mm lead-in (3.34 mm used) would be exceeded from about 0.23 mm of extra sag. Lowered from major: the error makes a rejected option look better, not worse. | Use `tilt_drop` directly. Add the lead-in cost to S2. |
| F11 | M9 | minor | tray-support.md section 1, first bullet; ADR-0032 problem 1 | "Open at the top or the bottom, the tray must move 54 to 85 mm vertically (the lug heights)." A slot open at the top edge of the wall needs the tray to drop by 134.7 − lug bottom, so 58 to 81 mm. A slot open at the bottom needs it to rise by the lug top, so 62 to 85 mm. The conclusion (much more than 29 mm) holds. | "58 to 85 mm (to the wall top over the lug, or from the lug top to the wall bottom)". |
| F12 | B2 (lowered: the missing options are unlikely to win, but they belong in a fair comparison), m3 | minor | tray-support.md "Options" | **Plausible options are missing.** <br>- **Removal.** A removable floor liner with the walls wiped in place, a cheaper middle way between R1 and R4 (about 1 mm of height, −0.8 %), which also changes IN-06. <br>- **Lug root.** Thicker side walls on the skeleton, once the tray stays in the unit (stiffness goes as t³: 12 mm is 2.4 times stiffer, at about −1.8 %), and P3's own suggestion to carry the couple into the floor. <br>- **R2's "loose" lugs and side frames.** This con can be met with a collar at the guard slot. Say why that is not enough, or drop the point. | Add these with rough figures and their pros and cons, or one line each on why they are left out. |
| F13 | M6 | minor | ADR-0028 "Note (2026-12-26)" | The note in the accepted ADR-0028 says that ADR-0031 "makes the side frame one 6.5 mm plywood plate" and presents it as done. ADR-0031 is proposed and on hold. | Write "ADR-0031 (proposed) would make …", or remove the note until ADR-0031 is accepted. |
| F14 | m2 | minor | ADR-0032 file name, title, front matter | The file name ("hold-the-tray-on-a-fixed-skeleton-with-a-removable-bin-and-a-captured-back-lug") and the title ("Keep each tray in the unit, lift out a bin …") word the decision differently. The front matter has `decision-makers: the maintainer (proposed by Claude …)`, but the template writes `decision-makers` only once the maintainer has decided. | Align the file name and the title after the split of F1. Leave `decision-makers` out while the ADR is proposed, and keep the explanation in the body. |
| F15 | M5 (conventions), m4 (conventions) | minor | `CHANGELOG.md` | "### Proposed" is not a Keep a Changelog section (Added, Changed, Deprecated, Removed, Fixed, Security). "### Changed" has no blank line after it. The ADR-0031 entry under "Changed" reads as done, though the slice is on hold. | Put the entry under "Added" ("… ADR-0032 (proposed) …"), add the blank line, and mark the ADR-0031 entry "proposed, on hold". |
| F16 | M3 (conventions) | minor | tray-support.md section 3; ADR-0032 problem 3 | "9.6 N·m": the convention allows millimetres as the only length unit, or another unit with the millimetre value beside it. | "9555 N·mm (9.6 N·m)". |
| F17 | outside the checklist | minor | Producer's corrections in `02-architecture-and-adr-0031.md` (F2 plan) and `02-openscad-modeling-parts-slice-1.md` (P4 plan) | **Two planned corrections conflict.** For F2 the producer plans "the lugs on M4". P4 found that the M6 countersunk head already bears 6.7 N/mm² on the plywood against 5 N/mm². An ISO 10642 M4 head (about 8 mm) over a 4.5 mm hole bears on about 34 mm², so about 15 N/mm² under the same 531 N. The F3 plan puts a UHMW-PE pad under the lug. That changes the lug's resting height on its pin and its lead-in, which the side view must then take. | Keep M6 for the lugs, and reach three screw sizes another way (for example M6 for the runner rail too). Or check the M4 head with a washer plate against P4. Feed the pad's thickness into the side view's lug heights and lead-in check. |

## Checklist results

### architecture-and-adr (ADR-0032 and the tray-support study)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | fail | Three decisions (removal, tipping, lug root), title covers two (F1) |
| B2 | fail | Status quo for tipping (lip and runner rail) missing; "R2 + T1 + S1" incoherent (F1, F3); minor missing options (F12) |
| B3 | fail | K-02 cost understated (F2); "no tipping whatever the load's position" not met by T1 (F3); S1 meeting the sag share not shown (F5) |
| B4 | fail | Polypropylene sheet, laser cutting, folding and food contact unsourced (F4); the other figures come from the models and were recomputed (checks 2, 5, 7) |
| B5 | fail | T1's 0.5 mm play conflicts with ADR-0028's 1.33° tilt (F3f); the bin breaks K-11's machine clause (F4). The K-02, K-06 and IN-06 changes are correctly left to the maintainer through a proposed ADR and Q-12 |
| M1 | fail | K-08, K-12, mass and the real bin width missing (F2, F8) |
| M2 | fail | Checks named but not yet present, no slice given, wrong load case (F7) |
| M3 | pass with finding | `proposed`, ISO date; `decision-makers` should wait for the decision (F14) |
| M4 | pass | Index lists 0031 and 0032 as proposed; provisional list unchanged |
| M5 | fail | R-32, SC-14, R-14, IN-03, SC-49, K-07, K-08, K-12 not linked (F8) |
| M6 | pass with finding | No accepted ADR rewritten; the ADR-0028 note presents a proposed ADR as done (F13) |
| M7 | fail | New material (PP sheet) without availability or repairability as drivers (F4) |
| M8 | pass | The study traces its problems to K-02, K-05, K-06, IN-06, SC-16 and ADR-0028; each problem has criteria, options with rough figures, a recommendation, and "what changes" (but not what would refute the recommendation: see notes) |
| M9 | fail | S1 and the front lug without figures (F5); the wall range called a bound (F6); S2 scaling (F10); design index lists ADR-0031 as decided (F9) |
| m1 | pass | ADR-0032 about a page and a half |
| m2 | pass with finding | 0032 is the next number; Q-12 and R-32 follow on; file name and title differ (F14) |
| m3 | pass with finding | Each listed option has pros and cons; R1, T1 and S1 have no "Pros and cons" subsection of their own in the ADR (the outcome covers them) |
| m4 | pass | Relative links resolve; no external source cited (see B4) |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | Study in `docs/02-design/`, ADR in `docs/decisions/` |
| B3 | pass | Nothing generated is committed; `build/` ignored |
| B4a | n/a | No scenario changed |
| B4b | pass with finding | The study cites K-06, IN-06, SC-16, SC-49; it should also cite SC-14 and R-14 (F3, F8) |
| B5 | pass | The new material (PP sheet) is proposed in an ADR |
| B6 | pass | Nothing sensitive |
| M1 | pass with finding | Kebab-case names; ADR slug and title differ (F14) |
| M2 | n/a | Not committed yet |
| M3 | pass with finding | N·m without the N·mm value (F16) |
| M4 | n/a | No skill changed |
| M5 | pass with finding | Entry present, under a non-standard heading (F15) |
| M6 | pass | Nothing out of scope; the IN-06 change is routed through Q-12 |
| M7 | n/a | No third-party material |
| M8 | pass | No ID reused |
| M9 | n/a | Bill of materials unchanged |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | No branch |
| m1 | pass | All relative links resolve |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass with finding | New files clean; CHANGELOG heading spacing (F15) |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **The removal argument holds, for the concept as it stands.** With the
  lugs through the walls, their short legs inside, and the side frames
  outboard of the guard on the lugs, no move that fits in 29 mm above and
  25 mm beside the tray frees it. R2 is the "cheaper removal" class and it
  is listed. A tool-free fastener (thumb screw) at the lug would not help,
  because the short leg inside the tray stops the lug from leaving
  outwards.
- **What would refute the recommendation.** The skill asks a design
  document to say this for each open function. The study could add:
  "R1 is refuted if the bin cannot clear the short legs within the K-02 the
  maintainer accepts, or if a folded PP bin fails a 10 s trial; S1 is
  unnecessary if the corner test (F6) shows the wall within its share".
- **The tray skeleton still needs cleaning.** Spills that pass the bin's
  edge reach the tray floor and the lug short legs, which with R1 are only
  reachable in place. One sentence on this, and on how the bin's rim
  overlaps or seals at the front wall, would complete the R1 case.
- **The load envelope of ADR-0030 is worth a second look.** Its 10 kg with
  a centre of gravity at 50 mm is hard to reach with real kitchen goods.
  Check 2 shows that the front band would need about 3.3 kg/L. It is a
  safe envelope for transfer forces, but it should not drive a tipping
  design.
- **Producer's corrections sections.** Apart from F17, they map each
  finding to a planned action and flag what waits for ADR-0032.
  "P3 (S1 …) and P11 (T1 …)" should be revisited after F3 and F5, since P11
  may be met by the existing lip and runner rail together with a check.
- For the maintainer: what the study asks you to decide is real. Either the
  tray is cleaned in place (R4), or a bin is lifted out (R1) at a volume
  cost nearer 2.5 points than 1.5 (K-02 about 22 %). The tipping keeper and
  the steel path are engineering details that the models can settle
  afterwards.

## Producer's corrections

Applied on 2026-12-26, then reviewed again in `02-architecture-and-adr-0032-r2.md`.

- F1: ADR-0032 now records only the cleaning decision (renamed). Tipping
  and the lug root moved to the study's sections 2 and 3, for the parts
  slice.
- F2: the short legs counted: the bin's cost corrected (K-02 at 22.0 to
  22.4 %). This led the producer to a floor part instead (a liner, then the
  mat after round 2).
- F3: the tipping section rewritten: the load case is a hand load (SC-14,
  R-14, IN-03); the lip and the runner rail stop a tipping tray both ways
  at the places a user reaches; backward tipping covered; the keeper
  dropped, with the reasons.
- F4: the bin dropped. The recommended part is now bought (S-87). The
  rimmed liner's sheet is sourced (S-86), and its flat pattern fits the
  reference laser.
- F5, F6: S1 given as torsion with section figures; the wall figure called
  an estimate, not a bound; a corner test comes first.
- F7: the confirmation lists the checks and the slice that brings them.
- F8: consequences name K-08, K-12 and the mass; links added (R-32, SC-14,
  R-14, IN-03, SC-49, IN-16).
- F9: slice 1 moved out of "Decided" in the design index, marked on hold.
- F10, F11, F16: figures corrected (0.39 mm per 0.1 mm, 58 to 85 mm,
  9555 N·mm).
- F12: options added (a floor part; floor couple and thicker walls for
  the lug root).
- F13: the ADR-0028 note says "proposed, on hold".
- F14: file name and title agree; no `decision-makers` while proposed.
- F15: CHANGELOG entry under "Added"; the ADR-0031 entry marked on hold.
- F17: the planned lug screw size is tied to the head bearing (P4).
