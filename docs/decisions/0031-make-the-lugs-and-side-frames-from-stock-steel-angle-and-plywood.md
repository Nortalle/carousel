---
status: proposed
date: 2026-12-26
---

# Make the lugs, side frames and transfer rails from stock steel and plywood

> Status note (2026-12-26): back to proposed after its reviews ([02-openscad-modeling-parts-slice-1](../reviews/02-openscad-modeling-parts-slice-1.md), [02-architecture-and-adr-0031](../reviews/02-architecture-and-adr-0031.md)). They found that a tray held this way cannot come out without tools, that tipping and the stiffness of the lug roots in the plywood wall are not checked ([tray-support.md](../02-design/tray-support.md)). [ADR-0032](0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md) (accepted) keeps each tray in the unit, with a removable mat for cleaning; this ADR is revised, and split as the review asks, on that basis.

Proposed by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It is the first decision on made parts (`P-xx`) and bought items (`H-xx`), and it refines the side frame of [ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md): one plate instead of a runner, stems and a tab.

## Context and problem statement

The functions are decided. Step 2 now needs the parts that carry the trays:

- **Lugs:** two per tray side ([ADR-0026](0026-step-the-columns-with-two-offset-loops-per-side.md)). Each reaches from the tray side wall, across the 25 mm gap, the guard slot ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)) and the inner layers of the side strip, to the pins: 79.4 mm beyond the wall.
- **Side frame:** one per tray side, in the runner layer outboard of the guard ([ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)). Its bottom edge is the runner, which lands on the runner rail at the bottom transfer. Its top edge is the tab, which rises under the lip at the top transfer. It joins the lugs, since only the lugs pass the guard slots.
- **Transfer rails:** the top lug rail on its two standoffs, and the runner rail.

The loads are the worst top transfer of [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md): 182 N on each back lug at the rail and 123 N on each tab. A lug on its pin carries 56.7 N with the load against a wall. ADR-0028 limits the give of the supports: 0.15 mm of sag on the back lug's support path and 0.15 mm at the tab.

The A2 side strip leaves no room. Its 84 mm ([ADR-0029](0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md)) held the layers with 0.2 mm to spare. Each layer is fixed in the plan-view stack, with 2 mm running clearance between layers and 5 mm around the lugs, so nothing joined to a lug may stand above or below it outside its own layer.

What material, stock and process for each part, and how does the side frame hold on to the lugs?

## Decision drivers

