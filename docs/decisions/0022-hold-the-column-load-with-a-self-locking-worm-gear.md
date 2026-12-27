---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Hold the column load with a self-locking worm gear

## Context and problem statement

When the user lets go of the handle in the middle of a column step, the unbalanced columns must not move, in either direction (function F4 of the [mechanism](../02-design/mechanism.md); [SC-06](../01-scenarios/README.md#scenarios), [R-24](../00-framing/risks.md#register), [D-12](../00-framing/scope.md#decisions)). The motion that is not selected is locked by the interlock of [ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md). The transfers move trays horizontally, so gravity does not drive them and the interlock is enough to hold them. The maintainer chose the worm gear on 2026-12-26, after the research on reverse-input locks below, accepting about twice the turns.

## Decision drivers

- Holds any load pattern in both directions when the handle is released
- Smooth, also when the load helps the motion (about half of the uneven column steps)
- Efficiency, which sets the turns and the time of [K-01](../00-framing/README.md#success-criteria) at the 20 N of [K-03](../00-framing/README.md#success-criteria)
- Bought from several suppliers in Europe ([AS-05](../00-framing/scope.md#assumptions)), replaceable on its own ([K-07](../00-framing/README.md#success-criteria))

## Considered options

- Self-locking worm gear in the column drive
- Reverse-input lock (irreversible lock) at the handle, before an efficient reduction
- Reverse-input lock plus a friction drag on its output
- Friction drag brake alone
- Load-pressure (Weston) brake
- Wrap-spring no-back
- Crank lock released by gripping the handle

## Decision outcome

Chosen option: "Self-locking worm gear in the column drive", because it holds both directions smoothly whatever the load does, with one standard part sold in Europe ([S-72](../00-framing/risks.md#sources), [S-73](../00-framing/risks.md#sources)). The transfers keep their own efficient ratio, not through the worm.

The reverse-input lock is efficient, but its maker states it is "not suitable" where the driven side runs ahead of the driving side ([S-70](../00-framing/risks.md#sources)): with uneven loads that happens in about half of the column steps, with repeated relocking shocks and wear. A friction drag that stops it running ahead costs about 1.7 times the turns, close to the worm. Its only maker in Europe is Ringspann; SUMA in China sells a part with the same size table ([S-71](../00-framing/risks.md#sources)).

### Consequences

- Good, because smooth and holding in both directions with one part
- Bad, because a self-locking worm has an efficiency of about 0.30 to 0.45 (guide values, [S-72](../00-framing/risks.md#sources)): the worst three column steps take about 32 to 48 turns at 20 N, and bringing the farthest tray forward about 43 to 59 s with the transfers and lever actions (time budget in the [mechanism](../02-design/mechanism.md#time-budget)); K-01 is raised accordingly ([D-13](../00-framing/scope.md#decisions)); with the ratios of [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md), 61.2 s and K-01 at 70 s
- Bad, because self-locking is not guaranteed under vibration and depends on the ratio ([S-73](../00-framing/risks.md#sources)); the mock-up checks it ([R-28](../00-framing/risks.md#register))
- Neutral, because the worm also gives the reduction the columns need

### Confirmation

The mock-up of one column pair runs SC-05 and SC-06 with uneven loads, in both directions, with a force gauge and a timer: the columns must not move when the handle is released mid-step, and the force must stay at 20 N.

## Pros and cons of the options

### Self-locking worm gear

- Good, because smooth, holds both ways, standard, sold in Europe
- Bad, because about twice the turns

### Reverse-input lock at the handle

- Good, because efficient (about 17 turns for the worst three steps)
- Bad, because unsuitable when the load drives, per its maker; one European maker

### Reverse-input lock plus friction drag

- Good, because the drag stops the load running ahead
- Bad, because about 1.7 times the turns, and two parts

### Friction drag brake alone

- Good, because simple
- Bad, because it must hold the worst imbalance, so the user also fights it in every step

### Load-pressure (Weston) brake

- Good, because smooth lowering, used in hand winches
- Bad, because it holds the load in one direction only; here the imbalance can act either way

### Wrap-spring no-back

- Good, because cheap and holds both ways
- Bad, because the parts found (roller blinds) give no torque rating

### Crank lock released by gripping

- Good, because simple
- Bad, because gripping fails the closed-fist test of [K-17](../00-framing/README.md#success-criteria)

## More information

Research on suppliers, 2026-12-26: Origin (Japan) locking clutches lock only 0.2 N·m; NTN and NSK seat-lifter clutches were found only as patents; no 3D-printable bidirectional lock was found. Review: [02-architecture-and-adr-0021-0022](../reviews/02-architecture-and-adr-0021-0022.md). Later: [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md) sets the worm at 1:15, module 2, and recalculates the time budget (61.2 s, K-01 70 s); [ADR-0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md) later sets it at 1:16, the lead angle and so the self-locking unchanged.

Amended by [ADR-0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) (2026-12-27): each side has its own self-locking worm, the two linked by a chain behind the back trays; no shaft crosses the cabinet. How each wheel turns its side's loops is proposed in drive-layout.md, not decided.
