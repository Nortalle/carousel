# Review: ADR-0043, the transfer line and selector, and ADR-0044, the handle (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: `docs/decisions/0043-drive-the-transfers-from-a-clutch-on-each-top-shaft-through-spur-and-bevel-gears.md`;
  `docs/decisions/0044-put-the-handle-low-on-side-a-with-an-indexed-folding-crank.md`;
  `docs/02-design/transfer-line.md`; the uncommitted edits to
  `docs/decisions/README.md`, `docs/02-design/README.md`,
  `docs/02-design/drive-layout.md` (F4, F5, §6), `docs/02-design/mechanism.md`
  (next steps), `docs/00-framing/risks.md` (R-41, R-42, S-101, S-102),
  `CHANGELOG.md`, `cad/lib/parameters.scad` (the transfer line section,
  `transfer_efficiency`). Read for context: `cad/assemblies/transfer-line-2d.scad`,
  `cad/assemblies/drive-train-2d.scad`, `cad/lib/drive.scad`,
  `cad/parts/shaft-plate.scad` (reserved zones), `docs/00-framing/README.md`
  (K-xx, C-xx, the reference fablab), `docs/00-framing/scope.md` (AS-07),
  `docs/01-scenarios/README.md`, ADR-0021, ADR-0022, ADR-0023, ADR-0025,
  ADR-0027, ADR-0033, ADR-0039, ADR-0040, ADR-0041, ADR-0042, column-line.md,
  the review of the drive layout model (`02-openscad-modeling-drive-layout.md`)
  and the review of ADR-0042.
- Verdict: changes required

## How the figures were checked

All runs used `carousel-dev` with `openscad --hardwarnings` from the
repository root. A scratch probe, `build/review-tl/probe.scad`, includes the
model and echoes its internal values.

| Run | Result | Document claim |
| --- | --- | --- |
| `transfer-line-2d.scad`, defaults (`build/review-tl.echo`) | no ERROR or WARNING; 29 CHECK lines pass, 5 INFO lines | ADRs, study, CHANGELOG ("29 checks"): match |
| the 15 breaking runs in the model's header | each stops with ERROR on the check its comment names | "15 breaking runs": match |
| figures | K-16 390 / 740 mm; handle chain 5.67 mm; parked 50.9 mm, 30.1 mm at 7.5°; lock 0.214 mm; middle drive −0.097 mm off the centre line; top shafts 5.92 mm over the column loops; drop chain 7.13, 9.9 and 2.29 mm; countershaft's spur 5.45 mm; bottom stub 16.0 mm under the back loops; ratios [2, 2, 2]; efficiency 0.721989; overhang 109.6 mm, 89.1 mm over the flap | all match the ADRs and the study |
| `drive-train-2d.scad` | transfers 12.5181 N ≤ 17 N; column step 16.4723 N; K-01 67.35 s; "torque on the transfer shafts 2.71 N m" (the sum for both transfers, `transfer_torque`) | ADR-0043 "12.5 N": match |
| probe | top loop's end sprockets at x 174.25 and 491.75, y 774.85; back stub x 395 to 539.1, y 774.75, z 82.5 to 92.5; bottom stub y 159.45, z 76.4; shaft plate face z 102.3; flap 658.3 mm, 178.7 mm high, to z 25; 20 links a stroke | used in F2, F9, F10 |

Physics checked by hand:

- **Rotation senses within a side.** Axes x (depth), y (up), z (width
  outwards). Front pinion at x 365 under the front shaft's ω about +x, large
  bevel on the tray side: the contact point moves at (0, 7.5ω, 0), so the top
  middle drive turns at −ω/2 about z. Back pinion: −ω. The drop chain keeps
  −ω. Bottom pinion at x 315, large bevel on the carcass side: the countershaft
  turns at +ω/2, the 26/26 pair gives −ω/2. Both middle drives turn the same
  way, as the study says. ADR-0025 has the lug come down into the bottom
  loop's upper strand (front to back) and up into the top loop's lower strand
  (back to front); both need the same sense in the side view, so the
  requirement itself is right.
