# Review: tray support study and ADR-0032, a removable floor liner, the tray staying in the unit, second round (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes: the rewritten
  `docs/02-design/tray-support.md`; the new
  `docs/decisions/0032-clean-the-trays-with-a-removable-liner-the-tray-staying-in-the-unit.md`;
  Q-12 in `docs/00-framing/scope.md`; R-32, R-33 and S-86 in
  `docs/00-framing/risks.md`; `docs/decisions/README.md`;
  `docs/02-design/README.md`; the status note and front matter of ADR-0031;
  the note in ADR-0028; `CHANGELOG.md`; the "Producer's corrections" sections
  of `docs/reviews/02-openscad-modeling-parts-slice-1.md` and
  `docs/reviews/02-architecture-and-adr-0031.md`. The first-round report
  `docs/reviews/02-architecture-and-adr-0032.md` (F1 to F17). For checking:
  the framing (`README.md`, `scope.md`, `risks.md`),
  `docs/01-scenarios/README.md`, the `features/` files, ADR-0024, ADR-0026,
  ADR-0028, ADR-0029, ADR-0030, ADR-0031, `cad/lib/parameters.scad`,
  `cad/lib/kinematics.scad`, `cad/parts/lug.scad`,
  `cad/assemblies/side-view-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`,
  the S-86 supplier pages.
- Verdict: **changes required**. The rewrite answers the first round well.
  The ADR now holds one decision, left proposed for the maintainer. The bin's
  cost is corrected. The tipping section counts the lip and the runner rail,
  and I confirm that they stop a tipping tray both ways at the top and bottom
  places. The keeper is dropped for the right reasons. The lug root is left to
  the parts slice, behind a corner test. Fourteen of the seventeen findings
  are resolved, and three are partly resolved. One new point blocks. The
  liner's volume cost is counted on a different basis from the bin's (N1).
  Counted as the bin was, with items standing inside the rim, the liner within
  the short legs gives K-02 ≈ 22.6 %, and even a full-width rimmed liner
  gives 23.8 %. Both are under the 24 % target. Counted only as the volume
  below the rim, it gives 24.3 %. "It keeps K-02" holds only under that
  second basis, and the study does not say which basis it uses. Four major
  points follow from the liner's geometry:
  - the "notched round the legs" variant cannot come out (N2);
  - a 10 mm front rim uses up SC-07's 3 mm margin (N3);
  - a well-known catalogue alternative, a flexible mat, is missing (N4);
  - the K-02 margin left after the liner rules out two of the lug-root
    options (N5).

## Checks run

1. Rendered in `carousel-dev` with `openscad --hardwarnings` (output to
   `build/`, deleted afterwards): `cad/assemblies/side-view-2d.scad` and
   `cad/assemblies/side-strip-plan-2d.scad`, with no `WARNING` and no
   `ERROR`. Figures: K-02 = 0.246633; SC-07 needs 151.7 mm against 154.7 mm
   free; the front drop under the top transfer tilt is 3.911 mm against
   4 mm; a lug arriving low uses 3.338 mm of the 4 mm lead-in; the tilt is
   1.330°.
2. A short echo file on `parameters.scad` and `kinematics.scad` gave:
   - side_full_x = 78.70 mm;
   - support_span = [46, 514];
   - hold_down from x = 124.70 (= 46 + 78.70) to 514, at y = 794
     (= 658.3 + 134.7 + 1);
   - runner_rail from x = 46 to 514, its top at y = 162 (= 163 − 1);
   - tray_tab from 78.70 to 218 mm of the tray depth;
   - lugs [[56, 54], [162, 77]], lug_length 36.8 mm;
   - item_height 125.7 mm, opening 154.7 mm, hand_allowance 20 mm,
     lug_rest_load 56.73 N.
