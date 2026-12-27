---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Put the handle low on side A, with a 160 mm indexed crank

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It changes the crank of [ADR-0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md) from a provisional 150 mm to 160 mm, the length of a catalogue folding crank.

## Context and problem statement

The handle must lie within [K-16](../00-framing/README.md#success-criteria) (380 to 1200 mm from the floor, on every point of its path) for plinths of 100 to 150 mm ([AS-07](../00-framing/scope.md#assumptions)), drive the top shafts, and leave the flap ([ADR-0024](0024-open-the-top-place-with-a-transparent-drop-down-flap.md)) free to open. The handle rests wherever a motion ends, and a column step is not a whole number of turns.

## Decision drivers

- K-16 and K-03 (17 N with ADR-0030's margin); K-17 (one hand, a closed fist) for parking.
- The flap opens only past a parked crank; nothing stands out when idle.
- Catalogue parts: no special-order crank.

## Considered options

1. **Side A, low on the front strip, axis at z 66, a chain up the front region; a Ganter GN 471.3-160 folding crank on a 24-position indexing hub, which releases the flap's catch when parked down.**
2. On the top shaft's end.
3. A 125 mm crank under the flap.
4. A removable crank.
5. A crank on the cabinet's side panel.
6. The same as 1, with the axis further in, towards the trays.

## Decision outcome

Chosen: **1.**

- **Height:** the axis stands at 380 + 160 + 15 mm above the floor at the lowest plinth: the grip's 13 mm radius plus 2 mm. K-16 holds on the grip's surface, 382 to 778 mm.
- **Crank:** the GN 471.3 hub, Ø 35, is bored 17 mm and has no plunger option, and no room for one. The crank idles on a bush on the handle shaft. A GN 617 plunger (5 mm pin, M10 body) is screwed into the arm 27 mm from the axis. Its pin enters one of 24 holes of an index disc, routed from the plate's aluminium, keyed to the shaft behind the arm, 25 mm in front of the front.
- **Parking:** the user pulls the plunger, swings the arm down and lets go; the shaft does not turn. A cam on the hub lifts the flap's catch only when the arm is down.
- **Handle chain:** tensioned by the handle shaft's slotted bracket. Its slack is lost motion at the handle only, upstream of both lines.

Details: [transfer-line.md](../02-design/transfer-line.md) §7.

### Consequences

- **Good:** within K-16 for every plinth; column step 15.4 N, transfers 14.8 N.
- **Good:** the flap cannot hit a crank left out, since it cannot open until the crank is parked.
- **Bad:** while cranking, the grip sweeps up to 113 mm beyond the cabinet's side, over the next cabinet's front, whose pulls must stay clear ([AS-08](../00-framing/scope.md#assumptions), [R-41](../00-framing/risks.md#register)).
- **Bad:** a handle chain, an index disc, a cam and the catch's rod; the arm stands 7 mm further out than the crank alone (AS-08: 32 to 140 mm in front).
- **Bad:** one more action per opening: parking the crank. A crank left out between openings stands in AS-08's sweep.
- **Bad:** a pull knob needs a hook or pinch grip, which [K-17](../00-framing/README.md#success-criteria)'s closed fist does not give. A lever-operated plunger, or an arm pushed in to release, is open (transfer-line.md §10, point 3).

### Confirmation

[transfer-line-2d.scad](../../cad/assemblies/transfer-line-2d.scad) checks K-16 at both plinths (SC-45, automated), the parked crank beside the flap, and the handle chain's room. The mock-up checks parking and the catch.

## Pros and cons of the options

- **1, low on side A:** within K-16 and K-03, but it overhangs and needs a chain.
- **2, top shaft's end:** no chain, but the crank sweeps through the worktop.
- **3, 125 mm under the flap:** no chain to the top, but 19.8 N for a column step.
- **4, removable:** nothing stands out, but a loose part, and the lock needs a second sensor.
- **5, side panel:** nothing in front, but it faces the next cabinet in a run.
- **6, axis further in:** less overhang, but parked, the crank would stand in front of the flap; z 66 keeps 8.9 mm beside it.

## More information

- Sources: [S-102](../00-framing/risks.md#sources) (GN 471.3: 100, 125 and 160 mm, bore 17; GN 617 plungers).
- Revisit if a seated user finds the low handle hard to turn (SC-45 is geometric only).
