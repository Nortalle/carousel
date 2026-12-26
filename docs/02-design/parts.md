# Parts and bought items

Made parts (`P-xx`) and bought items (`H-xx`) of Carousel, as Step 2 sets
them slice by slice. Quantities, stock lengths and alternatives are in the
bill of materials, generated from
[`bill-of-materials.scad`](../../cad/assemblies/bill-of-materials.scad) by
`scripts/bom.sh` into `build/bom.md` (never committed). Each part model
checks its own strength, stiffness and fit against the shared parameters.

## Slice 1: tray lugs, side frames and transfer rails

Status: proposed, being corrected. Its reviews found problems in how the tray is held (removal, tipping, lug root). [ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md) (accepted) keeps the tray in the unit, so the slice is corrected with permanent lug fixings, the tipping checks and the lug root of [tray-support.md](tray-support.md).

Materials and processes: [ADR-0031](../decisions/0031-make-the-lugs-side-frames-and-transfer-rails-from-stock-steel-and-plywood.md).
The assembled tray side: [`tray-side-3d.scad`](../../cad/assemblies/tray-side-3d.scad).

### Made parts

| ID | Part | Per unit | Stock | Process | Model |
| -- | ---- | -------: | ----- | ------- | ----- |
| P-01 | Lug | 24 | H-01, a 36.8 mm slice | Saw the slice and the long leg to 96.4 mm; saw and file a 2 mm groove across the top face; drill and tap 2 × M6 in the short leg | [`lug.scad`](../../cad/parts/lug.scad) |
| P-02 | Frame bracket | 24 | H-03, a 30 mm slice | Saw one leg to the side frame's thickness, file it to a push fit under the lug; drill and tap 2 × M4 in the other leg | [`frame-bracket.scad`](../../cad/parts/frame-bracket.scad) |
| P-03 | Top lug rail | 2 | H-02, 203.2 mm | Saw, chamfer the ends, drill and countersink 3 × M3; H-04 on top | [`top-lug-rail.scad`](../../cad/parts/top-lug-rail.scad) |
| P-04 | Runner rail | 2 | 9 mm birch plywood, 468 × 23.7 mm | CNC router or laser (DXF from the model); H-04 on the top edge | [`runner-rail.scad`](../../cad/parts/runner-rail.scad) |
| P-05 | Side frame | 12 | 6.5 mm birch plywood, 218 × 134.7 mm | Laser, or CNC router with dog-bone corners in the windows (DXF from the model) | [`side-frame.scad`](../../cad/parts/side-frame.scad) |

### Bought items

| ID | Item | Used in | Source |
| -- | ---- | ------- | ------ |
| H-01 | Steel angle L 100 × 50 × 8, EN 10056-1 | P-01 | [S-83](../00-framing/risks.md#sources) |
| H-02 | Bright steel square bar 6 mm, EN 10278 | P-03 | [S-84](../00-framing/risks.md#sources) |
| H-03 | Steel angle L 20 × 20 × 3, EN 10056-1 | P-02 | steel stockholder or DIY store |
| H-04 | UHMW-PE film tape 0.3 mm, adhesive | P-03, P-04 | [S-85](../00-framing/risks.md#sources) |
| H-05 | Countersunk socket screw M6 × 16, ISO 10642 | P-01 to the tray side wall | fastener supplier |
| H-06 | Countersunk socket screw M4 × 10, ISO 10642 | P-05 to P-02 | fastener supplier |
| H-07 | Angle bracket 20 × 15 × 20 mm, zinc-plated | P-04 to the carcass bottom | DIY store |
| H-08 | Chipboard screw 3.5 × 10, pan head | H-07 | DIY store |
| H-09 | Countersunk socket screw M3 × 10, ISO 10642 | P-03 to its standoffs | fastener supplier |

### Assembly of a tray side

1. Put each lug's long leg through its slot in the tray side wall from
   inside, and screw its short leg to the wall from outside (H-05).
2. Slide the side frame onto both lugs from their free ends, with its
   windows over the lugs, until the windows reach the grooves; let it drop
   into them.
3. Push a frame bracket in under each lug, from the outer side of the
   frame, and screw it to the frame from the guard side (H-06).

To repair, the same steps backwards: a worn tape (H-04) peels off its rail
on its own.

### Open points for the next slices

- The standoffs of the top lug rail and the shaft plate (the rail's
  screws go into them), the lip and its hangers, the pin brackets on the
  chain attachments, and the guard sheets.
- The lip play: the frame's fit adds to the pin error ([R-31](../00-framing/risks.md#register)).
- Metalwork (saw, file, drill press, taps) is not in the reference fablab
  table ([Q-05](../00-framing/scope.md#open-questions)); 6.5 and 9 mm plywood join the 12 and 18 mm of AS-04 (K-11 nesting).
