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
| Place pitch `p` | 165 mm (164.75) | (684 mm usable height − 25 mm gap) / 4 places |
| Tray outer depth | 218 mm | [D-15](../00-framing/scope.md#decisions): the reach of K-19; was 222.5 mm, (537 mm usable depth with a 3 mm front clearance − 3 × 25 mm gaps) / 2; the depth left over goes to a 51 mm gap behind the back column |
| Tray outer width | 474 mm | 564 mm − 2 × (20 mm drive strip + 25 mm gap) |
| Column spacing (transfer stroke) | 247 mm | 218 mm tray + 25 mm gap + 2 × 2 mm fork play (side-view model) |
| Column step | 165 mm | one pitch `p` |
| Item height per tray | 101 mm | `p` − 25 mm gap − 9 mm tray floor − 30 mm left for carriers |
| Worst imbalance in one step | 294 N | 3 trays × 10 kg design load ([K-04](../00-framing/README.md#success-criteria)) × 9.81 m/s², one column loaded and the other empty ([SC-05](../01-scenarios/README.md#scenarios), [R-24](../00-framing/risks.md#register)); tray weights cancel |
| Work in the worst step | 49 J | 294 N × 0.165 m; it sets the gear ratio. Over three consecutive steps the worst load pattern lifts 81 J in total (all 64 patterns of 6 trays, review of this document) |
| Work at the handle per turn | 10 J | 20 N ([K-03](../00-framing/README.md#success-criteria)) × 2π × 80 mm crank radius (radius: estimate) |
| Height left for carriers, turnarounds and transfer loops | 120 mm in total | 4 × 30 mm per place in T-19; using it at the top and bottom changes the pitch: `p` = (684 − 25 − top − bottom) / 4 |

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

**Decided:** F3-D, the selector lever ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md)), and F4-A, a self-locking worm gear in the column drive ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md)); the transfers keep their own efficient ratio. K-01 becomes about 60 s ([D-13](../00-framing/scope.md#decisions), to confirm). Two interlocked handles are a variant of F3-D. The reverse-input lock (F4-B) was set aside: its maker states it is not suitable where the load drives, which happens in about half of the uneven steps ([S-70](../00-framing/risks.md#sources)).

### Time budget

To bring the farthest tray forward, turning the shorter way (3 cycles, from
`b3_cycle.py`); at one turn of the handle a second; estimates:

| Part | η = 0.45 | η = 0.30 | Inputs |
| --- | --- | --- | --- |
| Column steps | 32 s | 48 s | 3 × 49 J / (η × 10 J per turn) |
| Transfers | about 4.5 s | about 4.5 s | 3 × about 1.5 turns, own efficient ratio (estimate) |
| Lever actions | about 6 s | about 6 s | 5 actions at about 1.2 s |
| **Total** | **about 43 s** | **about 59 s** | |

Turning the longer way takes up to 5 cycles, about 70–100 s, hence a
tray-position indicator ([R-27](../00-framing/risks.md#register)).

## F1: column step

Criteria: room used (height and width), trays kept level under off-centre
load, both directions, standard parts.

| Option | How it works | For | Against |
| --- | --- | --- | --- |
| **A. Chain or toothed-belt loops with support pins ([Q-09](../00-framing/scope.md#open-questions))** | Each column has a loop on each side, with pins at every pitch on which the tray's side lugs rest; the front and back loops are geared to run in opposite directions; a cross shaft keeps left and right in step. A pin spacing of 165 mm gives a sprocket pitch diameter of 52.5 mm (7 pins per loop) or 105 mm (8 pins): 2 × 495 mm + π × D = n × 165 mm (ISO 606 08B: 13 or 26 teeth) | Continuous rotation, no return stroke, both directions, standard parts ([R-22](../00-framing/risks.md#register)) | One pin per side lets the tray tilt under off-centre load (as in T-17): needs vertical guides that open at the transfer places, or two offset loops per side; see the checks below |
| A2. Two offset loops per side (variant of A) | Each column has two loops on each side, offset in depth; the tray has two lugs per side, at two depths and two heights, each resting on a pin of its own loop, so two points per side hold it level without guides | Level by construction, no guides that must open at the transfer places | Twice the loops, sprockets and pins; long pins; the side-view model checks one lug only |
| B. Walking beam | Trays rest on fixed ledges; a lifting frame raises them, moves one pitch, sets them down and returns empty | Trays rest on fixed ledges when idle; level by construction | Two extra motions per step, retractable supports, more phases |
| C. Rigid column frames | Each column is a frame of shelves hung over top pulleys, the two frames balancing each other | Simplest to picture | A 3-shelf frame must hand its trays over or travel one more pitch, which the cabinet height does not have (spike review of T-19) |

**Recommendation: A2, provisional**, after the plan view below (it was A
with vertical guides; that recommendation failed the width check). A2 is
refuted if the side view with two lugs shows a lug meeting a transfer loop,
its dogs or its shafts, or if its strip exceeds the width that Q-04 sets.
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

| Option | Strip per side | Tray width | Volume against the framing, same items (101 mm) / items of 131 mm |
| --- | --- | --- | --- |
| A, 08B columns, belt transfers | 74 mm | 366 mm | −24 % / −1 % |
| A, belts everywhere | 66 mm | 382 mm | −20 % / +4 % |
| A2, 08B columns, belt transfers | 56 mm | 402 mm | −16 % / +9 % |
| A2, belts everywhere | 48 mm | 418 mm | −12 % / +14 % |

- Neither option fits the 20 mm strip of the framing: the tray loses 56 to
  108 mm of width, so 12 to 24 % of the volume for the same item height.
  Items of 131 mm (the 30 mm per place kept for carriers returned, since the
  whole drive sits in the strips) would win it back. The tray width (474 mm),
  the strip and the item height are framing figures: their change goes
  through [Q-04](../00-framing/scope.md#open-questions).
- In A2 the two loops of one column are 118 mm apart in depth, so they never
  overlap in the side view and share one width layer; A2 needs no guide
  layer, so it is narrower than A. Its front lug sits 54 mm above the tray
  bottom and drives the bottom transfer, its back lug 24 mm higher (78 mm)
  drives the top transfer: both lie in the range where their transfer loop
  fits (53 to 78.75 mm), and the rise clears the other loop's pins (21 mm
  needed) and the dogs of the loop that does not drive it.
- In A the bottom transfer shafts sit inside the column loops in the side
  view and need brackets from the bottom rail (8 mm more); in A2, with each
  transfer loop at the lug it drives, no shaft is blocked.
- Pins reach 10 mm beyond the drive: on a chain they bolt to bent K
  attachments (06B and up, [S-75](../00-framing/risks.md#sources); no
  extended-pin chain was found in a European catalogue), which needs a whole
  number of links per pitch; on a belt they sit on welded cleats
  ([S-77](../00-framing/risks.md#sources)) or bolted ones, which weaken the
  belt. The lugs reach 52 mm (A2) to 70 mm (A) across the gap and the inner
  layers: their bending is checked with the tray design. Guards over the inner
  layers need slots along the lug paths.
- Not yet checked: the second lug of A2 moving past the transfer pulleys and
  shafts (the side view shows one lug), and the strip as a CHECK once Q-04
  sets its width.

## F2: transfers

Criteria: one stroke (247 mm in the working figures, 243 mm with the 218 mm
trays of [D-15](../00-framing/scope.md#decisions)), room above the top place and below the bottom place,
both directions, no collision with the column pins.

| Option | How it works | For | Against |
| --- | --- | --- | --- |
| **A. Loop with forks of two dogs** | At the bottom and top places, a loop carries forks of two dogs that straddle the tray lug; one fork per cycle, forks one stroke apart | Both directions, no empty return | Width layers in the side strips (plan view); loop room |
| A1. Loop with single pushing dogs | As A, with one dog pushing one face of the lug | Simpler | Cannot run backwards (D-12) |
| B. Reciprocating carriage | A carriage on rails, driven by a crank-slider, pushes the tray across, then returns empty | One pushing part | Return stroke, passes beside or under the tray |
| C. Rack and pinion | A pinion drives a rack carrying a pusher | Exact stroke | Return stroke, rack length 247 mm or more |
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
- F1: the column loops fit the usable height and depth, and each lies on the
  far side of its loaded strand, so a lug moving across never crosses a loop.
- F2: both transfer loops fit when the lug sits 53 to 79 mm above the tray
  bottom (65 mm chosen); each fork holds its lug on both sides. With 2 mm of
  play on each side of the lug (estimate), a transfer starts with 4 mm of lost
  motion and trays rest 2 mm off their column reference, the same way round
  in both directions; a lug enters and leaves its fork sliding along a dog,
  so the dogs need lead-in chamfers. The tray side walls stand full height
  from about 19 mm behind the tray front, so the forks of the top loop stay
  behind them at the front top place (ADR-0023).
- K-16: the front top tray floor is at about 666 mm. K-19: with a 3 mm front
  clearance and 218 mm trays the reach is 255 mm
  ([D-15](../00-framing/scope.md#decisions), R-25). SC-07: with a 40 mm front
  wall, an item lifts over it with about 4 mm to spare.
- F5: the flap swings under the worktop with about 2 mm to spare: the hinge
  axis needs care in Step 2.

It reports what the side view cannot settle: the transfer loops cross the
column sprockets, and the forks cross the support pins, so they need separate
width layers in the 20 mm strips (plan view, next); if the whole drive fits
there, the 30 mm per place kept for carriers returns to the items (131 mm
instead of 101 mm). The pin spacing (164.75 mm, 12.97 links of 08B chain)
must become a whole number of links. The vertical guides of F1-A are not
modelled yet.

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

1. The maintainer chooses the F1 option from the plan view (F2 to F6 are
   decided) and confirms the K-01 value; its ADR follows, and the framing
   changes (strip width, tray width, item height) go through Q-04.
2. If A2 is chosen, the side-view model gets the second lug and its loops.