- **The two sides.** Angular velocity is a pseudovector: mirroring in the
  cabinet's middle plane flips its x component. The cross chain gives both
  top shafts the same ω about x, the opposite of a mirrored input. A linear
  train without handed parts then turns side B's loops the wrong way; a worm
  of one hand on both sides flips back. The study's argument is right, and so
  is the remark that moving the bevels changes the sense at two places (the
  back stub turns at −ω whichever side the top large bevel is on).
- **Ratio and efficiency.** 27/27 × 30/15 = 2; the bottom chain of factors =
  2; side B's 13/13 cancels. Side B's bottom path counts 3 chains (handle,
  cross, drop), 3 spur meshes (two through the idler, the bottom pair) and 3
  bevel meshes (twice at the T, once at the bottom): 0.95 × 0.97³ × 0.98³ ×
  0.96³ = 0.722. Arithmetic right; F13 lists what it leaves out.
- **K-16.** Axis 380 + 150 + 20 + 10 = 560 mm at the 120 mm plinth, 440 mm
  over the carcass bottom; 390 mm at a 100 mm plinth and 740 mm at 150 mm. Right
  for the grip's axis; see F8 for the grip's surface.
- **Handle options.** Top-shaft crank 801.7 + 150 = 951.7 mm; a crank below
  the flap needs r ≤ (538.3 − 280) / 2 = 129.2 mm and 16.47 × 150 / 129 =
  19.2 N; turning a parked crank down moves the column up to 0.5 / 16.05 ×
  165.1 = 5.1 mm. All right.

Sources checked on the web, 2026-12-27:

- Belting Online SRB10/2 (S-101): the URL answers 301 to
  `http://www.beltingonline.com/...`, which serves a category listing (filters
  "1 Mod", "15/30", "Steel"); the product's data was not served, as S-101 says.
