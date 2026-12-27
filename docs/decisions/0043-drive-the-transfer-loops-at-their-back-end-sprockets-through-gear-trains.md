---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Drive the transfer loops at their back end sprockets through gear trains

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It replaces the first sketch of function F4 ([drive-layout.md](../02-design/drive-layout.md) F4: a pinion on each loop's return strand and screw gears), which the layout study found to collide. It also replaces the middle drive of this ADR's first draft, which its review found unbuildable ([review](../reviews/02-architecture-and-adr-0043-0044.md), F1 to F5). A second review ([architecture](../reviews/02-architecture-and-adr-0043-0046.md), [model](../reviews/02-openscad-modeling-transfer-line-r2.md)) led to the gear face, the shafts, the sag guide, the idlers' bearings and the column chains' wear limit below.

## Context and problem statement

The handle must turn the top and bottom transfer loops of both sides at 2 handle turns per sprocket turn, all the same way ([ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)).

- The loops are 10-tooth 08B loops in the transfer layer, z 48.5–69.4.
- Their dogs sweep 44.5 mm round them, and the top and bottom boards stand 27 mm from their centre lines.
- The cross chain ([ADR-0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md)) turns both top shafts the same way.
- Side B is side A's mirror.

Where does the drive enter a loop, and how does it get there from the top shaft?

## Decision drivers

- Every sprocket mesh wrapped: ADR-0040 rejected unbacked tangent meshes, which jump.
- Fixed lengths: the loops must stay 60 links (three forks), and no chain can be tensioned across the width.
- Catalogue or fablab parts only, with no turned or stepped shaft (the reference fablab has no lathe).
- The same ratio and sense on all four loops.
- [K-03](../00-framing/README.md#success-criteria) with ADR-0030's margin: 17 N at the handle.

## Considered options

Where the drive enters a loop:

1. **A sprocket between the end sprockets**, meshing both strands.
2. **The back end sprocket, through a train of 20-tooth gears inside the loop.**
3. A sprocket outside the loop, or a detour of the return strand.

How it gets to the bottom loop:

4. **A drop shaft at the back with 16/16 miter pairs, then a crossed helical pair** (HPC H1-10/H1-20, right-hand) to the bottom drive shaft.
5. A drop chain, then a bevel pair.
6. A bevel, a countershaft and a spur pair up to the bottom drive shaft.

At the top, a crossed pair (as at the bottom) was also weighed against a bevel pair.

## Decision outcome

Chosen: **2 and 4**, with a 15/30 bevel pair (HPC DB1) at the top.

- **Top, on each side:** a 27-tooth spur on the top shaft turns a front shaft. Its bevel pinion turns the top drive shaft, and an inner train of 20-tooth gears turns the top loop's back end sprocket.
- **Bottom:** a second 27-tooth spur turns a back stub. Miters, the drop shaft and the crossed pair turn the bottom drive shaft and its inner train.
- **Side B:** its top train has one idler more. The right-hand crossed gears keep the sense at the bottom, as the worms do.
- **Gears:** catalogue HPC G1 spurs, module 1, 8 mm face, steel, the inner ones of the plain PG range ([S-101](../00-framing/risks.md#sources)).
- **Shafts:** each one ground bar of one diameter (6, 8 or 10 mm). Bores are reamed on the drill press, and a gear with a smaller shaft goes on a precision tube sleeve. The top shaft is a catalogue keyed precision shaft, cut to length.
- **Inner trains:** each idler is pinned to a stub turning in two ball bearings. A UHMW-PE guide carries the upper strand over the train.
- **Column chains:** the bottom shaft passes 11.2 mm under lug 0's back loop, so the column chains are replaced at 1 % elongation, all eight together (was 3 %, [ADR-0042](0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md)). The tension blocks' slots are cut to 6 mm of travel, and their end is a stop: the shaft keeps 5.2 mm however far the block is pushed.

Figures: [transfer-line.md](../02-design/transfer-line.md) §2 to §5 and §8.

### Consequences

- **Good:** every chain mesh is a sprocket that the chain wraps by half, and no part crosses a loop's end axle; the model checks both sides.
- **Good:** a shaft has no length to match and no slack, so the bottom forks keep their phase as the chains wear.
- **Good:** all inner gears are one catalogue part, and the top shaft's two spurs are alike.
- **Bad:** 2 bevel pairs, 4 miter pairs, 2 crossed pairs, 23 spur gears and 2 locking gears, with about 50 bearings and their brackets: cost (K-12) and assembly time.
- **Bad:** efficiency 0.60 on the longest path (estimate): 14.8 N for both transfers at the handle, the worm's drag included.
- **Bad:** the bevel pair reaches 109 MPa against 138 (Lewis, estimate). HPC's own ratings at speed are lower, and the crossed pair slides ([R-43](../00-framing/risks.md#register)).
- **Bad:** backlash over a train adds up to 0.4 to 1.3 mm at the forks, against their 2 mm play ([R-44](../00-framing/risks.md#register)).
- **Bad:** the bevels' and miters' mounting distances must hold on brackets screwed to the plate ([R-42](../00-framing/risks.md#register)).
- **Bad:** the front spur needs a 1.9 mm pocket in the shaft plate.
- **Bad:** the column chains are replaced at a third of the elongation ADR-0042 assumed, all eight at once; how often is unknown ([R-45](../00-framing/risks.md#register)).

### Confirmation

[transfer-line-2d.scad](../../cad/assemblies/transfer-line-2d.scad) checks, with breaking runs:

- the clearances, the end axles and the worn column loops;
- the senses, the ratios and the efficiency;
- the bores and webs, and the teeth's stress;
- the sag guide.

The mock-up measures the forks' phase, the backlash and the handle force (SC-04).

## Pros and cons of the options

- **1, between the ends:** leaves the axles alone, but the mesh is a tangent, and a backing guide would stand where the dogs pass.
- **2, the back end sprocket:** a wrapped mesh, but a gear train inside a 27 mm gap, with a guide to keep the strand off it.
- **3, outside or a detour:** cheapest in parts, but there is no room within the boards, and a detour changes the loop's length.
- **4, drop shaft and crossed pair:** rigid, and the handed crossed pair needs no extra idler on side B, but it slides (0.85).
- **5, drop chain:** light and cheap, but 160.6 links fit no chain, and its slack becomes lost motion at the forks.
- **6, countershaft:** bevels throughout, but its spur meets the pinion, or the large bevel's hub enters the transfer layer.
- **A crossed pair at the top:** it would spare side B's extra idler, but the top loop needs 1.67 N·m, against HPC's 0.75 N·m indication for a 50-tooth H1.

## More information

- Sources: [S-101](../00-framing/risks.md#sources) (HPC G1, H1 and DB1), [S-103](../00-framing/risks.md#sources) (miters), [S-104](../00-framing/risks.md#sources) (the allowed stress).
- Revisit if the mock-up shows the gears wearing, the crossed pair losing more than 0.85, or backlash beyond half the fork play.
