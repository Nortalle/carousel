---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Sequence the motions with a selector lever

## Context and problem statement

The mechanism of [ADR-0020](0020-use-counter-moving-columns-with-top-and-bottom-transfers.md) alternates two motions from one handle: the column step and the two transfers, each locked while the other moves (function F3 of the [mechanism](../02-design/mechanism.md)). With uneven loads, the worst column step lifts 294 N by 165 mm (49 J), which sets the gear ratio for the 20 N handle force of [K-03](../00-framing/README.md#success-criteria) ([SC-05](../01-scenarios/README.md#scenarios), [R-24](../00-framing/risks.md#register)). An automatic sequencer moves the columns during only part of each handle turn, with a force peak above the mean, so the turns multiply. On 2026-12-26 the maintainer accepted a longer time to bring a tray forward together with the recommended selector lever ([D-13](../00-framing/scope.md#decisions)). This replaces the budget of five steps of 2 s assumed in ADR-0020.

## Decision drivers

- At most 20 N at the handle in the worst uneven case (K-03), and 22.2 N for accessibility ([K-18](../00-framing/README.md#success-criteria))
- The time to bring any tray forward ([K-01](../00-framing/README.md#success-criteria), as raised by D-13)
- Usable with one hand and a closed fist ([K-17](../00-framing/README.md#success-criteria))
- Both directions ([D-12](../00-framing/scope.md#decisions)); each motion locked while the other moves
- Standard, repairable parts ([C-04](../00-framing/README.md#constraints))

## Considered options

- Selector lever: one handle, a lever choosing "columns" or "transfers" through a dog clutch, with an interlock
- Two Geneva drives on one input shaft, half a turn apart
- Cams with dwells
- Gears with missing teeth and locking arcs
- Two handles, one for the columns and one for the transfers, interlocked

## Decision outcome

Chosen option: "Selector lever", because, with manual sequencing, it needs the fewest turns at 20 N: for the worst three column steps about 17 turns with an efficient drive and 32 to 48 with the worm gear of [ADR-0022](0022-hold-the-column-load-with-a-self-locking-worm-gear.md), against 72 to 349 for Geneva drives and 34 to 72 for an ideal two-phase sequencer, the lower bound of any automatic one; with one handle instead of two (estimates in the [mechanism](../02-design/mechanism.md#f3-and-f4-together-how-many-turns-of-the-handle)). The interlock lets the lever move only when the running motion has reached its end, and locks the motion that is not selected.

### Consequences

- Good, because the fewest turns, and each motion can have its own ratio (the transfers need little force)
- Good, because the interlock gives a rest position at the end of each motion, which the spike asked for
- Bad, because a cycle takes two actions, and the user must learn the sequence (columns, then transfers)
- Bad, because the lever, the dog clutch and the interlock must be designed to work with a closed fist
- Bad, because with the worm gear the time to bring the farthest tray forward is about 43–59 s turning the shorter way, and up to about 70–100 s the longer way (61.2 s and 102 s with the ratios of [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md)) ([time budget](../02-design/mechanism.md#time-budget), [R-27](../00-framing/risks.md#register)); the user needs to know the shorter way, so a tray-position indicator is a design item
- Neutral, because holding the running motion when the user lets go mid-step is decided by ADR-0022

### Confirmation

Step 2 models the lever, clutch and interlock; SC-02 to SC-06 and SC-47 check them on the prototype, and the mock-up checks that users follow the sequence; if they cannot, this record is reopened.

## Pros and cons of the options

### Selector lever

- Good, because 14–36 turns for three worst steps, depending on efficiency
- Bad, because two actions per cycle

### Geneva drives

- Good, because automatic, and the locking arc holds each motion at rest
- Bad, because 72–349 turns at 20 N, depending on slots and efficiency

### Two interlocked handles

- Good, because as few turns as the lever, no clutch
- Bad, because two handles to place within reach (K-16) and to interlock

### Cams with dwells

- Good, because automatic, any timing
- Bad, because two to four times the turns of the lever

### Gears with missing teeth

- Good, because simple to cut
- Bad, because shock at engagement, and as many turns as the Geneva drives

## More information

Figures from the [mechanism](../02-design/mechanism.md) and its [review](../reviews/02-architecture-and-adr-mechanism.md).
