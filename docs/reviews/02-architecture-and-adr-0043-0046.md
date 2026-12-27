# Review: ADR-0043 to ADR-0046, the transfer line, selector, handle and lock (architecture-and-adr), round 2

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr` (with `project-conventions`)
- Inputs: `docs/decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md`;
  `docs/decisions/0044-select-the-motion-with-two-clutches-a-side-and-pin-the-idle-parts.md`;
  `docs/decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md`;
  `docs/decisions/0046-lock-the-handle-with-a-64-notch-disc.md`;
  `docs/02-design/transfer-line.md`; the uncommitted edits to
  `docs/00-framing/risks.md` (R-37, R-41, R-42, R-43, S-101, S-102, S-103),
  `docs/00-framing/scope.md` (AS-08), ADR-0041 and ADR-0042 (dated notes),
  `docs/02-design/README.md`, `mechanism.md`, `drive-layout.md`, `parts.md`,
  `docs/decisions/README.md`, `CHANGELOG.md`. Read for the figures:
  `cad/assemblies/transfer-line-2d.scad`, `cad/lib/transfer.scad`,
  `cad/lib/parameters.scad` (transfer line section),
  `cad/assemblies/drive-train-2d.scad`, `cad/parts/shaft-plate.scad`. Read for
  context: ADR-0021, ADR-0023, `docs/00-framing/README.md` (K-xx, C-03, the
  reference fablab), `docs/01-scenarios/README.md`, `column-line.md`
  (interlock), the round-1 report `02-architecture-and-adr-0043-0044.md`.
- Verdict: changes required

## How the figures were checked

All runs used `build/probe/gate.sh` (the `carousel-dev` image,
`openscad --hardwarnings`) from the repository root.

| Run | Result | Document claim |
| --- | --- | --- |
| `transfer-line-2d.scad`, defaults (`build/probe/last-transfer-line-2d.echo`) | 32 CHECK lines, no ERROR or WARNING, 7 INFO lines | "32 checks": match |
| the breaking runs in the model's header | 22 listed; each stops with ERROR on the check its comment names | study and CHANGELOG say **23** (F15) |
| `drive-train-2d.scad` | 7 checks OK; column step 15.4428 N; transfers 14.3656 N; K-01 67.3481 s; wheel 10.7164 N·m | 15.4 N, 14.4 N, 67.3 s: match |
| `shaft-plate.scad` | 40 checks OK; 24 carcass screws; "top transfer shafts: room outside the column chain's wrap 11.3263 mm; the zones drawn overlap the top idlers" | 24 screws, 11.3 mm: match |
| `transfer-line-2d.scad -D gear_face=8` (the catalogue face, F5) | stops: "the line's parts inside the carcass … 4.54289 against 5"; the inner gears would also end at z 69.6, over the transfer layer's 69.4 | not in the documents |

Figures compared with the model's echo, all matching: K-16 382 / 778 mm;
handle axis y 575, z 66; overhang 99.7 mm (surface 113 mm), 119 mm over the
flap; park gap 8.90 mm; handle chain 5.67 mm; lock play 0.0804 / 0.4961 mm
(half a notch), and one notch 0.16 / 0.99 mm; worm pin 0.4286 mm; spurs 4
whole turns; front shaft z 88.69, pocket 1.887 mm; large bevel x 431.75 /
411.75, rim z 76.19–83.42, hub 70.69; pinion toe 5.53 mm; back stub from x
501.75 (5 mm behind the axle's surface), drop shaft x 542.75, y 180.2–758.7;
bottom shaft y 164.24; H1-20 z 79.9–99.9; clearances 5.17 (loops), 16.1
(lugs), 7.93 (wheel), 7.08 (cross chain), 5.80 (carcass), 1.9 (plate), 2
(transfer layer); webs 7.25 / 3.75 mm; Lewis 95.9, 21.0, 76.7, 35.5, 7.8,
15.7 MPa; loop torques 1.669 / 0.365 N·m; senses all −0.5; ratios all 2;
path efficiencies 0.772, 0.608, 0.730, 0.590.

Arithmetic checked by hand:

- Side B bottom path: 0.95 × 0.97³ × 0.98⁵ × 0.96² × 0.85 × 0.995⁸ = 0.590
  (3 chain stages, the back spur pair and 4 inner meshes, 2 miter pairs, the
  crossed pair, 8 shafts: stub, drop, bottom shaft, drive shaft, 3 idlers,
  the end axle). Right.
- Top bevel sense, side A: front shaft −ω about x; contact at (apex − 15 in
  x, − 7.5 in z): the drive shaft turns at +ω/2 about z, then 3 inner meshes
  give −ω/2, as check 30. The side-B argument (the cross chain gives both top
  shafts the same ω about x, the opposite of a mirrored input, so side B needs
  one reversal: an idler at the top, a same-hand crossed pair at the bottom)
  is right.
- Parts count: bevel pairs 2, miter pairs 4, crossed pairs 2; 27-tooth spurs
  8; 20-tooth inner gears 4 + 5 + 5 + 5 = 19; 27 spur gears plus the lock
  disc. Right (round-1 F11 is obsolete).
- Crossed pair: m z / (2 cos 45°) gives 14.14 and 28.28 mm, 21.21 mm between
  axes. Right.

Sources checked on the web, 2026-12-27:

- HPC Europe H1 sheet, catalogue Tome 2025 page 325
  (https://shop.hpceurope.com/pdf/gbPDFauto/H1%2Epdf, read with `pdftotext`):
  H1-10 steel 10 teeth, PCD 14.14, external 16.14, boss Ø 11, bore 6, list
  27.17; H1-20, PCD 28.28, boss Ø 15, bore 6, list 35.87; face 12, boss 8,
  overall 20; 20NCD2; "a helical gear with a 45° RH angle meshes with a second
  identically angled gear"; torque indication 0.747 N·m for 50 teeth at 1000
  rpm. S-101 matches. (The sheet's H1-9 line repeats the H1-10's PCD, a
  catalogue typo of no consequence here.)
- HPC DB sheet (https://shop.hpceurope.com/pdf/gbPDFauto/DB%2Epdf): DB1-15
  bore 8, hub 14, E 24, face 5.03; DB1-30 bore 10, hub 25, E 18; steel 60C40;
  torque indication **0.57 N·m for 20 teeth, module 1, at 1000 rpm**. S-101's
  figures match; the rating is not used anywhere (F10).
- HPC G1 sheet, module 1 spur gears, pages 234–236
  (https://shop.hpceurope.com/pdf/gbPDFauto/G1%2Epdf): 20NCD2 range G (8 mm
  face and a 12 mm hub, 20 mm overall) and PG (plain, 8 mm face), G1-20 bore
  8, G1-27 bore 8, G1-64 boss 30, bore 10; economy range G1-xx/ECO, C45, **15
  mm face**, 25 mm overall. No 6 mm face (F5).
- Ganter GN 471.3 page (URL of S-102): lengths 100, 125, 160; for 160: bore
  B17 H7 or square V17 only, d2 35, d3 39, grip GN 598 Ø 26; a spring holds
  the grip in both end positions; **no indexing plunger or prepared hub is
  offered**, a GN 110 cross hole is a special order. The page does not say
  whether "l" is the axis-to-grip distance (F12).
- Conrad 237271: the Conrad page answers 403; a Conrad table found by search
  lists 237271 as a Reely steel bevel pair, module 1, 16/16, bore 5 mm,
  outside Ø 17.4 mm; Digitec/Galaxus list the same maker's number as a pair.
  S-103 matches; it gives no URL for 237271 (F16).

## Round-1 findings

| Round 1 | Status | Note |
| --- | --- | --- |
| F1 unbacked middle drive | resolved | Each loop is driven at its back end sprocket, wrapped by half; the middle drive is a rejected option with its reason (ADR-0043 option 1, study §2). |
| F2 back stub through the end axle | partly open | The stub now starts 5 mm behind the top back axle's surface and the four axles are drawn, but nothing checks them, and their bearings are not drawn (F6). |
| F3 side B's 13-14-13 train | resolved | One more 20-tooth idler on side B's top train; the crossed pair's hand serves the bottom; webs checked (check 28). |
| F4 idle worm not held | partly open | The worm's 24-hole disc and pin hold it; the worm's thrust path and the drag of the top shaft turning inside it under the column load are not stated or counted (F3). |
| F5 screw gears rejected on a wrong claim | resolved | HPC H1 cited and used at the bottom. Why not at the top is not said (F9). |
| F6 several decisions per ADR | resolved | Split into four ADRs; ADR-0043's two axes have their own option lists, as round 1 allowed; ADR-0046 names its refinement of ADR-0023 in its first lines. |
| F7 clutch engagement, neutral state | mostly resolved | Springs, pins entering before sleeves leave, sleeves of two hubs, both sides checked. New: the handle is said to be freed only once the rods are home, while the rods need the handle turned to get home (F2); and the column end is no longer read (F1). |
| F8 no 150 mm catalogue crank, K-16 on the grip | resolved | GN 471.3-160, K-16 read on the grip's surface (`handle_margin` 15). The hub's plunger is a fablab modification (F12). |
| F9 the flap strikes an unparked crank | resolved | The parked crank releases the flap's catch; check 6. |
| F10 lock in "transfers", latch driven or not | partly open | Spring pawl, fork travel checked; but the check uses half a notch, which a pawl that drives nothing cannot guarantee (F7). Backlash in "transfers" left to the mock-up, stated. |
| F11 bevel count | obsolete | The line changed; the new count (2, 4, 2, 27) is right. |
| F12 S-101 thin | mostly resolved | HPC H1 and DB cited, the pinion's 8 mm bore used. The bevels' rating against the per-loop torque is still not compared (F10); the jaw hubs' material is still to read, as S-101 says. |
| F13 efficiency terms | resolved | 0.995 per extra shaft, every mesh counted; the idle worm's drag is new (F3). |
| F14 confirmations, interlock wording, index | mostly resolved | SC-45 cited as automated; drive-train message reworded; ADR-0041 note added; "provisional" dropped. The column-step end is now missing from the open points (F1). |
| F15 neighbour's pulls, inward handle | resolved in the study | AS-08 and R-41 cover the pulls; the inward handle is in the study's table but not among ADR-0045's options (F17). |
| F16 length, options without a pro | resolved | 806, 615, 535 and 462 words; every option has a pro and a con. |

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1 | B3, B5, M9 | blocking | ADR-0044 drivers ("the lever's end-of-motion interlock, for both motions") and outcome; transfer-line.md §6, §9; `docs/02-design/README.md` open choices | **The end of a column step is no longer read, so the lever can leave "columns" mid-step.** The worm's pin may enter any of 24 holes, that is at any handle angle to within 15°, and the outcome reads only the end of a transfer stroke (the spurs' single holes). Nothing else stops the shift rod mid-step. ADR-0021, a maintainer decision, requires that "the interlock lets the lever move only when the running motion has reached its end"; `column-line.md` says the column end must be read on C1 or C2, which turn once a step. A shift to "transfers" with the columns between places sends the forks at lugs that are not at the transfer height (R-01). Neither the ADR nor the study's open points nor the design index mention it. | State in ADR-0044 how the column end blocks the shift rod (for example a single-hole disc on C1 or C2, or a notch read by a rod through the plate, entered by a second pin on the shift rod), or name it as an open point with its consequence; add it to §9 and to the design index's open choices; add a check that C1/C2 turn whole turns a step where the reader sits. |
| F2 | B3 | major | ADR-0044 outcome ("the handle is freed only when both rods are home"); transfer-line.md §6 "Springs and both sides" | **The interlock as written deadlocks the shift.** The springs let "the jaws and pins drop in as the handle is turned a little", and the worm's pin needs up to 1/24 turn of the handle while clutch 1 still drives the worm. If the handle is held until both rods are home, they never get home. | Say what is held and when: for example the handle free within a jaw pitch while the lever is between positions, and the lever (not the handle) blocked until a motion ends; or the handle free, and the next motion blocked until both rods are home. State the mechanism that senses side B's rod. |
| F3 | B3, M1 | major | ADR-0044 outcome; transfer-line.md §5, §6; `parameters.scad` `transfer_efficiency`; round-1 F4 | **The top shaft turns inside the pinned worm under the column load, and its drag is not counted.** In "transfers" the worm carries the column's holding torque (up to about 10.7 N·m on the wheel, `drive-train-2d.scad`), which pushes the worm along its axis by about 10 700 / 16 ≈ 670 N (estimate). If that thrust goes through washers to collars on the top shaft, the shaft turning inside drags about 670 × 0.1 × 7 mm ≈ 0.45 N·m, plus the bush under about 250 N of radial load, about 0.1 N·m: about 3 to 4 N more at a 160 mm crank on the transfers' 14.4 N, past the 17 N of ADR-0030 (estimate). The same holds, much smaller, for the pinned spurs during column steps. Round 1 asked for the worm's thrust path; neither document gives it. | Carry the worm's thrust to the frame (thrust bearings in a fixed housing, the shaft passing through), say so in ADR-0044, and count the remaining bush drag in `transfer_efficiency`; or count the drag as above and show the margin. Add it to the drive slice's open point 2. |
| F4 | B3, M1 | major | ADR-0043 outcome and consequences; transfer-line.md §2 ("flanged bushes … on the drill press"), §5 "Bores" ("the shafts are stepped down to them"), §6 ("sliding on a feather key") | **The line needs stepped and keyed shafts, which the reference fablab cannot make, and this is not stated.** The front shaft carries a 10 mm spur and the 8 mm-bore pinion; the back stub a 10 mm spur and a 5 mm-bore miter; the bottom shaft a 5 mm miter and the 6 mm H1-10; the bottom drive shaft the 6 mm H1-20 and a 10 mm inner gear. Turning steps needs a lathe, a keyway along the top shaft a mill; the reference fablab (`docs/00-framing/README.md`, C-03) has neither, and the delegation allows only catalogue or fablab parts. `parts.md` already flags a lathe for the sprockets' bores. | Give each shaft one diameter at its gears' catalogue bores (silver steel rod of 5, 6, 8 or 10 mm; gears reamed up on the drill press where the web allows, check 28), or use catalogue bore-reducing bushes, and a catalogue keyed or D-profile shaft for the sleeves; or state the lathe as a Bad consequence and a risk, with a fablab that has one. |
| F5 | B4, B3, M2 | major | `parameters.scad` `gear_face` (6, estimate), `lock_disc_thickness` (5, estimate); study §2, §5, §7 "The lock", §9; ADR-0043 Good ("one catalogue part"); ADR-0046 option 1 ("a 64-tooth module 1 gear") | **The gears' face width is not a catalogue size, and the catalogue one breaks two checks.** HPC's module 1 steel spurs, the supplier S-101 names, have an 8 mm face (G and PG, 20NCD2) or 15 mm (ECO, C45). With `gear_face=8` the model stops on check 12 (the drop shaft's miters 4.54 mm from the back, against 5), and the inner gears end at z 69.6, over the transfer layer (check 26). The top inner gears' 96 MPa also rests on 6 mm (72 MPa at 8 mm). A catalogue 64-tooth gear (G1-64, 8 or 15 mm, boss 30) does not fit the lock disc's 5 mm: the model's own breaking run `lock_disc_thickness=8` fails. | Source `gear_face` (and the bores, hubs) from a sheet, rerun the checks with it, and rework the back stack and the inner gears' z if 8 mm; or name a supplier of 6 mm-face module 1 steel gears. Make the lock disc a routed aluminium or steel plate with its notches (see F13), and drop "a 64-tooth module 1 gear" from ADR-0046 if so. |
| F6 | M2, B3 | major | ADR-0043 Good ("no part crosses a loop's end axle (the model checks both sides)"); transfer-line.md §1; `transfer-line-2d.scad` (`end_axle_clear` echoed, not checked); `shaft-plate.scad` reserved zones | **The end-axle claim is not checked, and the axles' bearings are not drawn.** The model draws the four axles as bare 10 mm circles; `end_axle_clear` is 5 mm by construction (`stub_x0` is defined from it) and appears only in an INFO line. The top back axle's bearing on the plate must stay within 11.3 mm of its axis (the column chain's wrap, `shaft-plate.scad`), and the back stub's front bearing starts 10 mm from that axis, at the same height: any bearing over Ø 20 on the axle overlaps it in the side view (a 608 by 1 mm, a 6000 by 3 mm), and the stub's bearing bracket must reach the plate inside the 35.6 mm zone that `shaft-plate.scad` keeps for that axle's bearing. Whether they clash depends on z positions nobody has fixed. | Draw the end axles' bearings and the stub's bearings with their z spans, and check them against each other and against the clutch 2 sleeve above (about 2 to 4 mm in the side view), with a breaking run; or move the stub's front bearing behind the back spur. Reword the Good consequence until the check exists. |
| F7 | B3, M2, M1 | major | ADR-0046 drivers ("whatever moves stays within a quarter of it"), outcome ("the columns move 0.08 mm and the forks 0.50 mm"), Bad ("up to one notch, 0.99 mm"); study §7 "The lock"; check 9 | **The outcome meets its driver only on a premise the ADR rejects.** Half a notch (0.496 mm at the forks, check 9) is the travel if the pawl always takes the *nearest* notch, which only a pawl that cams the disc round can do, and that drives the line, which the third driver and the second Good exclude. A spring pawl that "drops in as the handle moves" lets the forks move up to a whole notch, 0.99 mm, which the Bad states and which is twice the driver's 0.5 mm; the Bad then measures it against the whole fork play. The check confirms the case that cannot happen. | Make the driver and the check agree: check one notch, and either accept 0.99 mm against a stated limit (why the whole 2 mm play is safe at rest), or raise the notch count (128 notches give 0.50 mm, if the pawl and disc allow), or accept a pawl that cams to the nearest notch and estimate the force it puts into the line. Drop "nearest" from option 1 and the study. |
| F8 | M1, B3 | major | ADR-0045 drivers and consequences; study §7 "Crank and height", "parking"; S-102 | **Parking needs a pinch grip, against K-17.** Every opening of the flap needs the crank parked, which means pulling a GN 617 plunger's knob and swinging the arm. A plunger pull knob is pinched between the fingers; K-17 (and SC-47, SC-50) ask for one hand, no tight grasping or pinching, and a closed fist. Folding the grip out is the same question. ADR-0045 lists K-16 and K-03 as drivers but not K-17, and its confirmation does not test parking with a closed fist. | Add K-17 to the drivers; choose an indexing release a fist can work (a lever or paddle on the arm that lifts the pin, a cam-action plunger, or a spring detent strong enough to hold the crank in use but overridden by pushing the arm down), and add parking with a closed fist to the mock-up's confirmation (SC-47). |
| F9 | B2, m3 | minor | ADR-0043 options 4–6; study §3 | Lowered from major: the choice likely stands. The crossed helical pair is chosen at the bottom for its hand, but not weighed at the top, where it would also spare side B's extra idler. The reason is in the figures and should be said: the top loop needs 1.67 N·m, more than twice the 0.75 N·m HPC indicates for a 50-tooth H1. | Add the top crossed pair as an option, with that con, in ADR-0043 and §3. |
| F10 | B4, M1 | minor | study §5 "Teeth"; R-43; round-1 F12 | The bevels are checked by Lewis only (76.7 MPa). HPC's DB sheet indicates 0.57 N·m for a 20-tooth module 1 bevel at 1000 rpm; the large top bevel carries 1.67 N·m and the 15-tooth pinion 0.83 N·m. Like the H1-20, the figure is a wear rating that does not scale simply to hand speed, but it is not mentioned, and R-43 leaves the bevels out. | Quote the DB indication next to the H1's in §5, and add the top bevel pair to R-43 and its mock-up check. |
| F11 | M1 | minor | ADR-0045 option 1, consequences; study §7 | The handle chain runs between fixed centres (axis y 575 to the top shaft at 801.7, 226.7 mm) with no tensioner and no whole-link check: the objection ADR-0043 uses to reject the drop chain. Its slack only adds lost motion at the handle (and to the lock's play), but a slack 05B chain can jump. | Set the handle's height so that the chain closes on whole links (K-16 leaves room upwards: 778 against 1200 mm), or give it a tensioner in the front region; add a check. |
| F12 | B4, M7 | minor | study §7 "Crank and height" ("Its hub is bored for a GN 617 indexing plunger"); ADR-0045 option 1; S-102 | Lowered from major: S-102 says the hub's drilling is to check. Ganter offers GN 471.3-160 with a 17 mm H7 bore or a 17 mm square only, no plunger option; the hub is d2 35 / d3 39 mm, so a plunger parallel to the axis has about 9 mm of wall beside the bore. The crank must also idle on a 17 mm bush on the handle shaft. The page does not say whether l = 160 is the axis-to-grip distance, on which K-03 and K-16 rest. | Write that the hub is drilled and tapped in the fablab (or the plunger sits in the arm), check the wall against the chosen GN 617 thread, list the 17 mm bush, and confirm l from the drawing. |
| F13 | M1 | minor | ADR-0046 option 1; study §7 "The lock" | A pawl in an involute tooth space is pushed out by about tan 20° ≈ 0.36 of its load. At SC-51's 40 N on the grip (6.4 N·m, about 190 N at the 64-tooth gear's pitch radius, estimate) that is about 70 N, which the pawl's spring or pivot geometry must hold, while the flap withdraws the pawl within K-18's 22.2 N. | Use radial-flank notches in a routed disc (F5), or state the pawl's geometry and spring against these figures. |
| F14 | B3 | minor | study §6 "The worm" ("The sleeve then finds the worm's jaws where it left them, since the transfers turn the top shaft whole turns") | Not true in general: after clutch 1 leaves the worm, the handle is turned to bring the sleeve onto the spur's jaws; the transfers then add whole turns, so on return the sleeve is that same angle off the worm's jaws. ADR-0044's Bad (nudge the handle) covers it. | Drop the sentence, or say the return needs the same nudge. |
| F15 | M2 | minor | study line 23 ("23 breaking runs"); CHANGELOG | The model's header lists 22 breaking runs; all 22 stop with the ERROR their comments name. | Write 22, or add the missing run. |
| F16 | m4, m2 | minor | `docs/00-framing/README.md` K-01; R-37 mitigation; S-102; S-103; ADR-0045 outcome | Stale or loose references: K-01 still says "a 150 mm crank … set by ADR-0041" (the time does not change); R-37's mitigation still says "recheck the crank once the handle's place is decided"; S-102's link text reads "ADR-0044" but points to ADR-0045; S-103 gives no URL for item 237271; ADR-0045 says "15 mm for the grip's radius", which is 13 mm plus 2 (the study says so). | Update K-01's wording and R-37's mitigation; fix S-102's link text; add the item's URL; write "the grip's radius and 2 mm". |
| F17 | B2, M1, B1 | minor | ADR-0045 options, drivers ("nothing stands out when idle"), title | (a) The study rejects "the axis further in" (8.9 mm park gap at z 66), but the ADR's options omit it (round-1 F15b). (b) After a motion, until the flap is next opened, the crank may be left anywhere, sticking out up to 113 mm past the side: the driver "nothing stands out when idle" holds only once the cabinet has been opened. (c) The title "X, with Y" joins the place and the crank's length; they are coupled by K-16 and K-03, so this is acceptable. | Add option 6 with its reason; add (b) as a Bad consequence (or have the flap's closing leave the crank parked, which it does, and say so). |
| F18 | B2 | minor | ADR-0046 options | A friction brake on the handle shaft, applied by the flap, locks at any angle without play and is the usual alternative to a notched disc; it is not weighed (con: it must hold SC-51's 40 N at the grip without slipping). | Add it as an option with its pro and con. |

## Checklist results

| Item | ADR-0043 | ADR-0044 | ADR-0045 | ADR-0046 | Note |
| ---- | -------- | -------- | -------- | -------- | ---- |
| B1 | pass | pass | pass, with note | pass | ADR-0043's two axes have their own option lists; ADR-0045's "with" joins coupled choices (F17). |
| B2 | pass, with note | pass | pass, with note | pass, with note | Crossed pair at the top not weighed (F9); inward handle missing from the ADR (F17); friction brake missing (F18). |
| B3 | fail | fail | fail | fail | ADR-0043: shafts the fablab cannot make (F4), face widths (F5), end axles (F6). ADR-0044: column end not read (F1), deadlock (F2), worm drag (F3). ADR-0045: K-17 for parking (F8). ADR-0046: half a notch against a non-driving pawl (F7). |
| B4 | fail | pass | pass, with note | fail | Gear faces unsourced and contradicted by the supplier's sheet (F5); bevel rating not quoted (F10); crank hub (F12); the 64-tooth gear as lock disc (F5). H1, DB and the miters are sourced and match. |
| B5 | pass | fail | pass | pass | ADR-0044 against ADR-0021's interlock (F1). |
| M1 | fail | fail | fail | fail (minor) | Missing: the lathe (F4), the worm's drag (F3), K-17 (F8), the handle chain (F11), the pawl's ejection (F13). Many honest costs are stated: 0.59, 96 MPa, cost, backlash, the extra action. |
| M2 | fail | pass | pass | fail | "The model checks" the end axles: no check exists (F6). ADR-0046's check covers half a notch only (F7). The 32 checks pass; the other confirmations are true. |
| M3 | pass | pass | pass | pass | `accepted`, 2026-12-27, `decision-makers: Claude on its own recommendation`, the delegation of 2026-12-26 in the first lines; ADR-0044 and ADR-0046 name the maintainer ADRs they refine (ADR-0021, ADR-0023); ADR-0045 names ADR-0041. |
| M4 | pass | pass | pass | pass | Rows 0043 to 0046, `accepted`; the provisional list is empty. |
| M5 | pass | pass | pass | pass | Links to ADR-0033, ADR-0039, ADR-0040, ADR-0030, K-03, K-16, AS-07, ADR-0024, SC-51, ADR-0021, ADR-0023, R-42, R-43. |
| M6 | pass | pass | pass | pass | ADR-0041 and ADR-0042 carry dated notes; drive-layout.md F4 and F5 carry "Decided in" notes; nothing rewritten. |
| M7 | pass | pass, with note | pass, with note | n/a | Catalogue and fablab parts are a driver in each; jaw hubs' material still to read (S-101); crank hub (F12). |
| M8 | pass | pass | pass | pass | mechanism.md changes only its time-budget rows and next steps, which point to the study and the ADRs. |
| M9 | fail (minor) | fail (minor) | pass | pass | Estimates marked; geometry not modelled named in §9, but not the end axles' bearings (F6) nor the column-end reader (F1); breaking-run count (F15). |
| m1 | pass | pass | pass | pass | 806, 615, 535 and 462 words. |
| m2 | pass | pass | pass | pass | File names, numbers, R-41 to R-43, S-101 to S-103, AS-08; units in mm, N, N·m, MPa. |
| m3 | pass | pass | pass | pass | Every option has a pro and a con. |
| m4 | pass, with note | pass | fail (minor) | pass | All relative links and anchors resolve (checked with a script over the 13 files). S-102's link text, S-103's missing URL (F16). |

`project-conventions`: B1 (English), B2 (layout), B3 (no generated file;
`build/` ignored), B6 pass; B4b pass (the ADRs and the study cite SC, K, R,
AS and S IDs; H-xx are deferred to the drive's parts slice, as §9 says); M1
pass (the report's name follows the caller's request; by the naming rule a
re-review would take `-r2`); M3 pass; M5 pass (CHANGELOG entry accurate but
for the breaking-run count, F15); M8 pass; m1 pass.

## Notes outside the checklist

- The redesign answers round 1's main faults well: wrapped meshes only, a
  handed crossed pair from the worm's own supplier, a shaft instead of a
  drop chain, the idle parts pinned, forced parking. The model's arithmetic,
  senses and clearances are right; the findings are about what the model
  does not hold (bearings, catalogue widths, the column-end reader, the
  worm's thrust) and about the shop.
- F1, F2 and F3 all sit in the selector. A drawing of the shift rod's
  stroke (pins and sleeves against the rod's travel, with the column-end and
  stroke-end readers) would settle them before the selector slice.
- `transfer-line-2d.scad` check 18 (lugs' paths in the pins layer) leaves
  out the drive shafts. The top one is covered by the large bevel at the
  same centre; the bottom one crosses the pins layer about 26 mm below the
  lowest lug path. No collision, but the check should include them (for the
  model's reviewer).
- `lewis_factor`'s comment calls a 15-tooth gear "the least of the line's
  gears"; the H1-10 has 10 teeth (it is not in the Lewis check, being
  covered by R-43).

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | The end of a column step is read on C1, which turns once a step: a single notch and a feeler free the lever only there (ADR-0044, study §6). |
| F2 | The handle is no longer held until the rods are home. The lever rests in its new position at once; springs let the jaws, pins and blade drop in as the handle turns, and a flag on each strip shows its rod home (ADR-0044). |
| F3 | The worm's 670 N thrust goes through thrust washers to its fixed housing; the top shaft turns in radial bearings in the worm's bore, about 0.12 N·m of drag, 0.8 N at the handle (estimate), counted in the study §5 and ADR-0044. |
| F4 | Every shaft is ground bar of one diameter; bores are reamed on the drill press or sleeved on a precision tube; the top shaft is a catalogue keyed shaft cut to length, an open point (study §3, ADR-0043). |
| F5 | `gear_face` = 8 (HPC G1, S-101). The line was refitted: the back spur placed as far forward as lug 1's back loop allows, the inner gears' check now reads 1.8 mm off the pins' layer, the miters 5.3 mm from the back. All checks pass. |
| F6 | New check 22: every part and drive shaft clear of the four end axles across the layers each crosses. The back stub's front bearing shares a bracket with the top back axle's plate bearing (study §9). |
| F7 | ADR-0046 rewritten and renamed: the flap opens only in "columns"; the spring pawl may rest anywhere within one of 24 radial notches, and check 9 uses a whole notch (0.43 mm at the columns). In "transfers" nothing is locked through the trains, since the flap stays shut. |
| F8 | ADR-0045 states the pinch grip as a Bad consequence and an open point: a lever-operated plunger, or an arm pushed in to release. |
| F9 | ADR-0043 weighs a crossed pair at the top and rejects it on its torque (1.67 N·m against 0.75). |
| F10 | The bevel factor is in the Lewis check (109 MPa, the highest), against 138 MPa from S-104; HPC's 0.57 N·m rating goes into R-43. |
| F11 | The handle shaft's bracket is slotted along the chain to tension it; its slack is lost motion at the handle only (study §7, ADR-0045). |
| F12 | S-102 states the 17 mm bore and no plunger option; the hub is drilled in the fablab; whether "160" is axis to grip is to read on the part. |
| F13 | Radial notches and a flat pawl, routed in a disc: no involute flank pushes the pawl out. |
| F14 | The sentence is removed; the nudge stays a Bad consequence. |
| F15 | 25 breaking runs now, each run again; the count is corrected in the study and CHANGELOG. |
| F16 | S-102's link text reads ADR-0045; S-103 notes that the page refused automated reads; ADR-0045 says "13 mm radius plus 2 mm". K-01 and R-37's wording are left: the time and the force they state still hold. |
| F17 | (a) The axis further in is option 6 of ADR-0045. (b) A crank left out between openings is stated as a Bad consequence. (c) The title is kept: K-16 couples the place and the length. |
| F18 | A friction brake is option 4 of ADR-0046, rejected on wear and on being overcome by force. |
