---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Carry the column line on a routed aluminium shaft plate

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It amends [ADR-0040](0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) in four points, weighed under "Mountings" below:

- **Bearings:** every idler and coupler turns on a 6000-2RS (10 × 26 × 8), not a 608; C3 turns on two.
- **Stubs:** a low-head M8 screw on a sleeve, not a fixed stub.
- **C1 and C2:** on blocks that slide along the strands; their guides stay fixed to the plate.
- **Guides:** a 30 × 6 mm lip on a 20 × 10 mm pad, not a 6 × 10 mm strip.

It also corrects ADR-0040's loads on C1 and C2 (column-line.md G3): their two strands' pulls add, they do not cancel.

## Context and problem statement

Each side's column line ([ADR-0040](0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md), [column-line.md](../02-design/column-line.md)) needs fixed parts:

- eight idlers;
- three couplers;
- six backing guides;
- the 05B link chain's track.

They go on the shaft plate, the 6 mm layer between the column chains and the carcass side (`a2_layers_from_tray`). The worst loads, unfactored, with a 50 N pretension:

| Part | Load |
| --- | ---: |
| C1 or C2 (both strands pull the same way) | 755 N |
| Bottom idler of the loops that C3 links to C1 or C2 | 876 N |
| Top idler (an upper bound) | 834 N |
| C3 (an upper bound: the link chain's pull added to the strands') | 1730 N |

The loops need tensioning, and C1 and C2 need re-phasing as the chains wear (column-line.md G4).

How is the plate made, of what, and how does it hold each part, with catalogue or fablab-made parts only?

## Decision drivers

