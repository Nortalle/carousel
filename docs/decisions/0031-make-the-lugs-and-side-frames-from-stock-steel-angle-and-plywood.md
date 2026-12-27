---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Make the lugs and side frames from stock steel angle and plywood

> Status note (2026-12-26): revised after its reviews ([02-openscad-modeling-parts-slice-1](../reviews/02-openscad-modeling-parts-slice-1.md), [02-architecture-and-adr-0031](../reviews/02-architecture-and-adr-0031.md)), then after their second round ([r2](../reviews/02-openscad-modeling-parts-slice-1-r2.md), [0031-0033](../reviews/02-architecture-and-adr-0031-0033.md)). The first version also decided the transfer rails and the sliding faces. As the review asked, those are now [ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md). [ADR-0032](0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md) (accepted) keeps each tray in the unit, so a tray that comes out only with tools is no longer against K-06. It stayed proposed until the study of the top transfer's stiffness. That study ([top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md), 2026-12-27) keeps the lug fixed to the plywood wall as below: what it leaves to a test is the tray's roll, not the lug, so this record is accepted.

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It refines the side frame of [ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md): one plate instead of a runner, stems and a tab.

## Context and problem statement

The functions are decided. Step 2 now needs the parts that join a tray to the mechanism:

- **Lugs:** two per tray side ([ADR-0026](0026-step-the-columns-with-two-offset-loops-per-side.md)). Each reaches from the tray side wall, across the 25 mm gap, the guard slot ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)) and the inner layers of the side strip, to the pins: 79.4 mm beyond the wall.
- **Side frame:** one per tray side, in the runner layer outboard of the guard (ADR-0028). Its bottom edge is the runner, which lands on the runner rail at the bottom transfer. Its top edge is the tab, which rises under the lip at the top transfer. It must hold on to the lugs, since only the lugs pass the guard slots.

The loads are the worst top transfer of [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md), recomputed with the friction of [ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) and the 3 kg tray of this slice: 197 N on each back lug at the rail, while the side frame, held down by the lip, presses the back lug's groove down with 203 N and pulls the front lug up with 70 N. A lug on its pin carries 59 N with the load against a wall. ADR-0028 limits the give of the supports: 0.15 mm of sag on the back lug's support path and 0.15 mm at the tab.

The A2 side strip leaves no room. Each layer is fixed in the plan-view stack, with 2 mm running clearance between layers, so nothing joined to a lug may stand outside its own layer.

The maintainer's brief says that parts are made in a fablab from standard sheet material ([C-03](../00-framing/README.md#constraints)), and the maintainer's constraint of 2026-12-26 allows catalogue parts or fablab-made parts, nothing made to order.

What stock and process for the lug and the side frame, and how does the frame hold on to the lugs?

## Decision drivers

