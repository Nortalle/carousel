---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Drive each side with its own worm, the sides linked behind the trays

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It places the column drive's worms and the link between the cabinet's two sides. This is part 1 of step 2 of the mechanism's next steps ([mechanism.md](../02-design/mechanism.md#next-steps)). How a worm's wheel turns the four column loops of its side is not decided here. The leading proposal, couplers between facing strands, has open points of its own ([drive-layout.md](../02-design/drive-layout.md), sections 3 and 6).

It amends earlier decisions:

- **[ADR-0022](0022-hold-the-column-load-with-a-self-locking-worm-gear.md)** (decided by the maintainer): two self-locking worms, one per side, instead of one worm on a column sprocket shaft. Its choice of a self-locking worm stands.
- **[ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md):** the crank grows from 125 to 135 mm, as a provisional value (see Consequences).

The figures are in [drive-layout.md](../02-design/drive-layout.md) and the model [drive-layout-2d.scad](../../cad/assemblies/drive-layout-2d.scad).

## Context and problem statement

ADR-0030 sized the drive for one worm, a spur pair to the back column, a shaft across the cabinet and a link to the offset loops. None of these had a place in the models. Placed in the side view and the width stack, they meet two limits.

- **Nothing can cross the width in front of, under or over the trays.** The gaps there are exactly the 25 mm of [K-05](../00-framing/README.md#success-criteria) ([D-10](../00-framing/scope.md#decisions)); a moving part in them makes a pinch point with the trays. Behind the back trays the gap is 44 mm, 19 mm beyond K-05.
- **The A2 width stack has no spare width** ([ADR-0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md)). 3.75 mm more per strip takes [K-02](../00-framing/README.md#success-criteria) from 24.14 % to 23.69 % in the model's check, under its 24 % ([ADR-0029](0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md)), and the strip past the 84 mm of [D-16](../00-framing/scope.md#decisions).

Where do the worms go, and how is the column drive of one side tied to the other's, with no moving part in a closing gap and no extra width?

## Decision drivers

- [K-05](../00-framing/README.md#success-criteria): no moving part in a 25 mm closing gap
- [K-02](../00-framing/README.md#success-criteria): no extra width in the strips
- [K-03](../00-framing/README.md#success-criteria) with ADR-0030's margin: at most 17 N at the handle
- [K-01](../00-framing/README.md#success-criteria): at most 70 s for the farthest tray
- [K-12](../00-framing/README.md#success-criteria): the cost target
- [C-03](../00-framing/README.md#constraints), [C-04](../00-framing/README.md#constraints) and the maintainer's brief: catalogue parts or parts made in the fablab, standard parts, no special order
- Self-locking both ways ([ADR-0022](0022-hold-the-column-load-with-a-self-locking-worm-gear.md), [SC-06](../01-scenarios/README.md#scenarios))
- Tolerance of a carcass that is not machined: parts on the two sides are aligned only as well as the cabinet is built

## Considered options

- **S1** One worm, and a shaft across the cabinet in the top gap
- **S2** One worm per side, linked by a shaft across the cabinet behind the back trays, with a bevel pair at each end to the worm shafts
- **S3** One worm per side, each worm shaft along the depth in the strip's top band, linked by a chain across the cabinet behind the back trays, on a sprocket on each worm shaft
- **S4** One worm, and a bare shaft across the cabinet behind the back trays, with a sprocket at each end inside the strips, chained to the column drive of each side

## Decision outcome

Chosen: **S3**.

- **Worms:** each side has its own worm set, the same as ADR-0030's: PW2.0-1 worm and PWG2.0-15-1 wheel ([S-82](../00-framing/risks.md#sources)). Each must be rated for nearly the whole column torque, since a lopsided load can put almost all of it on one side: 9.24 N·m in the worst case, against 11.30 N·m.
- **Worm shafts:** along the depth, in the strip's top band, at y 801.7. They clear the column loops by 23.4 mm, the highest lug by 43.9 mm and the carcass top by 5 mm. Each wheel sits above the front column at (126.5, 774.2), on a shaft across the strip.
- **Cross chain:** an 05B chain ([S-97](../00-framing/risks.md#sources)) across the cabinet in the plane x 549, on a 9-tooth sprocket on each worm shaft. It passes 30.7 mm behind the back trays, 8.4 mm behind the top transfer's dogs and 4.7 mm in front of the back allowance.
- **Width:** the worm, the wheel and the cross chain's sprocket stand beside the column loops' layer in the top band, where the pins' layer is free. They stay clear of the transfer layer by 1.8 mm. The shaft plate is routed up to 2.5 mm deep for them, within half its 6 mm.
- **Crank:** 135 mm, provisional. With the stages proposed for the column line, K-03 needs it (next section).

### Consequences

- Good: nothing crosses the width in a closing gap, and the strips keep their width: K-02 stays at 24.14 %.
- Good: every part is a catalogue item: the S-82 worm set, 05B chain and sprockets, shafts and bearings. The shaft plate's tracks are routed on the fablab's router.
- Good: a chain across the cabinet takes the misalignment of a cabinet not built square.
- Good: each side holds its own load through its own self-locking worm (SC-06).
- Bad: two worm sets instead of one, and a cross chain with its sprockets and tensioner. The cost is not yet counted against K-12; the bill of materials of part 2 does it ([Q-04](../00-framing/scope.md#open-questions)).
- Bad: the two worms, the cross chain and the trays form a closed loop, since every tray rests on both sides. The sides must be timed at assembly. A timing error, or a cross chain's slack, makes the worms share the load unevenly and racks the trays. One tooth of the cross chain is 1/9 of a worm turn, about 1.2 mm of column travel, against 2 mm of fork play. The tolerance stack is an open point.
- Bad: if the cross chain breaks, each side still holds, but cranking on drives one side only and racks the trays. The handle lock and the user instructions must cover it.
- Bad: the crank is set on estimates for stages not yet decided. With the proposed column line (an 05B link chain at 0.97 and three couplers at 0.98 in the worst case) and the handle chain and cross chain (0.97 each), the column step needs:

  | Crank | Column step at the handle |
  | --- | --- |
  | 125 mm | 18.18 N |
  | 135 mm | 16.84 N, against 17 N |

  Both transfers need 13.22 N. K-01 is unchanged at 64.2 s, since the turns are the same. One more chain stage would take the step past 17 N. The hand's speed at the knob rises to 0.85 m/s at one turn a second. The crank is rechecked when the column line, the handle's place and its overhang into the next cabinet are decided.

### Confirmation

- `drive-layout-2d.scad` checks the worm, the wheel and the cross chain in the side view and across the width, with 11 breaking runs.
- `drive-train-2d.scad` checks K-03, K-01, self-locking and the wheel's rating with the new stages and the 135 mm crank.
- The mock-up of one column pair (ADR-0022's confirmation) runs one side's worm with uneven loads, SC-05 and SC-06, the force gauge at 20 N.

## Pros and cons of the options

- **S1:** one worm set, but its shaft would cross the 25 mm closing gap over the trays, which breaks K-05.
- **S2:** a bare shaft fits in the 19 mm behind the trays. But the two bevel pairs must mesh at both ends of a shaft about 420 mm long, across a cabinet whose sides are neither parallel nor flat to a tenth of a millimetre. They also sit in the strips' back top corners, where the top transfer's dogs reach x 536.3.
- **S3:** two worm sets and a cross chain, but no part in a closing gap, and the chain takes the carcass's misalignment.
- **S4:** one worm set and no bevel pair, since the sprockets turn on the shaft's own axis. But the shaft must pass 25 mm behind the trays, so its centre is at x 544 or more. A sprocket of the smallest 05B size (9 teeth, 15.3 mm over its chain) then reaches x 559.3, past the back allowance at 558. The same holds with 8 teeth (14.05 mm, to 558.05). Each side would also need a chain from that sprocket to its column drive, in the strip, past the back loop and the top transfer's dogs. S4 would come back if the back allowance were reduced by 2 mm or more.

## More information

- [drive-layout.md](../02-design/drive-layout.md): the map of the room, the findings, the proposed column line, the forces and the open points of part 2.
- Reviews: [02-openscad-modeling-drive-layout](../reviews/02-openscad-modeling-drive-layout.md), [02-architecture-and-adr-0039](../reviews/02-architecture-and-adr-0039.md), with the producer's corrections.
- Revisit if the column line cannot be built without width, if the mock-up shows the sides fighting, or if the back allowance can shrink (S4).

## Amendment

Amended by [ADR-0040](0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) (2026-12-27), which decides the column line:

- **Couplers:** they need a backing guide behind each strand to carry torque.
- **Feed:** the wheel moves from above C1 to above C3, and drives C3 through a 9 to 25 tooth link chain, so the two columns' weights meet in the couplers ahead of the worm.
- **Width:** the worm's axis moves to z 85.9, so the worm (z 71.4 to 100.4) clears the link chain over the wheel, which the model above did not check. The cross chain's sprocket is at z 70.6 to 101.2. Neither reaches the shaft plate.

Amended by [ADR-0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md) (2026-12-27): the worm becomes 1:16 (the PWG2.0-16-1 wheel), and the crank 150 mm, still provisional. The column step needs 16.5 N, the transfers 11.9 N, and K-01 is 67.3 s.

The worms, the worm shafts and the cross chain stand as decided here. The figures in the sections above are those of 2026-12-27, before ADR-0040.