- The width: 6 mm, no more ([K-02](../00-framing/README.md#success-criteria)).
- [K-08](../00-framing/README.md#success-criteria): no fourth screw size (M8, M4 and 3.5 mm wood screws are in use) and no new tool type.
- [K-07](../00-framing/README.md#success-criteria): each bearing and chain replaced on its own.
- [K-11](../00-framing/README.md#success-criteria), [K-15](../00-framing/README.md#success-criteria): fablab machines, catalogue stock.
- [K-12](../00-framing/README.md#success-criteria): 300 EUR for the unit's materials.
- Accuracy where it counts. C3's guides press its strands in by 1.14 mm against a 1.2 mm limit, so their pockets must be placed to about 0.05 mm. The tension and phase adjustments take up the rest (column-line.md G4).
- No glue ([K-09](../00-framing/README.md#success-criteria)), standard parts ([C-03](../00-framing/README.md#constraints)).

## Considered options

1. **A. 6 mm aluminium sheet, routed:** the router cuts the outline, track, reliefs and pockets and marks the holes. The holes are drilled and tapped by hand.
2. **B. 5 mm steel plate (S235), drilled from a printed template.**
3. **C. 18 mm birch plywood, routed, with threaded inserts.**
4. **D. No plate:** the stubs go straight into the carcass side.
5. **E. Steel flat bars,** one per loop and coupler.

Alloy, for A: **EN AW-6082-T6** (proof strength about 260 N/mm²) against EN AW-5083 O/H111 (125 N/mm²).

## Decision outcome

Chosen: **A, in EN AW-6082-T6**. Each side gets one plate, 533 × 682 mm, 5.9 kg, standing on the carcass bottom. It is screwed to the carcass side by 32 wood screws 3.5 × 20 on a grid clear of every part. 6082-T6 is twice as strong as 5083 in its threads and seats, and it routes cleanly, where soft 5083 smears.

The parts, the figures and the procedures are in [parts.md](../02-design/parts.md), slice 3.

### Mountings

| Point | Options | Chosen |
| --- | --- | --- |
| Stub | ISO 7379 shoulder screw 10 × M8 (head 7 mm); a pin with a retaining ring; **a DIN 7984 low-head M8 (head 5 mm) on a 10 mm sleeve** | **Low head on a sleeve.** The lugs sweep the pins' layer within 6 mm of C1's and C2's axes, so no head may enter it. A 7 mm head would; a retaining ring needs ring pliers, a new tool type. |
| Bearing | 608 (8 mm bore) on an M8 shank; **6000-2RS (10 mm bore) on the sleeve** | **6000-2RS.** A 608 needs an 8 mm shoulder, an M6 thread in ISO 7379: a fourth screw size. The 6000's static rating is 1.96 kN, against 1.31 kN factored. |
| Tension and phase | Fixed stubs and a link taken out; a jack screw against each block; **blocks clamped by four M8 screws in slots** | **Four screws.** A jack screw parallel to the 6 mm stock has no thread to bear in. Four screws hold 2.0 kN, against 1.31 kN factored. |
| Guides | A 6 × 10 strip; **a 30 × 6 lip on a 20 × 10 pad** | **Lip on pad.** The pad sits in a 0.6 mm pocket, which locates it; the lip clears the chain's plates. |

C3 keeps an ISO 7379 10 × 25 shoulder screw. It stands on a core of full plate inside the track and is held at its outer end by a bridge, which takes 38 % of its load. C3 stands between the columns, where no lug passes.

### Consequences

- **Good:** the router places every stub, slot and pocket from the model. M8 and M4 only, hex keys and a screwdriver only: K-08 holds.
- **Bad: C3's guides.** Their 0.06 mm margin on the press-in is finer than a router usually places a pocket (about 0.1 mm, an estimate). The mock-up measures it ([R-38](../00-framing/risks.md#register)).
- **Good:** tension and phase are set by sliding a block. The tension travel (20 mm) takes up the chains' wear to the usual 3 % replacement limit, so no link is ever taken out. A link taken out would shift that loop's pins by a pitch against the others and rack the trays.
- **Good:** the plate stiffens the carcass side, and it stands on the bottom, so the wood screws carry little weight.
- **Bad: cost.** The unit needs about 14 kg of 6 mm aluminium. Retail listings put it, cut to size, around 15 to 30 EUR/kg: 200 to 400 EUR against K-12's 300 EUR for the whole unit ([R-40](../00-framing/risks.md#register), [S-100](../00-framing/risks.md#sources)). Steel (B) would cost about 70 to 100 EUR but needs a milling machine. A service centre's quote must come first.
- **Bad: stock.** The aluminium is a third stock beside the plywood and the steel bars. K-11 allows the sheet parts at most 2 stock sheets. The plates come as two cut-to-size panels and an offcut, which K-11 as written counts as a third. The maintainer must settle that.
- **Bad: threads in aluminium.** M8 threads engage 4.1 to 6 mm, under the 1.5 to 2 d usual for full screw strength. The model checks each joint's load against its thread (factors of 2 to 3), and the shims spread the preload to 33 N/mm². [ADR-0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md) rejected aluminium lugs partly because their M8 threads wear with repairs. Here a stub comes out only to change a bearing, a few times in the unit's life. A stripped thread takes a helical insert.
- **Bad: wood screws.** The carcass side is 18 mm particleboard. A 3.5 × 20 screw bites 14 mm (4 d), under the 6 d this project asks for axial loads ([S-91](../00-framing/risks.md#sources)). Here the screws take load across their axes. SC-42 tests the fixing.
- **Bad: friction.** The blocks hold by friction, which rests on the screws' preload (2.5 kN each, an estimate). The mock-up must show they do not slip.
- **Bad: bearing changes.** A top idler or coupler carries a loaded loop, so its loop must be unloaded before its stub comes out. The spare is a sprocket with its bearing already pressed in, so no press is needed in the kitchen (K-08). How a loop is unloaded is open (R-37).
- **Bad: the fablab.** Not every fablab routes aluminium ([R-39](../00-framing/risks.md#register)). The fallbacks within the delegation are:
  - a plate drilled from a template on the drill press;
  - the link chain raised off the plate instead of in a track.

  A track milled by another workshop would be a special order.

### Confirmation

`shaft-plate.scad` checks the figures of parts.md, with 15 breaking runs. On the mock-up:

- the blocks' slip and the tension and phase adjustments;
- the plate's fixing (SC-42);
- a bearing change (SC-28, K-07).

## Pros and cons of the options

- **A, aluminium, routed:** the router does the accurate work. Aluminium is light, takes threads and needs no finish. It is a new stock, the router must cut it (R-39), and it is costly (R-40).
- **B, steel, drilled by hand:** stiffer, cheaper, with stronger threads. No fablab router cuts steel, so the track and slots would need a milling machine. Some 100 holes drilled by hand would not place C3's guides to 0.05 mm. It weighs about 14 kg a side and needs a finish.
- **C, plywood with inserts:** easy to route, but 18 mm thick: 12 mm off each side's trays. Inserts in plywood creep under 834 N.
- **D, no plate:** particleboard takes no threads, crushes under a stub, and cannot be adjusted.
- **E, steel bars:** each bar is drilled by hand and set out by eye, and the link chain's track has nowhere to go.

## More information

- Sources: S-99 (EN 485-2, ISO 7379, DIN 7984, DIN 988, the 6000's rating), S-100 (aluminium prices), [risks.md](../00-framing/risks.md#sources).
- Found while placing the parts: the bottom transfer loop's axles stand 28 mm from two bottom idlers, inside the column chain's wrap (20.5 to 32.5 mm). They cannot reach this plate, so the transfer slice must carry them from elsewhere (R-37). The top transfer shafts have 11.3 mm outside the wrap.
- Revisit:
  - if the aluminium's quote breaks K-12;
  - if the reference fablab cannot route aluminium;
  - if the mock-up shows the blocks slipping;
  - if the handle's slice needs the plate for the worm's bearings.
- 2026-12-27: the transfer line ([ADR-0043](0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)) adds its bearings, the front spur's 1.9 mm pocket and its shafts' zones to the plate. The carcass screws on the grid fall from 32 to 24, against at least 20. The top transfer loop's end axles take the plate's bearings; the bottom ones are carried from the tray side.
- 2026-12-27: the column chains are now replaced at 1 % elongation, all eight together, not 3 % ([ADR-0043](0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)): the transfer line's bottom shaft passes 11.2 mm under lug 0's back loop. The tension travel falls from 20 to 6 mm, which covers the 5.8 mm that 1 % needs, and the slots' end is the stop that keeps the loop 5.2 mm off the shaft ([R-45](../00-framing/risks.md#register)).
