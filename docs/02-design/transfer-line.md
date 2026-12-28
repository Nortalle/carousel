# Transfer line, selector and handle (drive layout, part 2)

Part 2 of the [drive layout](drive-layout.md). Part 1 placed the worms, the
cross chain and the column line
([ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md),
[ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md),
[ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md)).
It left three things open (drive-layout.md §6, points 5 to 7):

1. The transfer line (F4): how the handle turns the top and bottom transfer
   loops of both sides at 2 handle turns per sprocket turn
   ([ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)),
   clear of the loops' axles and of the worm shaft.
2. The selector's clutches
   ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md))
   and the handle lock
   ([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)).
3. The handle's place, the crank and the flap
   ([ADR-0024](../decisions/0024-open-the-top-place-with-a-transparent-drop-down-flap.md)),
   within [K-16](../00-framing/README.md#success-criteria).

Model: [transfer-line-2d.scad](../../cad/assemblies/transfer-line-2d.scad),
with 35 checks and 26 breaking runs, on the geometry of
[transfer.scad](../../cad/lib/transfer.scad). It draws side A's strip in the
side view, plus a front view of the handle at the flap, and works out side B
from its mirror. Renders go to `build/` (never committed), with the commands
in the model's header: the whole view, and zooms on the top and bottom bands.
"Check n" below is the n-th CHECK line the model prints.

Decisions, all by Claude on its own recommendation:

- [ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md):
  the transmission;
- [ADR-0044](../decisions/0044-select-the-motion-with-two-clutches-a-side-and-pin-the-idle-parts.md):
  the selector;
- [ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md):
  the handle and the crank;
- [ADR-0046](../decisions/0046-open-the-flap-only-in-columns-and-lock-the-handle-with-a-notched-disc.md):
  the flap's interlock and the handle lock.

A first draft drove each loop by a sprocket between its end sprockets and
had side B's sense set by a small idler. Its review
([architecture](../reviews/02-architecture-and-adr-0043-0044.md),
[model](../reviews/02-openscad-modeling-transfer-line.md)) found both
unbuildable. A second version was reviewed again
([architecture](../reviews/02-architecture-and-adr-0043-0046.md),
[model](../reviews/02-openscad-modeling-transfer-line-r2.md)); this text
carries its corrections.

## 1. The free room

All figures come from the model, in the axes of
[parameters.scad](../../cad/lib/parameters.scad):

- x is the depth from the front's outer face;
- y is the height from the floor, with a 120 mm plinth;
- z is the width from the tray wall.

| Layer | z |
| --- | --- |
| Rail (brackets, top lug rail) | 40.5–46.5 |
| Transfer | 48.5–69.4 |
| Pins | 71.4–79.4 |
| Column | 81.4–102.3 |
| Shaft plate | 102.3–108.3 |

The transfer loops lie in the transfer layer: 10-tooth 08B loops of 60 links,
the top one centred at y 774.85, the bottom one at y 185.45, each with a
317.5 mm straight. Their dogs sweep a band 44.5 mm out from the centre line,
round the ends and along the strands. The top loop's end axles reach
bearings on the shaft plate, 11.3 mm outside the column chains' wraps. The
bottom loop's lie inside a column chain's wrap, so they are carried from the
tray side and stay in the transfer layer
([shaft-plate.scad](../../cad/parts/shaft-plate.scad)). The model draws the
four end axles. It checks every part of the line against them, across the
layers each axle crosses (check 22).

| Region | Depth x | Height y | Free layers |
| --- | --- | --- | --- |
| Front | 21–41 | 230 to the top | all; room for one chain plane across the width |
| Back | 519–558 | the height | all, but for the cross chain's sprocket at the top |
| Top band | the depth | 764–822 | pins and column, apart from the worm (x 260–300), its wheel and the top shaft |
| Bottom band | the depth | 138–180 with new chains | pins and column; the column loops' bottom wraps come down as their chains wear |
| Inside each transfer loop | its straight | 13.5 mm each side of its centre line | transfer, within the chain's plates |

## 2. Where to take the drive into a transfer loop

| Option | Verdict |
| --- | --- |
| A sprocket between the end sprockets, meshing both strands | Rejected (first review, F1): a tangent mesh with no wrap, which ADR-0040 rejected for the couplers. Its teeth push the strands away and it jumps. A backing guide would sit outside the strand, where the dogs pass |
| A smaller sprocket meshing one strand from inside | Rejected: an 8-tooth 08B sprocket inside the loop reaches y 758.4, past the other strand's rollers at 758.55; 7 teeth is not a catalogue size |
| A sprocket outside the loop | Rejected: 26.6 mm to the top board, 26.9 mm to the bottom board, against the dogs' 44.5 mm band |
| A detour of the return strand round idlers | Rejected: the loop must stay 60 links, three strokes, for its three forks |
| **The back end sprocket, through a train of gears inside the loop** | **Recommended**: the chain wraps half the sprocket, as on any sprocket drive |

The inner train is made of HPC G1-20 spur gears of the PG range, plain (no
hub), 20 teeth, module 1, 8 mm face
([S-101](../00-framing/risks.md#sources)). They are all alike, at 20 mm
centres on the loop's centre line. The G range's 12 mm hub would not fit
beside the pins' layer.

- **Room:** their tips stand 11 mm from the centre line. The plates' inner
  edge is at 14.55 mm, less 1 mm of strand play, so 2.55 mm clear (check 26).
  Across the width they sit on the carcass side of the end sprocket's teeth,
  z 61.6–69.6. Inside the loop, where no dog, pin or lug passes, they keep
  1.8 mm off the pins' layer (check 27).
- **Shafts:** the last gear is reamed to 10 mm and keyed to the back end
  sprocket's axle. The first, reamed to 10 mm, is keyed to the drive shaft.
  The idlers keep their 8 mm bore, each fixed to an 8 mm stub by a 2 mm
  spring pin through its body, which leaves 4.75 mm of web. The stub
  turns in two ball bearings: one in a bracket in the rail layer, the other
  in a bracket in the pins' layer inside the loop's outline.
- **Sag guide:** without support, the upper strand would sag onto the gears:
  0.2 mm of slack in a 300 mm span gives several millimetres of sag
  (review F5). A UHMW-PE guide carries the strand over the train. It runs
  under the rollers, between the inner plates, and hangs from the rail-layer
  bracket. Its underside stands 2.3 mm above the gears' tips (check 28).

## 3. The line

Every option must give the four loops the same 1:2 ratio and the same sense,
from one selector.

| Option | Pro | Con | Verdict |
| --- | --- | --- | --- |
| **X: two clutches on each top shaft** | One place per side for the selector; the cross chain (ADR-0039) already links the top shafts | Two spurs and two clutches a side | **Recommended** |
| Y: one clutch on side A and a second cross chain at the bottom | One clutch | On side A the worm, the cross chain and the take-off do not fit along one shaft without a sleeve over the column shaft; the wheel blocks a parallel shaft | Rejected |
| Z: the selector on a bottom shaft | The handle chain stays short | Two chains rising side by side in the back region, about 1.5 mm apart | Rejected |
| A drop chain to the bottom shaft | Cheap, light | Its length is set by gear centres: 160.6 links, with nothing to adjust. A tensioner has no room across the width, and wear slack becomes lost motion at the bottom forks | Rejected for a drop shaft |
| A bevel and a countershaft at the bottom, then a spur pair up | Bevels throughout; the countershaft's angle sets any chain length | Across the width, the countershaft's spur meets the pinion, or the large bevel's hub enters the transfer layer at the bottom loop's strand | Rejected for a crossed pair |
| One vertical shaft down the middle | One shaft to both loops | Blocked by C3 and its link chain in the column layer, and by the lugs' paths | Rejected |

### Option X in detail

**Top shaft** (the worm shaft along the depth, at y 801.7, z 85.9):

| Part | x |
| --- | --- |
| Worm, idling, with its jaw hub and its locking gear (24 teeth) | 260–316 |
| Clutch 1, on a feather key | 317–333 |
| Front spur, 27 teeth, idling on a bush, with its jaw hub | 334–350 |
| Clutch 2, on a feather key | 486–502 |
| Back spur, 27 teeth, idling on a bush, with its jaw hub | 503–520 |
| Cross chain's sprocket | 549 |

**Top line:**

- **Front shaft:** on the top loop's centre line, y 774.85, 27 mm from the
  top shaft. It stands at z 88.7, so the front spur's tip reaches z 103.2.
  The shaft plate is pocketed 1.9 mm under it, 9 mm outside the plate's zone
  round the wheel's axle (checks 15, 16).
- **Bevel pair, HPC DB1-15/DB1-30:** the pinion ends the front shaft. The
  large bevel sits on the top drive shaft at x 451.75 on side A (431.75 on
  side B), on the tray side of the front shaft. Its rim is in the pins'
  layer, z 76.2–83.4. Its hub reaches z 70.7, inside the loop, 1.1 mm off the
  inner train's first gear (check 29).
- **Top drive shaft:** it runs from the rail layer's bracket, through the
  inner gear and the large bevel, past the pinion's toe (5.5 mm), to a
  bearing on the plate.
- **Inner train:** 2 meshes on side A, 3 on side B.

**Back and bottom:**

- **Back stub:** straight below the top shaft, 5 mm behind the top loop's back
  end axle. Its front bearing and that axle's plate bearing share one
  bracket. It carries the back spur's mate, as far forward as lug 1's back
  loop allows (6 mm), two bearings and a 16-tooth miter.
- **Drop shaft:** vertical, at x 544, from y 180 to 759. Miter pairs at both
  ends turn it from the stub, and turn the bottom shaft from it. Unlike a
  chain, a shaft has no length to match and no slack to take up.
- **Bottom shaft:** along the depth at y 164.2, z 85.9, from x 310.75. It runs
  under lug 0's back loop: 11.2 mm clear with new chains, 5.2 mm with the
  loop's idler at the end of its tension travel (check 17, and §8).
- **Crossed helical pair, HPC H1-10 and H1-20:** 45° right-hand, module 1,
  1:2, 21.21 mm between axes. The H1-10, its boss behind it, sits on the
  bottom shaft and turns the H1-20 on the bottom drive shaft at x 325.75. The
  H1-20 is in the column layer, z 79.9–99.9.
- **Inner train:** 3 meshes on both sides.

Clearances from the model, both sides:

| Against | mm |
| --- | ---: |
| Column loops (idlers at the end of their travel) | 5.2 |
| Lugs' paths | 16.1 |
| Worm wheel | 7.3 |
| Cross chain's sprocket | 6.0 |
| Carcass | 5.3 |
| Shaft plate | 1.9 |
| Transfer layer | 2.0 |

**Why not crossed gears at the top too:** a crossed pair would give side B
its sense without an idler. But the top loop needs 1.67 N·m, against HPC's
0.75 N·m indication for a 50-tooth H1 gear. The bottom loop needs only
0.36 N·m.

### Shafts, bores and what the fablab does

Each shaft is ground bar of one diameter, cut to length. No shaft is turned
or stepped: the reference fablab has no lathe.

| Shaft | Diameter | Gears on it |
| --- | --- | --- |
| Top shaft | 10 | worm and spurs idling on bushes; sleeves on a feather key |
| Front shaft | 8 | G1-27 (bore 8), DB1-15 (bore 8) |
| Top drive shaft | 10 | G1-20 reamed to 10, DB1-30 (bore 10) |
| Back stub | 6 | G1-27 on an 8 × 1 precision tube as a sleeve, miter reamed from 5 to 6 |
| Drop shaft | 6 | two miters reamed to 6 |
| Bottom shaft | 6 | miter reamed to 6, H1-10 (bore 6) |
| Bottom drive shaft | 8 | H1-20 reamed from 6 to 8 (3.5 mm of boss left), G1-20 (bore 8) |

What the fablab does:

- The drill press reams the bores and drills each gear's cross hole, for a
  spring pin or for its set screw's flat.
- The top shaft's keyway cannot be cut in the fablab. The top shaft is a
  catalogue precision shaft with a keyway, cut to length (open point 7).
- The spurs' webs keep 5.25 mm round a 14 mm bush; the inner gears keep
  3.75 mm round 10 mm (check 30).

## 4. Sense, ratio and side B

Side B is the mirror of side A across the width, and the cross chain turns
both top shafts the same way. The model works out each loop's sense from the
geometry (check 32):

- A spur mesh reverses the sense.
- A bevel or miter pair on crossing axes: each gear's pitch circle stands
  d from the apex along its own axis, and the driven speed is −ω₁ d₂ / d₁.
- The crossed pair, its small gear under the large one: right-hand teeth run
  along x + z at the contact, so the large gear turns at −ω₁ z₁ / z₂ about z.

Each part of the line, mirrored:

- **Top:** mirroring moves the large top bevel to the other side of the front
  shaft, which reverses side B's top loop. Side B's top train therefore has
  one idler more.
- **Drop shaft:** its miters lie in the x–y plane and do not change.
- **Bottom:** the crossed gears are right-hand on both sides. Like the worms,
  they keep the sense, so side B's bottom train is side A's.

The four loops turn at 0.5 of the top shaft, all the same way: 2 handle
turns per sprocket turn (check 33). All inner gears are one part.

## 5. Efficiency, forces and teeth

Path efficiencies are estimates; check 34 sets `transfer_efficiency` to the
worst. Every shaft and idler runs on ball bearings, 0.995 each.

| Path | Terms | Efficiency |
| --- | --- | --- |
| A top | 0.95 (handle shaft, clutch) × 0.97² (handle chain, loop) × 0.98³ × 0.96 × 0.995⁴ | 0.792 |
| A bottom | 0.95 × 0.97² × 0.98⁴ × 0.96² (miters) × 0.85 (crossed) × 0.995⁷ | 0.624 |
| B top | as A top, with the cross chain and one more mesh and shaft | 0.749 |
| **B bottom** | as A bottom, with the cross chain | **0.605** |

The crossed pair's 0.85 comes from (1 − μ) / (1 + μ) for μ 0.05 to 0.1
(estimate).

[drive-train-2d.scad](../../cad/assemblies/drive-train-2d.scad), with the
160 mm crank of ADR-0045:

- **Both transfers:** 14.0 N at the handle from the model, 14.8 N with the
  drag that the model leaves out: in "transfers" the top shaft also turns
  inside the held worm, and its bearings in the worm's bore drag at most
  about 0.12 N·m (estimate), 0.8 N at the handle. Against the 17 N of
  [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md).
- **The worm's thrust:** its 670 N go to its fixed housing through a thrust
  ball bearing at each end, not to collars on the shaft (ADR-0044). Plain
  thrust washers would drag 0.23 to 0.60 N·m under that load on every column
  step: 1.6 to 4.2 N more at the handle, over the 17 N. Rolling bearings
  (friction about 0.003) cost about 0.1 N (estimates).
- **The worst column step:** 15.4 N (was 16.5 N), about 15.5 N with the
  worm's thrust bearings.
- **K-01:** 67.3 s, unchanged.

**Teeth** (check 31): the Lewis formula is used, with form factor 0.29 and
one side carrying 75 % of a tray's force (estimates). The bevels take
Lewis's factor L / (L − b) for their tapered teeth. The top loop needs
1.67 N·m, the bottom one 0.36 N·m.

| Gears | Stress, MPa |
| --- | ---: |
| Top inner train | 71.9 |
| Bottom inner train | 15.7 |
| Top bevel pair | 109.3 |
| Front spur pair | 26.6 |
| Back spur pair | 5.8 |
| Miter pairs | 15.7 |

The allowed stress is 138 MPa: the safe working stress of steel gear teeth
in the Lewis formula at speeds under 0.5 m/s
([S-104](../00-framing/risks.md#sources)). The line's gears turn at under
0.1 m/s. The bevel pair is the most loaded, at 79 % of it.

HPC's own figures are lower: 0.57 N·m for a 20-tooth DB1 at 1000 rpm, and
0.75 N·m for a 50-tooth H1. The large bevel carries 1.67 N·m and the H1-20
0.36 N·m. These are wear figures at speed, which do not scale simply to
30 rpm. Both go to [R-43](../00-framing/risks.md#register).

**Backlash:** the forks move about 8 to 13 mm per millimetre of motion at a
gear's pitch line. So 0.05 to 0.1 mm of backlash in each mesh adds up to
0.4 to 1.3 mm at the forks over a train, against their 2 mm play
([R-44](../00-framing/risks.md#register)).

## 6. The selector

On each top shaft, one shift rod moves two clutch sleeves, two pins and a
blade:

| Position | Clutch 1 | Clutch 2 | Held |
| --- | --- | --- | --- |
| Columns | worm | free | the front and back spurs, by a pin each in a single hole |
| Transfers | front spur | back spur | the worm, by a blade in a tooth space of its locking gear |

- **Order of moves:** a pin or the blade enters before a sleeve leaves the
  part it holds, so no part is ever free.
- **The worm:** self-locking stops the wheel driving the worm. It does not
  stop the top shaft, turning inside the worm, from dragging it round. Its
  locking gear is a catalogue 24-tooth module 1 gear beside its jaw hub. The
  blade enters any of its 24 tooth spaces. While the blade finds one, the
  columns move at most 0.43 mm, within a quarter of the 2 mm fork play
  (check 10).
- **The end of a column step:** a step is 16.05 handle turns, so the top
  shaft stands at a different angle after each. C1 turns once a step
  ([column-line.md](column-line.md)). A single notch on C1's sprocket, read
  by a feeler, marks the end; only then may the lever leave "columns".
- **The end of a transfer stroke:** the spurs turn 4 whole turns a stroke
  (check 11). Each one's single hole meets its pin only at a stroke's end, so
  the lever can leave "transfers" only there.
- **Sleeves:** each is made of two catalogue jaw hubs, joined back to back and
  drilled in the fablab. The jaws engage without the spider.
- **Springs and both sides:** a spring sits between the lever's push-pull
  cable and each shift rod. It lets the jaws and the pins drop in as the
  handle is turned a little. The lever rests in its new position at once.
  Each rod shows a flag at the front of its strip when it is home, and the
  user turns the handle until both flags show. Side B's cable runs behind
  the back trays, beside the cross chain.

## 7. The handle

### Place

| Option | Pro | Con | Verdict |
| --- | --- | --- | --- |
| **Side A, low on the front strip, axis along the depth at z 66; a chain up the front region to the top shaft** | Within K-16 for every plinth; the front region takes the chain at x 31, 5.7 mm from the front and from lug 0's front loop | A chain, a lock disc and an indexing hub; the crank sweeps over the next cabinet's front | **Recommended** |
| On the top shaft's end, y 801.7 | No handle chain | A 160 mm crank sweeps through the worktop (underside at 840) | Rejected |
| A shorter crank under the flap | No chain to the top | 125 mm gives 19.8 N for the column step, over 17 N | Rejected |
| A removable crank | Nothing stands out when idle | A loose part; the lock needs a second sensor | Rejected |
| A crank on the cabinet's side panel | Faces nothing at the front | Faces the next cabinet in a run | Rejected |
| The axis further in, towards the trays | Less overhang | Parked, the crank would stand in front of the flap: z 66 keeps 8.9 mm beside it (check 6) | Rejected beyond z 66 |

### Crank and height

The crank is a Ganter GN 471.3-160 ([S-102](../00-framing/risks.md#sources)):

- 160 mm, aluminium, with a retractable grip of Ø 23 to 26 mm;
- its hub is bored 17 mm; GN 471.3 comes in 100, 125 and 160 mm;
- the crank idles on a 10 × 17 bush on the handle shaft. Its hub, Ø 35, has
  no room for an indexing plunger: GN 617's smallest has a 5 mm pin and an
  M10 body. The plunger is screwed into the arm, 27 mm from the axis, and
  its pin enters one of 24 holes of an index disc behind the arm;
- the index disc is 66 mm across, routed from the plate's aluminium and
  keyed to the handle shaft. Its 24 holes of 5 mm leave 2.07 mm between
  them. It stands 25 mm in front of the front (K-05; check 5) and 3 mm
  beside the flap's width, with 5 mm of clearance taken (check 35). The arm
  stands in front of it, from 32 mm;
- whether "160" is the crank's radius, axis to grip, is to read on the part.

K-16 is read on the grip's surface:

- The axis stands 380 + 160 + 15 mm above K-16's low end at the lowest plinth.
  The 15 mm are the grip's 13 mm radius plus 2 mm. This puts the axis at
  y 575 at the model's plinth.
- At a 100 mm plinth, the grip's lowest surface is at 382 mm (check 1); at
  150 mm, its highest is at 778 mm (check 2).

The handle chain runs between fixed centres. The handle shaft's bearing
bracket is slotted along the chain to tension it. Slack there is lost motion
at the handle only, upstream of both lines, so it shifts neither the
columns' phase nor the forks'.

### The overhang, the flap and parking

While cranking, the grip's axis passes 99.7 mm beyond the cabinet's outer
side (its surface 113 mm), over the next cabinet's front, and 119 mm over the
flap's width. The next cabinet's door or drawer pulls must not stand in that
sweep: assumption [AS-08](../00-framing/scope.md#assumptions).

A crank left anywhere but down blocks the opening flap over a wide sector
of its rest angles. So the crank releases the flap:

- The flap's catch is a latch that only the parked crank lifts, through a cam
  on its hub and a rod through the front.
- To park, the user pulls the plunger, swings the arm down and lets go; the
  shaft does not turn. A pull knob needs a hook or pinch grip, which
  [K-17](../00-framing/README.md#success-criteria)'s closed fist does not
  give (open point 3).

Parked within half an index step (7.5°) of straight down, the crank stays
8.9 mm beside the flap's width (check 6) and inside the cabinet's width.
Between openings the crank may be left out; it then stands in the sweep of
AS-08 until the flap is next opened.

### The flap's interlock and the lock

The flap opens only with the lever in "columns" (ADR-0046): its catch also
needs both shift rods home in "columns", side A's directly and side B's
through a second push-pull cable. The lever leaves "transfers" only at a
stroke's end. So with the flap open:

- the spurs' pins hold both transfer lines at a stroke's end;
- the self-locking worms hold the columns against their load;
- the handle lock holds the handle, so no one turns the columns by the crank.

The handle lock is ADR-0023's latch, moved by the flap:

- It is a spring pawl that drops into one of 24 radial notches of a disc
  keyed to the handle shaft.
- The disc is 66 mm across, routed from the plate's 6 mm aluminium, and sits
  between the front and the handle chain (check 7).
- The pawl drives nothing, so it may rest anywhere within a notch: the
  columns move at most 0.43 mm, within a quarter of the fork play (check 9).

A tray pushed by hand moves its forks only by the backlash of the train
after the spurs (R-44). This is measured on the mock-up against
[SC-51](../01-scenarios/README.md#scenarios).

If a tray jams mid-stroke, the flap stays shut. The user turns the handle
back to the stroke's start, which is also a stroke's end, and the lever can
return to "columns".

## 8. The column chains' wear limit

The bottom shaft passes 11.2 mm under lug 0's back loop. As the column
chains wear, ADR-0042's tension blocks bring each bottom idler down by half
the loop's elongation. At 3 %, the limit ADR-0042 assumed, that is 17.4 mm,
and the loop would reach the shaft. Two other answers were tried:

- **Tensioning that loop at its top idler:** its 145 mm tension block would
  cut 23 mm into a coupler's backing guide.
- **Moving the bottom shaft lower:** a larger crossed pair (H1-15/H1-30)
  brings the small gear within 4 mm of the carcass bottom.

So the column chains are replaced at 1 % elongation, all eight together:
both sides, since the trays rest on both and the sides are timed together.
The idlers come down 5.8 mm at that limit. The blocks' slots are cut to
6 mm of travel (was 20), and their end is a stop: a user who goes on
tensioning cannot bring the loop nearer the shaft than 5.2 mm (check 17).
The 1 % is set by this room, not by the chains' life. How soon a lightly
loaded, hand-turned chain reaches it is unknown:
[R-45](../00-framing/risks.md#register).

## 9. The shaft plate

The line's bearings on the plate, the front spur's pocket and the shafts'
run are zones of [shaft-plate.scad](../../cad/parts/shaft-plate.scad),
shared through transfer.scad. The back stub's zone overlaps the top back
axle's: one bracket carries both bearings. The carcass screws on the plate's
grid fall from 32 to 24, against at least 20.

## 10. Bought items, cost and open points

Counted for both sides. They now have IDs H-30 to H-57 in [`bill-of-materials.scad`](../../cad/assemblies/bill-of-materials.scad).

| Item | Count | Source |
| --- | --- | --- |
| Bevel pairs DB1-15/DB1-30, module 1, steel | 2 | [S-101](../00-framing/risks.md#sources) |
| Miter pairs 16/16, module 1, steel | 4 | [S-103](../00-framing/risks.md#sources) |
| H1-10 and H1-20 crossed helical gears | 2 of each | S-101 |
| G1-27 spur gears, 27 teeth, module 1 | 8 | S-101 |
| G1-20 spur gears of the PG range, 20 teeth, module 1 | 15 (side A 3 at the top and 4 at the bottom, side B 4 and 4) | S-101 |
| 24-tooth spur gears, module 1, as the worms' locking gears | 2 | S-101 |
| Jaw hubs | 8 for the sleeves, 6 for the worms' and spurs' jaws | S-101 |
| Crank GN 471.3-160, plunger GN 617 | 1 each | S-102 |
| Handle chain and sprockets, pawl | 1 set | |
| Push-pull cables, lever | 2, 1 | |
| Keyed precision shafts (the top shafts), ground bar 6, 8 and 10 mm | 2, and by the metre | |
| Ball bearings and bushes | about 50 | |
| Thrust ball bearings for the worms, 10 mm bore | 4 | |

The lock disc and the crank's index disc are routed from the plate's aluminium.
Their prices are in [drive-cost.md](drive-cost.md). Together with the aluminium of
[R-40](../00-framing/risks.md#register), they press on
[K-12](../00-framing/README.md#success-criteria). The cost question is
[Q-04](../00-framing/scope.md#open-questions).

Open points, for the transfer, selector and handle slices:

1. The brackets:
   - in the rail layer and in the pins' layer, for the inner trains, the sag
     guides and the drive shafts;
   - the bevel pair's and the miters' common brackets, with shims for their
     mounting distances ([R-42](../00-framing/risks.md#register));
   - the bottom shaft's;
   - the handle shaft's slotted bracket.
2. The top shaft's bearings and the worm's housing with its two thrust ball
   bearings (drive slice).
3. The lever and the crank release:
   - the lever's place and its force with a closed fist
     ([K-17](../00-framing/README.md#success-criteria));
   - the cables' routing and the flags;
   - a crank release that a closed fist can work: a lever-operated plunger,
     or an arm pushed in to release.
4. The pawl, C1's end-of-step feeler, the flap's catch and its rods.
5. The two sides' timing at assembly against the 2 mm fork play, and the
   tensioning of the transfer loops, now driven at an end (drive-layout.md
   §6, point 8).
6. The bevels', miters' and crossed gears' mounting distances, bores, bosses
   and ratings, from the maker's sheet before ordering. The miters' 16 mm
   mounting distance is an estimate.
7. A catalogue source for the keyed top shafts, cut to length. If none is a
   catalogue part, a hexagon bar and sleeves with a hexagon bore.
