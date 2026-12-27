# Top transfer stiffness and tipping

This is a design study written after parts slice 1
([ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md),
[ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)).
It settles the four points that slice left open:

- **The tray wall's bending.** The lug model reported about 0.13 mm at the top lug rail as an estimate, outside its checks ([tray-support.md](tray-support.md), section 3).
- **The flat-bar standoff** under the top lug rail sags 0.11 mm, but only 0.04 mm was left for it.
- **Tipping at places 1 and 2**, the middle places of each column, where nothing holds a tray ([tray-support.md](tray-support.md), section 2).
- **The corner test**, which was to measure the wall before anything was chosen.

[ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md)
records the choice for the roll, and
[ADR-0035](../decisions/0035-leave-places-1-and-2-without-a-tipping-restraint.md)
the one for tipping. Figures come from the models (`cad/lib/parameters.scad`,
`cad/parts/lug.scad`, `cad/parts/top-lug-rail.scad`,
`cad/assemblies/side-view-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`),
unless marked as an estimate made here. They use the 3.4 kg tray with its top
frame and the 10 kg design load centred 50 mm from the tray's front face, the
worst case of [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md).

## 1. The question is the whole tray, not the wall

A lug reaches 84.4 mm from the inner face of the tray wall to its pin. The tray
hangs from four such cantilevers. Each lug's root moment turns the lug about
the tray's depth axis relative to the tray. This study calls that turn the
**roll**. The side wall bends out of its plane, the floor bends across the
tray, the contents sag the floor further, and the screwed joints give. The
parts slice looked at the first of these alone, and only at the top transfer.

The root moments per lug:

| Case | Front lug | Back lug |
| --- | --- | --- |
| At rest, load against the front wall | 5078 N·mm | 469 N·mm |
| Top transfer, combined case of ADR-0031 | 2931 N·mm (the frame pulls it up, 70.9 N at 41.35 mm) | 2015 N·mm (rail up, frame down) |