- Catalogue stock or parts made in a fablab (C-03, the constraint of 2026-12-26, [ADR-0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md))
- Strength and stiffness under the worst loads, checked in the part models
- The A2 stack within the 84 mm side strip ([ADR-0029](0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md))
- At most 3 screw sizes and 3 tool types ([K-08](../00-framing/README.md#success-criteria)), no glue ([K-09](../00-framing/README.md#success-criteria)), and a repairer who can take a tray out with those tools ([D-18](../00-framing/scope.md#decisions)); wear parts replaced in place ([K-07](../00-framing/README.md#success-criteria))
- Cost within the 300 EUR of [K-12](../00-framing/README.md#success-criteria)
- The fablab's processes ([K-15](../00-framing/README.md#success-criteria), [AS-02](../00-framing/scope.md#assumptions)) and its stock sheets ([K-11](../00-framing/README.md#success-criteria))

## Considered options

- **Lug:**
  - a slice of steel angle L 100 × 50 × 8, hung inside the tray and screwed through the wall
  - a slice of aluminium angle of the same size
  - a steel flat bar through the wall, with a nut plate
  - a printed or plywood lug
- **Side frame:**
  - one 6.5 mm birch plywood plate
  - a runner, two stems and a tab, as plywood strips (ADR-0028's wording)
  - a 9 mm plywood plate
  - a 3 mm aluminium plate cut on the CNC router
- **Joint between the side frame and a lug:**
  - a groove in the lug and a frame bracket filling the window under it
  - an angle bracket screwed to the lug's top face
  - pins or screw heads beside the frame

## Decision outcome

Chosen options: "steel angle lug, 6.5 mm plywood side frame, held by a groove and a frame bracket". Each is the simplest catalogue choice that passes its strength checks within the stack. The models are `cad/parts/lug.scad`, `side-frame.scad` and `frame-bracket.scad`; `cad/assemblies/tray-side-3d.scad` shows a tray side assembled.

### The lug (P-01)

- **Stock:** a 36.8 mm slice of steel angle L 100 × 50 × 8 (H-01, S235JR, [S-83](../00-framing/risks.md#sources)). All 24 lugs are the same part.
- **Fitting:** the long leg passes through a slot in the tray side wall and is sawn to 96.4 mm, so that it ends beyond the pins. The short leg hangs down inside the tray against the wall. Two M8 × 16 countersunk screws (H-05), put in from outside the wall, take 7 mm of thread in it, so no nut sits in the gap and no screw tip enters the tray. Above the front lug the wall keeps a boss of at least 6 mm of plywood over the slot.
- **Shaping:** a 2 mm groove across the top face for the frame; 45° lead-in chamfers of 4 mm under both ends, which take a lug onto its rail or pin ([ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)). The angle's root fillet sits in the slot's 5 mm chamfer and a 0.6 mm relief routed in the wall, so the short leg bears flat.
- **Figures** (per part in [parts.md](../02-design/parts.md)): every stress is under a third of the allowed 157 N/mm², and the wall bears at most 2.4 N/mm² against 5. The back lug's sag at the rail, with the rail and frame loads of one top transfer together, is 0.023 mm, the wall's give under the short leg included, within the lug's 0.03 mm share. The wall's bending out of its plane would add about 0.13 mm (an estimate); the model reports it as open, and the next study must solve it (tray-support.md §3).

### The side frame (P-05)

- **Stock:** one 6.5 mm birch plywood plate per tray side ([S-23](../00-framing/risks.md#sources)), 12 in all, 218 × 134.6 mm, cut on the laser (305 × 610 mm bed, [S-20](../00-framing/risks.md#sources)).
- **Shape:** the tray side's outline. Its bottom edge is the runner, its top edge behind the slope is the tab, and between them it clears the runner rail and the lip. Around the front lug's window it rises up to 13.9 mm above the sloping wall, outboard of the guard.
- **Why a plate:** it is rigid in its plane, which the tab-give limit asks for, and it is one part instead of four strips and their joints.
- **Why 6.5 mm:** 9 mm plywood would make the runner layer 12 mm and the strip 85.8 mm, over the 84 mm of ADR-0029.

### The joint (P-02)

- **Assembly:**
  1. The plate slides onto both lugs from their free ends, the windows passing the lugs with 1 mm of play.
  2. Its windows' top edges drop into the lugs' grooves, which locate it across the width.
  3. A frame bracket (P-02, a 30 mm slice of L 20 × 20 × 3, H-03) is pushed in under each lug. Its short leg, sawn to the plate's thickness, fills the window below the lug. The window's lower outer edge is filed to a 4 mm chamfer, larger than the angle's root fillet, so the bracket bears on the plate.
  4. Two M4 × 10 countersunk screws (H-06) go from the guard side through the plate into the bracket's other leg.
- **Room:** nothing of the joint leaves the runner layer, which is the plate plus the bracket's 3 mm: 9.5 mm.
- **Load path:** the lip load goes through the window's top edge into the groove (1.3 N/mm²), the runner load through the bracket into the lug's underside (1.9 N/mm² on the window's edge less its chamfer).
- **Tab give:** the frame pivots on its lugs: the back lug's groove goes down, the front lug comes up within the play of its window. With both lugs' steel and roots, the tab gives 0.013 mm, within the frame's 0.08 mm share of the 0.15 mm limit; the rest is left to the lip and its hangers.
- **Repair:** lugs, frames and brackets are not wear parts. The M8 heads face the 25 mm gap and the frame's M4 heads face the guard, so none can be reached with the tray in the unit (a 5 mm hex key's short arm, about 25 to 28 mm, does not fit square in the gap). A repairer takes the tray out of the unit as D-18 allows, at the top place towards the front, with the guard and front parts that block that path off (tray-support.md §1; those parts belong to the next slices, which must make them removable with K-08's tools). Out of the unit, the frame brackets, the frame and the lugs come off with a 2.5 and a 5 mm hex key. The runner rail, which the frame's runner slides on, is the wear part of that pair and comes out in place ([ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)). If the runner edge itself wears, replacing a frame does not meet K-07's 15 minutes ([R-35](../00-framing/risks.md#register)).

### Consequences

- **Good:**
  - Every part is cut from catalogue stock: steel angle sold by the metre (about 23 GBP a metre, [S-83](../00-framing/risks.md#sources); the lugs need 0.93 m), 6.5 mm birch plywood, ISO 10642 screws in two sizes. The steel of slice 1 costs an estimated 50 EUR of K-12's 300 EUR. Each bought item has an alternative in the bill of materials.
  - With ADR-0033, slice 1 uses three screw sizes (M4, M8 and 4 mm wood screws) and two tool types to put together and repair (hex keys and a screwdriver), and no glue. `bill-of-materials.scad` checks K-08, K-09 and K-15.
  - The part models check strength, fit and room against the shared parameters, with breaking runs listed in their headers.
- **Bad:**
  - The steel meets its share of the support sag, but the plywood tray turns the lug as a whole (its roll). [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) fits the trays with a steel top frame, carries their roll in the side strips' plays with a design stiffness and measures it by a hang test; the lug and its fixing stay as they are.
  - This widens C-03: the steel parts need a metal saw, a file, a drill press, an M4 and an M8 tap, tools that the reference fablab table does not list ([Q-05](../00-framing/scope.md#open-questions)). That is 24 lugs, each sawn twice, grooved, chamfered, drilled and tapped, and 24 brackets.
  - K-08 holds because "building and repairing" means putting the unit together and repairing it, not making its parts; counted with the making tools above, building would need at least six tool types. The maintainer confirmed this reading on 2026-12-27 ([D-19](../00-framing/scope.md#decisions)).
  - K-11 fails as the framing stands: with the 6.5 mm sheet of the side frames, the 9 mm of the trays (a spike value, [T-19](../00-framing/spike.md)) and the 12 and 18 mm of [AS-04](../00-framing/scope.md#assumptions), one unit needs four thicknesses, so at least four stock sheets, against two. The 6.5 mm sheet would carry only 0.29 m² of parts. [Q-04](../00-framing/scope.md#open-questions) holds the number of stock sheets as an estimate to confirm; the carcass slice will propose either fewer thicknesses or a revised K-11.
  - The frame's fit play adds to the pin error under the lip. To keep the 0.25 mm asked, the lip play went from 1 to 1.05 mm and the tilt allowance from 4 to 4.1 mm, which took 0.1 mm off the item height. [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) later raised them to 1.26 and 5.65 mm for the tray's roll (items of 123.05 mm, lip margin 0.265 mm, [R-31](../00-framing/risks.md#register)).
  - The lugs' short legs take 0.6 % of each tray's volume, not deducted from [K-02](../00-framing/README.md#success-criteria) (the model gives 24.4 % against 24 %).
  - The tray grows from the 2 kg estimate to about 3 kg (boards 1.07 kg, lugs 1.28 kg, frames, brackets, screws and mat). The margins of the transfers and of the top lug rail shrink with it (ADR-0033).
- **Neutral:** ADR-0028 is unchanged in function. Its "stems" become the plate, and its note says so.

### Confirmation

- **Automated:** the three part models and the tray-side assembly pass `openscad --hardwarnings` with every check, and each breaking run in their headers stops with an error. The open stiffness items print as INFO lines until the next study turns them into checks.
- **Manual:** before the full build, the joint gets a fit trial on offcuts: a plate sliding onto two grooved lugs, the brackets pushed in, the play under a feeler gauge. The plywood corner under a lug gets the load test of tray-support.md §3.

## Pros and cons of the options

### Lug: aluminium angle

- Good, because it is light and easy to saw and tap
- Bad, because with a third of steel's modulus (70 000 against 210 000 N/mm²) its cantilever would sag about 0.08 mm at the rail, over the 0.05 mm share, and M8 threads in aluminium wear with repairs

### Lug: steel flat bar with a nut plate

- Good, because it is the simplest stock
- Bad, because a bar through the wall takes the lug's moment only with a second fixing inside the tray, a plate or a block: two parts and more screws for what the angle's short leg does alone

### Lug: printed or plywood

- Good, because it uses the fablab's own processes
- Bad, because a PLA or plywood section the size of the steel one (modulus about 3 500 and 9 000 N/mm², estimates) would sag 25 to 60 times as much, about 0.6 to 1.6 mm, and creep under a resting tray

### Side frame: runner, stems and tab as strips

- Good, because it uses less plywood
- Bad, because it makes four parts per side with joints of their own, and a stem is far less stiff than a plate against the tab load

### Side frame: 9 mm plywood

- Good, because the trays may use the same board
- Bad, because the runner layer becomes 12 mm and the strip 85.8 mm, over the 84 mm of ADR-0029

### Side frame: 3 mm aluminium plate

- Good, because it would give back 3.5 mm of strip width, and a CNC router can cut it with a single-flute bit
- Bad, because it adds a sheet material and a router setup that the reference fablab table does not list, costs more than plywood, and its thin edges would bear harder on the lug's groove and the bracket

### Joint: angle bracket on the lug's top face

- Good, because it is the obvious joint
- Bad, because its horizontal leg would lie on the lug outside the runner layer, in the rail and transfer layers, taking 3 mm of the 5 mm running clearance to the transfer chain

### Joint: pins or screw heads beside the frame

- Good, because they need no groove
- Bad, because the 2 mm clear bands on either side of the runner layer cannot hold them, and on the guard side they would reach the guard slot

## More information

- Models: `cad/parts/lug.scad`, `frame-bracket.scad`, `side-frame.scad`; `cad/assemblies/tray-side-3d.scad`; renders by `scripts/render-parts.sh`; the list of parts in [parts.md](../02-design/parts.md).
- The A2 width stack lives in `cad/lib/parameters.scad` (`a2_layers_from_tray`), so that the part models take their lever arms from the same layers as the plan view.
- The aluminium and plastic figures scale the steel cantilever's 0.027 mm by the ratio of moduli; they are estimates.
