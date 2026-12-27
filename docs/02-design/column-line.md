# Column line: how each worm wheel turns its side's four column loops

Study for the coupler study listed in [drive-layout.md](drive-layout.md#6-open-points), points 1 to 4,
before the shaft plate's slice. [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) placed one self-locking worm per
side and left open how its wheel turns the side's four column loops. This
study answers that. It records the decision in
[ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md), and the worm ratio and crank it needs in
[ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md).

Models:

- [drive-layout-2d.scad](../../cad/assemblies/drive-layout-2d.scad): 30 checks, 14 breaking runs;
- [drive-train-2d.scad](../../cad/assemblies/drive-train-2d.scad): the forces and the time.

The figures below come from those models with the parameters of
[parameters.scad](../../cad/lib/parameters.scad). Lengths are in mm, with the axes of
[drive-layout.md](drive-layout.md):

- x is the depth;
- y is the height;
- z is the width from the tray's side wall.

The figure is the model's render, into `build/drive-layout-2d.png`.

## 1. The question

The four column loops of a side all turn the same way, so facing strands of
two loops move in opposite directions. A sprocket between two such strands, a
coupler, turns both. [drive-layout.md](drive-layout.md#f2-couplers-between-facing-strands-proposal) proposed three couplers:

- C1 in the front column;
- C3 between the columns;
- C2 in the back column.

It also proposed an 05B link chain from the wheel to C1. It left four points
open:

- how a coupler carries torque without jumping;
- the couplers' phase with the rollers;
- the K2 attachments;
- the link sprocket's bore.

The drive must also meet three requirements:

- **[K-03](../00-framing/README.md#success-criteria):** at most 17 N at the handle, with the margin of [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md).
- **[K-02](../00-framing/README.md#success-criteria):** no extra width.
- **Self-locking:** the worm stays self-locking ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md), [SC-06](../01-scenarios/README.md#scenarios)).

## 2. Findings

### G1. A coupler needs a backing guide behind each strand

A coupler meets each straight strand at a tangent. It engages about one
roller at a time and wraps nothing. Under load its tooth pushes the strand
away from it, with a force of about k times the force it drives.

- **The estimate of k:** k = 0.5. The ISO 606 seating angles give a pressure angle of about 10 to 20° at the tangent for 13 teeth, up to about 34° as the tooth turns away.
- **Why it would jump:** the strand's own tension resists sideways force only through the strand's slight bend. The coupler would jump teeth at a fraction of the load.

So each mesh has a **backing guide**: a strip inside the loop, behind the
strand at the mesh, on which the rollers roll.

- **Size:** 6 mm wide, between the inner plates (7.75 mm apart in ISO 606, an estimate until read on [S-74](../00-framing/risks.md#sources)), 30 mm deep behind the rollers (a lip of 30 × 6 flat bar on a pad, [ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md); 10 mm before it) and 38.1 mm (three links) long.
- **Room:**
  - each guide reaches 34.3 mm from the strand, past the plates' edges and their clearance (8 mm), so its pad can reach the shaft plate without crossing the chain;
  - it leaves 12.8 mm to the plates of the loop's other strand;
  - no loop has two guides facing each other: f1 is guided at C1 and C3, b0 at C3 and C2, at different heights.
- **Loss:** each backed mesh loses μ_b·k of the force it carries. μ_b is the rollers' rolling friction on the guide: the bushing friction, about 0.1 lubricated, times the bushing-to-roller radius ratio, about 0.7. That gives μ_b ≈ 0.07, an estimate, or 0.15 if the rollers slide.
- **Efficiency:** with the mesh itself at 0.98, a backed mesh is 0.98 × (1 − 0.07 × 0.5) = 0.946.
- **Material:** bright mild steel flat bar, a standard stock, drilled in the fablab; a bought hardened wear strip if the mock-up shows wear. UHMW-PE is ruled out: the rollers would sink in and slide.

The study rejected other ways to hold the strand:

- **A backing sprocket behind the strand:** its teeth would meet the coupler's in the same roller gap.
- **A backing roller on the plates:** the plates are waisted, so a roller on their edges rides up and down a link at a time.
- **Idlers that wrap the strand round the coupler:** they need room in the corridors, which the link chain and the lugs take, and they still need tension to hold the wrap.

### G2. The two columns' weights must meet ahead of the worm

The worm is self-locking, so a load cannot drive it. In the counter-moving
columns, one column rises while the other falls. In ADR-0030's worst column
step, the rising column carries three loaded trays and the falling one three
empty trays. The motion lifts only the difference, 294 N, when the falling
column's weight reaches the rising one through the couplers.

**The load model.** Each column hangs on its two loops, one per lug:

- **The loaded column:** its share follows `lug_share`. The worst puts the loads 50 mm from the wall nearest the far loop, which then takes 91.5 % of the column's weight.
- **The empty column:** the tray's own weight, half on each loop.
- **The rising column's need:** each loop's weight plus a quarter of the chain losses, divided by η_m^n.
- **The falling column's return:** each loop's weight less a quarter of the losses, times η_m^n.

Here η_m is a backed mesh's efficiency, 0.946, and n the meshes between the
driven part and the loop. A coupler passed costs two meshes, one into it and
one out. The wheel's torque is then:

T = lever / η_link × max over the two columns of (need − return of the other column).

The lever is the driven part's pitch radius, times 9/25 for C3's link chain.
The mesh counts, front column then back column, lug 0 loop then lug 1 loop:

| Feed | Meshes | Lever |
| --- | --- | --- |
| **S3:** link chain to C3 | [3, 1], [1, 3] | 72.9 × 9/25 = 26.2 mm |
| **S1:** link chain to C1, then C3 and C2 in series | [1, 1], [3, 5] | 26.5 mm |
| **D:** link chain to loop f1's own sprocket | [2, 0], [2, 4] | 26.5 mm |

**P**, a worm per column, is the case where the weights do not meet. Each
worm feeds its column through C1 or C2, one mesh to each loop. The falling
column's weight then stops at its own worm:

- the rising column's worm lifts its full 394 N;
- the falling column's worm must still be driven to lower its 100 N, with a torque of T_f × tan(ρ − λ) / tan λ / ratio.

Here ρ is the starting friction angle and λ the lead.

The results, with ADR-0041's 1:16 worm and 150 mm crank, and with ADR-0039's
1:15 worm and 135 mm crank:

| Feed | Wheel torque | Column step, 1:16 and 150 mm | Column step, 1:15 and 135 mm |
| --- | --- | --- | --- |
| P | 11.75 N·m (each rising worm) | 19.3 N | 22.9 N |
| S1 | 12.26 N·m | 18.8 N | 22.3 N |
| D | 11.46 N·m | 17.6 N | 20.9 N |
| **S3** | **10.72 N·m** | **16.5 N** | 19.5 N |

[column-line-options.scad](../../scripts/column-line-options.scad) computes every row from the shared parameters;
`drive-train-2d.scad` computes the S3 row as it checks it.

- **P:** no link ratio helps, since the falling column's 100 N is lost at its worm. It also doubles the worm sets.
- **S1:** the back column's far loop is five backed meshes from the wheel.
- **D:** the loop it drives wraps its sprocket with no guide, but the back column's far loop is four meshes away.
- **S3:** no loop is more than three meshes from C3.

### G3. Driving C3

**Lever.** C3 has a pitch radius of 72.9 mm, against 26.5 mm for a column
sprocket. A link chain of 9 teeth at the wheel and 9 at C3 would put 2.7
times the column torque on the wheel, past its rating. A 25-tooth 05B
sprocket on C3 brings it back:

- **Turns:** the wheel turns 13/36 × 25/9 = 1.003 times a step, so the handle turns 16.05 times a step with ADR-0041's 1:16 worm.
- **Interlock:** each step ends on whole turns of the column sprockets, C1 and C2, which turn once a step. The interlock of [ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md) must read the end there, not on the wheel or the handle.
- **Wheel torque:** 10.72 N·m, against the 12.69 N·m rating of the 16-tooth wheel ([S-82](../00-framing/risks.md#sources)).

**Room.** The wheel moves from above C1 to above C3, at (280, 773.2).

- **Link chain:** it runs down the middle region, where only the column layer is free, to C3 at (280, 472.15). The 25-tooth sprocket's chain stays 32.5 mm clear of the loops' plates.
- **Pull:** 916 N on average, 975 N at the 9-tooth sprocket's least effective radius (chordal action). That is 22 % of the 4.4 kN minimum tensile strength of an 05B-1 chain (S-97). The 3.5 kN of one RS table gives a factor of 3.6 ([R-37](../00-framing/risks.md#register)).
- **Wheel:** clear of the column sprockets by 58.4 mm.

**The top lug rail's flat-bar standoff.** [ADR-0028](../decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)'s flat bar under the top
lug rail runs from x 231.4 to 343 at y 726.3 to 730.3. It crosses every
layer from the rail to the shaft plate. The link chain to C3 passes it at
x 265 to 295, at z 95.6 to 104.2.

- **Remedy:** the bar keeps its full 111.6 mm width on the tray side of the link chain's layer, to z 93.6. Its root splits into two tabs either side of the chain, 25.2 and 39.6 mm wide, with 5 mm clearance each.
- **Stiffness:** the full bar's sag is 0.108 mm against 0.11. The tabs keep its root stiffness if they grow to about 4.8 mm deep in the column layer, where no lug passes. The shaft plate's slice sizes them.
- **Checks:** the model draws the standoffs and checks the tabs' width, and the couplers and the wheel against both standoffs.
- **Further standoffs:** the side view suggested more standoffs between the columns at mid height. They must keep clear of C3 and its link chain.

**Worm and cross chain.** The worm and the cross chain stay where ADR-0039
put them, on the worm shaft at y 801.7.

**C1 and C2.** They now carry torque between the two loops of a column, each
backed like C3. They have no shaft of their own to drive. Each turns on a
stub on a sliding block of the shaft plate, on a 6000-2RS bearing
([ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md)).
A free coupler balances in torque, so its two strands, one on each side,
pull it the same way: their pulls add on its stub, about 755 N, while their
separating forces push opposite ways. (This section first said the pulls
cancel; ADR-0042 corrected it.) C3's stub carries the link chain's pull
and its strands' pulls; the shaft plate's slice sizes it.

**The holding path.** A side's whole static hold runs:

- from the worm, through the wheel and the one link chain;
- to C3's stub;
- through the six backed meshes;
- to C1 and C2 on their stubs.

A broken link chain, a loose guide (its coupler then jumps under the
standing imbalance) or a failed stub frees that side's four loops. The other
side's lugs then hold the trays racked, which SC-06 does not allow.
Mitigations:

- the link chain's factor of 4.5 on its peak pull;
- guides located by their pads in routed pockets, the lips centred by countersunk screws (ADR-0042);
- inspection in the maintenance protocol;
- the mock-up holds the design load with a guide loosened (open point 3).

### G4. Phase: each coupler is set at a height where it meets both strands

A coupler meshes its two strands mirrored through its centre. As it turns,
its seat at one tangent moves down as much as the one at the other tangent
moves up. So a roller at y_c + h on one strand needs a roller at y_c − h on
the other. With an odd tooth count, a seat faces a tooth, which adds half a
link. The misfit is:

misfit = a + b − 2·y_c (− p/2 if the count is odd), folded to within ±p/2.

Here a and b are the heights of a roller on each strand near the coupler,
y_c is the coupler's height, and p the chain pitch.

- **Constant as the loops run:** the strands move opposite ways, so a + b does not change. The model checks it with the chains moved 3 mm.
- **Set by the height:** moving the coupler by δ changes the misfit by 2δ. A move of at most a quarter link, 3.2 mm, puts any coupler in phase.

The model computes each roller's height from the loops' kinematics. It
checks the misfit within ±0.2 mm, an estimate of what a tooth gap takes up,
and prints the nearest height in phase. The couplers are set there:

| Coupler | Height estimate | Height in phase | Misfit before |
| --- | --- | --- | --- |
| C1, C2 | 650 | 649.95 | −0.10 mm |
| C3, 36 teeth | 470 | 472.15 | +4.3 mm, folded |

These match the figures of the ADR-0039 model review for C1 and C2.

**C3's size.** The phase does not depend on the parity once the height is
free, so C3's count is chosen on the strand gap of 148 mm:

| Teeth | Pitch diameter | Each strand |
| --- | --- | --- |
| 36 | 145.7 mm | pressed in 1.14 mm by its guides |
| 37 | 149.8 mm | pushed out 0.88 mm |
| 38 | 153.8 mm | pushed out 2.90 mm |

**36 teeth** is chosen.

- **Pros:** a press-in is set by the guide's place, not by the teeth. A pushed-out strand bends round the teeth, unsupported, as it leaves the guide.
- **Limits:** the model sets two of them, both estimates:
  - a press-in of at most 1.2 mm, by the guides;
  - a push-out of at most 1 mm, by the teeth.

  The press-in stands 0.06 mm under its limit.
- **The loaded pins:** the press-in shifts the pins passing C3 by 1.14 mm along the depth, within the forks' 2 mm play.

**Drift with wear.** C1 and C2 close a loop of constraints: each meshes the
two loops of one column, which the trays also tie through their lugs. As the
chains wear and lengthen by a fraction e, the rollers move along the chain by
e times their distance from where the chain is held. The tray's two pins are
reached from C1 along different lengths of chain:

- on the loop f0, straight along the strand;
- on f1, over its top sprocket.

With the slack taken up below the couplers (the tensioners are still open),
the difference is 2·(y_0 − y_c) + π·r + rise. Here y_0 is the top of f0's
straight strand, 708.3; f1's top stands a rise higher. That gives
2 × (708.3 − 649.95) + π × 26.5 + 23 = 223 mm. So:

- **The drift:** e × 223 mm, the same for every tray position on the straight strands: 0.22 mm for each 0.1 % of elongation.
- **The limit:** 0.2 mm at 0.09 %, about the run-in of new chains.
- **The remedy:** each coupler's stub stands on a block that slides along the strands, its guides fixed to the plate (ADR-0042; first a bracket carrying both). Re-phasing moves it by half the misfit. The slot of ±3.2 mm covers any misfit, so the chains could last to the usual 2 to 3 % of wear; they are replaced at 1 %, so that lug 0's back loop clears the transfer line's bottom shaft ([ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)). The re-phasing is a step of the maintenance protocol, after the loops are re-tensioned.
- **C3:** it is not in such a loop, since no tray ties the front column to the back column, so it needs no re-phasing.

### G5. The K2 attachments are on one side only

The pins stand on brackets on K2 attachments ([ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)). Read again, the
sheet of S-78 (Mädler K43_60) lists 105 000 21 as one-sided: "K2" is the
attachment's form, with two holes, not two wings. Its dimensions for 08B:

| Dimension | Value |
| --- | --- |
| Attachment face off the pitch line (h4) | 8.9 mm |
| Hole diameter (d4) | 4.5 mm |
| Hole spacing (f) | 25.4 mm |
| Wing end from the chain's centre plane (G/2) | 17.6 mm |

So the wings stand on the tray side only, at z 72.3 to 82.9, and the
extended outer plate at about z 82.8 to 84.4.

- **Couplers and guides:** they run between the inner plates, at z 86.3 to 93.5 and 86.9 to 92.9, so they pass the attachments whichever way the attachments face in the side view.
- **Hubs:** hubs and sprockets beside a column loop go on its carcass side.

This settles drive-layout.md's point 3, and leaves the attachments'
direction free for the pin-bracket slice.

### G6. The width stack beside C3 and the wheel

| Part | z from the tray | Layer |
| --- | --- | --- |
| Transfer layer | 48.5 to 69.4 | |
| Worm | 71.4 to 100.4 | Pins (free in the top band) to the column layer, 2 mm clear of the transfer layer |
| Wheel | 80.9 to 90.9 | Column layer, top band only |
| C3 (and C1, C2) | 86.3 to 93.5 | Column, roller plane at 89.9 |
| Link chain | 95.6 to 104.2 | Column, then into the shaft plate |
| Cross chain's sprocket | 70.6 to 101.2 | Behind the back trays |
| Shaft plate | from 102.3 | |

**The latent collision.** ADR-0039's model set the worm's axis above the
wheel by the set's centre distance. It did not check the worm against the
link chain that wraps the top of the wheel's link sprocket. They overlapped
by about 1 mm.

- **The worm:** it now sits as near the tray as the transfer layer lets it, its axis at z 85.9.
- **The link chain:** it runs 2.1 mm off C3's carcass face.
- **The clearance:** in the side view, the worm's section at the link chain's tray edge clears the chain by 2.43 mm with the 16-tooth wheel. The model checks it at 1 mm or more, an estimate.

**Shaft plate.** It is routed 2.9 mm deep for the link chain: the chain's
1.9 mm in the plate plus 1 mm clearance, within half the plate's 6 mm. The
worm and the cross chain's sprocket do not reach it.

**The cross chain's sprocket.** It starts 1.2 mm from the transfer layer
across the width, inside the width clearance. It is safe only because it
stands 8.4 mm behind the transfer dogs' sweep in the side view, which the
model checks.

## 3. Forces, time and sensitivity

| Value | ADR-0039 (1:15, 135 mm) | This study (1:16, 150 mm) |
| --- | --- | --- |
| Column line, equivalent efficiency | 0.913 (unbacked couplers, even shares) | 0.778 |
| Wheel torque, worst step | 9.24 N·m | 10.72 N·m |
| Column step at the handle | 16.84 N | **16.47 N** |
| Both transfers at the handle | 13.22 N | 11.90 N |
| Handle turns a step | 15 | 16.05 |
| Farthest tray (K-01) | 64.2 s | 67.3 s |

**Worm and crank.** At ADR-0039's 1:15 and 135 mm, the column step needs
19.5 N, over the 17 N margin. [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md) weighs the ratios and cranks. It
chooses the 16-tooth wheel of the same set, rated 12.69 N·m, with a 150 mm
crank. Consequences for the handle's place ([drive-layout.md](drive-layout.md#f5-the-handle-direction-for-part-2), F5):

- **Height:** [K-16](../00-framing/README.md#success-criteria) needs the handle axis 530 mm or more above the floor (515 at 135 mm).
- **Overhang:** a crank whose axis lies in the strip sweeps about 112 mm in front of the next cabinet (97 at 135 mm).
- **Speed:** the hand moves at 0.94 m/s at one turn a second.
- **The flap:** a crank in front of the face, its axis at 530 mm, reaches 680 mm, 22 mm into the top place's flap. The handle's place must put it beside the flap, fold it, or lock the flap while it turns.

**Sensitivity to the guides.** The guides' loss is the least known estimate:

| μ_b (k = 0.5) | Column step | Wheel torque |
| --- | --- | --- |
| 0 (no backing loss) | 14.35 N | 9.33 N·m |
| 0.07 (estimate) | 16.47 N | 10.72 N·m |
| 0.086 | 17.0 N, the margin | 11.06 N·m |
| 0.15 (rollers sliding) | 19.25 N | 12.52 N·m |
| about 0.157 | 19.5 N | 12.69 N·m, the rating |
| about 0.17 | 20 N, K-03 | 13.0 N·m |

With μ_b at 0.07, k = 1.0 gives 18.9 N. The product μ_b·k sets the loss:

- the margin holds up to about 0.043, against 0.035 estimated;
- the wheel's rating up to about 0.078;
- K-03 itself up to about 0.085.

Rollers that slide (μ_b 0.15) stay within the rating and K-03, but not the
margin. So the guides must let the rollers roll: smooth, and lubricated with
the chain.

At the worst step, the strand C3 pulls toward the rising column carries up to
450 N. It presses its guide with up to 225 N, on one or two rollers.

**Thin margins.** Besides the guides:

| Check | Value | Limit |
| --- | --- | --- |
| C3's press-in | 1.14 mm | 1.2 mm |
| The link chain's track in the shaft plate | 2.9 mm | 3 mm |
| The spacer under C3's link sprocket | 2.1 mm | about 0.23 (the worm over the link chain) to 2.2 mm (the track) |
| The worm against the transfer layer | 2 mm | the width clearance, by construction |
| The column step | 16.47 N | 17 N |
| K-01 | 67.3 s | 70 s |

## 4. Options and recommendation

| Question | Options | Recommended |
| --- | --- | --- |
| Hold a strand at a coupler | Nothing; a backing guide on which the rollers roll; a backing sprocket; a backing roller on the plates; wrapping idlers | **Backing guide** (G1): the others collide, ride the waisted plates or need room that is taken |
| Feed the four loops | P: a worm per column; S1: link chain to C1, couplers in series; S3: link chain to C3; D: link chain to a loop's own sprocket | **S3** (G2): P stops the falling column's weight at its worm; S1 and D are five and four meshes deep |
| Phase | The lugs' rise changed; a pin held off its link centre; each coupler set at its height in phase | **The height in phase** (G4): a move of at most 3.2 mm, no change elsewhere |
| C3's size | 36 teeth (guides press 1.14 mm); 37 teeth (push 0.88 mm); 38 teeth (push 2.90 mm) | **36 teeth** (G4): a press-in set by the guides, not a strand bent round the teeth |
| Wheel's link to C3 | 9 to 9 teeth; 9 to 25 teeth | **9 to 25** (G3): the wheel's torque stays within its rating |
| The flat-bar standoff | Split its root either side of the link chain; hold that part of the rail from the rail layer; route the link chain round it | **Split root** (G3): the chain keeps a straight run, the bar its full width on the tray side |
| Wear | Replace the chains at 0.09 %; a slotted bracket for each coupler and its guides | **Slotted bracket** (G4); ADR-0042 makes it a sliding block, the guides fixed |
| K-03 | A 1:16 worm with a 150 mm crank; 1:15 with 156 mm; 1:17; 1:20; a smaller margin | **1:16, 150 mm** ([ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md)) |

## 5. Open points

For the shaft plate's slice, settled by parts slice 3 and
[ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md):

- the guides are fixed to the plate, each a 30 × 6 mm lip on a pad in a pocket;
- C1 and C2 stand on sliding blocks, the bottom idlers on tension blocks;
- every idler and coupler turns on 6000-2RS bearings, not 608, on low-head M8 screws clear of the pins' layer;
- C3's stub is held by the plate's core and a bridge.

For the drive's slice:

1. **Hubs and the standoff:**
   - C3 and its 25-tooth sprocket on one hub with a 2.1 mm spacer, on two 6000-2RS bearings;
   - the 13-tooth sprockets bored for the 6000's 26 mm outer diameter, 0.5 mm off their tooth plane;
   - the 9-tooth sprocket and the wheel on one hub;
   - the flat-bar standoff's root tabs.

   9-tooth 05B sprockets have small bores: the 10 mm shaft is pinned, or the sprocket bolted to a plate on the hub, not keyed. That catalogue check is still to do.
2. **Catalogue:** the 36-tooth 08B plate wheel and the 25-tooth 05B sprocket have two suppliers each ([S-98](../00-framing/risks.md#sources)), still to check on their pages. The 9-tooth 05B sprocket is still to find. A rough cost per side, at list prices to confirm:
   - one 36-tooth plate wheel and one 25-tooth sprocket;
   - two 13-tooth plate wheels;
   - twelve 6000 bearings;
   - the shaft plate (ADR-0042 and R-40: its aluminium may cost more than the rest).

For the mock-up of one column pair (ADR-0022's confirmation):

3. **The backed mesh:**
   - measure μ_b·k and the separating force;
   - check C3's 1.14 mm press-in against jumping and wear;
   - hold the design load with a guide loosened.
4. **Phase:** check the phase over a run of steps, and the re-phasing by the coupler blocks after re-tensioning.
5. **Chordal speed:** the chordal speed variation of a 13-tooth coupler, about 2.9 %, between loops that also run over their own sprockets.

Still open from drive-layout.md:

- the transfer line;
- the selector and its interlock;
- the handle's place;
- the chains' tensioners;
- the timing of the two sides;
- the cost against [K-12](../00-framing/README.md#success-criteria).

The worm sets stay at two per unit.

## 6. Checks

`drive-layout-2d.scad` checks:

- **Couplers:**
  - each coupler's push or press-in;
  - its place, with its guides, on the straight strands;
  - its clearance from the column sprockets;
  - its phase with the rollers of both strands, also with the chains moved.
- **Guides:** the teeth and guides within the chain's inner width; the guides' reach past the plates and their room inside the loop.
- **Worm and wheel:** against the loops, the lugs and the carcass top.
- **Link chain:** in the middle region, its peak pull, and the worm over it in the side view.
- **The top lug rail's standoffs:** the flat bar's root tabs beside the link chain; the couplers and the wheel against both standoffs.
- **Cross chain:** as in ADR-0039.
- **Width:** the shaft plate's tracks, and the wheel between the pins' layer and its link sprocket.

Its 14 breaking runs each stop with an error. `drive-train-2d.scad` computes
the wheel's torque from the two columns' weights through the couplers, with
the worst lug shares. It has two more breaking runs on the guides' friction.