- HPC Europe, steel bevel gears ratio 2:1, catalogue sheet DB
  (https://shop.hpceurope.com/pdf/gbPDFauto/DB%2Epdf, read with `pdftotext`):
  DB1-15 (15 teeth, module 1, bore 8 mm, hub 14 mm, mounting distance 24 mm,
  list 36.92) and DB1-30 (30 teeth, bore 10 mm, hub 25 mm, mounting distance
  18 mm, list 45.38), steel 60C40, face about 5.03 mm, "two gears are required
  to make a pair"; torque guide 0.57 N·m for 20 teeth at 1000 rpm, module 1.
- HPC Europe, 90° crossed axis helical gears, steel 20NCD2, teeth at 45° RH,
  catalogue 2025 page 325 (https://shop.hpceurope.com/pdf/gbPDFauto/H1%2Epdf,
  read with `pdftotext`): module 1 from 10 to 150 teeth, among them H1-15
  (PCD 21.21 mm, bore 6 mm, list 30.67) and H1-30 (PCD 42.43 mm, bore 8 mm,
  list 42.25). The sheet says "a helical gear with a 45° RH angle meshes with
  a second identically angled gear". That is a catalogue 1:2 module 1 steel
  pair at 90° (F5). McMaster-Carr also lists module 1 steel 45° crossed
  helical gears of 13 and 26 teeth (search result only).
- Ganter GN 471.3 (S-102), https://www.ganternorm.com/en/products/1.3-Adjusting-with-handwheels-and-cranks/Cranked-handles-with-retractable-handle/GN-471.3-Cranked-handles-with-retractable-handle-Aluminum:
  lengths 100, 125 and 160 mm only, bores 12, 14 and 17 mm, handle Ø 23 to
  26 mm. GN 472.3 (Elesa-Ganter datasheet, from search results): lengths 80,
  100 and 125 mm. Neither has 150 mm (F8).
- Kipp fold-away crank page (S-102): only the site's navigation was served.
  Ruland MJSC page (S-101): HTTP 403 to the reviewer.

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1 | B3, B5, M1 | blocking | ADR-0043 "The line" and Consequences; transfer-line.md §2 | **The middle drive is the unbacked tangent mesh that ADR-0040 rejected.** A 10-tooth sprocket meshing both straight strands of a transfer loop meets each at a tangent, with no wrap. ADR-0040's context names this fault: "Under load its teeth push the strand away, and it would jump", and fixes it with a backing guide at each mesh. Nothing backs the middle drives, and neither document mentions it. Estimate: a tooth's separating force is about 0.3 to 0.6 of its tangential force; with up to about 1.4 N·m on one loop (half the 2.71 N·m sum if one side takes most of it, as ADR-0039 allows for the worms) that is about 20 to 40 N per strand. On spans of about 150 mm each side, holding the strand within 1 mm of its tooth needs a chain tension of several hundred newtons, which these short loops with their open tensioning (open point 4) will not have. A jumped tooth puts the forks out of phase with the columns: a jam (R-01). A backing guide would sit outside the strand, where the forks' attachments and dogs pass. | Treat the middle drive as a coupler. Either back each strand at the middle drive, as ADR-0040 does, and check the guides against the K attachments and dogs passing over them in the model, with their loss (μ_b·k) in `transfer_efficiency`; or give the drive sprocket a wrap, for example two idlers that bend one strand round it, or a drive on an end sprocket after all. State the choice in ADR-0043, add the phase drift with chain wear to R-38 or a new risk, and add a check. |
| F2 | B3, B5, M2 | blocking | ADR-0043 Consequences, first Good ("no shaft passes a transfer loop's axle"); transfer-line.md §1, §3; `transfer-line-2d.scad` (no end axles); `shaft-plate.scad` reserved zones | **The back stub runs through the top loop's back axle, the fault the drive layout review found (its F1).** The back stub runs along y 774.75 from x 395 to 539.1, at z 82.5 to 92.5. The top loop's back end sprocket turns at (491.75, 774.85). `shaft-plate.scad` reserves a bearing zone for "top transfer shaft, back" on the plate (z 102.3), and ADR-0042 says the top transfer shafts are carried there. Such an axle crosses the pins and column layers, and the stub meets it head on. The study's "no shaft along the depth may pass them in that layer" holds only if that axle ends in the transfer layer, which nothing says or models. The model draws no end axle and has no check against one, so the claim is not confirmed. | Say how each end axle is carried (to the shaft plate, or cut short and carried from the tray side or the rail layer), draw the four end axles in the model across the layers they cross, and check every shaft, gear and chain of the line against them, with a breaking run. If the top back axle reaches the plate, reroute the back stub (above or below the axle, which a crossed helical pair allows, F5) or end it before x 467. Correct the Good consequence and the §1 table. |
| F3 | B3 | blocking | ADR-0043 "Side B"; transfer-line.md "The other side"; `parameters.scad` `side_b_train` | **Side B's 13-14-13 train cannot be built on the line's shafts.** A 13-tooth module 1 gear has a root diameter of 13 − 2.5 = 10.5 mm. Side B's 13-tooth gear on the top shaft must idle on the 10 mm shaft (`drive_shaft_radius`) on a bush, carry a jaw hub for the clutch and a hole for the fork pin; the other 13-tooth gear sits on the 10 mm front shaft. Neither fits a 10 mm bore, let alone a bush. The in-line train fixes r₀ + 2r₁ + r₂ = 27 mm, so no larger gears fit in line, and an idler off the line would leave the width between the transfer layer (69.4) and the plate (102.3), or need a deeper pocket than c16 allows. The model checks only the centre distances. | Replace the idler: use a handed part (a crossed helical pair, F5) at one 90° turn on both sides, so that the same right-hand gears give the right sense on side B as the worms do; or change the take-off on side B (for example its spur on the other side of the top shaft with a short extra shaft). Add a check of each gear's root diameter against its shaft, bush and hub. |
| F4 | B3, B4, B5 | blocking | ADR-0043 "The selector" ("the self-locking worm holds the columns"); transfer-line.md §4; last Bad consequence | **An idle worm on a turning shaft is not held by self-locking alone.** Self-locking stops the wheel driving the worm; it does not stop a torque applied to the worm. In "transfers" the top shaft turns 4 times inside the idle worm and drags it through its bush and, if its thrust washers bear on anything fixed to the shaft, through them too. Estimate with the model's figures: wheel torque up to 10.7 N·m on a 16 mm pitch radius gives about 670 N of thrust on the worm; starting the worm in the direction the column load helps needs F·r·tan(ρ−λ) = 670 × 0.0125 × tan(10.2° − 4.57°) ≈ 0.83 N·m; the drag of a bush (about 0.1 to 0.5 N·m) plus a thrust washer on a collar (670 N × 0.1 × 8 mm ≈ 0.5 N·m) is of the same order. Once the worm creeps, the running friction angle (4.94°, from `drive-train-2d.scad`'s running efficiency) is barely over the lead angle, so about 0.05 N·m keeps it going. In one transfer direction the heavier column could creep down during the stroke, with lugs in the forks (R-01, SC-06, ADR-0022). ADR-0039 had the worm keyed, so this is new with ADR-0043. | Hold the worm positively in "transfers": a second pin on the fork entering a disc on the worm's jaw hub, with enough holes that finding one moves the column within a quarter of the fork play (24 holes give 0.21 mm, as the lock disc), or a brake on the worm. Or carry the worm on its own bearings in a fixed housing, so that the shaft drags nothing. Put the worm's thrust path in the ADR, and add a Bad consequence and a confirmation (SC-06 during a transfer stroke on the mock-up). |
| F5 | B2, B4 | major | ADR-0043 option "Crossed helical (screw) gears"; transfer-line.md §3; S-101 | **The screw-gear option was rejected partly on a claim that is not true, and its main advantage is not weighed.** HPC Europe, the worm's supplier (S-82), lists 90° crossed axis helical gears in steel, module 1, 45° right-hand, 10 to 150 teeth, catalogue 2025 page 325: H1-15 and H1-30 make a 1:2 pair (list 30.67 and 42.25). The gears are handed, so the same right-hand gears on both sides give side B the right sense without an idler (F3), and crossed axes are offset, so a shaft can pass above or below an end axle (F2). Their loss (about 0.82 to 0.90 per pair for μ 0.1 to 0.05, estimate) would leave the transfers near 15 N with two pairs in a path, within 17 N. The first sketch's collisions were placements, not properties of the gear. Lowered from blocking because sliding loss remains a real con and the outcome may stand. | Correct the claim in ADR-0043, transfer-line.md and S-101 with the HPC sheet (dated). Weigh crossed helical gears again as a real option on the gear-type axis (F6), with their handedness, their offset and their loss, and say why bevels still win if they do. |
| F6 | B1 | major | ADR-0043 title and options; ADR-0044 title, Decision outcome "Lock" | **Each ADR carries more than one decision.** ADR-0043's title is "X, through Y". Its options vary along at least two axes: the selector's topology (X, Y, Z) and the gear type for the 90° turns (bevel against screw); the take-off (middle drive against end sprocket) and the hold of the transfers (fork pins) are decided in passing. ADR-0044 decides the place, the crank (folding grip, indexing hub) and the lock disc. The 24-notch disc changes ADR-0023, a maintainer decision: ADR-0023 has the latch enter "a notch of the handle wheel" and says the latch "must lock only at a rest position of the selected motion"; with 24 notches it locks at any angle, so the cabinet can be opened mid-motion. "It reverses no maintainer decision" is defensible, but the change should be named. Lowered from blocking because the sub-choices are coupled by the geometry. | Split ADR-0043 into the selector topology and the transmission (gear type and take-off), or give each axis its own options table in the ADR. In ADR-0044, say in the first lines that it refines ADR-0023's latch (any of 24 notches, opening mid-motion allowed and locked), and weigh that against a single rest notch. |
| F7 | B3, M1 | major | ADR-0043 "The selector"; transfer-line.md §4 | **The dog clutch's engagement and the neutral state are not worked out.** (a) A column step is 16.05 top-shaft turns, so after each step the sleeve's jaws are 18° further round against the spur's jaws, which the fork pin holds still. With 2 or 3 jaws, the lever cannot complete its stroke until the handle is turned up to a jaw pitch, with the sleeve in neither hub; the same applies on the way back to the worm. Nothing in the documents (spring-loaded fork, lead-in, which way to turn) handles it, and K-01's 1.2 s lever time assumes it does not happen. (b) Between the positions the pin is out and the jaws are free, so the transfers are held by nothing (ADR-0023). (c) Both cables must engage both sleeves fully; a slack side-B cable leaves that side's lug still (a racked tray). (d) A jaw-coupling hub has jaws at one end only, so "the sleeve is made from one such hub" cannot give jaws at both ends, and the reference fablab has no lathe for "or turned". Without the spider, the jaws engage with large backlash (to measure). | Add to the ADR: a spring between the cable and each fork so the jaws drop in when the handle is turned; an overlap so that the fork pin enters before the jaws leave the spur (no free state); a check that both sides are engaged before the interlock frees the handle; the sleeve as two hubs joined back to back, drilled in the fablab, or a bought double-jaw part. Add the hunting time to the lever's estimate and the backlash to SC-51 (F10). |
| F8 | B3, B4 | major | ADR-0044 "Crank"; S-102; K-16 margin | **No catalogue folding crank of 150 mm is cited, and the grip's thickness eats the K-16 margin.** GN 472.3 comes in 80, 100 and 125 mm, GN 471.3 in 100, 125 and 160 mm. A 125 mm crank gives 16.47 × 150 / 125 = 19.8 N, over 17 N. A 160 mm crank changes K-16, the overhang (119.6 mm) and the parked clearances. A catalogue crank also has its own hub, so the 24-position indexing hub means a made part: an arm drilled for the plunger, or a fablab arm with a bought fold-away handle. K-16 asks for "every point of the handle's path": the grip (Ø 23 to 26 mm on GN 471.3) reaches 11.5 to 13 mm beyond its axis, more than the 10 mm margin, so its surface dips to about 377 to 379 mm at a 100 mm plinth. | Name the crank as a made arm (laser- or router-cut, or a GN 471.3-160 arm) with a catalogue fold-away handle and a GN 617-type plunger on a made 24-hole disc, and list the made parts. If 160 mm, rerun the checks. Set `handle_margin` to at least the grip's radius plus a tolerance (for example 15 mm), or state that K-16 is read on the grip's axis and why. |
| F9 | M1, B3 | major | ADR-0044 Consequences; R-41; `transfer-line-2d.scad` c5, c5c | **A crank that is not parked blocks the flap, not only the next cabinet.** The flap hangs open from 658.3 down to 479.6 mm, out to z 25, and swings forwards through a 178.7 mm radius. The crank's axis is at 560 mm, z 85.9, 25 mm in front of the face. For rest angles in a sector of about 140° towards the trays, the arm reaches past z 30 (150 sin θ > 61 mm), so the opening flap strikes it or cannot open. The crank rests at a different angle after every step (16.05 turns), so the user must park it before nearly every opening: one more action per cycle. The ADR and R-41 treat an unparked crank only as a hazard for the next cabinet's door. | Add the flap clash as a Bad consequence and to R-41. Better, make parking forced: a flap catch that only the parked arm releases (or a cam on the hub). That closes R-41, keeps the flap clear, and makes the lock's notch finding simpler. Add a model check of the flap's swing against the crank at every rest angle, or against the parked crank only if the catch is chosen. |
| F10 | B3, M1, M2 | major | ADR-0044 "Lock"; transfer-line.md §5; `transfer-line-2d.scad` c5b | **The lock is checked for the columns only, and how the latch turns the shaft is not said.** (a) In "transfers", the latch finding its notch turns the handle up to 7.5°, which moves the forks by 7.5 / 360 × 63.5 mm = 1.32 mm (20 links a stroke over 4 turns), against the quarter of the 2 mm fork play the column check uses. (b) In "transfers" the latch holds the transfers through the handle chain, the cross chain, the spiderless jaw clutch, up to three meshes and the drop chain: a tray pushed by hand can move the forks by all that backlash, while SC-51 says no tray moves. (c) A latch that turns the shaft by a wedge must drive the column line in "columns": up to about 16.5 N × 0.15 m ≈ 2.5 N·m at the shaft, which the flap's hand force would have to supply. A spring latch that drops in when the handle is nudged leaves up to 7.5° free while the cabinet is open, which ADR-0023 should accept. | Add the transfer case to c5b (or a check of its own) and state its figure. Say whether the latch is driven or spring-loaded, and the force or free angle that follows. Estimate the backlash from the latch to the forks in "transfers" and compare it with the fork play, or hold the transfers at the spur in both positions (the fork pin, F7) when the flap is open. |
| F11 | M1, m3 | minor | ADR-0043 Bad consequence (parts list); transfer-line.md §6 | The bevel count is wrong. Each side has one pair and a second pinion at the top T, and one pair at the bottom: 4 pairs and 2 pinions for the unit, not "5 bevel pairs and 2 more small bevels". | Write "4 bevel pairs and 2 more small bevels" in both places. |
| F12 | B4, m4, M7 | minor | S-101; ADR-0043 Consequences ("sold in pairs by several suppliers") | **S-101 is thin and misses the best source.** The Belting Online URL redirects (301) to a category listing; the other is an eBay listing. HPC's DB1-15 and DB1-30 (catalogue sheet DB) give what the line needs: steel 60C40, bores 8 and 10 mm, mounting distances 24 and 18 mm, face about 5 mm, sold singly. They show two things the documents miss. The pinion's 8 mm bore does not take the 10 mm shafts the model assumes. HPC's torque guide is 0.57 N·m for 20 teeth at 1000 rpm, against up to about 1.4 N·m on one large bevel. The Ruland page did not open for the reviewer, and the jaw hubs' material (aluminium on some Ruland ranges) matters for spiderless engagement. | Cite HPC DB1-15/DB1-30 in S-101 with the sheet's date, and the canonical Belting URL. Set the transfer shafts' end diameter to the pinion's bore (or bore it out, if the hub allows). Check the bevels' rating at hand speed against the per-loop torque. Read the jaw hubs' material from a data sheet. |
| F13 | M9 | minor | `parameters.scad` `transfer_efficiency`; transfer-line.md §3 "Efficiency" | The estimate leaves out the middle drives' mesh with both strands (a backed loss if F1 adds guides), and the bearings of the five to six extra shafts per side: the 0.95 was the handle shaft's bearings and clutch. The margin (12.5 against 17 N) is large, so the outcome stands. | Add a term for the middle drive's mesh and one per extra shaft's bearings (estimates), and say so in the comment. |
| F14 | M2, M6, M9 | minor | ADR-0043 and ADR-0044 Confirmation; `drive-train-2d.scad` check message; `docs/02-design/README.md`; ADR-0041 | SC-02 and SC-45 are `@automated` CI checks, not prototype protocols as both confirmations put them. `drive-train-2d.scad` still says the interlock reads its end on "the transfer shafts", which transfer-line.md §4 shows does not work: the middle drives turn twice a stroke, so a notch would free the lever halfway. The design index still says "a 150 mm crank, provisional (ADR-0041)" and "Open choices: None for the functions", while reading the end of a transfer stroke (ADR-0021's interlock, F3 of mechanism.md) is open. | Cite SC-02 and SC-45 as automated checks (the model's c1, c2, c24). Reword the drive-train message. List open point 2 (and F7) among the design index's open choices. Add a dated note to ADR-0041 that ADR-0044 confirms the crank, and drop "provisional" from the index line. |
| F15 | B2, M1 | minor | ADR-0044 options and Consequences | Two things are left out. (a) The next cabinet's door or drawer pulls, if they sit within 110 mm of the shared edge between 410 and 710 mm, stand in the plane the crank sweeps, 25 mm in front of the faces: a collision. (b) drive-layout.md F5 named "a handle moved inwards" among the answers to the overhang; ADR-0044 does not weigh it. | Add the pulls to R-41 or as a Bad consequence (a fitting rule in the instructions). Add the inward handle as an option with its reason, for example K-05 at the trays' front gap. |
| F16 | m1, m3 | minor | both ADRs | ADR-0043 runs to 1110 words and ADR-0044 to 1007, about two pages each. Some options have only a con: "One vertical shaft in the middle" (ADR-0043), "A shorter crank below the flap" and "A crank on the side panel" (ADR-0044). | Move the per-part figures to transfer-line.md; give each option at least one honest pro (for example, the shorter crank needs no chain and no indexing hub). |

