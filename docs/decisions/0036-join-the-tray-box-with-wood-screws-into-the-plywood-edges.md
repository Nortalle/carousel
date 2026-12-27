---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Join the tray box with wood screws into the plywood edges

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It sets how the four plywood parts of a tray are made and joined: parts slice 2 in [parts.md](../02-design/parts.md). It changes the wood screw of the unit from 4 to 3.5 mm. That changes H-08 for the runner rail bases of [ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md), and the screw count that [ADR-0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md) lists for K-08. The steel top frame on the box, and its corners, are [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) and [ADR-0037](0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md). The figures are in [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 9.

## Context and problem statement

A tray is a box of 9 mm birch plywood (T-19):

- a floor;
- two side walls, which carry the lugs (ADR-0031);
- a back wall;
- a front wall 15 mm high ([ADR-0029](0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md)).

The box stays in the unit for good, and the user cleans it in place under a mat ([ADR-0032](0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)). Its joints must:

- hold without glue ([K-09](../00-framing/README.md#success-criteria));
- use at most three screw sizes and three tool types to put together and repair ([K-08](../00-framing/README.md#success-criteria), read as [D-19](../00-framing/scope.md#decisions) reads it);
- leave the tray's inside free for its items ([K-02](../00-framing/README.md#success-criteria));
- be cut with the reference router's 6.35 mm bit (S-20).

A grillage of the whole box (section 9) shows that the joints, more than the plates, set the bare box's roll stiffness:

- rigid joints: 1.57e6 N·mm/rad;
- hinged joints: 0.95e6 N·mm/rad;
- joints held by screws that slip as screws do: 0.67e6 to 0.75e6 N·mm/rad, about the design value of 0.7e6 ([R-36](../00-framing/risks.md#register)).

At rest with the load against the front, the most loaded box screw takes about 45 N along its axis and 37 N across it.

## Decision drivers

- K-09: no glue
- K-08 under D-19: screws and tools to assemble and repair
- K-02: nothing inside the tray, and no plywood under the floor (the item height has no margin)
- The router: the 6.35 mm bit, with dog-bones in inside corners
- Repairability: each part replaced on its own
- The joints' share of the tray's roll

## Considered options

- **J1** Butt joints: wood screws through a wall's face into a pilot hole in the next part's edge
- **J2** Butt joints: M4 countersunk screws through a wall's face into square nuts set in pockets routed in the next part's hidden face (cross-bolts)
- **J3** Housings: the floor in grooves routed in the walls, with screws at the corners
- **J4** Finger joints: tabs on the floor's and the end walls' edges through slots in the walls, with screws

For J1, the screw's size: **4 mm** (H-08 as it was) or **3.5 mm**.

## Decision outcome

Chosen: **J1**, with **3.5 mm** screws.

The side walls run the whole depth. The floor and the front and back walls sit between them. A 3.5 × 30 mm countersunk wood screw (H-15) goes through a wall's face into a 2 mm pilot hole in the next part's edge, every 50 to 63 mm: 26 screws per tray. Each bites 21 mm into the edge, the 6 diameters of EN 1995-1-1 (S-91). The same screw holds the top frame's bars down into the walls' top edges.

H-08 becomes a 3.5 × 20 mm screw for the runner rail bases (P-06), so the unit keeps three screw sizes: M4, M8 and 3.5 mm wood screws. The pilot holes are drilled at assembly with a hand drill and a 2 mm bit, through the walls' holes and through the bars.

Why 3.5 mm and not 4: on a 9 mm wall's mid-line, a screw sits 4.5 mm from the frame bar's outer edge. Its countersink is cut 0.3 mm over the head, so that no head stands above the tray's top (K-05):

| Screw | Countersink cut | Steel left at the bar's edge | Plywood left each side in a 9 mm edge |
| --- | --- | --- | --- |
| 4 mm | 8.3 mm | 0.35 mm, under the 0.5 mm that `top-frame.scad` asks | 2.5 mm |
| 3.5 mm | 7.3 mm | 0.85 mm | 2.75 mm |

The parts are cut on the router, inner faces up, from three files that each hold one operation:

- the relief pockets;
- marks at the screws' holes;
- the outlines, slots and M8 holes.

The holes are then drilled through on the drill press and countersunk from the outer faces. The six trays' box parts take one sheet.

### Consequences

- Good: no nut, no pocket and no glue. Nothing stands inside the tray: the heads are on the walls' outer faces.
- Good: each part comes off on its own by taking out its screws.
- Good: still three screw sizes.
- Bad: K-08 has no margin left. The hand drill counts as the third tool type, beside the screwdriver and the hex keys, since D-19 counts what assembly and repair need.
- Bad: one diameter in two lengths. A 30 mm screw driven into a runner rail base by mistake comes out through the carcass bottom (`runner-rail.scad`). Its bag must be marked.
- Bad: wood screws in plywood edges hold less each time they are driven again. A part replaced years later takes its screws a few millimetres off the old holes.
- Bad: the end screws' countersinks come 0.85 mm from the side walls' front and back edges. They are drilled with a depth stop, and the screws are driven by hand.
- Bad: screws that slip keep the bare box at about the design value. The top frame carries the stiffness (ADR-0034, ADR-0037).

### Confirmation

- `tray-box.scad` checks:
  - the screws' bite;
  - their countersinks within the plywood;
  - their tips clear of each other at the floor's corners;
  - the most loaded screw's pull and shear against named estimates;
  - the floor's stress and sag;
  - the lug slots against the bit, with the plywood left above them;
  - the walls cut lower for the frame;
  - the parts against the router.
- On the mock-up of Step 2:
  - pull one floor joint apart with a spring scale, and compare with `wood_screw_axial`;
  - the hang test of ADR-0034 measures the joints' part in the roll.

## Pros and cons of the options

- **J2:** joints that can be taken apart again and again. But a nut 7 mm square on a 9 mm board's mid-line leaves a skin of about 1 mm over its pocket. The pockets also triple the router work, and open T-slots inside a tray trap crumbs.
- **J3:** the floor would bear on the walls instead of hanging on screws, which moves the joints towards the hinged figure (0.95e6, an upper bound). But a groove needs plywood under the floor. That takes about 3 mm of item height, which K-02 does not have.
- **J4:** the tabs would carry the joints in bearing, again towards the hinged figure, with no cost in height. But every slot needs dog-bones and a fit to the board's real thickness, which varies ([R-12](../00-framing/risks.md#register)). The joints still need their screws, since glue is ruled out. The gain does not remove the need for the frame. J4 stays the fallback if the hang test falls short with the frame (ADR-0037).
- **4 mm screws:** one size fewer to buy, but the countersink breaks through the bar's edge (table above).

## More information

- [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 9: the grillage and its cases.
- [parts.md](../02-design/parts.md), slice 2: the parts, the router files, the assembly and the repairs.
- Reviews: [02-architecture-and-adr-0036](../reviews/02-architecture-and-adr-0036.md), [02-openscad-modeling-parts-slice-2](../reviews/02-openscad-modeling-parts-slice-2.md).
- Revisit if the pull test or the hang test falls short, or if a later slice needs a fourth tool type.
- For a later version, joints that hold by their shape rather than by screws (noted 2026-12-27 at the maintainer's question, not yet studied). Japanese and European joinery relies on solid wood. A 9 mm plywood edge holds a screw or a tenon poorly, and the router leaves round inside corners, so a cabinetmaker's joint cannot be copied as it is. The router can cut these:
  - through-tenons on the floor's and end walls' edges, locked by a wedge or a pin across them (the kusabi and komisen of Japanese joinery), or a tusk tenon with a loose key;
  - the finger joints of J4.

  They carry the joints in bearing, which moves the bare box towards the hinged figure (0.95e6). Tenons cut flush with the side wall's outer face would also be held in place by the side frame (P-05), which lies against that face, with no wedge at all. To study, with their figures and a mock-up joint, before the next version of the tray box: their fit to the board's real thickness ([R-12](../00-framing/risks.md#register)), the dog-bones, and whether the steel frame could then go.
