---
status: accepted
date: 2026-12-26
decision-makers: Claude on its own recommendation
---

# Make the transfer rails from greased steel bar and UHMW-PE sheet

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It was split out of the first version of [ADR-0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md) ([review](../reviews/02-architecture-and-adr-0031.md), F3 and F4). It changes three details of [ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md): the top lug rail has no UHMW-PE strip, the runner rail stands in a base on the carcass bottom instead of on posts, and it sits 1.2 mm under the runner instead of 1 mm. It also changes the transfer ratio of [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md) from 1:1.5 to 1:2.

It rests on the steel lug of ADR-0031, which stays proposed until the stiffness study: if the lug's underside or its loads change, the rail models are run again.

> Note (2026-12-27): [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) (accepted) sets the runner drop at 2.0 mm for the tray's roll at rest, so the runner rail strip is 16 mm high; ADR-0031 is accepted. The trays weigh 3.4 kg with their top frame, and the top transfer needs 108 N at the forks.

## Context and problem statement

ADR-0028 carries a transferring tray on two rails per side. At the top transfer the back lug leaves its pin and slides along the top lug rail while the tab slides under the lip. At the bottom transfer the side frame's runner slides along the runner rail. ADR-0028 named "UHMW-PE strips (stock sheet)" for the sliding faces.