The rest case is the larger, and it is held for months, so the plywood creeps.
[EN 1995-1-1](../00-framing/risks.md#sources), table 3.2, gives a creep factor
kdef of 0.8 for plywood in service class 1 (a heated room): a held deflection
ends up 1.8 times the deflection measured at loading ([S-90](../00-framing/risks.md#sources)).
The same standard doubles kdef for joints between members of the same creep
behaviour, which the screwed plywood joints are (to confirm in the source).
The model carries 0.8 for the tray as a whole; the hang test measures the creep
of the real tray, joints included.

The roll shows in three places, through the 43.05 mm between the side frame's
groove (41.35 mm from the wall) and the pin (84.4 mm):

- **At rest, the side frame comes down and pitches.** Each groove drops by the lug's turn times 43.05 mm. With the load at the front, the front lug turns about 11 times as much as the back one, so the frame pitches nose down. Its runner end comes nearer the runner rail at the bottom places, and the back end of its tab rises towards the lip at the top places.
- **At the top transfer, the tray front comes down.** The back lug turns about its rail contact and the frame passes that on as a lever. Both roots also sit lower than their contacts by the turn times the distance. The front lug's end, on the other hand, rises.
- **The tray sits lower in its column.** The gap between stacked trays is 32.05 mm against the 25 mm of K-05, so this matters only through the two effects above.

## 2. How stiff is the bare box? Estimates

Roll stiffness is given as N·mm per radian at a lug root: 1.0e6 N·mm/rad means
1 mrad of turn per N·m. These estimates are made here, for the front lug at rest:

| Path | Estimate | Note |
| --- | --- | --- |
| Side wall, a 100 mm strip standing on the floor up to the lug | 1.22e6 front lug, 0.80e6 back lug | `lug.scad` |
| Floor, bending across the tray under both lugs of a side, joints fixed | 0.73e6 per side | `lug.scad` |
| The contents' own sag | 3.7 mrad at the floor's edge | `lug.scad`. 10 kg spread across the floor. The pins hold the tray from outside the walls, so the cross-section bends one way everywhere: the contents turn the floor's edges, and with them the walls and lugs, the same way as the lug moments |
| Screwed joints, floor to wall and wall to wall | not estimated | Rigid in every figure here |

Added up, the bare box gives about **0.33e6** at the front lug (`lug.scad`).
A plane frame of the cross-section (beams for the floor and a 100 mm strip of
wall, joints rigid, the pin as the support, an estimate made here) gives 0.36e6,
or 0.42e6 without the contents. The hand figures span 0.33e6 to 0.39e6, before
any give in the joints.

A first draft of this study counted the contents as a relief and put the box
at 0.43e6 to 0.94e6. The review corrected the sign
([02-openscad-modeling-top-transfer-stiffness](../reviews/02-openscad-modeling-top-transfer-stiffness.md), S2).

## 3. What the side strips can carry

The side view carries the roll with one design stiffness per lug root,
`tray_roll_stiffness`, and the creep factor 0.8. The plays have no room for the
bare box:

- **At 0.35e6** the tilted top tray leaves 23.9 mm to the tray below (K-05 asks 25), even with a 9 mm tilt allowance, a 3.5 mm runner drop and a 1.6 mm lip play.
- **The lead-in.** A front lug lands on its pin as low as 3.945 mm against its 4 mm lead-in. The lead-in cannot grow: the lug's flat underside on a pin or rail is down to 2.51 mm against the 2.5 mm asked.
- **The floor of the side strips** is about 0.7e6 N·mm/rad, with the plays set for it (below).

So the tray needs a stiffener (section 4). With the top frame, the side view
carries a design value of **0.7e6**:

| Effect at 0.7e6 | Value | Taken by |
| --- | --- | --- |
| Runner end comes down at rest, crept, worst end | 0.832 mm | Runner rail drop 1.2 → 2.0 mm (runner margin 0.260 mm against 0.25) |
| Tab's end under the lip rises at rest, crept | 0.218 mm | Lip play 1.05 → 1.26 mm (lip margin 0.265 mm against 0.25) |
| Tray front comes down at the top transfer, the rest's creep included | 0.705 mm | Tilt allowance 4.1 → 5.65 mm (front drop 5.640 mm) |
| Front lug's end rises at the top transfer | 0.087 mm before creep, 0.320 mm crept | The lead-in check counts the 0.087 mm |

The tilt allowance also takes the larger lip play and the standoff's share
(section 5). Items lose 1.55 mm, from 124.6 to 123.05 mm, and K-02 falls from
24.4 % to 24.14 % (target 24 %). The tilted tray leaves 25.63 mm to the tray
below.

These margins sit at their limits on purpose: they are set for a value the
hang test will replace. A breaking run at 0.65e6 fails the runner margin, and
one at a creep factor of 1.0 fails it too.

## 4. Stiffeners

| Option | How | Estimate made here | Cost |
| --- | --- | --- | --- |
| **S5 Top frame** | Steel flat bar 20 × 4 mm laid on the side and back walls' top edges, the walls cut 4 mm lower so the tray keeps its height; screwed down into the walls with 4 mm wood screws; corners joined with preloaded M4 screws | About 2.6e6 at the front lug (the plane frame of section 2, with the bar as a spring at the wall's top: a cantilever from the back corner to the front lug, 162 mm, 395 N/mm), joints rigid. Section 9 corrects it: the bar ends where the wall slopes, and the grillage of the whole box gives 1.46e6 to 1.61e6 with rigid corners | 0.40 % of a tray's inner volume (`side-strip-plan-2d.scad`), against 0.59 % left by K-02; 0.5 kg per tray; three cut parts per tray, no new screw size or tool. Slice 2 (ADR-0036, ADR-0037): 0.55 % with the corner plates, 0.52 kg, five cut parts, 3.5 mm wood screws |
| S5 with an angle | L 20 × 20 × 3 set in the top inner corners | Stiffer | 3.4 % of the volume: K-02 under 24 % |
| S1 Tube frame | 20 × 20 × 2 steel tube along each side wall at mid height, bolted to both lugs' short legs | About 3.6e6 | About 3.1 % of the volume |
| S4 Thicker boards | 12 mm walls and floor | Floor 2.4 times stiffer | 3 mm of height and 6 mm of width: K-02 under 24 % |
| S3 Couple into the floor | The lug's short leg carried down to the floor | — | The floor is the soft member: it bends all the more |
| Stiffer joints | Routed housings for the floor, more screws | Removes the joints' give only | The floor and the contents alone hold the box under 0.5e6 |

S5 with the flat bar is the stiffener: the only one within K-02. The bar
overhangs the inner volume by 11 mm over its top 4 mm, so an item of full
height cannot stand tight against a side wall. The design value of 0.7e6 is a
quarter of the frame's estimate, to leave room for the screwed joints' give and
the corners'.

## 5. The flat-bar standoff: a larger share

The flat bar is 111.6 × 4 mm. It reaches 58.8 mm from the shaft plate to the
top lug rail, and it sags 0.108 mm under the rail load (199.9 N per back lug).
The options:

- **Thicker:** 5.6 mm is needed, but the front lug passes 5 mm under it at the back top place. Its thickness is set by that clearance.
- **A support under its free end:** that is where the lug passes.
- **Wider:** 2.7 times wider, about 300 mm, which runs into the post and the pins.
- **A larger share of the support sag.** The support sag goes from 0.15 to 0.22 mm, so the standoffs get 0.11 mm. This costs 0.27 mm of front drop and 0.20 mm more for the front lug's landing (both included in section 3).

The larger share is chosen. `top-lug-rail.scad` now checks the flat bar against
it: 0.108 mm against 0.11 mm. Its root is taken as fixed. The next slice, with
the shaft plate, keeps to it: the joint to the shaft plate needs about
1.8e8 N·mm/rad, or the share is taken from elsewhere.

## 6. Tipping at places 1 and 2

At rest a tray hangs on its four pins, held from below only. With the 3.4 kg
tray (`side-view-2d.scad`):

- **The threshold.** 10 kg tips the tray forwards if centred within 38.0 mm of the tray's front face (29 mm from the wall's inner face).
- **What that takes.** A load packed against the front wall over the tray's width (328 mm) and the item height tips the tray only if it is denser than 4.04 kg per litre, at the worst depth. Backwards it is somewhat easier, about 3.3 kg per litre (an estimate: the low front wall puts the tray's own centre of gravity behind mid-depth). Kitchen goods as stored are far lighter: water and filled jars about 1, salt and sugar in bags about 1 to 1.3, honey about 1.4 (estimates). Only metal or stone objects stood on edge against a wall come near.
- **If it happens.** A tipped tray rides with its back against the tray above. It jams at the column's next transfer or against the lip. No one is hurt, since places 1 and 2 lie behind the fixed front.

