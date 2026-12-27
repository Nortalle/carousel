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
| P-05 | Side frame | 12 | 6.5 mm birch plywood, 218 × 134.6 mm | Laser (DXF from the model); file a 4 mm chamfer on each window's lower outer edge | [`side-frame.scad`](../../cad/parts/side-frame.scad) |
| P-06 | Runner rail base | 2 | 12 mm birch plywood, 484.5 × 13.5 mm | CNC router: a 5 mm groove run out at the front, sized to the measured sheet plus 0.2 mm; 3 countersunk holes and a pilot hole in its floor | [`runner-rail.scad`](../../cad/parts/runner-rail.scad) |

The tray side wall (a tray part of a later slice) takes each lug in a slot
with a 5 mm chamfer and a 0.6 mm relief for the angle's root fillet, and a
boss of 6 mm of plywood over the front lug's slot.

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
| H-08 | Countersunk wood screw 4 × 20 | P-06 to the carcass bottom (3 per side), and the runner rail's stop (1 per side) | DIY store |
| H-09 | Countersunk socket screw M4 × 8, ISO 10642 | P-03 through its flat-bar standoff (the post's screw comes with the post, next slice) | fastener supplier |
| H-10 | UHMW-PE (PE1000) sheet 8 mm | P-04 | [S-88](../00-framing/risks.md#sources) |
| H-11 | Grease registered NSF H1 (incidental food contact) | the top face of P-03 | [S-89](../00-framing/risks.md#sources) |
| H-12 | Food-contact silicone sheet 1 mm, EU 1935/2004 declaration, cut by hand into one mat per tray | the tray floor ([ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)) | [S-87](../00-framing/risks.md#sources) |

The bill of materials checks three rules of the framing on these rows: at
most 3 screw sizes and 3 tool types to put the unit together and repair it
(M4, M8 and 4 mm wood screws; hex keys and a screwdriver,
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

### Open points for the next slices

- The trays get a steel top frame of flat bar 20 × 4 mm (S5). One framed
  tray is built first, on the mock-up of Step 2, and hung to measure its roll
  stiffness; the plays are re-tuned to it before the side strips are cut, and
  below 0.7e6 N·mm/rad the frame is enlarged ([top-transfer-stiffness.md](top-transfer-stiffness.md), [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md), [R-36](../00-framing/risks.md#register)).
- The standoffs of the top lug rail and the shaft plate, the lip and its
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
  16.7 N against 17 N ([ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md)).