3. Tipping, against `kinematics.scad`:
   - **Top places, forwards** (pivot at the front lug, 56 mm). The tab
     behind the lug rises into the lip. It touches first at its back end
     (218 mm), after at most 1 + 0.727 = 1.727 mm. The tilt is then
     **0.61°**, and the front drops 0.6 mm. The lip covers the whole tab at
     both top places (124.7 to 514 absolute; a tray front sits at 46 or 296).
   - **Top places, backwards** (pivot at the back lug, 162 mm). The tab in
     front of that lug, from 78.7 to 162 mm, rises into the lip. It touches
     first at 78.7 mm after 1.727 mm. The tilt is then **1.19°**: the front
     rises 3.36 mm and the back drops 1.16 mm.
   - **Bottom places.** The runner rail lies under the whole support span,
     1 mm below the tray bottom. Tipping forwards, the front edge reaches the
     rail after 1.727 mm. Tipping backwards, the back edge does. In both cases
     the tilt is **1.77°**, the far end rises **5.0 mm**, and the lifted lug
     leaves its pin by **3.27 mm**.
   - So the claim holds: "about 1.7 mm, both ways, top and bottom places",
     measured at the point of contact. The tilts differ, and at the bottom
     places they are larger than the top transfer's 1.33° (N7).
   - Hand loads, recomputed: 2 × 9.81 × 53 / 51.5 = 20.2 N on the front
     wall of an empty tray, and 121 N with 10 kg at the middle, as stated.
     Forward threshold 45.4 mm, backward threshold 172.6 mm, as stated.
4. Liner volume (tray inside 328 × 200 mm, items 125.7 mm, K-02 0.246633;
   my assumptions: 1.2 mm sheet, 0.5 mm clearance, rim top 10 mm above the
   tray floor):
   - floor only: 124.5 / 125.7 → **24.43 %**, as stated;
   - rim within the short legs, counted as volume below the rim's top: lost
     area (328 × 200 − 308.6 × 196.6) × 8.8 mm, plus the floor →
     −1.48 % → **24.30 %**. The rim strips are 0.5 % of the volume
     (0.13 point), not "under 0.1 %";
   - rim within the short legs, counted on the footprint as R1 is (items
     stand inside 308.6 × 196.6 mm): **22.59 %**;
   - full-width rim (327 mm outside), counted on the footprint:
     **23.76 %**; with no clearance at all, 23.96 %.
5. Short legs. Both lugs' short legs reach 42 mm below the lug's underside
   (`lug.scad`). The front leg ends at 54 − 42 = 12 mm from the tray bottom,
   3 mm above the floor. The **back leg ends at 77 − 42 = 35 mm, 26 mm above
   the floor**, so a 10 mm rim passes under it. Only the front legs, at
   x = 37.6 to 74.4 mm, stand in the liner's way.
6. Flat pattern: within the legs, (311 + 2 × 10) × (199 + 2 × 10) =
   331 × 219 mm; at full width, 347 × 219 mm. Both fit the reference laser's
   610 × 305 mm (`laser_bed`), as stated ("about 350 × 220"). Six patterns
   nest on one 1100 × 650 mm sheet. The liner's mass, 331 × 219 × 1.2 mm ×
   0.905 g/cm³, is about 0.08 kg, as stated ("about 0.1 kg").
7. SC-07 with the liner, from `side-view-2d.scad:502-505` (needed = item
   height + front barrier above the floor + 20 mm hand allowance; opening
   154.7 mm):
   - items 124.5 mm and a rim 10 mm above the tray floor: **154.5 mm**,
     0.2 mm to spare;
   - a rim 10 mm above the liner's floor (11.2 mm above the tray floor):
     **155.7 mm, fails by 1 mm**;
   - to keep today's 3 mm margin, the front rim may stand at most 7.2 mm
     above the tray floor.
8. K-02 margin after the liner: S4 (12 mm walls, 322 / 328) on the floor-only
   figure gives **23.98 %**, and with the rim 23.86 %. S2 costs 0.8 % per
   millimetre of item height, so 1.2 to 2.4 mm takes K-02 from 24.3 % to
   24.1 to 23.9 %.
9. Lug root: 182.0 × 52.5 = 9555 N·mm, as stated. Wall range 0.09 to 0.6 mm
   at the back lug. Scaled to the front lug (4785 N·mm, 84.4 mm out, factor
   0.805), it gives 0.07 to 0.48 mm, not 0.56 (N9). S1 torsion figures, the
   S2 scaling (0.39 and 0.29 mm per 0.1 mm) and S4 (2.37 times, −1.8 %) match
   the first round.
