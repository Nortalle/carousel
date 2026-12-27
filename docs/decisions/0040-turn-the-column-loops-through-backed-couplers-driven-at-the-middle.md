---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Turn the column loops through backed couplers driven at the middle

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It decides how each worm wheel turns the four column loops of its side: the column line that [ADR-0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) left open. The figures are in [column-line.md](../02-design/column-line.md) and the models [drive-layout-2d.scad](../../cad/assemblies/drive-layout-2d.scad) and [drive-train-2d.scad](../../cad/assemblies/drive-train-2d.scad).

It amends [ADR-0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) in two points:

- the wheel moves from above C1 to above C3;
- the worm's place across the width is set from the transfer layer.

Its worms, worm shafts and cross chain stand. The worm ratio and the crank that this column line needs are decided in [ADR-0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md).

## Context and problem statement

drive-layout.md proposed couplers between facing strands, which move opposite ways, fed by a link chain from the wheel to C1. There were three couplers:

- C1 in the front column;
- C3 between the columns;
- C2 in the back column.

It left four points open:

- how a coupler carries torque;
- its phase with the rollers;
- the K2 attachments;
- the link sprocket's bore.

Worked through, they showed three faults in the proposal:

- **Holding:** a coupler meets a straight strand at a tangent. Under load its teeth push the strand away, and it would jump.
- **Weights:** with a worm per column, the self-locking worms would stop the falling column's weight.
- **Room:** the worm overlapped the link chain where it wraps the wheel's link sprocket, by about 1 mm, unchecked.

How does each wheel turn its side's four loops, so that the drive carries torque, meets the rollers in phase, and fits?

## Decision drivers