The two answers that tray-support.md asked for:

- **P1, a tipped tray stays clear until a restrained place.** It does not.
- **P2, vertical guides in the runner layer.** Fixed strips beside the side frames' front and back edges over the middle places would stop a tray at about 3°. That makes six strips, a coverage check over the cycle, and work in the 32 mm gap between the columns.

Chosen: **P0, no restraint** (ADR-0035), with the user instructions of Step 4
and a test on the mock-up of Step 2: a tray tipped by hand at place 2, the
handle turned slowly with a spring scale on it, to see where it jams and what
gives first. P2 replaces P0 if a part breaks under the 20 N of K-03.

The bottom places change with the larger runner drop. A tray tipping there
stops on the runner rail at about 2.9°, its far end about 8 mm up (scaled from
the side view's 1.8 mm figures). That leaves about 24 mm to the tray above. The
bottom places lie behind the fixed front, so K-05 does not apply there, and the
trays do not touch.

## 7. The hang test

The hang test replaces the corner test. It runs on a mock-up in Step 2, before
the side strips' slice, so that the plays are set from a measured value.

**Rig.** One tray built as designed: 9 mm birch plywood (EN 636-2), screwed as
the tray slice will specify, the top frame, the four lugs (P-01), and the mat.
A rigid frame carries four 8 mm steel round bars at the pins' places, 84.4 mm
out from the walls' inner faces and 106 mm apart along the depth. Dial gauges
reading 0.01 mm, or lever gauges reading 0.002 mm, are fixed to the frame at:

- each front lug's top face, two gauges 20 mm apart close to the wall, whose difference gives the lug's turn: the lug's own bending between them is negligible;
- the tray front, under the floor at the front wall.

A thermometer and a hygrometer stand by the rig.

**Steps.**

1. Hang the empty tray, without its side frames, and zero the gauges. Weigh the load.
2. Put 10 kg against the front wall, spread over the width, centred 50 mm from the tray's front face (filled jars or sand bags). Read within one minute, with the temperature and humidity.
3. Leave the load for 7 days. Read every day, with the temperature and humidity.
4. Unload, and read again after one day.
5. Repeat steps 1 to 4 with the load against the back wall.
6. Emulate the top transfer:
   - Fit the side frames (P-05) with their brackets (P-02), and zero the gauges again with the empty tray on its four bars.
   - Lay the back lugs on a 6 mm steel bar at the rail's place (52.5 mm out).
   - Fix a stop 1.26 mm above the side frames' tabs, standing for the lip.
   - Take the front bars away and put the load against the front wall.
   - Read the tray front and the front lugs' turn, the gauges moved to the lugs' ends beyond the side frames.

**Reading.** The stiffness is the load's root moment over the turn the gauges
read. The gauges are zeroed with the empty tray hanging, so they read the load
alone. Its root moment comes from the weighed load and its measured centre: at
10 kg centred 50 mm from the front face, 4374 N·mm on the front lug. At 0.7e6
the side view predicts, read at once:

- the front lug turns 6.25 mrad: 0.125 mm between the two gauges, read to about ±8 % with 0.01 mm gauges;
- the back lug turns 0.33 mrad the other way;
- in step 6, the lugs turn 1.6 and 3.4 mrad from the empty tray at rest, and the tray front does not come down further (0.03 mm up).

The ratio of the 7-day reading to the first gives the creep so far.

**Decision ladder.**

- **At least 0.7e6 N·mm/rad, and the 7-day ratio at most 1.5:** re-tune the plays from the measured value, with the creep factor 0.8, and run the models again.
- **At least 0.7e6, but a 7-day ratio over 1.5:** take the final creep as twice the creep at 7 days, set `plywood_creep` to it, and re-tune.
- **Under 0.7e6:** first look at the frame's corners (the corner test of ADR-0037) and the box's screws, the two places where section 9 puts the give. Then enlarge the frame (flat bar 20 × 5, gussets at the corners), measure again, and come back to this study if it still falls short. This step was added by section 9.

Each further tray gets a one-reading check at assembly: 10 kg against the front
wall, the front lug's turn within 20 % of the first tray's.

## 8. Summary of the changes

| Parameter | Was | Now | Why |
| --- | --- | --- | --- |
| `tray_roll_stiffness` | — | 0.7e6 N·mm/rad | Design value of the framed tray, to measure by the hang test |
| `plywood_creep` | — | 0.8 | kdef, EN 1995-1-1 table 3.2 (S-90) |
| `top_frame_bar` | — | 20 × 4 mm | The trays' top frame (S5) |
| `tray_mass` | 3 kg | 3.4 kg | The top frame |
| `runner_rail_drop` | 1.2 mm | 2.0 mm | The runner end comes down 0.832 mm at rest |
| `hold_down_gap` | 1.05 mm | 1.26 mm | The tab's end rises 0.218 mm at rest |
| `top_support_sag` | 0.15 mm | 0.22 mm | The flat-bar standoff gets 0.11 mm |
| `tilt_allowance` | 4.1 mm | 5.65 mm | Roll, lip play and support sag |
| Item height | 124.6 mm | 123.05 mm | Follows the tilt allowance |
| K-02 in the model | 24.4 % | 24.14 % | Follows the item height |

ADR-0031's open point is closed: the lug stays screwed to the plywood wall,
and the tray gets a top frame.

## 9. The whole box: a grillage (parts slice 2)

Drawing the tray's parts ([ADR-0036](../decisions/0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md),
[ADR-0037](../decisions/0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md))
showed two gaps in sections 2 and 4:

