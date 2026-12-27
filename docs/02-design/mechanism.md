# Mechanism: functions and open choices

This document breaks the chosen mechanism
([ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md):
two columns of 4 places, 6 trays, counter-moving columns, a transfer at the top
and one at the bottom) into functions. For each function it gives the criteria,
the options with rough figures, a recommendation and what would refute it.
Each function is decided by its own ADR once the maintainer has chosen. Parts
(`P-xx`), bought items (`H-xx`) and parameters come after.

## Working figures

Every figure is an estimate for the reference cabinet
([framing](../00-framing/README.md#target-cabinet)), from the spike model T-19
([spike](../00-framing/spike.md#results)), with the 25 mm gaps of
[D-10](../00-framing/scope.md#decisions); values are rounded.

| Figure | Value | Inputs and formula |
| --- | --- | --- |
| Place pitch `p` | 165 mm (165.1) | 13 links of 08B chain ([ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)); was (684 mm usable height − 25 mm gap) / 4 places = 164.75 mm |
| Tray outer depth | 218 mm | [D-15](../00-framing/scope.md#decisions): the reach of K-19; was 222.5 mm, (537 mm usable depth with a 3 mm front clearance − 3 × 25 mm gaps) / 2; the depth left over goes to the gaps: 32 mm between the columns (20-link stroke) and 44 mm behind the back column |
| Tray outer width | 346 mm | 564 mm − 2 × (84 mm side strip + 25 mm gap), [D-16](../00-framing/scope.md#decisions); the A2 layers need 83.3 mm (plan-view model, with the parts of slice 1), which would allow 347.4 mm; was 474 mm with T-19's 20 mm strip |
| Column spacing (transfer stroke) | 254 mm | 20 links of 08B chain ([ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)): 218 mm tray + 32 mm gap + 2 × 2 mm fork play; was 247 mm with a 25 mm gap |
| Column step | 165 mm | one pitch `p` |
| Item height per tray | 123 mm (123.05) | tray height 133.05 mm (684 − 2 × 25 − 3 × 165.1 − 5.65 mm kept for the tilt of a top transfer, [ADR-0028](../decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md), with the tray's roll since [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md); the 1.4 mm the chain pitch adds over 164.75 mm comes off the trays, and the gaps between stacked trays grow to 32.05 mm) − 9 mm tray floor − 1 mm mat ([ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)); no room left for carriers, since the drive sits in the side strips ([D-16](../00-framing/scope.md#decisions)); was 96 mm with T-19's 30 mm per place |
| Worst imbalance in one step | 294 N | 3 trays × 10 kg design load ([K-04](../00-framing/README.md#success-criteria)) × 9.81 m/s², one column loaded and the other empty ([SC-05](../01-scenarios/README.md#scenarios), [R-24](../00-framing/risks.md#register)); tray weights cancel |
| Work in the worst step | 49 J | 294 N × 0.165 m; it sets the gear ratio. Over three consecutive steps the worst load pattern lifts 81 J in total (all 64 patterns of 6 trays, review of this document) |
| Work at the handle per turn | 15.7 J | 20 N ([K-03](../00-framing/README.md#success-criteria)) × 2π × 125 mm crank radius ([ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md); 17.0 J with the 135 mm of [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md), 18.8 J with the 150 mm of [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md); was 10 J with an 80 mm estimate, the figure the sequencing table below uses) |
| Height left for carriers, turnarounds and transfer loops | 0 mm | was 4 × 30 mm per place in T-19; the side-view model fits the turnarounds and transfer loops in the 25 mm gaps and the side strips, so this room returned to the items ([D-16](../00-framing/scope.md#decisions)) |

## Functions

| ID | Function | Traces to |
| --- | --- | --- |
| F1 | Step both columns by one pitch, front down and back up, each carrying 3 trays, keeping them level | SC-01, SC-36, SC-09, SC-10, SC-13, K-04, R-01 |
| F2 | Transfer one tray front to back at the bottom and one back to front at the top, at the same time | SC-01, SC-08, SC-09, SC-14, K-05, R-01 |
| F3 | Sequence F1 and F2 from one handle, each locked while the other moves, in both directions, with a rest position at the end of each cycle | SC-01, SC-02, SC-03, K-01, D-12 |
| F4 | Turn the handle with at most 20 N and hold every position, whatever the loads | SC-03, SC-04, SC-05, SC-06, K-01, K-03, K-18, R-24 |
| F5 | Open the front and bring the front tray within reach | SC-07, SC-15, SC-46, SC-48, SC-50, K-16, K-17, K-18, K-19, IN-04, Q-03, R-25 |
| F6 | Keep fingers out of moving parts | SC-08, SC-39, SC-47, K-05, K-17, R-13 |

## F3 and F4 together: how many turns of the handle

**This is the first choice to make: it changes every other function.**

The gear ratio is set by the worst step (49 J at 20 N). A sequencing drive moves
the columns during only part of each turn of the handle, and not at constant
speed, so the handle force peaks above its mean. For the peak to stay at 20 N,
the number of turns to bring the farthest tray forward (3 cycles) is
3 × 49 J × (peak/mean) / (f × η × 10 J), where `f` is the fraction of a turn
during which the columns move and η the efficiency of the drive. Geneva figures
come from the review of this document; efficiencies are typical values to
confirm with the chosen parts.

| Sequencing | `f` | peak/mean | Turns, η = 1 | Turns, η = 0.85 | Turns, η = 0.4 (worm) |
| --- | --- | --- | --- | --- | --- |
| Geneva, 4 slots | 0.25 | 2.41 | 140 | 164 | 349 |
| Geneva, 6 slots | 0.33 | 2.00 | 87 | 102 | 217 |
| Geneva, 8 slots | 0.375 | 1.86 | 72 | 85 | 180 |
| Ideal two-phase sequencer (lower bound) | 0.5 | 1 | 29 | 34 | 72 |
| Selector lever, manual sequencing | 1 | 1 | 14 | 17 | 36 |

The transfers add a few turns: they move trays horizontally, against friction
only. At one turn a second, the figures are seconds. The 10 s of
[K-01](../00-framing/README.md#success-criteria) is out of reach in the worst
uneven case with any option, and the ratio fixes the turns even when the loads
are balanced.

### F3 options: sequencing

| Option | For | Against |
| --- | --- | --- |
| A. Two Geneva drives on one input shaft, half a turn apart | Automatic; the locking arc holds each output during its dwell (SC-06 at rest) | 72–349 turns: far too many at 20 N |
| B. Cams with dwells | Automatic; any timing; peak/mean about 1.6–2 with smooth profiles | Still 2 to 4 times the turns of D; followers and return grooves |
| C. Gears with missing teeth and locking arcs | Simple to cut | Shock at engagement; as many turns as A or B |
| **D. Selector lever (manual sequencing)** | One handle; a lever, usable with a closed fist (K-17), chooses "columns" or "transfers" through a dog clutch; an interlock lets the lever move only when the running motion is at its end, and locks the other motion; fewest turns (14–36) | Two actions per cycle; the user must understand the sequence; the lever and its interlock to design |

Criteria: the K-03 peak force and the number of turns first, then simplicity
of use, then parts.

### F4 options: reduction and holding

The Geneva lock (F3-A) or the interlock (F3-D) holds the motion that is at
rest; F4 must hold the running motion when the user lets go mid-step, in both
directions ([D-12](../00-framing/scope.md#decisions)).

| Option | How it holds | For | Against |
| --- | --- | --- | --- |
| A. Self-locking worm gear | The load cannot drive the worm back | One standard part | Guide efficiency 0.30–0.45 ([S-72](../00-framing/risks.md#sources)): about twice the turns |
| B. Spur or belt reduction with a reverse-input lock | Passes torque from the handle, locks torque from the load, both directions; made in series for car seat-height levers ([S-59](../00-framing/risks.md#sources)); sold as a separate part by Ringspann and SUMA ([S-70](../00-framing/risks.md#sources), [S-71](../00-framing/risks.md#sources)) | Efficiency about 0.85 (typical value, not sourced) | Not suitable where the load drives, per its maker ([S-70](../00-framing/risks.md#sources)); one European maker ([AS-05](../00-framing/scope.md#assumptions)) |
| C. Crank lock released by gripping the handle | A pawl locks the crank; holding the handle releases it | Simple | Gripping fails K-17 (closed fist) |
| D. Two ratios | A low ratio for light loads, a high one for heavy loads, chosen by the user | Few turns in daily use | A second selector; the user must judge the load |

### Ways out of the K-01 conflict

1. Relax K-01 for the worst uneven case to about 20–40 s (F3-D with F4-B or A).
2. Lower the design load per tray (turns scale with it: 5 kg halves them).
3. Two ratios (F4-D).
4. Accept more than 20 N in the uneven case (gives up [G-09](../00-framing/README.md#goals), above 22.2 N).

Relaxing K-01 or lowering K-04 changes the framing and goes through
[Q-04](../00-framing/scope.md#open-questions).

**Decided:** F3-D, the selector lever ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md)), and F4-A, a self-locking worm gear in the column drive ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md)); the transfers keep their own efficient ratio. K-01 became about 60 s ([D-13](../00-framing/scope.md#decisions)), then 70 s with the drive ratios of [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md). Two interlocked handles are a variant of F3-D. The reverse-input lock (F4-B) was set aside: its maker states it is not suitable where the load drives, which happens in about half of the uneven steps ([S-70](../00-framing/risks.md#sources)).

### Time budget

Set by [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md) and checked by `cad/assemblies/drive-train-2d.scad`
on every render. The farthest tray is 3 cycles from the front turning the
shorter way (the model follows the cycle). The drive: the handle, a 160 mm
crank ([ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md)), chained to the shafts of two 1:16 single-start worms of module 2
(1:15 until [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md)), one per side, whose wheels drive the column loops
through a link chain and three backed couplers (1.003 wheel turns a step;
[ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md), [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md), [column-line.md](column-line.md)); a 1:2 stage to
the transfer shafts (two shaft turns a stroke; 1:1.5 in ADR-0030, changed by
[ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)). Each motion is sized to at
most 85 % of K-03, 17 N, at the estimated values. At one turn of the handle
a second; estimates:

| Part | Time | Inputs |
| --- | --- | --- |
| Column steps | 48.1 s | 3 steps × 16.05 turns; worst step 15.4 N at the handle: 10.72 N·m on the wheel (the rising column's three loaded trays, their loads against the wall nearest the far loop, and the falling column's three empty ones, the weights meeting through the couplers, each backed mesh at 0.946, the link chain to C3 at 0.97, 3 % chain losses; 0.778 against the plain 294 N imbalance), worm starting at 0.30 (4.57° lead, flank friction 0.18), handle side 0.95 × 0.97 × 0.97 (handle chain, cross chain), 160 mm crank |
| Transfers | 12 s | 3 strokes × 4 turns; 14.0 N at the handle (14.8 N with the worm's drag, [transfer-line.md](transfer-line.md) §5): 2.71 N·m on the 10-tooth shafts with the load at the tray front and the top tray moving backwards (3.4 kg tray, friction 0.15 on the greased top lug rail and 0.18 on UHMW-PE), the transfer line's longest path 0.60 (side B's bottom loop: the handle shaft, handle and cross chains, four spur meshes, two miter meshes, the crossed pair, the loop, seven shafts' bearings; [transfer-line.md](transfer-line.md) §5) |
| Lever actions | 7.2 s | 6 actions at about 1.2 s (the lever moves before each motion in the worst case) |
| **Total** | **67.3 s** | K-01: 70 s ([D-17](../00-framing/scope.md#decisions)) |

Turning the longer way takes up to 5 cycles, 107 s, hence a tray-position
indicator ([R-27](../00-framing/risks.md#register)). The earlier budget (43 to
59 s, 80 mm crank, 1.5 turns a transfer) set K-01 at about 60 s with
[D-13](../00-framing/scope.md#decisions).

## F1: column step

Criteria: room used (height and width), trays kept level under off-centre
load, both directions, standard parts.

| Option | How it works | For | Against |
| --- | --- | --- | --- |
| **A. Chain or toothed-belt loops with support pins ([Q-09](../00-framing/scope.md#open-questions))** | Each column has a loop on each side, with pins at every pitch on which the tray's side lugs rest; the front and back loops are geared to run in opposite directions; a cross shaft keeps left and right in step. With 08B chain and 13 links per place (165.1 mm), a loop of 7 pins has 91 links: 2 × 3 × 13 links on the strands, 13 on the two half sprockets, so 13-tooth sprockets (53.1 mm pitch diameter); 8 pins would need 26 teeth (105 mm), too large for A2 | Continuous rotation, no return stroke, both directions, standard parts ([R-22](../00-framing/risks.md#register)) | One pin per side lets the tray tilt under off-centre load (as in T-17): needs vertical guides that open at the transfer places, or two offset loops per side; see the checks below |
| A2. Two offset loops per side (variant of A) | Each column has two loops on each side, offset in depth; the tray has two lugs per side, at two depths and two heights, each resting on a pin of its own loop, so two points per side hold it level without guides | Level by construction, no guides that must open at the transfer places | Twice the loops, sprockets and pins; long pins; the side-view model checks one lug only |
| B. Walking beam | Trays rest on fixed ledges; a lifting frame raises them, moves one pitch, sets them down and returns empty | Trays rest on fixed ledges when idle; level by construction | Two extra motions per step, retractable supports, more phases |
| C. Rigid column frames | Each column is a frame of shelves hung over top pulleys, the two frames balancing each other | Simplest to picture | A 3-shelf frame must hand its trays over or travel one more pitch, which the cabinet height does not have (spike review of T-19) |

**Decided: A2**
([ADR-0026](../decisions/0026-step-the-columns-with-two-offset-loops-per-side.md)),
with 08B chains
([ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)),
after the plan view below (the recommendation was first A with vertical
guides, which failed the width check). ADR-0026 is superseded if the side view
with two lugs shows a lug meeting a transfer loop, its dogs or its shafts, or
if its strip exceeds the width that Q-04 sets.
The checks that tested A:

- The loop plane: parallel to the side panel, a lug moving front to back during
  a transfer must not cross the return strand or the sprocket; square to it,
  the loop needs about 70 mm, more than the 45 mm of strip and gap.
- The width: chain, pins, lugs, guides and clearances fit in the 20 mm strip
  without taking the 25 mm gap that [K-05](../00-framing/README.md#success-criteria) counts as free.
- The height: turnarounds plus F2 loops fit in the 120 mm budget, with the pitch
  recalculated.

### Plan view of the side strips

The plan-view model [side-strip-plan-2d.scad](../../cad/assemblies/side-strip-plan-2d.scad)
(review [02-openscad-modeling-side-strip-plan-2d](../reviews/02-openscad-modeling-side-strip-plan-2d.md))
stacks the width layers of each option from the carcass side: shaft plate,
column loops, pins under the lugs, transfer loops with their forks, brackets
for transfer shafts where needed, the vertical guides of A, and the guards of
[ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md);
then the 25 mm gap and the tray. Drive widths come from catalogues (08B
chain, the one the pitch and sprocket are drawn for: 20.9 mm at the
connecting link, [S-74](../00-framing/risks.md#sources); T5 or AT5 belt 10 mm
with flanges, [S-76](../00-framing/risks.md#sources)); the other layers are
estimates.

| Option, all 08B chain | Strip per side | Tray width | Usable volume, reference cabinet ([K-02](../00-framing/README.md#success-criteria): 24 %), items of 126 mm |
| --- | --- | --- | --- |
| A | 82 mm | 350 mm | 25.0 % |
| **A2 (chosen)** | **84 mm** | **346 mm** | **24.7 %** |

- Neither option fits the 20 mm strip of T-19: with 08B chains
  everywhere, A2 needs 84 mm per side (with the transfer supports of
  ADR-0028: the top lug rail in the 8 mm layer of the transfer shaft
  brackets, and a 10 mm runner layer), so the tray loses 128 mm of width and
  28 % of the volume for the same item height. Items of 126 mm (the 30 mm
  per place kept for carriers returned, since the whole drive sits in the
  strips) win most of it back: 24.7 % of the reference cabinet against the
  framing's 28.1 % (about 12 % less). The framing now takes these figures
  ([D-16](../00-framing/scope.md#decisions), [ADR-0029](../decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md)): 84 mm
  strips, trays of about 346 mm, items of about 126 mm, and K-02 at 24 %
  (24.7 % in the plan-view model, which checks it). Toothed belts would have
  saved 8 mm per drive layer (48 to 56 mm for A2, earlier runs); the
  maintainer chose chain for repairability (ADR-0027).
- In A2 the two loops of one column are 106 mm apart in depth, so they never
  overlap in the side view and share one width layer; A2 needs no guide
  layer, so it is narrower than A. Its front lug sits 54 mm above the tray
  bottom and drives the bottom transfer, its back lug 23 mm higher (77 mm)
  drives the top transfer: both lie in the range where their transfer loop
  fits (52.1 to 78.6 mm), and the rise clears the other loop's pins (21 mm
  needed) and the dogs of the loop that does not drive it. The margins are
  small and rest on estimates: 1.9 mm (lower lug), 1.6 mm (upper lug), 2 mm
  (rise); the dogs are made as short as the lug allows (19 mm), since they
  count twice in the height budget.
- With 08B transfer loops (20-link stroke, 10-tooth sprockets) the bottom
  transfer shafts sit inside the column loops in the side view, in A and in
  A2: they take brackets from the bottom rail, under the lug paths. In A2
  that layer also carries the top lug rail (ADR-0028), so a transfer sprocket
  on a column sprocket axis would no longer save width.
- Pins reach 10 mm beyond the chain: they bolt to bent K attachments
  ([S-75](../00-framing/risks.md#sources); no extended-pin chain was found in
  a European catalogue). The lugs reach 80 mm (A2) to 78 mm (A) across the gap
  and the inner layers: their bending is checked with the tray design. At the
  top transfer each back lug carries up to 182 N alone on that cantilever,
  with the load at the tray front and the tray moving backwards (ADR-0028,
  ADR-0030), the largest lug load. Guards
  over the inner layers need slots along the lug paths.
- Checked in the side view (2026-12-26): both lugs moving past the pins,
  the transfer sprockets and the shaft brackets. Checked in the plan view:
  A2 fits the 84 mm strip of [D-16](../00-framing/scope.md#decisions) (83.3 mm with the runner layer of slice 1, a sum of estimated layers;
  part design may widen it to 88 mm before K-02 fails).

## F2: transfers

Criteria: one stroke (254 mm, 20 links of 08B chain, with the 218 mm trays
of [D-15](../00-framing/scope.md#decisions)), room above the top place and below the bottom place,
both directions, no collision with the column pins.

| Option | How it works | For | Against |
| --- | --- | --- | --- |
| **A. Loop with forks of two dogs** | At the bottom and top places, a loop carries forks of two dogs that straddle the tray lug; one fork per cycle, forks one stroke apart | Both directions, no empty return | Width layers in the side strips (plan view); loop room |
| A1. Loop with single pushing dogs | As A, with one dog pushing one face of the lug | Simpler | Cannot run backwards (D-12) |
| B. Reciprocating carriage | A carriage on rails, driven by a crank-slider, pushes the tray across, then returns empty | One pushing part | Return stroke, passes beside or under the tray |
| C. Rack and pinion | A pinion drives a rack carrying a pusher | Exact stroke | Return stroke, rack length one stroke (254 mm) or more |
| D. Swinging arm | An arm pivots and sweeps the tray across | Few parts | Arc length and room; force varies along the stroke |
| E. Driven rollers | Rubber rollers under the trays at the top and bottom places, driven by a belt | Least height | The tray may slip; set aside by the maintainer |

**Decided: A** ([ADR-0025](../decisions/0025-transfer-trays-with-fork-dog-loops.md)),
fallback D. The side-view model confirms it in the side view; the plan view
checks the width layers.

## Side-view model results

The 2D kinematic model [side-view-2d.scad](../../cad/assemblies/side-view-2d.scad)
(rendered by `scripts/render-side-view.sh`; review
[02-openscad-modeling-side-view-2d](../reviews/02-openscad-modeling-side-view-2d.md))
checks, with the estimates of `cad/lib/parameters.scad`:

- K-05: trays keep 25 mm from each other and from the carcass and front over
  the whole cycle; SC-01: every tray reaches the front top place once in six
  cycles.
- F1 (ADR-0026): two lugs per tray side, 56 mm behind the tray front at
  54 mm and 162 mm behind it at 77 mm, each on a pin of its own loop; the
  four loops per side fit the usable height and depth, and each lug's path
  stays between the loaded strands of its own loops. The lugs stand on the
  tray side walls, which reach full height about 79 mm behind the tray front.
- ADR-0027: pins sit on one-attachment brackets, every other one
  overhanging its attachment by one pitch. Followed over the seven cycles in
  which every pin passes every slot, a pin under a lug is at most 0.73 mm off
  its height (limit 2.5 mm, estimate), in either overhang direction, as long
  as each bracket puts its pin centre on the line of its link's joints (left
  on the K2 attachment face, 8.9 mm off, a pin is 3 to 5 mm off); every other
  pin passes every lug with at least 5.4 mm.
- F2: the bottom loop drives the front lug, the top loop the back lug; both
  loops fit the usable height with 1.9 and 1.6 mm to spare (the same margins
  as the plan view) and the depth with 1.7 mm at the front. Each fork holds
  its lug on both sides; with 2 mm of play on each side (estimate), a
  transfer starts with 4 mm of lost motion and trays rest 2 mm off their
  column reference, the same way round in both directions; a lug enters and
  leaves its fork sliding along a dog, so the dogs need lead-in chamfers. No
  lug meets a transfer chain, sprocket or the brackets under the bottom
  transfer shafts (the dog height is derived so that this gap is the 5 mm
  running clearance), and the forks of the top
  loop stay behind the full-height side wall at the front top place
  (ADR-0023).
- K-16: the front top tray floor is at about 667 mm. K-19: with a 3 mm front
  clearance and 218 mm trays the reach is 255 mm
  ([D-15](../00-framing/scope.md#decisions), R-25). SC-07: with a 15 mm front
  wall ([D-16](../00-framing/scope.md#decisions)), an item of the full item height
  lifts over it with about 3 mm to spare; the front lug stands 2.1 mm below
  the sloping side wall.
- F5: the flap swings under the worktop with about 2 mm to spare: the hinge
  axis needs care in Step 2.

- Transfer supports ([ADR-0028](../decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)),
  all in the guarded side strips, outboard of the guard sheet, on a side
  frame held on the lugs (one plywood plate since [ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md)): at the bottom a runner along the
  tray bottom runs on a runner rail under the whole bottom place (2.0 mm below
  the resting height, more than the pin error, the frame's fit play, the lugs' sag and the tray's roll at rest and the rail's thermal growth, so the pins carry at rest, [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md), [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md)); at the top a rail
  under the back lug, and a lip 1.26 mm over a tab along the full-height top
  of the side wall. Over every top transfer the back lug rests on a pin or
  its rail over at least 2.5 mm of flat, lead-in and rail-end chamfers excluded (at the hand-over, all seven pin cycles),
  and it bears whenever the front lug is off its pin; the runner keeps its
  whole 218 mm on its rail and the tab at least 139 mm under its lip; no
  runner, tab or lug enters a support. The top lug rail stands on two
  standoffs from the shaft plate, placed where no lug, pin, chain or dog
  ever passes in the side view: a post under its back end (x 418 to 435,
  between the top sprocket of the front lug's back loop and the back lug's
  path) and a 4 mm flat bar under its front part (x 231 to 343, between the
  front lug crossing 9 mm below and the dogs coming down to the rail top);
  the rail spans 75 mm between them. The lip play leaves 0.27 mm
  over the worst pin error (0.73 mm), the frame's fit play and the tab's rise from the tray's roll, so a rising tray cannot jam on the
  lip (limit 0.25 mm, estimate: tight). The top tray tilts forward about its
  back lug until its tab meets the lip, by about 1.7 degrees: the 1.26 mm lip
  play, plus the give of the supports, which the model takes as stiffness
  requirements for part design and the mock-up (estimates): at most 0.22 mm
  of sag on the back lug's support path (rail, standoffs, lug) and 0.15 mm
  of give at the tab and the lip, under the worst loads below (400 N on the
  rails, 268 N on the lip, with the 3.4 kg tray and its top frame, [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md)). Each 0.1 mm at the back lug adds about
  0.39 mm to the front drop, each 0.1 mm at the tab or the lip about
  0.29 mm. The tray's roll (0.7e6 N·mm/rad per lug root with the trays' steel top frame, creep included, [ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md)) lowers the front 0.71 mm more. The front drops 5.64 mm, which the 5.65 mm kept in the tray height
  takes (32.05 mm between stacked trays at rest, 25.6 mm tilted with the tray
  below 0.73 mm high on its pins); its front lug arrives 3.9 mm low at its
  pin, which a 4 mm lead-in chamfer on the lug takes. Through the side
  frame, the back-lug joint also takes the tray's tipping moment, about
  7.5 N·m per side in the worst case. Sliding forces at the forks,
  estimates with 13.4 kg per tray, the load's centre of gravity 50 mm from
  the tray front, friction 0.15 on the greased top lug rail and 0.18 on
  UHMW-PE ([ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)): about 24 N at the
  bottom and 108 N at the top. With the tray moving backwards, the friction
  at the lip, 58 mm above the rail, adds to the tipping moment: the top lug
  rails (one per side) carry 3.09 times the tray weight (364 N, 182 N per
  side) and the lip 2.09 times (2.62 and 1.62 moving forwards; 1.95 and
  0.95 with the load centred and no friction moment). The drive-train model
  checks them against K-03 (ADR-0030).

It reports what the side view cannot settle: the transfer loops cross the
column sprockets, and the forks cross the support pins, so they need separate
width layers in the side strips (plan view below: they do not fit 20 mm);
with the whole drive in the strips, the 30 mm per place kept for carriers
returns to the items (126 mm instead of 96 mm). The pin spacing was 164.75 mm
(12.97 links of 08B chain); it is now 13 links, 165.1 mm (ADR-0027), which
takes about 1 mm from each tray. The outlines of the attachments and
brackets are drawn with the parts in Step 2.

## F5: front and front tray

Criteria: the opening is free to load and unload ([SC-07](../01-scenarios/README.md#scenarios),
SC-15, the glossary's "front opening"); the tray within 255 mm
([K-19](../00-framing/README.md#success-criteria)); one hand and a closed fist
(K-17); at most 22.2 N (K-18), which with a 12 kg loaded tray and sliding
friction of about 0.2 (24 N) needs rolling runners.

| Option | How it works | For | Against |
| --- | --- | --- | --- |
| A. Front on short runners pulling the tray about 100 mm | The front and the tray move forward together | Few changes | The front stays in front of the tray, under the worktop: the opening is not free |
| B. Lift-off or flap front | The front lifts up or off | Simple | R-25 stays open; room above for a flap |
| C. Front on a carrier holding no tray (the framing's proposal) | The front slides out a little | Standard runners | The front still blocks the opening; R-25 open |
| **D. The front top tray as a drawer** | At the front top place the tray rests on a frame on full-extension rolling runners, fixed to the front; pulling the front draws the tray fully out, about 280 mm, past the carcass | The tray is in front of the cabinet, open from above: answers Q-03 and R-25; drawer-type front as [D-02](../00-framing/scope.md#decisions) asked, replaced by D-14 | The tray leaves the column pins and must come back exactly; an interlock so that the handle cannot turn while the front is open |
| E. Drop-down front | The front hinges down at its bottom edge | Frees the opening | A hinged front, not drawer-type (D-02, replaced by D-14); R-25 open |
| F. Sliding or tambour front | The front slides sideways or rolls up | Frees the opening | Room beside or above; not a standard drawer front |
| G. Opening worktop, fixed front | The worktop above the unit lifts on hinges with gas struts; trays are taken from above; the front is a fixed panel | No moving front; the top tray of both columns can be reached | The worktop must be cleared at each use; a worktop is usually one board over several cabinets (cutting, sealed joints, hinges): work on the kitchen, not in the fablab; a heavy lid to hold open; reaching down over a 900 mm edge from a seat exceeds the side reach over an obstruction of at most 865 mm in ADA §308.3.2 ([S-60](../00-framing/risks.md#sources), [K-19](../00-framing/README.md#success-criteria)); the top transfer loops lie under the hand and need guards from above; not drawer-type, so it would replace [D-02](../00-framing/scope.md#decisions) and [C-06](../00-framing/README.md#constraints) |

**Decided: a transparent drop-down flap at the top place, the rest of the
front fixed** ([ADR-0024](../decisions/0024-open-the-top-place-with-a-transparent-drop-down-flap.md),
a variant of E). The open flap hangs vertically against the fixed front.
The reach of R-25 is settled by [D-15](../00-framing/scope.md#decisions):
255 mm with a 3 mm front clearance and 218 mm trays. D was the
recommendation.

## F6: keeping fingers out

The chain or belt and its sprockets run beside the front tray; the 25 mm gap of
K-05 does not make a sprocket nip safe.

| Option | For | Against |
| --- | --- | --- |
| **A. Fixed guards over every loop and sprocket, plus a handle lock while the cabinet is open (any F5 option)** | Nothing moves while the cabinet is open; guards are the second barrier | Guards take part of the strip |
| B. Interlock only | Fewer parts | Nips exposed if the latch fails or a guard part is off |
| C. Fixed guards only | No latch | Parts can move under a hand in the cabinet |
| D. Gaps and reach distances only | No extra parts | Nips at sprockets stay reachable with the front open |

**Decided: A**
([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)):
the handle lock works whatever the opening chosen in F5. Refuted if the
guards do not fit in the strip.

## Next steps

1. The framing changes (strip width, tray width, item height, K-02, K-01) are
   set by [D-16](../00-framing/scope.md#decisions) and [D-17](../00-framing/scope.md#decisions), open to challenge.
2. Place the drive in the models. Part 1, the column drive, is in
   [drive-layout.md](drive-layout.md) and [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md): one worm per side, the sides
   linked by a chain behind the back trays. The column line is in
   [column-line.md](column-line.md) and [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md): backed couplers, the
   wheel driving the middle one through a link chain; with it a 1:16 worm
   ([ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md)).
   Part 2 is in [transfer-line.md](transfer-line.md): the transfer loops
   driven at their back end sprockets through gear trains
   ([ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md)),
   two clutches a side with pinned idle parts
   ([ADR-0044](../decisions/0044-select-the-motion-with-two-clutches-a-side-and-pin-the-idle-parts.md)),
   the handle low on side A with a 160 mm indexed crank
   ([ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md)), and
   the flap opening only in "columns" with a 24-notch handle lock, refining ADR-0023
   ([ADR-0046](../decisions/0046-open-the-flap-only-in-columns-and-lock-the-handle-with-a-notched-disc.md)).
   Still open: the worm set's second supplier ([S-82](../00-framing/risks.md#sources)), the brackets, the
   lever's place and force, tensioners and the two sides' timing.
3. How a tray is held, cleaned and kept from tipping: [tray-support.md](tray-support.md),
   [ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md) (accepted: the tray stays in the unit, a mat comes out to clean it).
4. Parts (`P-xx`), bought items (`H-xx`) and the bill of materials: slice 1
   (lugs, side frames, frame brackets, top lug rail, runner rail, rail
   brackets, the mat) is in [parts.md](parts.md) ([ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md), [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)); next, the standoffs and the shaft
   plate (with the drive's tracks of ADR-0039), the lip and its hangers (with the lip play of [R-31](../00-framing/risks.md#register)), the pin
   brackets and the guard sheets.
