# Tray support: cleaning, tipping and the lug root

A design study written after the reviews of the first slice of parts
([02-openscad-modeling-parts-slice-1](../reviews/02-openscad-modeling-parts-slice-1.md),
[02-architecture-and-adr-0031](../reviews/02-architecture-and-adr-0031.md)).
Those reviews raised three questions about how the tray is held:

- **Cleaning** ([F1 of the ADR-0031 review](../reviews/02-architecture-and-adr-0031.md)): can a user take a tray out to clean it?
- **Tipping** (P11): does a tray tip off its pins when it is loaded at its front?
- **The lug root** (P3): is the plywood side wall stiff enough for the lug?

Each question comes from the same design. Four lugs reach 80 mm out to the pins,
through the gap and the guard
([ADR-0026](../decisions/0026-step-the-columns-with-two-offset-loops-per-side.md)),
and the side frame sits outboard of the guard
([ADR-0028](../decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)).
This study gives the figures and the options for each question. Only cleaning needed
the maintainer, because it changes the framing:
[ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)
records the maintainer's answer ([D-18](../00-framing/scope.md#decisions)). Tipping
and the lug root are design questions; the parts slice settles them
(sections 2 and 3).

Figures come from `cad/lib/parameters.scad`, `kinematics.scad`, the part
models and the side view, unless marked as an estimate made here. The
figures were rechecked in
[02-architecture-and-adr-0032](../reviews/02-architecture-and-adr-0032.md) and
[02-architecture-and-adr-0032-r2](../reviews/02-architecture-and-adr-0032-r2.md).

## 1. Cleaning: the tray cannot come out without tools