10. R1: −9.07 % (22.43 %) and −10.95 % (21.96 %), as stated. That is 2.2 to
    2.7 points under today's figure, against the ADR's "2.3 to 2.7" (N9).
11. Sources: S-86 says "pages not opened", so I opened both pages
    (2026-12-26):
    - Kitronik 43348: polypropylene, 1.2 mm, 1100 × 650 mm, "can be cut
      safely on a laser cutter", creasable into hinges "folded many times
      without the material breaking", £5.40 ex VAT, no food-contact
      statement;
    - Rapid 06-8146: 0.9 mm, "suitable for laser cutting", **"No longer
      stocked"**, no food-contact statement.
12. Links and anchors of the twelve changed or new documents, checked with a
    script: all resolve, except the "…" placeholder already known in the old
    0031 review's table (not a link). No document still names the old
    ADR-0032 file. No trailing whitespace; both new files end with a newline.
    The study has about 2175 words and the ADR about 1155.

## First-round findings

| ID | Status | Note |
| --- | --- | --- |
| F1 | Resolved | ADR-0032 now records only the cleaning decision (R5, R1, R4, R2, R3 on one axis). Its title states it; "the tray staying in the unit" follows from the choice. Tipping and the lug root went to the study and the parts slice. |
| F2 | Resolved for R1 | The bin is costed within the 312 mm between the short legs (22.0 to 22.4 %, checked). The same constraint is applied to the liner on a different basis: see N1. |
| F3 | Resolved, with residuals | Problem restated with hand loads (SC-14, R-14, IN-03), both directions, the lip and the runner rail as the status quo. The keeper is dropped for its three faults. Checked in check 3. Residuals: the load statement for places 1 and 2 and R-32's mitigation (N6); the tilts at the bottom places (N7). |
| F4 | Partly resolved | The liner fits the reference laser (check 6). S-86 sources a laser-safe, creasable 1.2 mm sheet. Food contact is open but stated (R-33, consequence, confirmation). Still missing: availability and repairability as drivers; S-86 marked "pages not opened"; its second supplier is discontinued and of another thickness (N8). |
| F5 | Resolved (deferred) | S1 sized in torsion with a closed section, the front lug's sag given, and the lug with its leg stated as over its share. The choice is left to the parts slice. A small scaling slip remains (N9). |
| F6 | Resolved | The range is called an estimate, "not a bound", and the corner test comes first. |
| F7 | Mostly resolved | The confirmation now fits the single decision, with a slice ("the next parts slice"): the liner model against the legs and the laser bed, K-02, food-contact sourcing, a timed trial standing and seated. Missing: SC-07 with the front rim (N3) and K-12. |
| F8 | Resolved for the new scope | K-12, mass and K-08 are in the consequences. The tipping links moved with tipping. The K-02 margin left for the parts slice is missing (N5). |
| F9 | Resolved | The design index lists slice 1 as proposed and on hold, and parts.md says so. ADR-0031 reads "Proposed by Claude …" with no `decision-makers`. |
| F10 | Resolved | 0.39 and 0.29 mm per 0.1 mm, with the lead-in. It does not yet conclude that S2 exceeds the lead-in from about 0.23 mm (N9). |
| F11 | Resolved | "58 to 81 mm" and "62 to 85 mm". |
| F12 | Partly resolved | Liner, S3 and S4 added. The R2 "loose lugs" con still ignores a collar at the guard slot. A catalogue mat is missing (N4). |
| F13 | Resolved | "ADR-0031 (proposed, on hold) would make …". |
| F14 | Resolved | File name and title agree; no `decision-makers` while proposed. |
| F15 | Resolved | Entry under "Added", blank lines, ADR-0031 marked "proposed, on hold". |
| F16 | Resolved | "9555 N·mm (9.6 N·m)". |
| F17 | Resolved | Both corrections plans now tie the screw size to the head bearing (P4), and put the pad's thickness into the side view. |

