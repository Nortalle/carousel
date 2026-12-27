# Parts and bought items

Made parts (`P-xx`) and bought items (`H-xx`) of Carousel, as Step 2 sets
them slice by slice. Quantities, stock lengths and alternatives are in the
bill of materials, generated from
[`bill-of-materials.scad`](../../cad/assemblies/bill-of-materials.scad) by
`scripts/bom.sh` into `build/bom.md` (never committed). Each part model
checks its own strength, stiffness and fit against the shared parameters.

## Slice 1: tray lugs, side frames, transfer rails and the mat

Status: corrected after its reviews. The lugs and side frames ([ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md)) stay
proposed until the study of the top transfer's stiffness
([tray-support.md §3](tray-support.md)): the lug's steel meets its share of
the support sag, the plywood wall under it does not yet. The rails
([ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)) and the mat ([ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)) are accepted.

The assembled tray side: [`tray-side-3d.scad`](../../cad/assemblies/tray-side-3d.scad).
Renders and DXF cut files: `scripts/render-parts.sh` writes them to
`build/parts/`.

### Made parts

| ID | Part | Per unit | Stock | Process | Model |
| -- | ---- | -------: | ----- | ------- | ----- |
| P-01 | Lug | 24 | H-01, a 36.8 mm slice | Saw the slice and the long leg to 96.4 mm; saw and file a 2 mm groove across the top face; file 4 mm lead-in chamfers under both ends; drill and tap 2 × M8 in the short leg | [`lug.scad`](../../cad/parts/lug.scad) |
| P-02 | Frame bracket | 24 | H-03, a 30 mm slice | Measure the plywood, saw one leg to its thickness, file it to a push fit under the lug; drill and tap 2 × M4 in the other leg | [`frame-bracket.scad`](../../cad/parts/frame-bracket.scad) |
| P-03 | Top lug rail | 2 | H-02, 203.2 mm | Saw, chamfer the ends; drill 3 holes 3.3 × 4.5 mm deep from below and tap 4 mm of M4 thread with a bottoming tap; grease the top face with H-11 | [`top-lug-rail.scad`](../../cad/parts/top-lug-rail.scad) |
| P-04 | Runner rail | 2 | H-10, 468 × 16.8 mm | CNC router (DXF from the model); chamfer the top edges 1 mm | [`runner-rail.scad`](../../cad/parts/runner-rail.scad) |
| P-05 | Side frame | 12 | 6.5 mm birch plywood, 218 × 133.05 mm | Laser (DXF from the model); file a 4 mm chamfer on each window's lower outer edge | [`side-frame.scad`](../../cad/parts/side-frame.scad) |
| P-06 | Runner rail base | 2 | 12 mm birch plywood, 483.5 × 13.5 mm | CNC router: a 5 mm groove run out at the front, sized to the measured sheet plus 0.2 mm; 3 countersunk holes and a pilot hole in its floor | [`runner-rail.scad`](../../cad/parts/runner-rail.scad) |

The tray side wall (P-08, slice 2) takes each lug in a slot with a 5 mm
chamfer and a 0.6 mm relief for the angle's root fillet, and a boss of 6 mm
of plywood over the front lug's slot.

### Figures per part

Each model checks these on every render, with the load factor 1.5 and, for
steel, a yield margin of 1.5 (estimates); 3.4 kg tray with its top frame, worst top transfer.

