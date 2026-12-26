---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Open the top place with a transparent drop-down flap

## Context and problem statement

The user reaches a tray at the front top place of the mechanism ([ADR-0020](0020-use-counter-moving-columns-with-top-and-bottom-transfers.md)); the front must free that opening (function F5 of the [mechanism](../02-design/mechanism.md#f5-front-and-front-tray), [SC-07](../01-scenarios/README.md#scenarios), [SC-15](../01-scenarios/README.md#scenarios), [Q-03](../00-framing/scope.md#open-questions)). The framing chose a drawer-type front ([D-02](../00-framing/scope.md#decisions), [C-06](../00-framing/README.md#constraints), [OUT-08](../00-framing/scope.md#out-of-scope)). On 2026-12-26 the maintainer chose instead a simpler front: the front is fixed, except a flap in front of the top place that hinges down, made transparent so the contents of the tray at the front top place can be seen without opening it. Later the same day the maintainer added that the open flap must not form a shelf, which could hinder access: it turns down about 180° and hangs vertically against the fixed front below it; and, for the reach of [R-25](../00-framing/risks.md#register), that the 2D model first tries to reduce the clearance behind the front, and if that is not enough, about 280 mm is accepted as an exception to K-19.

## Decision drivers

- The opening is free to load and unload (SC-07)
- Simplest to build and to repair ([C-04](../00-framing/README.md#constraints))
- Seeing what is in the presented tray
- One hand, a closed fist, at most 22.2 N ([K-17](../00-framing/README.md#success-criteria), [K-18](../00-framing/README.md#success-criteria))
- The tray within 255 mm ([K-19](../00-framing/README.md#success-criteria), [R-25](../00-framing/risks.md#register))

## Considered options

- Transparent drop-down flap at the top place, rest of the front fixed
- Opaque drop-down flap at the top place
- The front top tray as a drawer on full-extension runners
- Front and tray pulled out together on short runners
- Front on a carrier holding no tray (the framing's proposal for Q-03)
- Whole drop-down front
- Lift-off or flap front opening upwards
- Sliding or tambour front
- Opening worktop with a fixed front

## Decision outcome

Chosen option: "Transparent drop-down flap at the top place", because it frees the opening with one hinge line, keeps the tray on its column pins, and shows the contents. The open flap hangs vertically against the fixed front, so it neither stands out nor forms a shelf; a hinge or stay with a brake stops it falling; opening it moves the latch that locks the handle. The transparent material is chosen in Step 2, with its own record if it becomes a bought-part family ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)). It replaces the drawer-type front of D-02 ([D-14](../00-framing/scope.md#decisions)).

### Consequences

- Good, because few parts: no runners, the tray never leaves the column
- Good, because the user sees the front top tray through the closed flap
- Bad, because the tray stays behind the front: the back of the tray is about 276 mm from the front face, above the 255 mm of K-19 (R-25); the 2D model first tries to reduce the clearance behind the front (about 20 mm, estimate), otherwise about 280 mm is accepted as an exception
- Bad, because a flap that turns about 180° needs a hinge that clears the fixed front below, and must not pinch fingers between flap and front when it swings down (to design in Step 2)
- Bad, because the fixed front hides the mechanism: it comes off with standard tools for repair, jam clearing and guard removal ([K-07](../00-framing/README.md#success-criteria), [SC-10](../01-scenarios/README.md#scenarios)), and is not a part the user opens
- Bad, because a transparent panel scratches and costs more than board
- Neutral, because the trays at other places are not visible; a transparent fixed front would show them, at more cost

### Confirmation

SC-07, SC-15, SC-48 and SC-50 on the prototype with the flap (its pull and catch, for the closed fist of K-17, are designed in Step 2); SC-46 for the seated reach; [SC-51](../01-scenarios/README.md#scenarios) for the latch. The 2D model checks the flap swing and the depth behind the front.

## Pros and cons of the options

### Transparent drop-down flap

- Good, because simple, visible contents, nothing stands out when open
- Bad, because the reach of R-25 stays open

### Opaque drop-down flap

- Good, because cheaper and does not scratch
- Bad, because the contents cannot be seen

### Front top tray as a drawer

- Good, because the tray comes out in front of the cabinet (answers R-25)
- Bad, because the tray must leave the column pins and come back exactly; runners and a frame in the top place

### Front and tray on short runners

- Good, because few changes
- Bad, because the front stays in front of the tray: the opening is not free

### Front on a carrier holding no tray

- Good, because standard runners
- Bad, because the front still blocks the opening

### Whole drop-down front

- Good, because frees the opening
- Bad, because a large flap for one tray, and the lower places are not used from the front

### Lift-off or upward flap

- Good, because simple
- Bad, because room under the worktop to lift it, or a place to put it

### Sliding or tambour front

- Good, because frees the opening
- Bad, because room beside or above; not standard

### Opening worktop

- Good, because no moving front; both top trays reachable
- Bad, because the worktop must be cleared at each use and cut out of a continuous board; reach from a seat over a 900 mm edge

## More information

Options in the [mechanism](../02-design/mechanism.md#f5-front-and-front-tray); schematic views of the options shown to the maintainer on 2026-12-26.
