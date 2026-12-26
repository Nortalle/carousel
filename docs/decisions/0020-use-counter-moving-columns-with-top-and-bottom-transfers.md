---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Use a stepwise paternoster with counter-moving columns and top and bottom transfers

## Context and problem statement

Open question [Q-01](../00-framing/scope.md#open-questions) asks which mechanism stores the trays in the base cabinet. The feasibility spike modelled the horizontal carousel, the paternoster and several variants (trials T-01 to T-19, [spike report](../00-framing/spike.md#results)). None of the continuous mechanisms reaches the 50 % usable volume of [K-02](../00-framing/README.md#success-criteria); drawers reach about 76 % on paper but need room in front. This decision serves goals K-01 (any tray at the front quickly), K-02 (usable volume) and K-03 (handle force), under constraint [C-04](../00-framing/README.md#constraints) and decision [D-07](../00-framing/scope.md#decisions) (driven by hand). The maintainer chose this mechanism on 2026-12-26. The review of trial T-19 then found that its volume counted no room for whatever moves the columns, where B2 (T-14) counted 30 mm a place; with the same 30 mm, B3 falls to 38–39 % with 10 mm gaps, below A2 and B2. This record stays proposed until the maintainer confirms the choice with these figures. After seeing them, the maintainer ruled out the stepwise carousel (A2), the stepwise front-to-back paternoster (B2) and drawers (C) on 2026-12-26, which leaves B3 and the continuous paternoster (B, T-17). Between those two, the maintainer confirmed B3 on 2026-12-26 with these figures, and chose 4 places a column, so 6 trays.

## Decision drivers

- Usable volume close to 50 % in the reference cabinet
- Any tray brought to the front without lifting its full weight by hand
- Driven by hand, without control electronics
- Full-width trays turning from front to back, the maintainer's picture of the mechanism
- Fabrication effort, part count, repairability, cost and safety ([G-04](../00-framing/README.md#goals), [G-05](../00-framing/README.md#goals), [K-05](../00-framing/README.md#success-criteria), [K-07](../00-framing/README.md#success-criteria), [K-12](../00-framing/README.md#success-criteria)); the maintainer accepts a higher part count for a mechanism worth building

## Considered options

- Stepwise paternoster with counter-moving columns and transfers at the top and the bottom (B3, T-19)
- The same with a top transfer only (T-19)
- Stepwise carousel, flat 2 × 2 grid (A2, T-02, T-03)
- Stepwise front-to-back paternoster moving one tray into the empty place (B2, T-14)
- Continuous paternoster on a rounded-rectangle loop (B, T-17)
- Full-extension drawers (C)
- Pull-out (D)

The continuous carousel (A1, at most 31 %, only as a turntable) and the inverted-U track (T-18, at most 21.7 % with access at the front) are ruled out by the spike and not detailed.

## Decision outcome

Chosen option: "Stepwise paternoster with counter-moving columns and transfers at the top and the bottom", because the two columns, moving in opposite directions, balance each other's weight when their loads are even, so the hand lifts far less than with B2's single loaded tray; and a fixed two-phase cycle (columns step, then both transfers) brings every tray to the front top in at most k − 1 cycles, which suggests that one crank can drive it without control (modelled as a sequence of states in `b3_cycle.py` at `spike/mechanism` 5be251d, not as a mechanism). Its volume is not its strength: 45–51 % with 10 mm gaps only if the column carriers need no room, 38–39 % with 30 mm a place as counted for B2 (B2 47.5 %, A2 47.3 %), and 25–36 % with 25 mm gaps. The maintainer chose it on 2026-12-26 and confirmed it after the carrier room was counted, with 4 places a column (6 trays): 49.3 % with 10 mm gaps and no carrier room, 39.4 % with 30 mm, 28.0–36.4 % with 25 mm gaps.

These arguments rest on models only: no physical check of jamming, force or carriage room has been made. A mock-up of one column pair with both transfers is a condition of this decision; if it fails on jamming or force, Q-01 is reopened.

The drive (one crank with Geneva drives, cams or gears with partial teeth, belt or chain) is not decided here: it is left to a Step 2 ADR, with [Q-09](../00-framing/scope.md#open-questions).

The closing gap (10 or 25 mm), and with it the K-02 value, is not decided here: it is settled with [Q-04](../00-framing/scope.md#open-questions) before Step 2.

### Consequences

- Good, because the trays stay level and full width
- Bad, because its volume is below A2 and B2 on the same basis (38–39 % against 47 % with 10 mm gaps and 30 mm of carrier room), and close to K-02 only if the column carriers need no room
- Good, because a single crank with Geneva drives, cams or gears with partial teeth could sequence the motion, so no control would be needed (not modelled)
- Bad, because its best figures need 10 mm closing gaps, which must be guarded or kept out of reach ([K-05](../00-framing/README.md#success-criteria), [R-13](../00-framing/risks.md#register)); with 25 mm gaps, B3 is the lowest of the three stepwise options
- Bad, because the volume rises with the number of places only as the trays get lower: 206, 150 and 116 mm of items for 3, 4 and 5 places, and at 116 mm tall pots and bottles do not fit ([AS-03](../00-framing/scope.md#assumptions))
- Bad, because one cycle is two phases: 4 places a column needs up to 6 phases and 5 places up to 8, against the 5 steps at 2 s of [K-01](../00-framing/README.md#success-criteria); to measure on the mock-up
- Bad, because each column holds k − 1 trays when it moves, so with uneven loads up to (k − 1) × 10 kg, about 196–392 N, is unbalanced, up to three times B2's single-tray lift; this needs a reduction or a brake ([K-03](../00-framing/README.md#success-criteria), [IN-03](../00-framing/scope.md#in-scope)), and K-03's test case with every tray loaded is the balanced best case
- Bad, because a column drive (chain loop with turnarounds, walking beam, or a frame with overtravel the cabinet lacks), two transfer carriages that return empty during the other phase, and a sequencing drive must be designed and fit in the gaps and side strips, which the spike did not model

### Confirmation

Step 1 scenarios cover bringing each tray to the front and the handle force; Step 2 models the carriers, carriages and drive and checks clearances in CI; a new mock-up of one column pair with both transfers (T-04 and T-05 were planned for one A2 level) checks jamming and force by hand, with uneven loads.

## Pros and cons of the options

### Counter-moving columns with top and bottom transfers (B3)

- Good, because balanced columns and any tray at the front in at most 2–4 cycles
- Bad, because 38–39 % with 30 mm of carrier room (45–51 % with none), 25–36 % with 25 mm gaps
- Bad, because the most moving parts of the options

### Top transfer only (T-19)

- Good, because one transfer carriage fewer
- Bad, because only half the places can be used: 31.8–35 % with 10 mm gaps

### Stepwise carousel (A2)

- Good, because trays slide flat, no lifting
- Bad, because 39–47 %, and trays are a quarter of the plan

### Stepwise front-to-back paternoster (B2)

- Good, because 37–47.5 % with 3 full-width trays
- Bad, because each step lifts a loaded tray alone

### Pull-out (D)

- Good, because about 65 % on paper and simple
- Bad, because it needs room in front and no mechanism to build

### Continuous paternoster (B)

- Good, because a continuous motion
- Bad, because 23.5–32.5 %, and chains that must be guided or doubled

### Drawers (C)

- Good, because about 76 % on paper and bought runners
- Bad, because they need room in front and are not the fabrication project the maintainer wants

## More information

Spike results T-13 to T-19 and evidence, including the state model `b3.py` and the fixed cycle `b3_cycle.py` at `spike/mechanism` 4b95666: [spike report](../00-framing/spike.md#results), [t19-counter-columns.csv](../00-framing/spike/t19-counter-columns.csv).