## New findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| N1 | B3, B2 (fair comparison) | blocking | tray-support.md section 1, R5 row and "Recommendation"; ADR-0032 outcome ("K-02 … stays above 24 %"), "Good" consequences, R5 pros; Q-12; CHANGELOG | **The liner's K-02 is counted on a different basis from the bin's, and the outcome depends on which basis is used.** R1 is charged its whole footprint: items stand inside the bin, so the strips beside the walls are lost. R5 is charged only its floor and "under 0.1 %" for the rim. But with the rim within the 312 mm between the front legs, items stand inside 308.6 × 196.6 mm, against 328 × 200 mm. Prismatic goods (tins, jars, boxes) cannot overhang a rim they stand inside. Counted as R1 is, that gives K-02 ≈ **22.6 %**. Even a full-width rimmed liner gives **23.8 %** (check 4). Counted only as the volume below the rim, the liner gives **24.3 %**, and its rim costs about 0.5 % of the volume, not under 0.1 %. Only a rimless floor gives 24.4 %. So "it keeps K-02" holds on one basis and fails on the other, and the study does not say which it uses. That is the main argument for R5 over R1. | Pick one basis for all options and say why. If it is the volume below the rim, explain why the strip above the rim stays usable, and give R5 at about 24.3 %. If it is the footprint, give R5 at 22.6 % (within the legs) or 23.8 % (full width), and either propose the K-02 that results or change the design so that it is met. Options: no side rim, a rim set back only where the front legs stand (see N2), the front short legs shortened to end above the rim (the back legs already end 26 mm above the floor), or a flexible mat (N4). Update Q-12, the ADR, the R1 comparison and the CHANGELOG. |
| N2 | B3, M1 | major | tray-support.md R5 row ("or is notched round them"); ADR-0032 outcome and "Bad" consequences ("If it is notched round them, the rim is open there") | **A liner notched round the short legs cannot come out.** The front legs stand 8 mm inside each wall, from 3 to about 53 mm above the floor, at x = 37.6 to 74.4 mm. A liner wider than 312 mm behind them is trapped. It cannot rise, because its floor lies under the leg (1.8 mm clearance). It cannot slide forward, because its rim or floor behind the leg hits the leg, and the front wall stands 6 mm above the floor anyway. Notching the floor too lets the liner rise past the leg, but it must then rise above the legs before it can slide forward. At the back legs (26 to 76 mm above the floor) that means more than about 76 mm, with spills draining through the notches. Only a liner within 312 mm over its whole depth lifts 6 mm and slides out. Unless the liner flexes, which a 10 mm folded rim prevents. | Drop the notched variant, or give a geometry that comes out, with its path. State that the liner is at most about 311 mm wide over its depth. That is the case N1 must cost. Or make "the front short leg ends above the liner's rim" a requirement on the parts slice, with its effect on the lug root's lever (P3, P4). |
| N3 | B5 (SC-07, ADR-0029), M1, M2 | major | ADR-0032 outcome ("a rim about 10 mm high"); tray-support.md R5 row; R-29 | **A 10 mm front rim uses up SC-07's margin, and no front rim weakens R-29's front wall.** The side view checks that a full-height item lifts over the front barrier with a 20 mm hand allowance under the top rail: 151.7 mm needed against 154.7 mm free (ADR-0029: "3 mm to spare"; above an 18 mm wall "the items must be lower"). With the liner the items are 124.5 mm, and the barrier is the rim. A rim 10 mm above the tray floor leaves 0.2 mm. A rim 10 mm above the liner's floor fails by 1 mm (check 7). Leaving the front edge low instead lets items stand 1.2 mm higher behind a front wall that is only 6 mm above the floor, so it holds 4.8 mm: R-29 gets worse in the 1.3° tilt of a top transfer. Neither the study nor the ADR mentions SC-07 or R-29. | Give the front rim its own height: at most about 7 mm above the tray floor keeps the 3 mm margin. Name the trade-off with R-29 as a consequence. Add "SC-07 recomputed with the liner's floor and front rim" to the confirmation. |
| N4 | B2 | major | tray-support.md "What the user could lift out instead"; ADR-0032 "Considered options" | **A well-known catalogue alternative is missing: a flexible washable mat cut to size** (for example a food-grade silicone or drawer-liner mat, 1 to 2 mm, cut with scissors). It meets the maintainer's catalogue-or-fablab constraint. It can be full width: it passes under the front legs' 3 mm and bends over the front wall as it is pulled out. It needs no folding or clips. Mats sold for food contact may settle R-33. It holds crumbs but not liquids, which is its main con. It costs about the floor's 1 %, so K-02 stays at about 24.4 % on either basis of N1. It is plausibly the strongest option against R5's N1 to N3, so leaving it out makes the comparison unfair. | Add it as an option (R6) with sources (a product with a food-contact declaration, its thickness and size), its K-02, how it comes out past the front legs, and its pros and cons against R5. If R5 still wins, say why: liquid holding. |
| N5 | M1 | major | ADR-0032 "Good" consequences ("The tray's structure can be made stiff with bolts and steel"); tray-support.md section 3, S2 and S4 rows | **The liner uses up the K-02 margin that two of the lug-root options need.** After R5, K-02 is about 24.3 to 24.4 % on the generous basis of N1, 0.3 to 0.4 point over target. S4 (12 mm walls, −1.8 %) then gives 23.98 % (floor only) or 23.86 % (with rim). S2 (1.2 to 2.4 mm of item height, 0.8 % per mm) gives 24.1 to 23.9 % (check 8). So with R5, S4 fails K-02 and S2 is marginal. The lug root is left with S1, S3 or a passing corner test. The ADR presents the lug root as a "plain design question" once R5 is chosen. | State in the ADR's consequences the K-02 margin left after R5, and that S4, and S2 beyond about 1 mm, would then break K-02. Note it in section 3 against S2 and S4. |
| N6 | M9, B5 (K-04) | major | tray-support.md section 2, "No restraint at places 1 and 2" and "Side-view checks"; R-32 (cause and mitigation) | **The load case for places 1 and 2 is stated inconsistently, and R-32's mitigation cannot be met.** The study says "only a load beyond K-04, or one centred within about 20 mm of the front, could tip a tray". With K-04's 10 kg, a load centred anywhere within 45.4 mm tips it (m (56 − x) > 106), and the 20 mm figure holds only for 3 kg. R-32's mitigation asks that "no load within K-04 centred behind the front wall tips a tray". 10 kg centred at 20 mm gives 360 > 106 kg·mm, so it tips: the check would fail. The study's own check (10 kg centred at 46.5 mm) passes by its choice of position (95 < 106). The real argument is density: 10 kg in a 75 mm front band is about 3.3 kg/L (first round). | Define the design load for places 1 and 2 by a stated density, the densest plausible goods packed against the front wall, and derive the mass and centre that the check uses. Make R-32 and the study say the same thing. |
| N7 | M9 | minor | tray-support.md section 2 (runner rail bullet); R-32 ("stop it after about 1.7 mm") | **"About 1.7 mm" is the travel at the point of contact, not the tilt.** At the top places the tray tilts 0.61° forwards and 1.19° backwards, and the front rises 3.36 mm. At the bottom places it tilts 1.77° either way: the far end rises 5.0 mm and the lifted lug leaves its pin by 3.27 mm (check 3). The 5.0 mm rise leaves about 25.4 mm to the tray above at nominal pin heights, less with the pin error, against K-05's 25 mm. This happens only under loads that N6 should show are implausible. | Give the tilts with the travel. Add to the proposed side-view checks the bottom-place case: the lug's return to its pin and fork, and the gap to the tray above. |
| N8 | M7, B4, m4 | major | ADR-0032 drivers; S-86; R-33 | **Availability and repairability of the liner's material are not drivers, and the source is unverified and partly stale.** S-86 says "pages not opened". The Kitronik page does support 1.2 mm, 1100 × 650 mm, laser cutting and creasing. The Rapid sheet is 0.9 mm and "No longer stocked" (check 11), so one current supplier remains at 1.2 mm. The skill asks for repairability and availability among the drivers of a material choice, or a reason why not. | Add availability (two current suppliers of the chosen thickness) and repairability (a spare cut from stock) as drivers. Update S-86 as checked on the date opened, with Kitronik's figures, and replace the Rapid entry. Cite the creasing claim for "folded … no glue". |
| N9 | M9 | minor | ADR-0032 "If the maintainer refuses R5"; tray-support.md section 3 and S2 row; ADR-0032 "Bad" consequences | Arithmetic slips: (a) R1 costs **2.2** to 2.7 points (24.66 − 22.43 and − 21.96), not 2.3. (b) The front lug's sag, scaled from the corrected 0.09 to 0.6 mm wall range, is 0.07 to **0.48 mm**, not 0.56. (c) The uncovered strip beside each wall is about 9.7 mm to the inside of the rim (8 + 0.5 + 1.2), not 8 mm. (d) S2 exceeds the 4 mm lead-in from about 0.23 mm of extra sag (0.29 mm per 0.1 mm over 3.34 mm used), so its 0.3 to 0.6 mm range fails the lead-in. The row gives the inputs but not this conclusion. | Correct the four figures. |
| N10 | M1 | minor | ADR-0032 outcome ("folded or clipped at the corners"; "the liner carries most of [the spills]") | A corner that is cut and clipped is not liquid-tight. Only a folded corner with a gusset holds a spill. The "spills to the sink" argument rests on this. | Specify folded gusset corners (creased, per Kitronik) if the liner is to hold liquids, or say that it holds crumbs and drips only. |
| N11 | M5, m3 | minor | ADR-0032 "Bad" consequences; tray-support.md R2 row; K-11 | (a) IN-06 also traces to SC-08 (`docs/01-scenarios/README.md`), and changing IN-06 should say whether that trace stays. (b) The R2 con "the side frames and lugs hang loose" still ignores a collar at the guard slot (F12). (c) The liner adds a stock sheet (polypropylene, 1100 × 650 mm), and the ADR does not say whether K-11's "at most 2 stock sheets" covers only plywood. | One line each. |