## Checklist results

| Item | ADR-0043 | ADR-0044 | Note |
| ---- | -------- | -------- | ---- |
| B1 | fail (lowered to major) | fail (lowered to minor) | Topology and gear type in one record; the lock disc refines a maintainer ADR (F6). |
| B2 | fail (lowered to major) | pass, with notes | ADR-0043's screw-gear option rejected on a wrong "not found" (F5). ADR-0044: six options; the inward handle missing (F15). |
| B3 | fail | fail | ADR-0043: unbacked middle drive (F1), stub through the end axle (F2), side B's train unbuildable (F3), idle worm not held (F4), clutch engagement (F7). ADR-0044: no 150 mm catalogue folding crank, K-16 on the grip's surface (F8), the flap clash (F9), the lock in "transfers" (F10). |
| B4 | fail | fail | The self-locking claim for an idle worm is unsupported (F4); the screw-gear claim is contradicted by HPC (F5); S-101 is thin (F12); S-102 does not support a 150 mm folding crank (F8). |
| B5 | fail | pass, with note | ADR-0043 against ADR-0040's tangent-mesh finding (F1), ADR-0042's reserved bearing zone (F2), ADR-0022 and SC-06 (F4). ADR-0044 changes ADR-0023's latch without saying so (F6). |
| M1 | fail | fail | Many honest costs and small margins are stated. Missing: the backing (F1), the worm's hold (F4), the clutch's hunting (F7), the flap clash (F9), the lock in "transfers" (F10). |
| M2 | fail | pass, with note | The 29 checks and 15 breaking runs are true. "No shaft passes a transfer loop's axle" is not checked: the model draws no end axle (F2). ADR-0044's lock check covers the columns only (F10); SC-02 and SC-45 are automated (F14). |
| M3 | pass | pass, with note | `accepted`, ISO date 2026-12-27, `decision-makers: Claude on its own recommendation`, the delegation of 2026-12-26 in the first lines. ADR-0043 refines ADR-0021's single clutch into two, and ADR-0044 ADR-0023's latch: both maintainer decisions, worth naming (F6). |
| M4 | pass | pass | Rows 0043 and 0044, `accepted`; the provisional list is empty. |
| M5 | pass | pass | ADR-0043 links K-02, K-03, K-05, K-12, SC-04, SC-05, C-04, R-40, R-42, Q-04 and the ADRs it builds on; ADR-0044 links K-16, K-17, AS-07, SC-47, C-04, R-41. |
| M6 | pass | pass, with note | drive-layout.md F4 and F5 carry "Decided in" notes; the screw-gear sketch was never decided. ADR-0041's "provisional" crank needs a note (F14). |
| M7 | pass, with note | pass, with note | Catalogue or fablab parts, repairability and availability are drivers; the sources behind them are thin (F12, F8). |
| M8 | pass | pass | mechanism.md changes only its next steps; they point to the study and the ADRs. |
| M9 | fail (minor) | fail (minor) | Figures show inputs and say "estimate"; geometry not modelled is named as open points. The end axles are not modelled although the outcome rests on them (F2). The design index's open choices miss the transfer-stroke interlock (F14). The efficiency leaves terms out (F13). |
| m1 | fail | fail | About two pages each (F16). |
| m2 | pass | pass | File names, numbers 0043 and 0044, R-41, R-42, S-101, S-102 follow on; units in mm, N, N·m. |
| m3 | fail (minor) | fail (minor) | Options with only a con (F16); the bevel count (F11). |
| m4 | fail (minor) | pass, with note | The Belting URL redirects; the Ruland page refuses automated fetches (F12). All relative links and anchors resolve. |

