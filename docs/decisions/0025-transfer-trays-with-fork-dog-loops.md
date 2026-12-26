---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Transfer trays with fork-dog loops

## Context and problem statement

The mechanism of [ADR-0020](0020-use-counter-moving-columns-with-top-and-bottom-transfers.md) moves one tray from the front column to the back column at the bottom, and one from the back to the front at the top, by one stroke (function F2 of the [mechanism](../02-design/mechanism.md#f2-transfers); [SC-01](../01-scenarios/README.md#scenarios), [SC-09](../01-scenarios/README.md#scenarios)). The handle turns both ways ([D-12](../00-framing/scope.md#decisions), [SC-02](../01-scenarios/README.md#scenarios)), so a transfer must also run backwards. Height is the tightest budget, and the transfer is where a tray could jam ([R-01](../00-framing/risks.md#register)) or pinch a hand ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)). The geometry assumes the column loops of F1-A, a support pin under each tray lug; F1 is still open ([Q-09](../00-framing/scope.md#open-questions)). On 2026-12-26 the maintainer chose to try the dog loop, then proposed that each dog be a pair straddling the tray lug, and named the swinging arm as the fallback.

## Decision drivers

- Both directions (D-12, SC-02)
- Fits the height left above the top place and below the bottom place
- No idle handle turns, no empty return stroke
- Same parts family as the column loops ([C-04](../00-framing/README.md#constraints), [R-22](../00-framing/risks.md#register))

## Considered options

- Loop with forks of two dogs straddling the tray lug
- Loop with single pushing dogs
- Reciprocating carriage
- Rack and pinion
- Swinging arm
- Driven rollers

## Decision outcome

Chosen option: "Loop with forks of two dogs straddling the tray lug", because it drives the tray both ways with a loop that moves only during the transfer phase. Three forks per loop, one stroke apart. In the column step a lug comes down (bottom) or up (top) into the waiting fork, and leaves the other fork the other way; turned backwards, the same fork carries the lug back. The side-view model ([cad/assemblies/side-view-2d.scad](../../cad/assemblies/side-view-2d.scad)) confirms in the side view: each fork holds its lug on both sides with 2 mm of play on each side (estimate) and 8 mm of bearing height, no dog overlaps a lug and every other lug stays at least 5 mm away over a cycle, and both loops fit the usable height when the lug sits 53 to 79 mm above the tray bottom (65 mm chosen). If the fork-dog loop fails, the fallback is the swinging arm (maintainer, 2026-12-26).

### Consequences

- Good, because both directions with the same parts, and no idle turns: forks come round underneath during later transfers
- Good, because the lug is held on both sides during the transfer, so a tray cannot run ahead of the loop
- Bad, because in the side view the transfer loops cross the column sprockets and the forks cross the support pin under the lug at each end of a transfer: they must sit in separate width layers of the 20 mm side strips, which the plan view checks next
- Bad, because the lug height is set by both loops (53 to 79 mm with estimated parts), so the tray side walls carry the lugs at that height
- Bad, because the fork play costs 4 mm of lost motion at the start of each transfer and leaves each tray 2 mm off its column reference; a lug enters and leaves its fork sliding along a dog, so the dogs need lead-in chamfers (side-view model)
- Bad, because a tray pushed by hand at the front top place could drive the top loop back: the handle lock of ADR-0023 must also hold the transfers while the flap is open (mock-up, SC-51)
- Bad, because the top loop runs above the sloping part of the tray side wall at the front top place: the side walls stand full height from about 19 mm behind the tray front (checked by the model), and a fixed guard under the top rail covers the loop (plan view)
- Neutral, because it depends on F1-A; if F1 goes another way, this record is revisited
- Neutral, because the 30 mm per place kept for carriers may return to the items (131 mm instead of 101 mm) if the whole drive fits in the side strips

### Confirmation

The plan view shows the width layers of chains, pins, lugs, forks and guards within the side strips; the mock-up of a column pair runs SC-01 and SC-02 with both transfers. If the forks or loops do not fit, this record is superseded by the swinging arm.

## Pros and cons of the options

### Loop with forks of two dogs straddling the tray lug

- Good, because both directions, no return stroke
- Bad, because width layers to fit in the side strips

### Loop with single pushing dogs

- Good, because simpler dogs
- Bad, because it cannot run backwards: no dog sits behind the lug (found by the model review)

### Reciprocating carriage

- Good, because one pushing part
- Bad, because an empty return, with a pusher that must move out of the way

### Rack and pinion

- Good, because an exact stroke
- Bad, because an empty return and a rack of at least one stroke

### Swinging arm

- Good, because few parts; the fallback
- Bad, because the arm sweeps an arc: length and height, with a force that varies along the stroke

### Driven rollers

- Good, because the least height
- Bad, because the tray may slip; set aside by the maintainer

## More information

Model reviews: [02-openscad-modeling-side-view-2d](../reviews/02-openscad-modeling-side-view-2d.md), [02-openscad-modeling-side-view-2d-r2](../reviews/02-openscad-modeling-side-view-2d-r2.md); ADR review: [02-architecture-and-adr-0025](../reviews/02-architecture-and-adr-0025.md).