## Checklist results

### architecture-and-adr (ADR-0032 and the tray-support study)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | One decision (what the user removes to clean), stated in the title |
| B2 | pass with finding | Five real options, status quo (R4) included. A catalogue mat is missing (N4). The R5 and R1 volume costs are on different bases (N1) |
| B3 | fail | "Keeps K-02" holds only on the volume-below-the-rim basis, which the study does not state and does not apply to R1 (N1). The notched variant cannot come out (N2) |
| B4 | pass with finding | Laser cutting and creasing are supported by Kitronik (checked); S-86 marked unverified, second supplier discontinued (N8); food contact openly unsourced, in R-33 and the confirmation |
| B5 | pass with finding | No contradiction with an accepted ADR. SC-07's margin (ADR-0029) is used up or exceeded by a 10 mm front rim (N3). K-06 and IN-06 changes are correctly left to the maintainer (Q-12) |
| M1 | fail | K-02 margin left for the parts slice (N5), SC-07 and R-29 (N3), liquid-tightness (N10) missing |
| M2 | pass with finding | Checks named with their slice; SC-07 with the liner and K-12 missing (N3) |
| M3 | pass | `proposed`, ISO date, no `decision-makers`; the body says it is not decided |
| M4 | pass | 0031 and 0032 listed as proposed; provisional list unchanged |
| M5 | pass with finding | IN-06, K-06, SC-16, SC-49, IN-16, K-02, K-05, K-09, K-11, K-12 linked; SC-08's trace to IN-06 not addressed (N11) |
| M6 | pass | No accepted ADR rewritten; the ADR-0028 note now says "proposed, on hold … would make" |
| M7 | fail | Availability and repairability of the PP sheet not among the drivers (N8) |
| M8 | pass | Each question traces to K-xx, SC-xx, IN-xx or R-xx, with criteria, options with figures and a recommendation |
| M9 | pass with finding | Figures mostly show their inputs and are marked as estimates; slips N6, N7, N9 |
| m1 | pass | ADR about a page |
| m2 | pass | Next number; Q-12, R-32, R-33, S-86 follow on |
| m3 | pass | Each option has pros and cons in the ADR |
| m4 | pass with finding | Relative links resolve; S-86's external links work but are marked "pages not opened" (N8) |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | Study in `docs/02-design/`, ADR in `docs/decisions/`, risks and sources in the framing |
| B3 | pass | Nothing generated committed; review outputs deleted from `build/` |
| B4a | n/a | No scenario changed (SC-16 and SC-49 changes deferred to the decision) |
| B4b | pass | Study and ADR cite SC-14, SC-16, SC-49, R-14, IN-03 |
| B5 | pass | The new material is proposed in an ADR |
| B6 | pass | Nothing sensitive |
| M1 | pass | Kebab-case names; file name and title agree |
| M2 | n/a | Not committed yet |
| M3 | pass | Millimetres, N·mm with N·m |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG entry under "Added", ADR-0031 marked proposed and on hold |
| M6 | pass | IN-06 change routed through Q-12 |
| M7 | n/a | No third-party material copied |
| M8 | pass | No ID reused |
| M9 | n/a | Bill of materials unchanged |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | No branch |
| m1 | pass | All relative links resolve |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass | No trailing whitespace, final newlines |
| m5 | pass | This report; named with `-r2` as the convention asks for re-reviews |