| Part | Check | Figure | Limit |
| ---- | ----- | -----: | ----: |
| P-01 | Stress at the rail with the fork's push | 43 N/mm² | 157 N/mm² |
| P-01 | Back lug's sag at the rail, rail and frame loads together, wall's give under the short leg included | 0.024 mm | 0.03 mm |
| P-01 | Wall bearing under the short leg, a screw head, the screws | 1.5, 2.4, 2.1 N/mm² | 5 N/mm² |
| P-01 | Tray roll at a lug root, design value of the tray with its top frame, to measure by the hang test ([top-transfer-stiffness.md](top-transfer-stiffness.md)) | 0.7e6 N·mm/rad | estimate 2.6e6 with the frame, 0.33e6 to 0.39e6 without |
| P-02 | Window edge, less its chamfer, on the bracket | 2.0 N/mm² | 5 N/mm² |
| P-03 | Stress over the 75 mm free span | 156 N/mm² | 157 N/mm² |
| P-03 | Sag over the free span | 0.078 mm | 0.08 mm |
| P-03 | Flat-bar standoff's sag (part of the next slice), root taken as fixed | 0.108 mm | 0.11 mm |
| P-04 | Runner on the rail | 0.33 N/mm² | 4 N/mm² |
| P-04 | Growth along its groove over 10 K | 0.94 mm | 2 mm end play |
| P-05 | Window edge on the lug's groove | 1.3 N/mm² | 5 N/mm² |
| P-05 | Tab give, both lugs and the frame's fit play | 0.012 mm | 0.08 mm |
| P-06 | Wood screws into the 18 mm carcass bottom | 13 mm | 16 mm |

### Bought items