- **The side bar cannot reach the front lug.** In front of `side_full_x` (78.7 mm) the side wall slopes down to the front wall. A bar on its top edge therefore ends 22.7 mm behind the front lug, not at it.
- **The plane frame of section 2 leaves out the back wall.** It treats the tray as a long section. The back wall holds the floor's back edge and the side walls' back edges in its own plane, 157.5 mm behind the front lug.

`scripts/tray-roll-grillage.py` models the whole box as a grillage
([ADR-0038](../decisions/0038-run-the-study-scripts-in-python-with-numpy-and-scipy-from-the-devcontainer.md)).
It reads its inputs from the shared parameters, through
`scripts/tray-roll-grillage-inputs.scad`.

- **The plates.** Each plate is a grid of beams on a 12 mm mesh. Each beam carries its plate strip's bending both ways and its twist; crossed bars in each cell carry the in-plane shear.
- **The lugs and the frame.** Each lug's short leg is a rigid patch of its side wall, as tall as the leg. The frame bars are beams on the walls' top edges, held by their screws.
- **The joints.** The box's screwed joints are rigid, hinged, or slipping. Slipping joints are tied by each screw's slip modulus, 1000 to 2300 N/mm, one screw every 65 mm. EN 1995-1-1's table 7.1 gives about 1600 N/mm for a 3.5 mm screw in timber of this density (S-91).
- **The loads.** The tray hangs from its lugs, with the rest moments at the roots. The 10 kg lies on the floor in front of 100 mm for the cases with the load at the front, and over the whole floor otherwise.
- **The plywood.** It takes 9000 N/mm² in bending and 520 N/mm² in shear (EN 12369-2 as quoted by S-95). Both are estimates, like the slip modulus.