[IN-06](../00-framing/scope.md#in-scope) and [K-06](../00-framing/README.md#success-criteria)
asked, when this study was written, that a user removes a tray without
tools, to clean it, in at most 10 s; [SC-16](../01-scenarios/README.md#scenarios)
and [SC-49](../01-scenarios/README.md#scenarios) (seated, from the side) tested
it. No ADR had worked out how. Since [D-18](../00-framing/scope.md#decisions)
they name the mat.

- **Each lug passes through the tray's side wall.** A lug can leave the wall only along its own axis, across the width. Moving one side's lugs out pushes the other side's deeper in. Lifting or sliding the tray frees no lug unless its slot is open to an edge of the wall:
  - open at the top edge, the tray must drop 58 to 81 mm;
  - open at the bottom edge, it must rise 62 to 85 mm;
  - open at the front, the slot cuts the side wall in two along its depth.
- **There is little room to move the tray.** Above the front top tray there are 29 mm up to the carcass top rail (822 − 793 mm). The gap beside it is the 25 mm of [K-05](../00-framing/README.md#success-criteria).
- **The tray, its lugs and its side frames form one block around the fixed guard.** The side frames are outboard of the guard sheet and held on the lugs ([ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md), proposed). The block can leave the strip only at the top place, towards the front, through:
  - the pins and the column loop strands ahead of the lugs;
  - the front transfer sprocket;
  - the fixed front of the strip.

So, as the concept stands, **only a repairer can take a tray out, with
tools**: the fixed front comes off and the lug screws come out. The parts
slice did not cause this. It stayed hidden while the lugs had no fixing.

### What the user could lift out instead

Each lug's short leg stands inside the tray against the side wall
(`lug.scad`), 8 mm thick and 36.8 mm long. The front legs come down to 3 mm
above the floor; the back legs end 26 mm above it. Anything taller than
3 mm that is lifted out must pass between the front legs, a clear width of
312 mm against 328 mm between the walls.

K-02 counts the item volume: the tray's inside, times the item height (125.7 mm when
this study was written; 124.6 mm with the 1 mm mat of ADR-0032 and the
4.1 mm tilt allowance). A part that the items stand on takes its thickness off that
height. A part that the items stand inside, such as a bin or a rim,
takes its whole footprint off the inside.

| Option | What the user lifts out | K-02 (24.7 % today) | Other costs |
| --- | --- | --- | --- |
| R6 Food-contact mat | A flat silicone mat about 1 mm thick, cut with scissors from a roll sold for food contact ([S-87](../00-framing/risks.md#sources)), as wide as the tray (about 326 × 197 mm). It slides out under the front legs (3 mm) and bends over the front wall as it is pulled. The walls are wiped in place | About 24.5 % (1 of the 125.7 mm item height) | It holds crumbs and drips, not a liquid spill, which runs to its edges; the front wall holds 14 mm above it instead of 15 ([R-29](../00-framing/risks.md#register)) |
| R5 Rimmed liner | A polypropylene liner, 1.2 mm sheet ([S-86](../00-framing/risks.md#sources)), laser-cut, with a rim folded up and its corners clipped, no glue. It must stay within about 311 mm over its whole depth to rise past the front legs | 22.6 % if the items stand inside the rim, as for R1; 24.3 % if only the volume below a 10 mm rim is lost | Holds a small spill only if its corners are sealed, which folding and clips do not do. A 10 mm front rim uses up [SC-07](../01-scenarios/README.md#scenarios)'s 3 mm margin (the front rim at most about 7 mm). A 9.7 mm strip along each wall is not covered. The sheet has no food-contact declaration yet (R-33) |
| R1 Removable bin | A whole folded polypropylene bin, as wide as the clear width between the front legs | 22.0 to 22.4 % (−9.1 % with 1.5 mm sheet and 0.5 mm clearance, −11.0 % with 2 mm sheet and 1 mm clearance) | Fails K-02 by 1.6 to 2 points. Items lose about 21 mm of width. The flat pattern (about 572 × 444 mm) does not fit the reference laser, so the bin would be cut in panels and clipped together |
| R4 Clean in place | Nothing: the tray is wiped at the open top place; a repairer removes it with tools | 24.7 % | The user cannot wash anything in the sink |
| R2 Hooked tray | The whole tray, lifted a few mm and slid forward. Its lugs end in steel plates sunk flush in pockets of 12 mm side walls, and the plates slide out along grooves open at the front | About 24.2 % (−1.8 %) | The grooves weaken the walls. The lug roots stay in plywood (section 3). The side frames and lugs stay in the strip while the tray is out: they hang loose unless a collar at the guard slot holds them (untested), and they must line up again. Needs a mock-up before any design |
| R3 Steel carrier with cross bars | The tray, off a carrier under it | 18 to 21 % (a cross bar stiff enough is 20 to 30 mm deep) | Fails K-02. The carrier's drops would sit in the 25 mm gap (K-05) |

No standard gastronorm pan fits the 312 mm clear width at a useful size.
GN 1/3, for example, is 325 × 176 mm (EN 631-1, an estimate from the
standard's well-known sizes, not checked here). So R1 cannot use a
catalogue bin.

**Recommendation: R6, the food-contact mat.**

- **It keeps K-02:** about 24.5 % against the 24 % target, however the volume is counted.
- **It is a catalogue part, cut with scissors.** It needs no machine, folding or clips. Rolls sold for food contact give a declaration (S-87).
- **It comes out past the front legs** and over the front wall in one pull.
- **Spills.** Crumbs and drips go to the sink with the mat. A liquid spill reaches the floor at the mat's edges, and is wiped in place with the walls.
- **The tray stays in the unit for good.** Section 3 can then fix its structure with bolts and steel once and for all.

R5 would hold a small spill only with sealed corners, and it costs either
volume or SC-07's margin. R6, R5, R1 and R4 all change the scope: IN-06
and K-06 would read "the mat" or "the liner". The maintainer accepted R6 on
2026-12-26 ([ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md), [D-18](../00-framing/scope.md#decisions)).

## 2. Tipping: the lip and the runner rail already hold the trays the user reaches

At rest a tray hangs on its four pins. They hold the lugs from below
only, at 56 mm (front) and 162 mm (back) from the tray front. The tray
alone (2 kg) has its centre of gravity at 109 mm.

- **Items alone hardly tip a tray.** The back lugs lift off when the tray and its load have their centre of gravity at the front lug. With 10 kg of load ([K-04](../00-framing/README.md#success-criteria)), that is a load centred 45.4 mm from the front.
  - A row of 75 mm tins against the 9 mm front wall is centred at 46.5 mm, so it does not tip the tray. A load of m kg centred at x mm tips it when m (56 − x) > 106.
  - At 46.5 mm, tipping needs more than 11.2 kg. One row of tins weighs about 1.6 to 3 kg.
  - ADR-0030 assumes a load centred at 50 mm. There the back lugs keep 3.6 % of the weight.
- **A hand load tips a tray easily.** A hand pushing down on the front wall of an empty tray tips it from about 20 N. With 10 kg at the middle, it takes about 121 N. A user leaning on a tray is the case of [SC-14](../01-scenarios/README.md#scenarios), [R-14](../00-framing/risks.md#register) and [IN-03](../00-framing/scope.md#in-scope).
- **A tray tips backwards too.** The lugs are symmetric (56 and 218 − 56 mm). The front lugs lift off when the load is centred beyond 172.6 mm.
- **Where the user can reach, something already stops it** (`kinematics.scad`):
  - **The lip, at both top places.** It runs over the side frame's top edge (the tab) at both top places, from 80 mm behind the tray front to the back. A tray tipping either way about one lug lifts the tab into the lip after about 1.7 mm of travel at the contact (the 1 mm hold-down gap plus the pin error): a tilt of 0.61° forwards, 1.19° backwards.
  - **The runner rail, at the bottom places.** It runs under the whole depth there, 1 mm below the runner. The tray stops at 1.77° either way, but its far end then rises 5.0 mm, leaving about 25.4 mm to the tray above (K-05: 25 mm), and the lifted lug leaves its pin by 3.27 mm.
  - **No restraint at places 1 and 2 of each column.** No user reaches them, so no hand load acts there. But a load still tips a tray there: 10 kg centred within 45.4 mm of the front, or 3 kg within 20.7 mm. Such a load is unlikely, but nothing in the design forbids it.

So tipping needs no new part. What it needs is checks and a design
load:

- **A design load for the parts slice.** SC-14's hand load on the front wall at the top place goes into the lip and the side frame's tab, and its counterpart at the back goes into the runner rail.
- **Side-view checks.** The tab must reach the lip before the tray's drop exceeds the tilt allowance, for both tipping directions. At the bottom places, the lifted lug must come back onto its pin and fork, and the gap to the tray above must stay within K-05.
- **A decision for places 1 and 2, in the parts slice.** Either show that a tray tipped there stays clear of the column's moving parts until it reaches a restrained place, or extend a restraint over the columns.
- **R-32** records the residual risk.

A keeper over the back lug on the chain (T1 of the first draft) was
dropped, for three reasons:

- **It holds nothing at the top places.** Two links up the chain is 55° round the sprocket, 11.5 mm off the lug.
- **It would wedge.** Under the top transfer's 1.33° tilt, the lug spans 8.85 mm against a slot of 8.5 mm.
- **It does nothing against backward tipping.**

Moving the front lug forward (T2) would move the whole side view, and a
loading rule (T3) is not a safeguard.

> Update (2026-12-27, [ADR-0035](../decisions/0035-leave-places-1-and-2-without-a-tipping-restraint.md)): with the 3.4 kg tray, 10 kg tips a tray at places 1 and 2 only if
> centred within 38.0 mm of its front face, a load denser than 4.04 kg per
> litre packed against the front wall. A tipped tray does not stay clear, and
> no restraint is added: P0 is chosen against the consequence to property only,
> with a test on the mock-up and vertical guides as the fallback
> ([top-transfer-stiffness.md](top-transfer-stiffness.md), section 6). The runner rail now sits
> 2.0 mm under the runner, so a tray tipping at a bottom place stops at about 2.9°.

## 3. The lug root: open until the parts slice

> Update (2026-12-27): settled by [top-transfer-stiffness.md](top-transfer-stiffness.md) and
> [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md). The question is the whole tray's roll (walls, floor,
> contents, joints, creep), not the wall alone. The bare box is too soft, so
> the trays get a steel top frame, and the corner test becomes a hang test of a
> whole framed tray. The text below is kept as first written.

The lug is a cantilever from the tray wall to the pin. At the top transfer
the back lug carries 182 N on its rail, 52.5 mm out: 9555 N·mm (9.6 N·m)
at the wall. The figures below are those of this study, before parts
slice 1.

> Update (parts slice 1, [ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md)): with the 3 kg tray the rail load is
> 197 N. At the same moment the side frame, held down by the lip, presses
> the back lug's groove down with 203 N, 41 mm out, so the root moment of
> the combined load case is about 1930 N·mm, not 10 320 N·mm for the rail
> load alone. The lug model checks that case: 0.023 mm of sag, the wall's
> give under the short leg included, within a 0.03 mm share. The wall's
> bending out of its plane would add about 0.13 mm; the rest of this
> section stays the open study.

- **Allowed:** the back lug's whole support path may sag 0.15 mm (ADR-0028). Of this, the lug's share is 0.05 mm.
- **The steel lug and its short leg** already take about 0.08 mm: 0.03 mm for the lug, 0.02 mm for the short leg bearing on the wall, and about 0.03 mm for the short leg's own bending (review P3).
- **The 9 mm plywood wall**, bending out of its plane, adds 0.09 to 0.6 mm (estimates made here). This is not a bound:
  - the back wall's corner, 47 mm behind the back lug, stiffens the wall;
  - the screwed floor joint (no glue, [K-09](../00-framing/README.md#success-criteria)) softens it.
- **The front lug at rest** (57 N, 84 mm out) gives 0.07 to 0.48 mm at its pin on the same estimate. It eats into the runner and lip margins, and plywood creeps under a constant load.

So the support path likely fails its share, but by an uncertain amount.
Under R6, R5, R1 or R4 the tray stays in the unit, and its structure can take
bolted steel. The options, for the parts slice:

| Option | How | Figures (estimates made here) |
| --- | --- | --- |
| S1 Steel path to the back wall | A member from the lug's root to the back wall, 47 mm behind. It carries the moment in torsion, so a closed section is needed | Twist at the rail: 20 × 20 × 2 tube 0.025 mm, 40 × 8 flat bar 0.043 mm, L 30 × 30 × 3 angle 0.55 mm (fails); joint slip not included |
| S3 Couple into the floor | The short leg extended down and bolted through the floor, as P3 suggests | To size |
| S4 Thicker side walls | 12 mm plywood instead of 9 mm, 2.4 times stiffer | About −1.8 % of K-02: with the mat, about 24.0 %, at the target's edge |
| S2 Re-budget the tilt | Accept more sag and take the extra tilt from the item height | 0.39 mm more front drop per 0.1 mm of extra sag, and 0.29 mm more on the lug's lead-in (3.34 of 4 mm used); 0.3 to 0.6 mm of wall sag costs 1.2 to 2.4 mm of item height, each 0.8 % of K-02, and exceeds the lead-in from about 0.23 mm: fails |

**First step: measure, then choose.**

- **A corner test.** Load a 9 mm plywood tray corner, screwed as built, with the back lug's moment, and measure the deflection at the rail. It is cheap, and it tells whether S1, S3 or S4 is needed at all.
- **The lug and its short leg** must be stiffened within their own share in any case (review P3).
- **Recording the choice.** The parts slice decides it, with its own ADR, once ADR-0032 is decided.