- **Top lug rail:** it lies in the rail layer, 6 mm across, with its top on the back lug's path. The flat-bar standoff under it keeps 4 mm against a 3 mm minimum, so the rail and anything on it are at most 7 mm high.
- **Loads** (with the 3 kg tray of slice 1, `parameters.scad`): 197 N on each back lug at the worst top transfer, over a free span of 75 mm. The rail's share of the support sag is 0.08 mm.
- **Runner rail:** a tray at the bottom transfer weighs up to 128 N. The carcass bottom is right under it. The side view leaves 0.25 mm between the pins and the runner rail at rest, for every height error.
- **Friction:** ADR-0030 sized each motion to 85 % of the 20 N of [K-03](../00-framing/README.md#success-criteria), 17 N, with 0.15 on every sliding face.
- **Constraints:** no glue ([K-09](../00-framing/README.md#success-criteria)), at most 3 screw sizes ([K-08](../00-framing/README.md#success-criteria)), each wear part replaced alone in 15 minutes with the unit in the cabinet ([K-07](../00-framing/README.md#success-criteria)), catalogue stock, the fablab's processes and the hand metalwork that ADR-0031 adds to [C-03](../00-framing/README.md#constraints).

What stock and sliding face for each rail?

## Decision drivers

- Strength and sag of the top lug rail within the height the stack leaves
- Friction low enough for K-03 with ADR-0030's margin, and dependable over the years
- No glue (K-09); a lubricant near food only if registered food-grade
- Wear parts replaced alone and in place (K-07); few screw sizes (K-08)
- Stock that several sellers keep; the fablab's processes ([K-15](../00-framing/README.md#success-criteria))

## Considered options

- **Top lug rail:**
  - a bare 6 mm bright steel square bar, greased (food-grade, NSF H1)
  - a dry 6 mm steel bar, with UHMW-PE pads set into each lug's underside
  - a 6 mm steel bar under a 1 mm UHMW-PE strip or cap
  - a 4 mm steel bar under a 2 mm UHMW-PE strip (ADR-0028's wording)
  - a 6 mm steel bar under adhesive UHMW-PE film tape (the first version of ADR-0031)
  - an aluminium square bar
- **Runner rail:**
  - an 8 mm UHMW-PE strip standing in a groove of a 12 mm plywood base on the carcass bottom
  - the same strip held by small steel brackets on the carcass bottom (the first version of this ADR)
  - a plywood board with a UHMW-PE strip on top
  - a rail on posts

## Decision outcome

Chosen options: "bare greased steel bar" for the top lug rail and "UHMW-PE strip in a plywood base" for the runner rail, with a 1:2 transfer ratio. Each rail is one bought stock, takes no glue and no screw in its sliding face, and the runner rail comes out in place. Figures per part are in [parts.md](../02-design/parts.md); the models are `cad/parts/top-lug-rail.scad` and `cad/parts/runner-rail.scad`.

- **Top lug rail (P-03):** 203.2 mm of 6 mm bright steel square bar (H-02, S235JRC+C, [S-84](../00-framing/risks.md#sources)). Three M4 countersunk screws (H-09) come up through the standoffs into blind holes with 4 mm of thread, drilled 4.5 mm deep, so 1.5 mm of bar stays under the sliding face. It is at 98 % of its allowed stress and 95 % of its sag share.
- **Grease (H-11):** a grease registered NSF H1 (incidental food contact, to 21 CFR 178.3570), checked in NSF's White Book before purchase ([S-89](../00-framing/risks.md#sources)). It goes on the rail's top face only, not the lugs, at assembly and at each yearly service, when the top transfer starts to feel stiff, or when the face looks dry or dirty. The service wipes off the old grease first. The rail lies behind the guard: the guard slice must open the rail layer above it without tools other than K-08's, within K-07's 15 minutes. This choice does not settle the chains' lubricant, which [ADR-0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md) leaves open.
- **Runner rail (P-04) and its base (P-06):** a 468 × 16.8 mm strip of 8 mm UHMW-PE (PE1000) sheet (H-10, [S-88](../00-framing/risks.md#sources)) stands 5 mm deep in a groove routed along a 12 mm birch plywood base. Three 4 × 20 wood screws (H-08) in the groove's floor hold the base to the carcass bottom, with 13 mm in its 18 mm board. The groove is closed at the back and runs out at the front, where a fourth H-08, left 3 mm proud of the floor, stops the strip. The strip has 2 mm of end play at each end for its thermal growth (0.94 mm over 10 K, an estimate), and the runner bears 0.32 N/mm² on it against 4 allowed. Both parts are cut on the CNC router.
- **Runner drop:** 1.2 mm instead of 1.05 mm, so the side view's runner margin of 0.29 mm also covers the strip's height growth (0.034 mm) and the lugs' sag at rest (0.10 mm).
- **Transfer ratio:** 1:2 (for example a 10-tooth sprocket driving a 20-tooth one) instead of 1:1.5. With the two friction values below, the transfers need 12.5 N at the handle, against 16.7 N at 1:1.5. The cost is 3 s: [K-01](../00-framing/README.md#success-criteria) becomes 64.2 s against 70 s.

### Friction

The model carries two values, both estimates ([R-30](../00-framing/risks.md#register)): 0.15 for greased steel on steel at the top lug rail, and 0.18 for plywood on UHMW-PE at the runner rail and under the lip. Datasheets give 0.15 to 0.20 for UHMW-PE on polished steel and nothing for wood; the runner and the tab are laser-cut plywood edges. At 1:2 the transfers stay within 17 N up to 0.25 on UHMW-PE (16.1 N; 0.3 fails), or up to 0.27 on the steel (0.3 fails). Dry steel on steel would fail.

### Consequences

- **Good:**
  - No glue: the film tape (H-04) is withdrawn, and the bill of materials checks K-09.
  - Each rail is one part of one material. The runner rail, the wear part, is drawn out forwards in place once its stop screw is out, and replaced or turned over (K-07).
  - The screws are M4 and 4 mm wood screws, two of K-08's three sizes; no bracket is made (H-07 and the steel rail brackets are withdrawn).
  - The runner rail and its base are CNC router parts and the side frames laser parts, so slice 1 meets K-15 on its own.
  - The transfers keep a third of their margin with the friction estimates, and the margin holds a 40 % error on UHMW-PE.
- **Bad:**
  - The top lug rail is at 98 % of its stress and 95 % of its sag share with the 3 kg tray. A heavier tray needs a stiffer standoff layout in the next slice. The standoffs' own share (0.04 mm) is not met by the flat bar as drawn (about 0.11 mm); the model reports it as open.
  - The rail needs grease and a yearly service behind the guard. Grease gathers crumbs; a dirty or dry rail raises the friction towards the limit. The fallback is the pad option below.
  - Drawing the runner rail out forwards needs the front cover of the side strip off; that cover belongs to the carcass and guard slices, which must keep it removable.
  - K-01 has 5.8 s of margin instead of 8.8 s, and the 20-tooth sprocket must still be placed in the drive slice.
- **Neutral:** the lip of the next slice stays UHMW-PE from sheet, as ADR-0028 says.

### Confirmation

- **Automated:** both rail models, the side view and the drive-train model pass `openscad --hardwarnings` with every check; the breaking runs in their headers stop with an error. `bill-of-materials.scad` checks K-08, K-09 and K-15.
- **Manual:** on the mock-up, measure the force that starts and keeps a loaded tray sliding on each rail, freshly greased, after six months of kitchen dust, and dry; compare with 0.15 and 0.18 (R-30). Time the runner rail's replacement against K-07.

## Pros and cons of the options

### Dry steel bar with UHMW-PE pads in the lugs

- Good, because it needs no grease or service, and dry UHMW-PE on steel (0.15 to 0.20) passes K-03 at 1:2
- Good, because the rail stays 6 mm
- Bad, because a pad groove in the lug's steel needs milling, which neither the fablab nor the hand metalwork of ADR-0031 offers; the drillable form, two 10 mm UHMW-PE buttons pressed into holes in each lug (48 buttons from a new rod stock), holds by press fit only, which UHMW-PE loses as it creeps, and a loose button falls into the chains
- Bad, because the buttons must stand about 0.5 mm proud: the rail drops 0.5 mm (the standoff keeps 3.5 mm) and each button's pressing depth becomes a height error that cannot be set, at a support where the lip margin is 0.27 mm
- Neutral: two buttons bear 2.5 N/mm² with the load factor (one would bear 4.9, over 4); the lug's section at the holes stays under 50 N/mm² against 157

### 6 mm steel bar under a 1 mm UHMW-PE strip or cap

- Good, because the stack allows 7 mm, and the bar keeps its stiffness
- Bad, because a flat 1 mm strip is held only by glue or by screws whose heads sit in the sliding face, and a cap's walls would take half of each 2 mm clear band beside the rail

### 4 mm steel bar under a 2 mm UHMW-PE strip

- Good, because it is what ADR-0028 named, and it needs no grease
- Bad, because the bar stays 6 mm wide and its stiffness scales with the cube of its height: (6/4)³ = 3.4 times the sag, about 0.26 mm, three times its share

### Steel bar under adhesive film tape

- Good, because 0.3 mm of tape costs almost no height
- Bad, because the tape is held by a rubber adhesive, which K-09 counts as glue, and it peels under a sliding lug's edge

### Aluminium square bar

- Good, because it is light
- Bad, because with a third of steel's modulus it would sag about 0.23 mm, nearly three times its share

### UHMW-PE strip held by steel brackets

- Good, because it needs no base
- Bad, because the brackets' screws went across the strip and their tips reached the guard band; the strip, tight between brackets, could bow as it grows; and the brackets had to be sawn from steel angle (first review of this ADR, F18 and F19)

### Plywood board with a UHMW-PE strip on top

- Good, because the board could be the trays' plywood
- Bad, because a strip on a board's edge is held only by screws whose heads sit in the sliding face, or by glue

### Rail on posts

- Good, because it uses less material
- Bad, because it adds posts and their fixings, and each post's height is one more error under the runner; laid flat it would also sag about 0.8 mm between posts every 230 mm (on edge about 0.14 mm), while the strip in its base has nothing to bend

## More information

- Models: `cad/parts/top-lug-rail.scad`, `cad/parts/runner-rail.scad`; friction, plays and the tray mass in `cad/lib/parameters.scad`; the transfer forces and K-01 in `cad/assemblies/drive-train-2d.scad`; renders by `scripts/render-parts.sh`.
- Reviews: [02-architecture-and-adr-0031-0033](../reviews/02-architecture-and-adr-0031-0033.md), [02-openscad-modeling-parts-slice-1-r2](../reviews/02-openscad-modeling-parts-slice-1-r2.md).
