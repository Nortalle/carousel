# Drive layout: where the drive fits in the side strips

Study for step 2 of the mechanism's next steps ([mechanism.md](mechanism.md#next-steps)):
place the drive in the models before the next parts slice, because the
shaft plate's holes depend on it. It records three things:

- what the side view and the width stack leave for the drive;
- the part that is decided, [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md): one worm per side, the sides linked behind the trays;
- the leading proposal for the rest, with its open points: the column line, the transfer line and the handle.

The column line proposed here (F2, F3) was then studied in [column-line.md](column-line.md) and
decided, with changes, in [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md). Those sections keep the proposal as it
stood, each with a note; the figures elsewhere follow the current model.

Model: [drive-layout-2d.scad](../../cad/assemblies/drive-layout-2d.scad), side view of one strip at rest, 30 checks, 14 breaking runs (with the column line of ADR-0040).
The forces are in [drive-train-2d.scad](../../cad/assemblies/drive-train-2d.scad). The figures below come from those two models
with the parameters of [parameters.scad](../../cad/lib/parameters.scad). Lengths are in mm:

- x is the depth from the front's outer face;
- y is the height above the floor;
- z is the width from the tray's side wall (the A2 stack of [ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md)).

The figure is the model's render, into `build/drive-layout-2d.png` (never
committed), with the command in the model's header.

## 1. What must be driven

- **The columns (F1):** four column loops per side, eight in all: on each side the front and back loops of lug 0 and of lug 1 ([ADR-0026](../decisions/0026-step-the-columns-with-two-offset-loops-per-side.md)). They must move together, through a self-locking worm ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md)).
- **The transfers (F2):** the bottom and top transfer loop of each side, four in all, through a 1:2 stage ([ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)).
- **The handle and the selector (F3):** one handle; the selector lever chooses the motion ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md)); a lock while the cabinet is open ([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)).

[ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md) sized the ratios assuming one worm, a spur pair to the back column, a
shaft across the cabinet and a link to the offset loops. None of these had a
place in the models.

## 2. The room: a map of the side view

The regions below are in the side view of one strip. A region is free in
the layers named; the other layers carry what the last column lists.

