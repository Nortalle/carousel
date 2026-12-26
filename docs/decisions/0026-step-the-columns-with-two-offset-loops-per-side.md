---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Step the columns with two offset loops per side

## Context and problem statement

Each column of [ADR-0020](0020-use-counter-moving-columns-with-top-and-bottom-transfers.md) steps its three trays by one place per cycle, both ways ([D-12](../00-framing/scope.md#decisions)), keeping them level under an off-centre load (function F1 of the [mechanism](../02-design/mechanism.md#f1-column-step); [SC-01](../01-scenarios/README.md#scenarios), [SC-05](../01-scenarios/README.md#scenarios)). One support pin per side lets a tray tilt, as in spike trial T-17. The plan-view model ([side-strip-plan-2d.scad](../../cad/assemblies/side-strip-plan-2d.scad)) showed that no option fits the 20 mm side strip of the framing. On 2026-12-26 the maintainer chose option A2. The drive element (chain or belt) is recorded in [ADR-0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md).

## Decision drivers

- Trays level under off-centre load, without parts that can jam ([R-01](../00-framing/risks.md#register))
- Width of the side strips, which the tray width pays for
- Both directions, continuous rotation
- Few parts and phases

## Considered options

- A2: two offset loops per side, the tray held at two lugs
- A: one loop per side with vertical guides
- B: walking beam
- C: rigid column frames

## Decision outcome

Chosen option: "A2: two offset loops per side, the tray held at two lugs", because two support points per side keep the tray level by construction, with no guide to open at the transfer places, and it is narrower than A, which needs a guide layer. Each tray has two lugs per side (positions are estimates): the front lug 56 mm behind the tray front and 54 mm above its bottom, which the bottom transfer drives; the back lug 56 mm before the tray back and 23 mm higher, which the top transfer drives ([ADR-0025](0025-transfer-trays-with-fork-dog-loops.md)). Each lug rests on a pin of its own loop. The two loops of a column are 106 mm apart in depth, so they share one width layer.

### Consequences

- Good, because the tray stays level with no guides, so nothing has to open or catch at the transfer places
- Bad, because each side strip needs about 72 mm with 08B chains (ADR-0027), not the 20 mm of the framing: the tray width drops from 474 to about 370 mm, 23 % less volume for the same item height; items of about 130 mm instead of 100 mm would win it back. These framing figures change through [Q-04](../00-framing/scope.md#open-questions)
- Bad, because 8 loops and 16 sprockets must stay in step, left and right
- Bad, because the lug positions leave margins of only 1.6 to 2 mm in height and 1.7 mm in depth for the bottom transfer loop, all from estimates (side-view and plan-view models)

### Confirmation

The side-view model with two lugs per side (2026-12-26) passes all its checks: each lug clears the other loops' pins, the transfer chains, sprockets and shaft brackets over the whole cycle, and an overhanging pin under a lug is at most 0.73 mm off. What carries a tray during a transfer is [ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md). Still to confirm: the plan-view model checks the strip once Q-04 sets its width; the mock-up of a column pair checks that left and right stay level (SC-05). If the side view shows a lug meeting a transfer part, this record is superseded.

## Pros and cons of the options

### A2: two offset loops per side, the tray held at two lugs

- Good, because level by construction, narrower than A
- Bad, because twice the loops, sprockets and pins

### A: one loop per side with vertical guides

- Good, because half the loops
- Bad, because guides must open at the transfer places, where a tray can catch; about 82 mm per side with 08B chains

### B: walking beam

- Good, because trays rest on fixed ledges
- Bad, because two extra motions per step and retractable supports

### C: rigid column frames

- Good, because simple to picture
- Bad, because a frame must travel one more place than the cabinet height allows

## More information

Plan-view reviews: [02-openscad-modeling-side-strip-plan-2d](../reviews/02-openscad-modeling-side-strip-plan-2d.md), [02-architecture-f1-plan-view](../reviews/02-architecture-f1-plan-view.md); ADR review: [02-architecture-and-adr-0026](../reviews/02-architecture-and-adr-0026.md).