| ID | Item | Used in | Source |
| -- | ---- | ------- | ------ |
| H-01 | Steel angle L 100 × 50 × 8, EN 10056-1, S235JR | P-01 | [S-83](../00-framing/risks.md#sources) |
| H-02 | Bright steel square bar 6 mm, EN 10277, S235JRC+C | P-03 | [S-84](../00-framing/risks.md#sources) |
| H-03 | Steel angle L 20 × 20 × 3, EN 10056-1, S235JR | P-02 | steel stockholder or DIY store |
| H-04 | Withdrawn: UHMW-PE film tape (adhesive, against K-09), by [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) | — | — |
| H-05 | Countersunk socket screw M8 × 16, ISO 10642 | P-01 to the tray side wall | fastener supplier |
| H-06 | Countersunk socket screw M4 × 10, ISO 10642 | P-05 to P-02 | fastener supplier |
| H-07 | Withdrawn: DIY-store angle bracket, by [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) | — | — |
| H-08 | Countersunk wood screw 3.5 × 20 (was 4 × 20, [ADR-0036](../decisions/0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md)) | P-06 to the carcass bottom (3 per side), and the runner rail's stop (1 per side); the tray box takes H-15 (slice 2) | DIY store |
| H-09 | Countersunk socket screw M4 × 8, ISO 10642 | P-03 through its flat-bar standoff (the post's screw comes with the post, next slice); the top frame's bars to their corner plates (slice 2) | fastener supplier |
| H-10 | UHMW-PE (PE1000) sheet 8 mm | P-04 | [S-88](../00-framing/risks.md#sources) |
| H-11 | Grease registered NSF H1 (incidental food contact) | the top face of P-03 | [S-89](../00-framing/risks.md#sources) |
| H-12 | Food-contact silicone sheet 1 mm, EU 1935/2004 declaration, cut by hand into one mat per tray | the tray floor ([ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)) | [S-87](../00-framing/risks.md#sources) |

The bill of materials checks three rules of the framing on these rows: at
most 3 screw sizes and 3 tool types to put the unit together and repair it
(M4, M8 and 3.5 mm wood screws; hex keys and a screwdriver, and from
slice 2 a hand drill for the pilot holes,
[K-08](../00-framing/README.md#success-criteria)), no glue
([K-09](../00-framing/README.md#success-criteria)), and at least two fablab
processes (the laser for P-05, the CNC router for P-04 and P-06,
[K-15](../00-framing/README.md#success-criteria)). It lists apart the hand
tools that make the steel parts (metal saw, file, drill press, taps), which
K-08's count leaves out, as the maintainer confirmed
([D-19](../00-framing/scope.md#decisions)).

### Assembly of a tray side

1. Put each lug's long leg through its slot in the tray side wall from
   inside, and screw its short leg to the wall from outside (H-05).
2. Slide the side frame onto both lugs from their free ends, with its
   windows over the lugs, until the windows reach the grooves; let it drop
   into them.
3. Push a frame bracket in under each lug, from the outer side of the
   frame, and screw it to the frame from the guard side (H-06).
4. Lay the mat (H-12) on the tray floor.

### Assembly of the runner rails

1. Lay each base (P-06) on the carcass bottom in the runner layer and screw
   it down through the groove's floor (3 × H-08).
2. Push the strip (P-04) into the groove from the front, up to 2 mm from
   the groove's back end; drive the stop screw (H-08) into its pilot hole,
   leaving its head 3 mm proud of the floor, 2 mm ahead of the strip.
3. With a tray resting at a bottom place, check with a feeler gauge that the
   runner clears the rail (about 2.0 mm); shim the base where it does not.

### Cleaning, service and repair

- **Cleaning:** the user takes out a tray's mat, washes it and wipes the
  tray in place ([D-18](../00-framing/scope.md#decisions)).
- **Yearly service:** wipe the top lug rails and grease them again with
  H-11 ([ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)). The rail is behind the guard: the guard slice must give
  access to it with K-08's tools.
- **Runner rail (wear part, [K-07](../00-framing/README.md#success-criteria)):** with the side strip's front
  cover off (a part of a later slice, which must stay removable), take out
  the stop screw, draw the strip out forwards along its groove under the
  trays, push in a new one or the old one turned over, and drive the stop
  screw again. Estimate: 10 minutes, with a screwdriver and the cover's
  tool; to time on the mock-up.
- **Lugs, side frames and frame brackets** are not wear parts. Their heads
  face the gap and the guard, out of reach in the unit, so a repairer takes
  the tray out at the top place, towards the front, with the parts that
  block that path off ([tray-support.md §1](tray-support.md); those parts
  come in the next slices), then does steps 3 to 1 of the tray side's
  assembly backwards with a 2.5 and a 5 mm hex key. A worn side frame
  therefore misses K-07 ([R-35](../00-framing/risks.md#register)).

### Open points of slice 1

- The trays get a steel top frame of flat bar 20 × 4 mm (S5), made in
  slice 2. One framed tray is built first, on the mock-up of Step 2, and hung
  to measure its roll stiffness; the plays are re-tuned to it before the side
  strips are cut, and below 0.7e6 N·mm/rad the corners and the joints are
  looked at first, then the frame is enlarged ([top-transfer-stiffness.md](top-transfer-stiffness.md), [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md), [R-36](../00-framing/risks.md#register)).
- The standoffs of the top lug rail (the shaft plate is slice 3), the lip and its
  hangers, the pin brackets on the chain attachments, the guard sheets, and
  the front cover of the side strip, with the access each repair above
  needs.
- Metalwork (saw, file, drill press, M4 and M8 taps) widens [C-03](../00-framing/README.md#constraints)
  and is not in the reference fablab table ([Q-05](../00-framing/scope.md#open-questions)).
- [K-11](../00-framing/README.md#success-criteria) fails with four plywood
  thicknesses (6.5, 9, 12 and 18 mm); the carcass slice proposes fewer
  thicknesses or a revised K-11 ([Q-04](../00-framing/scope.md#open-questions)).
- The friction estimates (0.15 greased steel, 0.18 plywood edges on
  UHMW-PE) leave the transfers a third of their margin at 1:2
  ([R-30](../00-framing/risks.md#register)); the worm's column step is at
  16.7 N against 17 N ([ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md); 16.5 N with the column line of ADR-0040 and the
  1:16 worm and 150 mm crank of [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md)).

## Slice 2: the tray box and its top frame

Status: produced, reviewed, corrected. The box's joints are set by
[ADR-0036](../decisions/0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md),
the frame's corners by
[ADR-0037](../decisions/0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md),
both decided by Claude on its own recommendation; the frame itself by
[ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md).
The grillage of the whole box that sizes them is in
[top-transfer-stiffness.md](top-transfer-stiffness.md), section 9.

The whole tray: [`tray-3d.scad`](../../cad/assemblies/tray-3d.scad).
`scripts/render-parts.sh` writes the renders and the box's router files to
`build/parts/`.

### Made parts

| ID | Part | Per unit | Stock | Process | Model |
| -- | ---- | -------: | ----- | ------- | ----- |
| P-07 | Tray floor | 6 | 9 mm birch plywood, 200 × 328 mm | CNC router; pilot holes drilled into its edges at assembly | [`tray-box.scad`](../../cad/parts/tray-box.scad) |
| P-08 | Tray side wall | 12, half of them mirror images | 9 mm birch plywood, 218 × 129.05 mm | CNC router, inner face up: relief pockets, marks for the box screws, the outline (the slope, the boss, the top lowered for the frame and notched for its plate, with a dog-bone), the lug slots with dog-bones and the M8 holes; then the slots' chamfers filed, the box screws' holes drilled and every hole countersunk from the outer face | [`tray-box.scad`](../../cad/parts/tray-box.scad) |
| P-09 | Tray back wall | 6 | 9 mm birch plywood, 328 × 129.05 mm | CNC router: marks, the outline notched at both ends with dog-bones; then holes drilled and countersunk | [`tray-box.scad`](../../cad/parts/tray-box.scad) |
| P-10 | Tray front wall | 6 | 9 mm birch plywood, 328 × 15 mm | CNC router: marks, outline; then holes drilled and countersunk | [`tray-box.scad`](../../cad/parts/tray-box.scad) |
| P-11 | Top frame side bar | 12 | H-13, 139.3 mm | Saw, deburr; 2 holes countersunk for wood screws, 2 for M4 | [`top-frame.scad`](../../cad/parts/top-frame.scad) |
| P-12 | Top frame back bar | 6 | H-13, 306 mm | Saw, deburr; 3 holes countersunk for wood screws, 4 for M4 | [`top-frame.scad`](../../cad/parts/top-frame.scad) |
| P-13 | Top frame corner plate | 12 | H-14, 60 mm | Measure the bar's thickness first (it must not exceed the notch's 4 mm); saw, deburr; drill and tap 4 × M4 | [`top-frame.scad`](../../cad/parts/top-frame.scad) |

The six trays' box parts take 0.95 m² of 9 mm plywood and nest on one router
sheet. K-11 still fails for the unit as a whole, which uses four plywood
thicknesses (slice 1).

**Router files**, one per operation, the parts laid out the same way in each:

| File | Operation |
| --- | --- |
| `tray-box-pocket.dxf` | The relief pockets on the side walls, 0.6 mm deep |
| `tray-box-mark.dxf` | A 1 mm circle at each box screw's hole, engraved shallow |
| `tray-box-cut.dxf` | The outlines, the lug slots and the M8 holes, through |

Every part lies inner face up. The left side wall is drawn mirrored, the right
one as drawn, so both show their inner face. The 4 mm box screws' holes are
smaller than the bit: they are drilled through on the drill press at the
marks. The parts are then turned over and countersunk on their outer faces,
with a depth stop.

### Figures per part

Each model checks these on every render, with the load factor 1.5. The loads
come from the grillage, at rest with the load against the front (its worst
case).

| Part | Check | Figure | Limit |
| ---- | ----- | -----: | ----: |
| P-07 to P-10 | Box screw's bite into the next part's edge | 21 mm | 21 mm (6 d, EN 1995-1-1) |
| P-07 to P-10 | Most loaded box screw: pull 67.5 N and shear 55.5 N, combined | 0.12 | 1 (against 250 N each, estimates) |
| P-07 to P-10 | Box screws' tips at the floor's corners | 2.25 mm apart | at least 1 mm |
| P-07 | Floor across the tray under the design load: stress; sag with creep | 2.2 N/mm²; 0.74 mm | 12 N/mm²; 2 mm (estimates) |
| P-08 | Lug slot against the router bit | 9 × 37.8 mm | 6.35 mm |
| P-08 | Plywood above the front slot, past its dog-bones | 6 mm | 6 mm (the boss raised by the overcut) |
| P-08 | End screws' countersinks to the wall's front and back edges | 0.85 mm | at least 0.5 mm |
| P-08 | Lug screws' countersinks (ISO 10642 heads): web between them; holes to the lug's ends | 3.7 mm; 10.9 mm | 2 mm; 10.8 mm (1.2 d0) |
| P-11, P-12 | Wood screw's countersink to the bar's outer edge | 0.85 mm | at least 0.5 mm |
| P-11, P-12 | Wood screw's bite into the wall's top edge | 26 mm | at least 21 mm |
| P-11, P-12 | Heads below the bar's top (K-05) | 0.15 mm | above 0 |
| P-13 | Corner screw's load against its preload's friction | 253 N | 375 N (1.88 kN at 2 N·m, slip factor 0.2) |
| P-13 | Screws' edge distances in the plate | 6 mm | at least 5.4 mm (1.2 d0) |
| P-11 to P-13 | Bars and plates inside the tray, against what K-02 leaves | 0.55 % | 0.59 % |
| Whole tray | Parts' mass | 3.34 kg | 3.4 kg (the force checks' value) |

The lug screws are now staggered 7.5 mm forwards and backwards along the lug,
so that their ISO 10642 heads (17.92 mm) keep a web of plywood between them
(`lug.scad`).

### Bought items

| ID | Item | Used in | Source |
| -- | ---- | ------- | ------ |
| H-13 | Steel flat bar 20 × 4, EN 10058, S235JR | P-11, P-12 | steel stockholder or DIY store (as H-03) |
| H-14 | Steel flat bar 40 × 4, EN 10058, S235JR | P-13 | steel stockholder or DIY store (as H-03) |
| H-15 | Countersunk wood screw 3.5 × 30, DIN 7997 head, zinc-plated | the tray box (26 per tray) and the top frame's bars (7 per tray) | DIY store |

H-09 (M4 × 8) serves here too: 8 per tray, at the corners. H-15 and H-08 are
the same screw in two lengths. Keep them in marked bags: a 30 mm screw in a
runner rail base comes out through the carcass bottom.

### Assembly of a tray

Tools: the screwdriver, the 2.5 mm hex key, and a hand drill with a 2 mm bit.

1. Lay the floor on the bench. Stand a side wall against one of its long
   edges, outer face out, its bottom flush with the floor's underside.
   Through each of its four bottom holes, drill a 2 mm pilot hole about 22 mm
   into the floor's edge, and drive a 3.5 × 30 screw (H-15). Do the same with
   the other side wall.
2. Put the back wall between the side walls at the back, against the floor's
   back edge: two screws through each side wall into its ends, six through it
   into the floor. Put the front wall in the same way: one screw through each
   side wall into its ends, six through it into the floor. Drive the screws
   near the walls' ends by hand.
3. Lay a corner plate (P-13) in each back notch. Lay the side bars (P-11) and
   the back bar (P-12) on the walls' top edges over the plates. Drive the
   eight M4 × 8 screws (H-09) into the plates. Tighten each firmly with the
   key's long arm, about 30 N at its end (2 N·m). Drill pilot holes through
   the bars' other holes into the walls' top edges, and drive the seven H-15
   screws.
4. Fit the lugs, side frames and brackets as in slice 1, then lay the mat.

The back corners of the tray stand 8 mm below the item height over
31 × 51 mm, where the plates lie under the bars.

### Repair

The box and its frame are not wear parts.

- **Floor, back or front wall.** Take out the screws that hold it, and the frame's screws above it.
- **Side wall.** First take off its side frame, brackets and lugs (slice 1), then its screws and the frame's.

The new part is drilled at the old part's holes. Wood screws hold less each
time they are driven again into the same pilot hole, so a part replaced a
second time takes its screws a few millimetres off the old holes. Once a
year, check that the corner screws are still tight.

### Open points

- The corner test, the hang test and a pull test of one floor joint on the mock-up of Step 2 ([ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md), [ADR-0036](../decisions/0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md), [ADR-0037](../decisions/0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md)).
- The plywood's finish for the trays' inner faces (food contact beside the mat) is not chosen.
- K-08 has no margin left: three tool types, three screw sizes.
- For a later version: joints held by their shape (through-tenons locked by wedges, pins or the side frame; finger joints) instead of screws alone, noted in [ADR-0036](../decisions/0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md#more-information); not studied.

## Slice 3: the shaft plate and the column line's mountings

Status: produced, reviewed, corrected. The plate and its mountings are set by
[ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md),
decided by Claude on its own recommendation. It amends the bearings, the
stubs, the guides and C1's and C2's mountings of
[ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md),
and corrects the loads on C1 and C2. The column line itself is in
[column-line.md](column-line.md).

The model: [`shaft-plate.scad`](../../cad/parts/shaft-plate.scad), its drive
geometry shared with `drive-layout-2d.scad` through
[`cad/lib/drive.scad`](../../cad/lib/drive.scad). `scripts/render-parts.sh`
writes to `build/parts/`:

- its render;
- a cut file and a mark file per flat part;
- one pocket file per depth of the plate.

The plate carries the column line only. These come in their own slices, on
zones the model keeps free of this slice's holes:

- the wheel's axle and the worm's bearings (the handle slice);
- the transfer loops' axles (the transfer slice);
- the top lug rail's standoffs.

### Made parts

Quantities for one unit, two sides.

| ID | Part | Per unit | Stock | Process | Model |
| -- | ---- | -------: | ----- | ------- | ----- |
| P-14 | Shaft plate | 2 | 6 mm EN AW-6082-T6 (H-16), 533 × 682 mm | CNC router: outline; reliefs 1 mm, track 2.9 mm and pad pockets 0.6 mm, one file per depth; a mark at each hole. Drill press: holes drilled and tapped M8 and M4, wood-screw holes drilled and countersunk | [`shaft-plate.scad`](../../cad/parts/shaft-plate.scad) |
| P-15 | Coupler block | 4 | H-16, 30 × 135 mm | CNC router (outline, four slots, a mark at the stub); stub hole drilled and tapped M8 | same |
| P-16 | Tension block | 8 | H-16, 30 × 145 mm | as P-15 | same |
| P-17 | Spacer disc | 8 | H-16, diameter 24 mm | CNC router (outline, a mark); bore drilled 9 mm | same |
| P-18 | C3 bridge | 2 | H-16 | CNC router (outline, marks); holes drilled 9 and 10.2 mm | same |
| P-19 | Guide lip | 12 | H-28, 38.1 mm | Saw; file the rollers' edge smooth and round its ends; drill and countersink 2 holes | same |
| P-20 | Guide pad | 12 | H-19, 38.1 mm | Saw, deburr; drill 2 holes | same |

### The stubs

The lugs sweep the pins' layer (z 71.4 to 79.4) within 6 mm of C1's and
C2's axes, so no stub head may enter it. Each idler, C1 and C2 turns on:

- a DIN 7984 low-head M8 screw (5 mm head), its head's face at z 81.4,
  where the column layer starts;
- a 6000-2RS bearing round a 10 mm steel sleeve on the screw, its centre
  0.5 mm off the roller plane (the sprocket's bore takes it up);
- 1.9 mm of DIN 988 shims 10 × 14 (1 + 0.5 + 0.3 + 0.1) between the inner
  ring and the seat, on a block or a spacer disc.

C3 turns on two 6000-2RS on an ISO 7379 10 × 25 shoulder screw. Its thread is
sawn to 5 mm and screwed into a core of full plate inside the track. The
bridge holds its other end, with three 1 mm shims between the bearings and
the plate. C3 stands between the columns, where no lug passes: the bridge and
its head stand 13.6 mm from the lugs' paths.

### Figures per part

The model checks these on every render, with the load factor 1.5. The loads
take the worst lug share (column-line.md) and a pretension of 50 N a loop
(estimate). A free coupler balances in torque, so its two strands pull it
the same way: C1 and C2 carry 755 N. The pull from C3 to C1 or C2 runs round
the bottom idler of the loop that links them: 876 N. The other two bottom
idlers carry 112 N, but every tension block is made for 876 N.

| Part | Check | Figure | Limit |
| ---- | ----- | -----: | ----: |
| P-14 | Floor left under the link chain's track | 3.1 mm | at least 3 mm |
| P-14 | Full-plate core under C3's stub (radius) | 26.3 mm | at least 10 mm |
| P-14 | Holes from the plate's edges | 3 d | at least 1.5 d |
| P-14 | Carcass screws on the grid, clear of every part and of the transfer line's zones ([ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)) | 24 | at least 20 |
| P-14 | Wood screws' bite into the 18 mm carcass side | 14 mm | 14 to 15 mm (4 d; not through it) |
| P-14 | Plate within the reference router (K-11) | 533 × 682 mm | 2400 × 1200 mm |
| H-17, H-24 | Stub bending at its seat, M8 core alone (876 N) | 292 N/mm² | 427 N/mm² (8.8) |
| H-17, H-24 | Threads: top idler 4.1 mm in the plate, block stub 6 mm in its block (preload 2.5 kN and tipping) | 3.74 and 3.61 kN | 7.42 and 10.86 kN |
| H-22 | Shims' pressure on the aluminium seat | 33 N/mm² | 160 N/mm² |
| H-18 | The most loaded bearing, static | 1.31 kN | 1.96 kN |
| H-18 | C3's two bearings, static, each | 1.30 kN | 1.96 kN |
| P-15, P-16 | Blocks against slipping (four M8 at 2.5 kN, μ 0.2): tension, coupler | 1.31 and 1.13 kN | 2.0 kN |
| P-15, P-16 | Clamp screw's thread in the plate (4.4 mm engaged) | 2.80 kN | 7.96 kN |
| P-15, P-16 | Clamp screw heads from the sprocket's teeth, block at the end of its travel | 7.2 mm | at least 5 mm |
| P-16 | Tension travel against the chain's wear to 1 % ([ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md); was 3 %), the slots' end a stop that keeps lug 0's back loop off the transfer line's bottom shaft | 6 mm | at least 5.8 mm |
| P-19 | Lip clear of its loop's other strand | 12.8 mm | at least 5 mm |
| P-20 | Pad clear of the chain's plates | 2 mm | at least 2 mm |
| H-23 | Guide's M4 screws (4.6 mm in the plate, preload and tipping) | 2.07 kN | 4.16 kN |
| P-18 | C3's thread in the plate's core, bearing | 40 N/mm² | 160 N/mm² |
| P-18 | Bridge screws' thread in the plate (5 mm engaged) | 3.17 kN | 9.05 kN |
| P-18 | Sleeves clear of C3's teeth | 5 mm | at least 5 mm |

### Bought items

| ID | Item | Used in | Source |
| -- | ---- | ------- | ------ |
| H-16 | Aluminium sheet EN AW-6082-T6, 6 mm, EN 485-2 | P-14 to P-18 | aluminium stockholder, cut-to-size panels |
| H-17 | Low-head socket cap screw M8 × 16, DIN 7984, 8.8 | stubs in the blocks (12) | fastener supplier |
| H-18 | Ball bearing 6000-2RS, 10 × 26 × 8 | idlers and couplers (12 a side) | bearing supplier |
| H-19 | Bright steel flat bar 20 × 10, EN 10278 | P-20 | steel stockholder (S-84) |
| H-20 | Steel spacer sleeve 8.4 × 14 × 19 | under C3's bridge | machine-parts supplier, or cut from tube |
| H-21 | Shoulder screw 10 × 25, M8, ISO 7379, 12.9 | C3 | fastener or machine-parts supplier |
| H-22 | Shim ring 10 × 14, DIN 988, 1, 0.5, 0.3 and 0.1 mm | under the bearings (86) | fastener or bearing supplier |
| H-23 | Countersunk socket screw M4 × 20, ISO 10642 | guides | fastener supplier |
| H-24 | Low-head socket cap screw M8 × 20, DIN 7984, 8.8 | the top idlers' stubs (8) | fastener supplier |
| H-25 | Socket head cap screw M8 × 12, ISO 4762 | the blocks' clamp screws (48) | fastener supplier |
| H-26 | Socket head cap screw M8 × 30, ISO 4762 | C3's bridge | fastener supplier |
| H-27 | Plain washer 8.4 × 16 × 1.6, ISO 7089 | under the clamp screws | fastener supplier |
| H-28 | Bright steel flat bar 30 × 6, EN 10278 | P-19 | steel stockholder (S-84) |
| H-29 | Steel sleeve 10 × 8.1 × 9.8 mm | in each stub bearing's bore | machine-parts supplier, or cut from tube |

The carcass screws are H-08, 3.5 × 20 mm, 24 a plate. The idlers'
sprockets, the couplers and the chains come with the drive's slice.

### Assembly of a side

Tools: the 5 and 6 mm hex keys (the 2.5 mm for the guides) and the
screwdriver.

1. Fit the top idlers: spacer disc (P-17), shims, the sprocket with its
   bearing and sleeve, the M8 × 20 low-head screw into the plate.
2. Fit the guides: pad (P-20) in its pocket, lip (P-19) on it, two M4 × 20
   countersunk screws, whose heads centre the lip on the tapped holes.
3. Fit the coupler and tension blocks with their stubs, the clamp screws
   finger tight, the tension blocks at the top of their travel.
4. Stand the plate on the carcass bottom against the side and drive its 24
   wood screws.
5. Fit C3 on its shoulder screw with its shims, then the bridge and its
   sleeves, and tighten the bridge screws.
6. Lay the column chains. Slide each tension block down until the loop sags
   about 5 mm between its sprockets, then tighten its four clamp screws (the
   key's long arm, about 6 N·m). Set C1 and C2 in phase (column-line.md, G4)
   by sliding their blocks, then tighten them.

### Repair

- **A bearing.** The spare is a sprocket with its bearing pressed in at the
  fablab, so no press is needed in the kitchen. A bottom idler's loop is
  slackened by its tension block. A top idler or a coupler carries a loaded
  loop: that loop is unloaded first, and how is an open point. Then take
  out the stub's screw from the tray side and swap the sprocket. K-07's
  15 minutes are to confirm on the mock-up (SC-28).
- **Tension and phase after wear.** Slide the blocks as in step 6. When a
  tension block reaches the end of its slots, 6 mm down from where a new
  chain put it, the chains have reached their 1 % wear limit
  ([ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)):
  replace the eight column chains, both sides, together. Never take a link out: that
  shifts the loop's pins by a pitch against the other loops and racks the
  trays (SC-06).
- **The plate.** It is not a wear part. Its threads are M8 in aluminium:
  tighten them by hand with the key, never with a power driver. A stripped
  thread takes a helical insert, which this project does not stock: a
  repair, not a wear part.

### Open points

- R-40: about 14 kg of aluminium at 15 to 30 EUR/kg retail may break K-12 on its own. Get a service centre's quote before ordering.
- R-39: the reference fablab may not route aluminium. The fallbacks are a plate drilled from a template, and the link chain raised off the plate.
- K-11 counts the aluminium panels as a third piece of sheet stock. The maintainer must settle that.
- C3's guides press its strands in by 1.14 mm against a 1.2 mm limit. That 0.06 mm margin is finer than a router places a pocket (R-38).
- How a loaded loop is unloaded before its top idler or coupler comes out, for the maintenance protocol (R-37).
- The sprockets' bores take the 6000's 26 mm outer diameter, with a 0.5 mm offset, which needs a lathe: for the drive's slice.
- The pretension (50 N), the screws' preload (2.5 kN), the slip factor (0.2) and the thread strength (0.6 of the proof strength) are estimates. The mock-up must show the blocks do not slip.
- The bottom transfer loop's axles stand inside the chain's wrap of two bottom idlers, and the top transfer shafts have 11.3 mm outside it. Their slices must carry them from elsewhere than this plate (ADR-0042, R-37).
- The bridge and C3's head stand in the pins' layer at mid-height between the columns. The top lug rail's further standoffs, which the side view suggested there, must keep clear of them.
- The hex keys (2.5, 5 and 6 mm) count as one tool type for K-08.