- [K-03](../00-framing/README.md#success-criteria) with [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md)'s margin: at most 17 N at the handle
- The worm wheel's rating ([S-82](../00-framing/risks.md#sources))
- Self-locking ([ADR-0022](0022-hold-the-column-load-with-a-self-locking-worm-gear.md), [SC-06](../01-scenarios/README.md#scenarios)): no load may drive a worm
- [K-02](../00-framing/README.md#success-criteria): no extra width in the strips
- [K-12](../00-framing/README.md#success-criteria): the cost target, already under pressure from the two worm sets
- [C-03](../00-framing/README.md#constraints), [C-04](../00-framing/README.md#constraints) and the maintainer's brief: catalogue parts or parts made in the fablab
- Repairability: wear parts replaceable on their own

## Considered options

- **P:** a worm per column, two on each worm shaft, each with a link chain to C1 or C2; C3 dropped.
- **S1:** one worm per side, a link chain to C1, then C3 and C2 in series, as drive-layout.md proposed, with a backing guide at each mesh.
- **S3:** one worm per side, a link chain to C3, which meshes one loop of each column, then C1 and C2, with a backing guide at each mesh.
- **D:** one worm per side, a link chain to one loop's own column sprocket, the couplers spreading the torque.

## Decision outcome

Chosen: **S3**. Each sub-choice is argued in column-line.md, section 4.

- **Couplers:** three 08B plate wheels per side, in the column loops' layer. Each is set at the height nearest its estimate where it meets the rollers of both strands:

  | Coupler | Place (x, y) | Teeth |
  | --- | --- | --- |
  | C1 | (126.5, 649.95) | 13 |
  | C3 | (280, 472.15) | 36 |
  | C2 | (433.5, 649.95) | 13 |

- **Backing guides:** a strip behind each strand at each coupler, six a side.
  - **Size:** 6 mm wide between the inner plates, 10 mm deep, 38.1 mm long.
  - **Material:** bright mild steel flat bar, drilled in the fablab; a bought hardened wear strip if the mock-up shows wear.
  - **Mounting:** on a bracket with its coupler's stub, from inside the loop to the shaft plate, in a slot along the strands.
- **C3's size:** C3's guides press each strand in by 1.14 mm onto its teeth.
- **Link chain:** an 05B chain from a 9-tooth sprocket beside the wheel, above C3 at (280, 773.2), to a 25-tooth sprocket on C3. The wheel turns 1.003 times a step.
- **C1 and C2:** on fixed stubs with 608 bearings, driven only through the loops.
- **Width:**
  - the worm's axis at z 85.9, 2 mm clear of the transfer layer;
  - the link chain 2.1 mm off C3's carcass face, in a track 2.9 mm deep in the shaft plate.
- **The top lug rail's flat-bar standoff:** its root splits into two tabs either side of the link chain, 25.2 and 39.6 mm wide. The shaft plate's slice deepens them to keep the bar's root stiffness.

The forces, with ADR-0041's 1:16 worm and 150 mm crank:

| Value | Figure | Limit |
| --- | --- | --- |
| Column step at the handle | 16.5 N | 17 N |
| Wheel torque | 10.72 N·m | 12.69 N·m |
| Link chain peak pull | 975 N | 1100 N (4.4 kN over 4) |
| Farthest tray (K-01) | 67.3 s | 70 s |

### Consequences

- Good: every coupler carries torque, held by its guides, and meets the rollers of both its strands in phase.
- Good: the two columns' weights meet in the couplers, ahead of the self-locking worm, so the drive lifts only their difference.
- Good: still two worm sets per unit, and no extra width: K-02 stays at 24.14 %.
- Good: catalogue parts and fablab parts:
  - 08B plate wheels of 13 and 36 teeth, and 05B sprockets of 25 teeth, with two suppliers each ([S-98](../00-framing/risks.md#sources));
  - 9-tooth 05B sprockets, still to source;
  - 608 bearings;
  - mild steel flat bar for the guides.

  A side's extra parts cost a fraction of P's two extra worm sets.
- Bad: the guides' loss is the least known estimate. With μ_b·k:
  - the 17 N margin holds up to about 0.043, against 0.035 estimated;
  - the wheel's rating up to about 0.078;
  - K-03 itself up to about 0.085.

  The mock-up of one column pair measures the backed mesh ([R-38](../00-framing/risks.md#register)).
- Bad: a side's whole hold runs through one path, with no second one:
  - the link chain;
  - C3's stub;
  - the six backed meshes;
  - C1 and C2 on their stubs.

  A broken link chain, a loose guide (its coupler then jumps under the standing imbalance) or a failed stub frees that side's four loops. The other side's lugs then hold the trays racked (SC-06). Mitigations:
  - the link chain's factor of 4.5 on its peak pull;
  - guides located by dowels, not slots alone;
  - inspection in the maintenance protocol.
- Bad: six guides a side to set and maintain, and C3's 1.14 mm press-in to prove against wear and jumping.
  - The press-in shifts the loaded pins passing C3 by 1.14 mm along the depth, within the forks' 2 mm play.
  - It needs a press-in limit (1.2 mm) set apart from the push-out limit (1 mm).
- Bad: chain wear shifts C1's and C2's phase by about 0.22 mm for each 0.1 % of elongation, against ±0.2 mm allowed. The coupler brackets' slots re-phase them, as a step of the maintenance protocol.
- Bad: thin margins, listed in column-line.md, section 3:
  - the press-in 0.06 mm under its limit;
  - the link chain's track 0.1 mm under half the shaft plate;
  - the spacer under C3's link sprocket, which works only from about 0.23 to 2.2 mm.

### Confirmation

- `drive-layout-2d.scad` checks:
  - each coupler's mesh, place and phase, the phase also with the chains moved;
  - the guides' fit within the chain and the loop;
  - the link chain's room and peak pull;
  - the worm against the link chain in the side view;
  - the top lug rail's standoffs against the drive;
  - the width stack.

  It has 14 breaking runs.
- `drive-train-2d.scad` computes the wheel's torque from the two columns' weights through the couplers, with the worst lug shares. It checks K-03 and the wheel's rating, with breaking runs on the guides' friction.
- The mock-up of one column pair (ADR-0022's confirmation) measures:
  - the backed mesh's loss and separating force;
  - C3's press-in;
  - the phase over a run of steps;
  - the hold with a guide loosened;
  - SC-05 and SC-06, the force gauge at 20 N.

## Pros and cons of the options

The handle forces are at ADR-0041's 1:16 worm and 150 mm crank. The formulas are in column-line.md, G2.

- **P:**
  - Pros: parallel feeds lose the least between the wheel and a loop.
  - Cons: the falling column's weight stops at its own self-locking worm. The rising column's worm then lifts its full 394 N, and the falling column's worm must still be driven to lower its 100 N. That needs 19.3 N, past the margin, which no link ratio changes. It also doubles the worm sets to four per unit.
- **S1:**
  - Pros: one worm per side, and the weights meet in the couplers.
  - Cons: the back column's far loop is five backed meshes from the wheel. That needs 18.8 N and 12.26 N·m. The latter would be over the 15-tooth wheel's 11.30.
- **S3:**
  - Pros: no loop is more than three backed meshes from C3. That needs 16.5 N and 10.72 N·m.
  - Cons:
    - C3's large radius needs a 9 to 25 link chain;
    - six guides;
    - a 36-tooth plate wheel pressed onto its strands;
    - the wheel's place over C3 makes the link chain cross the top lug rail's flat-bar standoff.
- **D:**
  - Pros: the loop it drives wraps its sprocket by 180°, with no guide.
  - Cons: its far loop is four meshes away. That needs 17.6 N and 11.46 N·m.

## More information

- [column-line.md](../02-design/column-line.md): the findings G1 to G6, the sensitivity to the guides, and the open points for the shaft plate's slice and the mock-up.
- [drive-layout.md](../02-design/drive-layout.md): the room, ADR-0039's part, and part 2 (transfer line, selector, handle).
- Reviews, with the producer's corrections:
  - [02-openscad-modeling-column-line](../reviews/02-openscad-modeling-column-line.md);
  - [02-architecture-and-adr-0040](../reviews/02-architecture-and-adr-0040.md).
- Revisit:
  - if the mock-up measures μ_b·k over about 0.04;
  - if C3's press-in makes the chain jump or wear.

Amended by [ADR-0042](0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md) (2026-12-27): the shaft plate is routed 6 mm aluminium. These points of this record no longer hold as written:

- **Stubs and bearings:** every idler, C1 and C2 turns on a 6000-2RS bearing round a sleeve on a DIN 7984 low-head M8 screw, its head clear of the pins' layer that the lugs sweep. A 608 would need an M6 shoulder screw, a fourth screw size under K-08. C3 turns on two 6000-2RS on an ISO 7379 shoulder screw, held by the plate's core and a bridge.
- **Loads:** a free coupler balances in torque, so the two strands' pulls add on C1's and C2's stubs (about 755 N), not cancel.
- **Mounting and re-phasing:** C1 and C2 stand on blocks that slide ±4 mm along the strands, clamped by four M8 screws. Their guides stay fixed to the plate, 38.1 mm long, so a re-phased mesh still lies on them. This replaces the bracket in a slot.
- **Guides:** each is a lip of 30 × 6 mm bright flat bar on a pad of 20 × 10 mm. The pad's pocket locates it, in place of dowels.
