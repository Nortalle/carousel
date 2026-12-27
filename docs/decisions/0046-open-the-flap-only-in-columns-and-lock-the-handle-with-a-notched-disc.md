---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Open the flap only in "columns" and lock the handle with a notched disc

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It refines the latch of [ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md), a maintainer decision. ADR-0023 has the latch enter "a notch of the handle wheel" and lock "only at a rest position of the selected motion". Here:

- the flap opens only with the lever in "columns", so the transfers are held by the spurs' pins, at a stroke's end;
- the latch enters any of 24 notches, so the columns are held within one notch, wherever the handle rests.

## Context and problem statement

The flap moves a latch that stops the handle while the cabinet is open. A column step is 16.05 handle turns and a transfer stroke 4, so the handle rests at a different angle after each step. A single rest notch would need the handle at that angle before the flap opens, and a latch that turns the shaft to its notch would move the forks or drive the column line.

In "transfers", a lock on the handle would hold the forks through two chains, the jaws and the trains, whose backlash adds up to 0.4 to 1.3 mm ([R-44](../00-framing/risks.md#register)). In "columns" the spurs' pins hold the transfer lines directly ([ADR-0044](0044-select-the-motion-with-two-clutches-a-side-and-pin-the-idle-parts.md)).

## Decision drivers

- [SC-51](../01-scenarios/README.md#scenarios): nothing moves while the cabinet is open.
- The forks' 2 mm play: whatever moves stays within a quarter of it.
- A latch that the flap moves by hand, without driving the line.

## Considered options

1. **The flap opens only in "columns"; a spring pawl drops into one of 24 radial notches of a disc on the handle shaft.**
2. The flap opens in either motion; a pawl into 64 notches (a 64-tooth gear).
3. One rest notch per motion, read at the end of each step.
4. A friction brake on the handle shaft, applied by the flap.

## Decision outcome

Chosen: **1.**

- **Interlock:** the flap's catch needs both shift rods home in "columns" (side B's through a second push-pull cable), as well as the crank parked ([ADR-0045](0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md)). Since the lever leaves "transfers" only at a stroke's end, the forks then stand at a stroke's end, held by the spurs' pins.
- **The disc:** 66 mm across, with radial notches, routed from the plate's 6 mm aluminium and keyed to the handle shaft, between the front and the handle chain.
- **The pawl:** while it finds a notch, the columns move at most 0.43 mm, within a quarter of the fork play. The self-locking worms hold the columns against their load. The pawl only stops a user from turning them by the crank.

- **Coupling:** the two parts are one decision. Opening only in "columns" is what lets a coarse 24-notch pawl suffice: the pawl holds the columns, which the worms already hold, and never the forks.
- **A jam mid-stroke:** the flap stays shut; the user turns the handle back to the stroke's start, also a stroke's end, and returns the lever to "columns".

Details: [transfer-line.md](../02-design/transfer-line.md) §7.

### Consequences

- **Good:** the cabinet opens at any handle angle in "columns", and the pawl drives nothing: it drops in as the handle moves.
- **Good:** the forks are held by pins at the spurs, not through the whole handle path.
- **Good:** radial notches with a flat pawl; no gear to buy.
- **Bad:** the cabinet cannot be opened in "transfers": a user who stops mid-way must finish or reverse the stroke and move the lever back first.
- **Bad:** a second cable from side B's rod to the catch.
- **Bad:** "nothing moves" becomes "moves less than a quarter of the fork play": up to one notch, 0.43 mm at the columns.

### Confirmation

[transfer-line-2d.scad](../../cad/assemblies/transfer-line-2d.scad) checks the travel within a notch and the disc's room. The mock-up checks SC-51 with a tray pushed by hand, and that the flap stays shut in "transfers".

## Pros and cons of the options

- **1, "columns" only, 24 notches:** every part held near its source, but the flap waits for the lever.
- **2, either motion, 64 notches:** opens at any time, but in "transfers" the forks are held only through the trains' backlash.
- **3, one rest notch:** nothing moves at all, but the flap cannot open mid-motion, and the step's fraction moves the notch.
- **4, friction brake:** holds at any angle, with no play, but its hold depends on wear and grease, and it can be overcome by force on the crank.

## More information

- Revisit if the mock-up shows the backlash between the spurs' pins and the forks over half the fork play.
