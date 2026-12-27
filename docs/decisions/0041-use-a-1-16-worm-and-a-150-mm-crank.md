---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Use a 1:16 worm and a 150 mm crank

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It amends two earlier decisions:

- **[ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md):** the worm ratio goes from 1:15 to 1:16. K-01 stays 70 s.
- **[ADR-0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md):** the crank goes from 135 to 150 mm, still provisional until the handle's place is decided.

## Context and problem statement

[ADR-0040](0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) turns the column loops through backed couplers, with the wheel driving the middle coupler C3. Its worst column step has three parts:

- the rising column carries three loaded trays, their loads against the wall nearest the far loop, so that loop takes 91.5 % of the column's weight;
- the falling column carries three empty trays;
- each chain mesh loses to its backing guide.

At the estimates of [column-line.md](../02-design/column-line.md), that puts 10.72 N·m on the wheel. With ADR-0039's 1:15 worm and 135 mm crank, the step then needs 19.5 N at the handle: under the 20 N of [K-03](../00-framing/README.md#success-criteria), but over the 17 N of ADR-0030's margin. The wheel's rating, 11.30 N·m, leaves only 5 %. The guides' loss is the least known estimate: rollers that slide on the guides take the wheel to 12.5 N·m.

Which worm ratio and crank keep the column step within the margin and the wheel within its rating, while K-01 still holds?

## Decision drivers

- [K-03](../00-framing/README.md#success-criteria) with ADR-0030's margin: at most 17 N at the handle
- The worm wheel's catalogue rating ([S-82](../00-framing/risks.md#sources)), with room for the guides' loss ([R-38](../00-framing/risks.md#register))
- [K-01](../00-framing/README.md#success-criteria): at most 70 s for the farthest tray
- The handle's place, still open: a larger crank needs a higher axis ([K-16](../00-framing/README.md#success-criteria)), sweeps further in front of the next cabinet, and may meet the top place's flap
- Catalogue parts from the set already chosen, with the worm self-locking ([R-28](../00-framing/risks.md#register))

## Considered options

The figures come from `drive-train-2d.scad`, at the estimates of column-line.md.

| Option | Column step | Wheel torque against its rating | K-01 |
| --- | --- | --- | --- |
| 1:15, 135 mm (ADR-0039) | 19.5 N | 10.72 against 11.30 N·m | 64.3 s |
| 1:15, 156 mm | 16.9 N | 10.72 against 11.30 N·m | 64.3 s |
| **1:16, 150 mm** | **16.5 N** | **10.72 against 12.69 N·m** | **67.3 s** |
| 1:16, 140 mm | 17.6 N | 10.72 against 12.69 N·m | 67.3 s |
| 1:17, 140 mm | 16.6 N | wheel not listed in this extract | 70.4 s |
| 1:20, 135 mm | 14.6 N | 10.72 against 19.29 N·m | 79 s |
| A smaller margin than ADR-0030's | | | |

## Decision outcome

Chosen: **a 1:16 worm and a 150 mm crank**.

- **Worm set:** HPC PW2.0-1 worm with the PWG2.0-16-1 wheel: 16 teeth, single start, centre distance 28.5 mm, rated 12.69 N·m at 100 r/min ([S-82](../00-framing/risks.md#sources)). The lead angle stays 4.57°, so the worm stays self-locking.
- **Crank:** 150 mm, provisional. The least crank at 1:16 is 146 mm; 150 mm keeps 0.5 N in hand for the estimates and is a round figure for the handle's design.
- **Figures:**
  - column step 16.5 N;
  - transfers 11.9 N;
  - 16.05 handle turns a column step;
  - K-01 67.3 s, 2.7 s (3.8 %) under the 70 s.

The 16-tooth wheel's rating covers rollers sliding on the guides, 12.5 N·m, which the 15-tooth wheel's does not. Sliding rollers would still take the column step to 19.25 N: within K-03's 20 N, past ADR-0030's 17 N margin ([R-38](../00-framing/risks.md#register)).

### Consequences

- Good: at the estimates, the column step keeps ADR-0030's margin, and the wheel stays 16 % under its rating. Sliding rollers on the guides would stay within the rating, but not within the 17 N margin.
- Good: same worm, same supplier. The wheel is 2 mm larger, and the worm clears the link chain by 2.43 mm instead of 1.43 mm in the side view.
- Bad: the wheel costs 15.15 more at list price, two wheels a unit. Mädler and BEP sell 16-tooth module 2 wheels too, but at a 32 mm centre distance with their own worms: a second source means a new worm set and a new self-locking check ([R-28](../00-framing/risks.md#register)).
- Bad: K-01's margin shrinks from 5.7 to 2.7 s. A user turning slower than 0.96 turn a second misses the 70 s; the longer way takes 112 s ([R-27](../00-framing/risks.md#register)).
- Bad: a 150 mm crank needs a handle axis 530 mm or more above the floor for K-16 (515 mm at 135 mm). A crank whose axis lies in the strip sweeps about 112 mm in front of the next cabinet (97 mm at 135 mm). The hand moves at 0.94 m/s at one turn a second.
- Bad: a crank in front of the cabinet's face, its axis at K-16's lowest 530 mm, reaches 680 mm: 22 mm into the top place's flap, which opens from about 658 mm with a 120 mm plinth ([ADR-0024](0024-open-the-top-place-with-a-transparent-drop-down-flap.md)). At 135 mm it cleared it. A front crank wholly under the flap needs 139 mm or less, and the crank's rest angle moves each step, so a locked crank cannot be counted on to rest low. The handle's place (part 2) must put the crank beside the flap, fold it, or lock the flap while the crank turns ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)).
- Bad: 16.05 handle turns a step is not a whole number, so the handle's rest angle moves 0.05 turn (18°) each step. This comes from ADR-0040's 9 to 25 link chain, not from the worm (15.05 turns with 1:15). The selector's interlock ([ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md)) must read a step's end on the column sprockets or on C1 and C2, which turn once a step. A handle lock or a folding crank must not assume a fixed handle angle.

### Confirmation

`drive-train-2d.scad` checks K-03, K-01, the wheel's rating and the lead angle. It has breaking runs on the worm ratio, the starting friction, the guides' friction and the handle speed. The mock-up of one column pair measures the handle force and the time (SC-03, SC-05).

## Pros and cons of the options

- **1:15, 135 mm:** no change, but 19.5 N, past the margin.
- **1:15, 156 mm:** keeps K-01 at 64.3 s. But it is the least crank that meets the margin, a larger crank still, and the wheel's 5 % margin does not cover sliding rollers.
- **1:16, 150 mm:** the wheel's rating covers the guides' uncertainty, and the margin holds. It costs 3 s of K-01.
- **1:16, 140 mm:** a smaller crank, but 17.6 N, past the margin.
- **1:17, 140 mm:** a smaller crank still, but K-01 70.4 s, past the target.
- **1:20:** the lowest force, but K-01 79 s.
- **A smaller margin:** ADR-0030's margin covers every estimate in the chain, and the guides add one more.

## More information

- [column-line.md](../02-design/column-line.md): the forces and their sensitivity to the guides.
- [drive-layout.md](../02-design/drive-layout.md), F5: the handle's place.
- Revisit:
  - when the handle's place is decided;
  - if the mock-up measures the backed mesh's loss low enough for 1:15.
- 2026-12-27: the handle's place is decided in [ADR-0045](0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md), which takes a 160 mm catalogue crank instead of 150 mm. The column step becomes 15.4 N; the 1:16 worm stands.
