---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Select the motion with two clutches a side and pin the idle parts

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It refines the selector of [ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md), a maintainer decision: the lever still chooses "columns" or "transfers" and moves only at the end of a motion. It says how.

## Context and problem statement

The transfer line ([ADR-0043](0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)) takes the drive from two spurs on each top shaft, beside the worm. The selector must:

- couple the top shaft to the worm or to the spurs;
- hold the part that is not driven;
- let the lever move only at a motion's end.

Two facts constrain it:

- a column step is 16.05 handle turns, not a whole number ([ADR-0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md));
- a self-locking worm stops the wheel driving it, but not the top shaft dragging it round inside its bore (first review, F4).

## Decision drivers

- No free state: some part holds the columns and the transfers at every point of the lever's stroke ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)).
- The lever's end-of-motion interlock, for both motions.
- No state in which the lever and the handle each wait for the other.
- Both sides change together; catalogue or fablab parts only.

## Considered options

1. **Two dog clutches on each top shaft (worm or front spur; back spur or nothing) on one shift rod, with pins and a blade that hold the parts not coupled.**
2. One clutch on side A only, the transfers taken from a second cross chain.
3. A clutch on a bottom shaft that the handle drives.

## Decision outcome

Chosen: **1.**

- **Sleeves:** pairs of catalogue jaw hubs joined back to back, drilled in the fablab, on feather keys.
- **What holds what:** in "columns" a pin enters each spur's single hole. In "transfers" a blade enters a tooth space of the worm's locking gear, a catalogue 24-tooth gear beside its jaw hub. Each pin or blade enters before its sleeve leaves. The columns move at most 0.43 mm while the blade finds a space.
- **End of a transfer stroke:** the spurs turn 4 whole turns a stroke, so each spur's hole meets its pin only at a stroke's end.
- **End of a column step:** C1 turns once a step. A single notch on C1's sprocket, read by a feeler, frees the lever only there.
- **No deadlock:** a spring between the push-pull cable and each shift rod lets the jaws and pins drop in as the handle is turned a little. The lever rests in its new position at once and never waits on the handle. A flag on each strip shows its rod home, and the user turns the handle until both flags show.
- **The worm's thrust:** its 670 N go to its fixed housing through a thrust ball bearing at each end; plain washers would add 1.6 to 4.2 N to every column step. The top shaft turns in radial bearings in the worm's bore, with no collar loaded.

Details: [transfer-line.md](../02-design/transfer-line.md) §5 and §6.

### Consequences

- **Good:** nothing is ever free; a tray pushed by hand cannot drive its forks in "columns".
- **Good:** both motions' ends are read mechanically: the spurs' single holes and C1's notch.
- **Good:** the selector stays beside the parts it couples, on each side.
- **Bad:** per side, two sleeves, two pins, a blade, a locking gear and the flags, plus a cable to side B behind the back trays. A slack cable shows only as a flag that does not come up.
- **Bad:** the jaws engage without the spider, with backlash to measure. The user may have to nudge the handle to finish a shift (K-01 counts 1.2 s).
- **Bad:** in "transfers", the worm's bearings drag about 0.8 N at the handle; the thrust bearings add about 0.1 N to a column step (estimates).

### Confirmation

[transfer-line-2d.scad](../../cad/assemblies/transfer-line-2d.scad) checks the blade's travel and the spurs' whole turns. The mock-up checks:

- the shift's feel (K-17);
- that both sides change together;
- that C1's feeler frees the lever only at a step's end.

## Pros and cons of the options

- **1, two clutches a side:** each side is complete, but with more parts.
- **2, one clutch on side A:** one clutch, but the worm, the cross chain and a take-off do not fit on one shaft without a sleeve over it, and the wheel blocks a parallel shaft.
- **3, a bottom shaft:** a short handle chain, but two chains rising side by side, about 1.5 mm apart.

## More information

- Sources: [S-101](../00-framing/risks.md#sources) (jaw hubs, gears).
- Open: the lever's place and force, the cables' routing, C1's feeler (transfer-line.md §10).