Checks of the method, all printed by the script:

- On a simply supported square plate under a central load, with the shear modulus of an isotropic plate, the grillage deflects 1 % more than Kirchhoff's plate.
- Without the front and back walls, joints rigid, it gives 0.37e6, against 0.36e6 for the plane frame of section 2.
- A mesh of 8 mm changes the results by 1 to 3 %.
- A shear modulus of 620 N/mm² changes the bare box by 3 % and the framed tray by 1 %.

| Case, front lug at rest | Roll stiffness |
| --- | --- |
| Bare box, joints rigid, without the front and back walls (section 2's case) | 0.37e6 |
| Bare box, joints rigid, the back wall only | 1.32e6 |
| Bare box, joints rigid | 1.57e6 |
| Bare box, joints hinged | 0.95e6 |
| Bare box, screws slipping at 1000 / 2300 N/mm | 0.67e6 / 0.75e6 |
| With the top frame on its screws, corners rigid, box screws slipping at 1000 / 2300 N/mm | 1.46e6 / 1.61e6 |
| The same, corners as free as the box's joints | 0.65e6 / 0.74e6 |

The back wall makes most of the difference from section 2. Once the joints
slip, they decide the bare box's figure, and the frame's corners decide what
the frame adds: with free corners it adds nothing.

The design value of 0.7e6 stands. The bare box only reaches it, before the
creep of its screwed joints: EN 1995-1-1 doubles kdef for joints (S-90),
where the plays carry 0.8. The framed tray has more than twice the design value. The margin covers
what the grillage leaves out: the plywood's shear modulus, the screws' real
slip, the lug's root in the plywood (which `lug.scad` counts apart), and the
joints' creep.

The grillage also gives the loads that ADR-0036's and ADR-0037's parts are
checked for. The worst case is at rest with the load against the front:

| Load, box screws slipping at 1000 / 2300 N/mm | At rest, load at the front | Load in the middle | Top transfer |
| --- | --- | --- | --- |
| Moment at each back corner of the frame | 4.10 / 4.10 N·m | 3.15 / 3.09 N·m | 3.01 / 2.99 N·m |
| Force across the side bar at the corner | 43 / 42 N | 37 / 37 N | 34 / 34 N |
| Largest load on a screw holding a bar to a wall | 30 / 31 N | 19 / 20 N | 19 / 18 N |
| Largest pull along a box screw | 31 / 44 N | 23 / 25 N | 21 / 34 N |
| Largest load across a box screw | 22 / 37 N | 14 / 23 N | 22 / 37 N |

`cad/lib/parameters.scad` carries them as `top_frame_corner_moment` (4.1 N·m),
`top_frame_corner_force` (45 N), `frame_wall_screw_load` (31 N),
`box_joint_axial` (45 N) and `box_joint_lateral` (37 N).

A first version of this section came out of a script that made the back lug's
patch 23 mm too tall and took the plywood's shear modulus at 620 N/mm². It put
the bare box at 0.89e6 to 1.06e6 and the framed tray at 1.64e6 to 1.85e6. The
review corrected it ([02-openscad-modeling-parts-slice-2](../reviews/02-openscad-modeling-parts-slice-2.md), F3).

What this changes:

- ADR-0034 stands: the frame, the design value and the hang test. Only the estimates move. The frame's drops from 2.6e6 to 1.46e6–1.61e6, and the bare box's rises from 0.36e6 to 0.67e6–0.75e6.
- The frame works only if its back corners are rigid. ADR-0037 joins each corner with a plate under both bars and preloaded M4 screws, and adds a corner test to the hang test's mock-up.
- The hang test's branch under 0.7e6 (section 7) now points first at the corners and the box's screws.