## Notes outside the checklist

- **The tipping section is now right.** The lip covers the whole tab at both
  top places. The tab runs from 78.7 mm to 218 mm of the tray depth: behind
  the front lug (56 mm), and in front of the back lug (162 mm). So it stops
  tipping either way. The runner rail covers the whole bottom of both bottom
  trays. No new part is needed for the places a user reaches. The keeper is
  rightly gone.
- **For the maintainer.** The question is still real: the tray cannot come
  out, so something smaller must, or nothing. What R5 costs depends on how
  much the strip inside the rim matters. Items stand inside it, so on a
  strict reading R5 misses 24 %, like the bin. A rimless mat, or a front lug
  whose short leg stops above the rim, would keep the volume. The choice
  between a liner that holds liquids and a mat that does not is the
  maintainer's to make once N1 and N4 are costed.
- **The deliverable's producer's corrections sections** stay coherent with
  the new scope. P11 now points at checks rather than a new part, which
  matches section 2.

## Producer's corrections

Applied on 2026-12-26. Not reviewed again: the remaining choice is the
maintainer's (Q-12).

- N1, N4: the recommendation is now R6, a food-contact silicone mat about
  1 mm thick, cut to size from a roll (S-87). It is flat, so its K-02 cost
  is its thickness on either basis: about 24.5 %. The rimmed liner (R5) is
  kept as an option, with both bases (22.6 % and 24.3 %).