- Catalogue stock or parts made in a fablab, nothing made to order (the maintainer's constraint of 2026-12-26)
- The reference fablab and its processes: CNC router, laser cutter, 3D printer, birch plywood ([K-15](../00-framing/README.md#success-criteria), [AS-02](../00-framing/scope.md#assumptions), [AS-04](../00-framing/scope.md#assumptions))
- Strength and stiffness under the worst loads, checked in the part models
- The A2 stack within the 84 mm side strip (ADR-0029)
- Repairability: standard metric screws in few sizes, no glue, wear surfaces replaceable on their own
- Few sheet sizes and thicknesses ([K-11](../00-framing/README.md#success-criteria))

## Considered options

For each part, the options compared, the chosen one first:

- **Lug:**
  - a slice of steel angle L 100 × 50 × 8, hung inside the tray and screwed through the wall
  - a slice of aluminium angle of the same size
  - a steel flat bar through the wall, with a nut plate
  - a printed or plywood lug
- **Side frame:**
  - one 6.5 mm birch plywood plate
  - a runner, two stems and a tab, as plywood strips (ADR-0028's wording)
  - a 9 mm plywood plate
  - a metal sheet frame
- **Joint between the side frame and a lug:**
  - a groove in the lug and a frame bracket filling the window under it
  - an angle bracket screwed to the lug's top face (the "stem bracket" of the earlier plan)
  - pins or screw heads beside the frame
- **Top lug rail:**
  - a 6 mm bright steel square bar
  - a steel flat bar on edge
  - an aluminium square bar
  - a plywood or plastic strip
- **Runner rail:**
  - a 9 mm plywood board standing on the carcass bottom
  - a rail on posts
- **Sliding faces:**
  - UHMW-PE film tape
  - bare steel and plywood
  - PTFE tape

## Decision outcome

Chosen options: "steel angle lug, 6.5 mm plywood side frame held by a groove and a frame bracket, 6 mm steel square top lug rail, 9 mm plywood runner rail on the carcass bottom, UHMW-PE tape". Each is the simplest catalogue choice that passes its strength and stiffness checks within the stack. The five part models in `cad/parts/` check them. `cad/assemblies/tray-side-3d.scad` shows a tray side assembled, and `cad/assemblies/bill-of-materials.scad` lists them.

### The lug (P-01)

- **Stock:** a 36.8 mm slice of steel angle L 100 × 50 × 8 (H-01, S235JR or S275JR, [S-83](../00-framing/risks.md#sources)). All 24 lugs are the same part.
- **Fitting:**
  - The long leg is the lug. It passes through a slot in the tray side wall, sawn to 96.4 mm so that it ends beyond the pins.
  - The short leg hangs down inside the tray, against the wall. Two M6 × 16 countersunk screws (H-05), put in from outside the wall, are tapped into it. So no nut sits in the gap and no screw tip enters the tray.
  - Hanging down keeps the short leg under the sloping edge of the side wall at the front lug, where pointing up would cross it, and 3 mm above the tray floor.
- **Strength:** 39 N/mm² at the rail with the fork's push, against 157 N/mm² allowed, with a load factor of 1.5 and a yield margin of 1.5 (both estimates).
- **Sag at the rail:** 0.045 mm, root rotation in the plywood wall included, within its 0.05 mm share of the 0.15 mm support sag.
- **Bearing on the plywood wall:** at most 2.5 N/mm², against 5 N/mm² allowed (an estimate).

### The side frame (P-05)

- **Stock:** one 6.5 mm birch plywood plate per tray side ([S-23](../00-framing/risks.md#sources)), 12 in all, cut on the laser (305 × 610 mm bed) or on the CNC router with dog-bone corners in the windows.
- **Shape:** it has the tray side's outline. Its bottom edge is the runner and its top edge behind the slope is the tab.
- **Why a plate:** it is rigid in its plane, which the tab-give limit asks for, and it is one part instead of four strips and their joints. Between its runner and its tab it stays in a band that clears the runner rail and the lip by 7 mm. The side view now draws it, and checks that band.
- **Front lug window:** to keep 6 mm of plywood around this window, the plate rises up to 12.6 mm above the sloping side wall there. This is outboard of the guard and within the tray's height.
- **Why 6.5 mm:** 9 mm plywood would make the runner layer 12 mm and the strip 85.8 mm, over the 84 mm of ADR-0029.

### The joint (P-02)

- **Location:** each lug passes through a window in the plate.
- **Assembly order:**
  1. The window passes the lug with 1 mm of play while the plate slides onto both lugs from their free ends.
  2. Its top edge then drops into a 2 mm groove sawn and filed across the lug's top face. The groove locates the plate across the width.
  3. A frame bracket (P-02, a 30 mm slice of L 20 × 20 × 3, H-03) is pushed in under the lug. Its short leg, sawn to the plate's thickness, fills the window below the lug.
  4. Its other leg, against the plate's outer face, takes two M4 × 10 countersunk screws (H-06) from the guard side, tapped into it.
- **Room:** nothing of the joint leaves the runner layer, which is the plate plus the bracket's 3 mm: 9.5 mm. The strip needs 83.3 mm.
- **Load path:** the lip load goes through the window's top edge into the groove, and the runner load through the bracket into the lug's underside. Both bear at most 1.2 N/mm².
- **Tab give:** the back lug's bending at the groove and the frame's fit play together give 0.075 mm of the 0.15 mm limit. The other 0.07 mm is left to the lip and its hangers.

### The top lug rail (P-03)

- **Stock:** a 203.2 mm bright steel square bar of 6 mm (H-02, EN 10278, [S-84](../00-framing/risks.md#sources)) under 0.3 mm of UHMW-PE tape. It replaces the estimated 8 × 6 mm rail. It is held on the standoffs of the side view by three M3 countersunk screws from the top, the heads under the tape (H-09).
- **Strength over the 75 mm free span:** simply supported with the lug at mid-span, 142 N/mm² against 157 N/mm² allowed.
- **Sag:** 0.071 mm, within its 0.08 mm share. The standoffs keep a 0.02 mm share for the next slice.

### The runner rail (P-04)

- **Stock:** a 468 × 23.7 mm board of 9 mm birch plywood on edge, the trays' board ([T-19](../00-framing/spike.md)), under UHMW-PE tape. It replaces the estimated rail on posts.
- **Mounting:** it stands on the carcass bottom over its whole length, held by three small angle brackets (H-07, H-08) below every lug path. The tray at the bottom transfer bears straight down through it. A 10 mm plywood rail on posts would sag about 1 mm between posts.

### The sliding faces (H-04)

- **Tape:** 0.3 mm UHMW-PE film tape, 3M 5423 ([S-85](../00-framing/risks.md#sources)), on the top lug rail and the runner rail.
- **Friction:** the 0.15 sliding friction of ADR-0030 is an estimate for this pair (R-30). Plywood or steel without it would need grease near food.
- **Wear:** the tape is the wear part, replaced on its own.

### Consequences

- **Good:**
  - Every part is cut from catalogue stock: steel angle and bar sold by the metre, 6.5 and 9 mm birch plywood, standard metric screws (M3, M4, M6 ISO 10642, needing 2, 2.5 and 4 mm hex keys) and DIY-store brackets.
  - Each bought item has an alternative in the bill of materials.
  - The part models check strength, stiffness, fit and room against the shared parameters, with 18 breaking runs. The bill of materials comes from the code (`scripts/bom.sh`).
  - The build now uses laser cutting and CNC routing ([K-15](../00-framing/README.md#success-criteria)).
- **Bad:**
  - The steel parts need metalwork that the reference fablab table does not list: a metal saw, a file, a drill press and M3, M4 and M6 taps. That is 24 lugs, each sawn twice, grooved, drilled and tapped. It is common in fablabs but an assumption to check with [Q-05](../00-framing/scope.md#open-questions).
  - Two plywood thicknesses join the 12 and 18 mm of [AS-04](../00-framing/scope.md#assumptions): 9 mm, which the trays already use, and 6.5 mm for the side frames (0.35 m² of bounding boxes). The nesting check of [K-11](../00-framing/README.md#success-criteria) must count them.
  - The margins are thin and rest on estimates. The top lug rail is at 91 % of its allowed stress and 88 % of its sag share. The lug is at 91 % of its sag share, through the across-ply modulus of the wall (an estimate).
  - The frame fit play (0.05 mm, the bracket filed to a push fit) adds to the pin error under the lip. That leaves about 0.22 mm, under the 0.25 mm the side view asks for. The lip slice must recover it, for example with a lip set in height at assembly ([R-31](../00-framing/risks.md#register)).
  - The lugs' short legs take 0.6 % of each tray's volume, not deducted from [K-02](../00-framing/README.md#success-criteria) (its margin is 2.7 %).
- **Neutral:** ADR-0028 is unchanged in function. Its "stems" become the plate, and its note says so.

### Confirmation

- **Automated:** the part models and the tray-side assembly pass `openscad --hardwarnings` with every check, and each breaking run listed in their headers stops with an error. `scripts/bom.sh` writes `build/bom.md`.
- **Manual:** before the full build, the joint gets a fit trial on offcuts: a plate sliding onto two grooved lugs, the brackets pushed in, the play under a feeler gauge. The sag of the back lug's support gets measured on the mock-up ([R-31](../00-framing/risks.md#register)).

## Pros and cons of the options

### Lug: aluminium angle

- Good, because it is light and easy to saw and tap
- Bad, because the lug would sag about 0.1 mm at the rail, twice its share, and M6 threads in aluminium wear with repairs

### Lug: steel flat bar with a nut plate

- Good, because it is the simplest stock
- Bad, because a bar through the wall takes the lug's moment only with a second fixing inside the tray: a plate or block, so two parts and more screws for what the angle's short leg does alone

### Lug: printed or plywood

- Good, because it uses the fablab's own processes
- Bad, because at 80 mm reach it would bend tens of times more than the 0.05 mm share, and creep under a resting tray

### Side frame: runner, stems and tab as strips

- Good, because it uses less plywood
- Bad, because it makes four parts per side with joints of their own, and a stem is far less stiff than a plate against the tab load

### Side frame: 9 mm plywood

- Good, because it uses one thickness fewer (the trays' board)
- Bad, because the runner layer becomes 12 mm and the strip 85.8 mm, over the 84 mm of ADR-0029

### Side frame: metal sheet

- Good, because it would be thin and stiff
- Bad, because the reference fablab cannot cut it: the laser is a CO2 laser for wood and plastics

### Joint: angle bracket on the lug's top face

- Good, because it is the obvious joint, and the earlier plan named it
- Bad, because its horizontal leg would lie on the lug outside the runner layer, in the rail and transfer layers, taking 3 mm of the 5 mm running clearance to the transfer chain and the rail's flat-bar standoff

### Joint: pins or screw heads beside the frame

- Good, because they need no groove
- Bad, because the 2 mm clear bands on either side of the runner layer cannot hold them, and on the guard side they would reach the guard slot

### Top lug rail: steel flat bar on edge (8 × 6)

- Good, because it is stiffer
- Bad, because it raises the rail 2 mm: the flat-bar standoff under it would drop under its 3 mm minimum (side view)

### Top lug rail: aluminium square bar

- Good, because it is light
- Bad, because it would sag about three times more, over its share

### Top lug rail: plywood or plastic strip

- Good, because it uses the fablab's own processes
- Bad, because over the 75 mm free span it would sag far over its share

### Runner rail: a rail on posts

- Good, because it uses less board
- Bad, because a 10 mm plywood rail sags about 1 mm between posts; the board standing on the carcass bottom has nothing to bend

### Sliding faces: bare steel and plywood

- Good, because it needs no extra part
- Bad, because the friction would be higher and less certain than the 0.15 of ADR-0030, grease near food is unwelcome, and the rails themselves would wear

### Sliding faces: PTFE tape

- Good, because it has lower friction
- Bad, because it wears faster than UHMW-PE under a sliding lug; it is kept as the alternative in the bill of materials

## More information

- Models: `cad/parts/lug.scad`, `frame-bracket.scad`, `side-frame.scad`, `top-lug-rail.scad`, `runner-rail.scad`; `cad/assemblies/tray-side-3d.scad`, `bill-of-materials.scad`; the list of parts in [parts.md](../02-design/parts.md).
- The A2 width stack now lives in `cad/lib/parameters.scad` (`a2_layers_from_tray`), so that the part models take their lever arms from the same layers as the plan view.
- Next slice of parts: the standoffs of the top lug rail and the shaft plate, the lip and its hangers (with the lip play), the pin brackets on the chain attachments, and the guard sheets.
