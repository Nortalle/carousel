---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Join the top frame's corners with plates and preloaded screws

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It sets how the steel top frame of [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) is laid on the tray box of [ADR-0036](0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md), and how its back corners are joined: parts slice 2 in [parts.md](../02-design/parts.md). It amends ADR-0034 in two ways:

- the side bars start where the side wall reaches its full height, not at the front lug;
- the hang test's mock-up gets a corner test.

The figures are in [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 9.

## Context and problem statement

ADR-0034 gives each tray a frame of steel flat bar 20 × 4 mm on its side and back walls' top edges. It counts on a roll stiffness of 0.7e6 N·mm/rad per lug root ([R-36](../00-framing/risks.md#register)). The study behind it took each side bar as a cantilever of 162 mm from the back corner to the front lug at 56 mm.

Drawing the parts showed two things the study had missed:

- **The bar cannot reach the front lug.** In front of `side_full_x` (78.7 mm) the side wall slopes down to the front wall, so a bar on its top edge ends there.
- **The study left out the back wall.** A grillage of the whole box adds it.

The grillage gives (section 9):

| Tray | Roll stiffness, N·mm/rad |
| --- | --- |
| Bare box, its screws slipping | 0.67e6 to 0.75e6 |
| With the frame, its back corners rigid | 1.46e6 to 1.61e6 |
| With the frame, its corners as free as the box's joints | 0.65e6 to 0.74e6 |

The bare box only reaches the design value. It does so before the creep of its screwed joints, for which EN 1995-1-1 doubles the deformation factor that the plays already carry (S-90).

The frame adds stiffness only through rigid back corners. Each corner then carries about 4.1 N·m in the frame's plane at rest, with the load against the front.

## Decision drivers

- Rigid back corners: without them the frame adds nothing
- No slip at the corner under the load factor of 1.5
- [K-08](../00-framing/README.md#success-criteria): no new screw size or tool type
- [K-05](../00-framing/README.md#success-criteria): nothing above the tray's top, where the gap to the carcass has no margin
- [K-02](../00-framing/README.md#success-criteria): the frame's intrusion inside the tray, within the 0.59 % that K-02 leaves
- [C-03](../00-framing/README.md#constraints): parts made with a fablab's common machines and hand tools
- The margin over the design value, for what the grillage leaves out

## Considered options

- **F0** No frame: the bare box
- **C0** The frame with plain corners: the bars butted, each held only by its screws into the walls
- **C1** A plate of flat bar 40 × 4 under each back corner, in a notch of the walls' tops, with two preloaded M4 screws per bar tapped into it
- **C2** The back bar lapped under the side bars' ends, with two M4 screws through the lap
- **C3** A plate on top of the corner
- **C4** Welded corners

## Decision outcome

Chosen: **C1**.

The side bars (P-11) run from `side_full_x` to the back, and the back bar (P-12) between them, all of flat bar 20 × 4 mm (H-13). Under each back corner lies a plate (P-13) 40 × 60 × 4 mm, cut from flat bar 40 × 4 mm (H-14), in a 4 mm notch of the side and back walls' tops, with 1 mm of play. Each bar holds to it with two countersunk M4 × 8 screws (H-09), 28 mm apart, tapped into the plate.

The screws are tightened firmly with the 2.5 mm hex key's long arm, about 2 N·m. By VDI 2230, with the countersunk head's friction, that gives about 1.88 kN of preload (S-93).

On untreated, degreased steel the slip factor is 0.2 (EN 1090-2, class D, S-92). Each screw can then hold 375 N by friction, and the corner's moment and force put 253 N on it with the load factor: a margin of 1.48.

Seven 3.5 mm wood screws (H-15) hold the bars down into the walls' top edges: two per side bar and three on the back bar.

### Consequences

- Good: the frame doubles the bare box's stiffness, to 1.46e6 to 1.61e6, which is more than twice the design value. The margin covers what the grillage leaves out:
  - the plywood's shear modulus;
  - the screws' real slip;
  - the lug's root in the plywood;
  - the joints' creep.
- Good: if a corner slips, the tray falls back to about the bare box. That is near the design value, not a failure. The hang test and the corner test would show it.
- Good: no new screw size or tool type. The heads sit 0.15 mm below the bars' top.
- Bad: 12 plates and 48 more M4 screws per unit.
- Bad: the plates sit 4 mm inside the tray under the bars. That costs 0.16 % of the volume, and the whole frame 0.55 % of the 0.59 % that K-02 leaves. The back corners are 8 mm lower than the item height, over 31 × 51 mm.
- Bad: the slip margin rests on estimates:
  - the torque of a hand on a hex key, with no torque tool in the kit (K-08);
  - the thread and head friction;
  - the slip factor.
- Bad: the clamp is steel on steel, with no wood in it, so it keeps its preload unless shaken loose. Retightening the corners belongs in the yearly check of the user instructions (Step 4).

### Confirmation

- `top-frame.scad` checks:
  - the corner's slip, its preload computed from the torque;
  - the plate's thread and edge distances;
  - the wood screws' countersinks within the bars;
  - the heads below the tray's top;
  - the screws' bite and load.
- `side-strip-plan-2d.scad` checks the bars and plates against K-02.
- The corner test, on the hang test's mock-up of ADR-0034:
  - join one corner as the instructions say, by hand with the kit's key;
  - load it in the frame's plane to twice the rest moment, 8.2 N·m;
  - check with a dial gauge or a scribed line that it does not slip.
- The hang test then measures the framed tray.

## Pros and cons of the options

- **F0:** no parts at all, but the bare box only reaches the design value, before its joints' creep. The plays of the side strips would have no margin.
- **C0:** the parts of C1 without the plates, but the corners give like the box's joints, and the frame then adds nothing (0.65e6 to 0.74e6).
- **C2:** the back wall would be cut 8 mm lower. Two screws in a 20 mm square lap sit at most 12 mm apart. They would take 546 N each with the load factor, against 375 N, so the lap slips.
- **C3:** a 4 mm plate on top would stand above the tray, inside the 25 mm gap to the carcass (K-05, 25.0 mm in the side view) and the top transfer's tilt allowance.
- **C4:** rigid and simple to draw. But welding is not one of C-03's common fablab machines, the heat warps a 4 mm bar that must lie flat on the walls, and a repair would need the welder again.

## More information

- [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 9: the grillage, its cases and the loads.
- [parts.md](../02-design/parts.md), slice 2: the parts, the assembly and the repairs.
- Reviews: [02-architecture-and-adr-0036](../reviews/02-architecture-and-adr-0036.md), [02-openscad-modeling-parts-slice-2](../reviews/02-openscad-modeling-parts-slice-2.md).
- Revisit if the corner test slips, if the hang test falls under 0.7e6, or if a torque tool joins the kit.