- N2: R5 is to stay within about 311 mm over its whole depth; the mat, at
  1 mm, slides out under the front legs' 3 mm.
- N3: the mat has no rim; items are 124.7 mm and SC-07 keeps its 3 mm
  margin. R5's front rim is limited to about 7 mm. The mat's effect on
  R-29 (14 mm of front wall above it) is a stated consequence.
- N5: the 0.5 point of K-02 margin left, and S4 at about 24.0 % with the
  mat, are stated in the ADR and the study.
- N6: the load at places 1 and 2 corrected (10 kg within 45.4 mm, 3 kg
  within 20.7 mm). R-32's mitigation is now a decision for the parts
  slice: show that a tipped tray stays clear, or extend a restraint.
- N7: the tilts given with the travel. The bottom-place checks (the lug's
  return, the gap to the tray above) added to the study and R-32.
- N8: availability and repairability added to the drivers. S-86 updated
  from the pages the reviewer opened (Rapid no longer stocked). Two
  suppliers of the mat in S-87.
- N9: figures corrected (2.2 to 2.7 points, 0.48 mm, 9.7 mm strip, S2
  fails the lead-in).
- N10: R5's corners noted as not liquid-tight.
- N11: SC-08's trace to IN-06 stays, as stated. R2's collar mentioned. The
  mat is no stock sheet for K-11.
- Also: R-16 (spills in the wood) now rests on the tray's finish, as a
  consequence of ADR-0032 and in R-16's mitigation.