| Region | Extent | Free in | Taken by |
| --- | --- | --- | --- |
| Top band | y from 764 (the column loops' tops) to 822 (the top) | Every layer, the lugs being lower (highest lug 743.3) | The top transfer loop, x 153.7 to 512, and its dogs, which sweep 44.55 mm round its end sprockets (x 129.7 to 536.3), in the transfer layer |
| Bottom band | y from 138 (the bottom) to 180.5 (the column loops' bottoms) | The column and pins layers | The bottom transfer loop and its dogs, in the transfer layer |
| Front corridor | x 106 to 147, between the strands of the front loops at 100 and 152.9 | The column layer, from bottom to top | The lug paths in the pins and transfer layers (lug 0 to x 120.4) |
| Back corridor | x 413 to 454, between the strands of the back loops at 407.1 and 460 | The column layer | Likewise |
| Middle | x 212 to 348 | The column layer | Lug paths in the other layers |
| Back region | x 519 to 558 | Every layer behind x 536.3 | The top transfer's dogs to x 536.3, in the transfer layer |

Across the width, the closing gaps of [K-05](../00-framing/README.md#success-criteria) ([D-10](../00-framing/scope.md#decisions)) are 25 mm in front of, under
and over the trays (30.65 over the top, with the tilt allowance). Behind the
back trays the gap is 44 mm: 19 mm more than K-05.

The model does not yet draw the fixed parts that cross the column layer:

- the transfer loops' axles;
- the top lug rail's standoffs;
- the shaft supports.

These are for the shaft plate's slice.

## 3. Findings

### F1. No shaft can cross the width (decided, ADR-0039)

A shaft or sprocket across the cabinet's width would have to pass in front
of, under, over or behind the trays.

- **In front, under and over:** the gap is exactly the 25 mm of K-05. A moving part there makes a pinch point with the trays.
- **Behind:** the 19 mm beyond K-05 takes a bare shaft but no sprocket. A shaft behind the trays has its centre at x 544 or more, and the smallest 05B sprocket on it would reach x 559.3, past the back allowance at 558.

So **each side drives its column loops through its own worm**:

- **Worm shafts:** along the depth in the strip's top band, at y 801.7.
- **Wheels:** above the middle coupler C3, at (280, 773.2) with the 16-tooth wheel of [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md) ([ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md); above the front column, at (126.5, 774.2), before it).
- **Cross chain:** an 05B chain ([S-97](../00-framing/risks.md#sources)) across the cabinet, behind the back trays in the plane x 549, on a 9-tooth sprocket on each worm shaft. It passes 30.7 mm behind the trays, 8.4 mm behind the top transfer's dogs and 4.7 mm in front of the back allowance.

In the side view the worm stands over the top transfer loop. The width
keeps them apart: the worm (z 71.4 to 100.4) stays 2 mm clear of the
transfer layer and its dogs. The cross chain's sprocket (z 70.6 to 101.2)
stands behind the dogs' sweep. ADR-0040 moved both 2.6 mm toward the tray,
so that the worm clears the link chain over the wheel; neither now reaches
the shaft plate.

Each worm must still be rated for nearly the whole column torque, since a
lopsided load can put almost all of it on one side. That doubles the worm
sets ([K-12](../00-framing/README.md#success-criteria), [Q-04](../00-framing/scope.md#open-questions)).

### F2. Couplers between facing strands (proposal)

> Decided with changes in [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) ([column-line.md](column-line.md)): a backing guide
> behind each strand at each mesh, the wheel driving C3, C3 with 36 teeth,
> and each coupler set at the height where it meets the rollers of both
> strands (column-line.md, G4). The lugs stay as ADR-0026 set them.

The four column loops of a side all turn the same way (clockwise in the side
view). Facing strands of two loops therefore move in opposite directions. A
sprocket meshing both strands of such a pair turns them together. We call it
a coupler.

| Coupler | Between | x | Strand gap | 08B plate wheel, pitch diameter | Each strand pushed |
| --- | --- | --- | --- | --- | --- |
| C1 | Lug 0 front loop's back strand, lug 1 front loop's front strand | 126.5 | 52.93 | 13 teeth, 53.07 | 0.07 |
| C3 | Lug 1 front loop's back strand, lug 0 back loop's front strand | 280 | 148.0 | 37 teeth, 149.75 | 0.88 |
| C2 | Lug 0 back loop's back strand, lug 1 back loop's front strand | 433.5 | 52.93 | 13 teeth, 53.07 | 0.07 |

What the model shows:

- **Room:** the couplers sit in the column loops' own layer, with no extra width, on the straight strands (y 650, 470 and 650, against a straight run of 248.7 to 695.6). They stand at least 15.9 mm from any column sprocket.
- **Turns:** C1 has the column sprockets' 13 teeth, so one wheel turn is one step, as drive-train-2d counts it.

What it does not show, so the couplers stay a proposal:

1. **Carrying torque.** A coupler meets each strand tangentially and barely wraps it (C1 and C2 push only 0.07 mm). Under torque the teeth push the strand away; a strand under its own tension resists far less than that. The coupler would then jump teeth. It needs a guide behind each strand at the mesh, inside the loop, or idlers that wrap the strand round the coupler. Neither is drawn or sized. C1 would carry the whole torque of a side.
2. **Phase.** A coupler must meet the rollers of both strands at once. With the loops' own phases, C1 and C2 are 0.10 mm out and C3 is 2.05 mm out; moving C3 about 1.03 mm along the depth puts it in phase (model review). Chain wear makes the phase drift.
3. **The K2 attachments.** The pins stand on brackets on K2 attachments, one on every outer link ([ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md), [S-78](../00-framing/risks.md#sources)). Their face lies 8.9 mm off the strand.
   - **Facing a coupler:** they pass it only if the coupler is a plate wheel with no hub between the chain's outer plates. They would also stand 17.6 mm from C1's axis, against the link chain's envelope of 15.3 mm.
   - **Facing inside the loop:** they stand 17.6 mm from each column sprocket's axis, which limits those sprockets' hubs.
   - Which way they face is for the pin-bracket slice, which this proposal constrains.
4. **C3** has no exact catalogue size: 37 teeth push each strand 0.88 mm out of line.

### F3. The link chain from the wheel to C1 (proposal)

> Replaced by [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md): the link chain runs from the wheel, above C3,
> down the middle to a 25-tooth sprocket on C3; the width stack is that of
> column-line.md, G6. The text below is the proposal as it stood.

An 05B link chain on 9-tooth sprockets ([S-97](../00-framing/risks.md#sources)) runs from the wheel's shaft down
the front corridor to C1, 5.2 mm clear of the front loops' plates.

**Pull.** It carries the whole column torque in the worst case: 790 N. That
is 18 % of the 4.4 kN minimum tensile strength of an 05B-1 chain, which the
iwis page gives. One RS catalogue table gives 3.5 kN, a factor of 4.4
([R-37](../00-framing/risks.md#register)).

**Width.** Every part beside C1 must fit the width stack without widening the strip.

| Part | z from the tray | Layer |
| --- | --- | --- |
| Worm | 74 to 103 | Pins (free in the top band) to the shaft plate |
| Wheel | 83.5 to 93.5 | Column, top band only |
| C1 | 86.3 to 93.5 | Column, roller plane at 89.9 |
| Link chain | 94.5 to 103.1 | Column, then 0.8 mm into the shaft plate |
| Shaft plate | from 102.3 | |

- **Clips to the carcass side:** the column chains' connecting links put their clips on the carcass side, so the rollers run 8.5 mm from the layer's tray edge (17.0 mm over the pins, [S-74](../00-framing/risks.md#sources)).
- **On C1's carcass side:** the link chain goes there because the lugs sweep the pins' layer in the corridor. It needs a track 1.8 mm deep in the shaft plate.
- **Riveted:** the link chain is closed by riveting, since a connecting link is wider than the 8.6 mm of the riveted chain.
- **One hub each:** the link sprocket is fixed to C1, and the wheel to the top link sprocket, each pair on one hub with a 1 mm spacer.

Open points of this proposal:

- **Bore:** catalogue 05B sprockets of 9 teeth have small bores and hubs. A 10 mm shaft with a key at 9.24 N·m needs checking against a catalogue.
- **Cantilevered shaft:** C1's shaft is a cantilever from the shaft plate under the link chain's pull.
- **Holding path:** the link chain lies in the holding path of SC-06. If it breaks, that side's loops are held only through the trays and the cross chain.

**Rejected: a layer of its own.** A layer for the link chain widens each
strip by 3.75 mm, to 87.05 mm, past the 84 mm of [D-16](../00-framing/scope.md#decisions).
That brings K-02 from 24.14 % to 23.69 % in the model's check, under its 24 %
([ADR-0029](../decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md)).

### F4. The transfer line (direction for part 2)

> Decided in [ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)
> after the study [transfer-line.md](transfer-line.md): each loop driven at
> its back end sprocket through a gear train inside it, a bevel pair at the
> top, a drop shaft with miters at the back and a crossed helical pair at the
> bottom. The middle sprocket below was rejected: it meshes the strands at a
> tangent, unbacked.

A middle sprocket inside each transfer loop, meshing both of its strands
from inside, can drive the loop. The dogs face outwards, so the inside is
free, and the sprocket has the end sprockets' 10 teeth. The model review
found that such a sprocket must also be set in phase with the rollers (about
1.07 mm along the depth).

How it takes the drive from the handle is open. The first sketch was a
screw-gear pair at the bottom and a bevel pair at the top, with shafts along
the depth and a chain between them in the back region. Both met a fixed
part:

- the top transfer shaft ran through the top loop's back axle;
- the chain's top sprocket ran into the worm shaft.

The model therefore no longer draws them. The transfer stages' estimate
(0.76: bearings and clutch, a handle chain, a screw-gear pair, a cross
chain) stays in `transfer_efficiency` until part 2.

### F5. The handle (direction for part 2)

> Decided in [ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md)
> ([transfer-line.md](transfer-line.md), section 7): low on the front of
> side A, a 160 mm folding crank on an indexing hub that parks pointing down
> and releases the flap's catch; the flap's interlock and the lock in
> [ADR-0046](../decisions/0046-open-the-flap-only-in-columns-and-lock-the-handle-with-a-notched-disc.md).

The handle's place is open, with three facts known:

- **K-16 and the plinth:** with a 150 mm crank ([ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md); 135 mm before), the handle axis must stand at 530 mm or more above the floor for K-16's 380 mm (515 mm at 135 mm). The plinth varies from 100 to 150 mm (AS-07), so the axis must be placed from the floor, not from the carcass.
- **The flap:** the top place's flap ([ADR-0024](../decisions/0024-open-the-top-place-with-a-transparent-drop-down-flap.md)) opens forwards from about 658 mm (with a 120 mm plinth). A crank in front of the cabinet's face must stay clear of it, or be locked while it is open; with the 150 mm crank of [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md) and its axis at 530 mm, it reaches 680 mm, 22 mm into the flap's opening (139 mm or less would clear it) ([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)).
- **The overhang:** a crank whose axis lies in the strip, about 38 mm from the cabinet's outer side, sweeps about 112 mm in front of the next cabinet with a 150 mm crank (97 mm at 135 mm). A folding or removable crank, a handle moved inwards, or a unit at the end of a run are the answers to weigh.

## 4. Forces: K-03 and K-01

> These are the figures of ADR-0039. With the column line of ADR-0040, its
> worst lug shares, and the 1:16 worm and 150 mm crank of ADR-0041, the
> column step needs 16.5 N and K-01 is 67.3 s ([column-line.md](column-line.md), section 3).

The estimates of the stages:

- **Column line, as proposed:** the link chain (0.97), then 0.98 for each coupler (two chain meshes). The worst loop, the back column's back lug, is reached through three couplers: 0.97 × 0.98³ = 0.913, against ADR-0030's 0.93.
- **Handle side:** bearings and dog clutch (0.95), a handle chain (0.97), then the cross chain to the far side's worm (0.97), which may carry nearly all the load.
- **Transfers:** 0.76 (F4), against 0.85.

| Value | HEAD before this study | Crank 125 mm | Crank 135 mm |
| --- | --- | --- | --- |
| Column step at the handle | 16.77 N | 18.18 N | **16.84 N** |
| Both transfers at the handle | 12.76 N | 14.27 N | **13.22 N** |
| Worm wheel torque | 9.06 N·m | 9.24 N·m | 9.24 N·m |
| Farthest tray (K-01) | 64.2 s | 64.2 s | 64.2 s |

At 125 mm the column step exceeds the 17 N of ADR-0030's margin. A 135 mm
crank brings it back to 16.84 N, with the same turns and so the same time.
Other ways were rejected:

- a 1:16 worm, wrongly taken here for a ratio outside the catalogue: S-82 lists the 16-tooth wheel, which [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md) later chose;
- a 1:20 worm takes K-01 to 79 s.

The margin is 1 %; one more chain stage would take the step past 17 N.
ADR-0039 sets 135 mm as provisional, to recheck once the column line and the
handle are decided.

## 5. Options and recommendation

| Question | Options | Recommended |
| --- | --- | --- |
| Link the two sides | S1: one worm and a shaft across the top gap; S2: one worm per side, a cross shaft behind the trays with two bevel pairs; S3: one worm per side, a cross chain behind the trays; S4: one worm, a bare cross shaft behind the trays with sprockets in the strips | **S3, decided in ADR-0039.** S1 breaks K-05; S2 needs gear pairs aligned across a carcass that is not machined; S4's sprockets pass the back allowance |
| Link the four loops of a side | Couplers between facing strands; gears between sprocket shafts on the carcass side; a second chain over all the loops' shafts | **Couplers**, each strand held by a backing guide, decided in ADR-0040 (F2, column-line.md). The other two need width the stack does not have |
| Bring the wheel's torque to the couplers | A link chain on C1's tray side; in a layer of its own; on C1's carcass side, in a track in the shaft plate | **A link chain on the carcass side of C3**, decided in ADR-0040 (F3 proposed C1). The tray side meets the lugs; a layer of its own breaks K-02 |

## 6. Open points

Before the shaft plate's slice, a coupler study, now done in [column-line.md](column-line.md) ([ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md)):

1. How a coupler carries torque without jumping: guides behind the strands or wrapping idlers, their friction, and K-03 again.
2. The couplers' phase with the rollers, and its drift with wear.
3. Which way the K2 attachments face, the couplers as hubless plate wheels, and the column sprockets' hubs.
4. The 9-tooth link sprocket's bore and key, and C1's cantilevered shaft.

Then part 2 of the drive layout, now in [transfer-line.md](transfer-line.md) (points 5 to 7 decided in ADR-0043 to ADR-0046; 8 and 9 carried there as open points):

5. The transfer line (F4), clear of the transfer loops' axles and the worm shaft.
6. The selector's clutches, its interlock (ADR-0021) and the handle lock (ADR-0023).
7. The handle's place and the crank's overhang (F5); the crank's radius rechecked.
8. Tensioners for the link and cross chains; the timing of the two sides at assembly, and its tolerance stack against the 2 mm fork play.
9. The cost of the second worm set and the chains against K-12 (Q-04).

## 7. Checks

The model checks:

- each coupler's mesh against its strand gap, its place on the straight strands, its clearance from the sprockets and, since ADR-0040, its phase with the rollers;
- the backing guides within the chain and the loop (ADR-0040);
- the worm and wheel against the loops, the lugs and the carcass top;
- the link chain in the middle region, its pull, and the worm over it (ADR-0040);
- the cross chain against the back loop, the top transfer's dogs, K-05 and the back allowance;
- the width of the parts beside C3 and the wheel, the shaft plate's tracks, and the worm against the transfer layer.

Its 14 breaking runs each stop with an error.