## Notes outside the checklist

- The rotation-sense reasoning, the ratios, the efficiency arithmetic, the
  K-16 heights and the handle alternatives' figures are right. So are the 29
  checks and 15 breaking runs. The findings are about what the model does not
  hold (end axles, gear roots, backing, the worm's drag, the flap's swing),
  not about its arithmetic.
- F1, F2 and F3 point the same way. A crossed helical pair from the worm's
  own supplier has a hand, so the same gears serve both sides, and it can
  pass a shaft beside an end axle. It may give a simpler line than bevel Ts
  with an idler, at some cost in efficiency, which the transfers can afford
  (about 15 N against 17 N, estimate).
- F4 and F7(b) both concern the motion that is not selected, which ADR-0021
  asks to be locked. Two pins on each fork, one into the spur and one into a
  holed disc on the worm's hub, would lock both motions positively in every
  lever position, and would make the lock of ADR-0044 a second barrier
  instead of the only hold of the transfers.
- The CHANGELOG entry is accurate against the model (29 checks, 15 breaking
  runs, 0.722, 12.5 N, 390 to 740 mm, 0.21 mm); it does not repeat the
  bevel count of F11.

## Producer's corrections

The draft was redesigned rather than patched; the new version was reviewed in [round 2](02-architecture-and-adr-0043-0046.md).

| ID | Correction |
| --- | --- |
| F1 | Each transfer loop is now driven at its back end sprocket, which the chain wraps by half, through a train of 20-tooth gears inside the loop (ADR-0043). The middle sprocket is a rejected option, with this review's reason. |
| F2 | The back stub starts 5 mm behind the top loop's back end axle; the model draws the four end axles and checks every part against them across the layers each crosses. |
| F3 | Side B's sense is set by one more 20-tooth idler in its top inner train; at the bottom the right-hand crossed pair keeps the sense. No 13-tooth gear remains. |
| F4 | The idle worm is held in "transfers" by a blade in a tooth space of a 24-tooth locking gear beside its jaw hub (ADR-0044); the worm's thrust goes to its housing. |
| F5 | HPC's H1 crossed helical gears are cited (S-101) and used at the bottom; at the top they are rejected on their torque indication (ADR-0043). |
| F6 | Split into four ADRs: the transmission (0043), the selector (0044), the handle (0045), the flap's interlock and the lock (0046). |
| F7 | Springs between the cable and each shift rod, pins and the blade entering before a sleeve leaves, sleeves of two jaw hubs, flags showing both rods home (ADR-0044, study §6). |
| F8 | Ganter GN 471.3-160, a catalogue crank; K-16 read on the grip's surface, 382 to 778 mm (ADR-0045). |
| F9 | The flap's catch is lifted only by the parked crank; the parked crank stands 8.9 mm beside the flap (check 6). |
| F10 | The flap opens only in "columns" (ADR-0046); the spring pawl drives nothing and drops into 24 radial notches; the columns move at most 0.43 mm. |
| F11 | Obsolete with the new line; the parts list in the study counts the new gears. |
| F12 | S-101 now cites HPC's H1, DB1 and G1 sheets with their figures. |
| F13 | Every mesh, shaft and bearing is counted path by path; the model checks the estimate against the worst path (0.60). |
| F14 | SC-45 is cited as automated; drive-train-2d.scad's message names the spurs' pins; the transfer stroke's end is read on the spurs. |
| F15 | (a) AS-08 and R-41 record the next cabinet's pulls. (b) The axis further in is an option in ADR-0045. |
| F16 | Each ADR is shorter, and every option has a pro and a con. |
