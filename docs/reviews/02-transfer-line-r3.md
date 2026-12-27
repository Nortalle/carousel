# Review: transfer line, selector, handle and lock, round 3 (verification)

- Date: 2026-12-27
- Reviewer: subagent, skills `openscad-modeling` and `architecture-and-adr`
  (conventions from `project-conventions`)
- Inputs: the uncommitted changes on top of c157d11:
  - `cad/lib/transfer.scad`, `cad/assemblies/transfer-line-2d.scad`,
    `cad/lib/parameters.scad` (the transfer section, `chain_wear_limit`),
    `cad/parts/shaft-plate.scad`, `cad/assemblies/drive-train-2d.scad`;
  - `docs/02-design/transfer-line.md`; ADR-0043 to ADR-0046; the dated notes
    of ADR-0042; `docs/00-framing/risks.md` R-41 to R-45 and S-101 to S-104;
    read against them: `parts.md` (P-16, maintenance), `column-line.md` G4,
    `mechanism.md`, the round-2 reports
    `02-architecture-and-adr-0043-0046.md` and
    `02-openscad-modeling-transfer-line-r2.md`.
- Verdict: **changes required**: no blocking finding, three major and seven
  minor new findings. Round 2's blocking findings are resolved.

## Checks run

All runs use the image `carousel-dev`, from the repository root, with
`openscad --hardwarnings`. Outputs are in `build/review-tl-r3/` (never
committed).

1. **Gate.**

   | File | CHECK lines | ERROR / WARNING |
   | --- | --- | --- |
   | `transfer-line-2d.scad` | 34, plus 7 INFO | none |
   | `shaft-plate.scad` | 40 | none |
   | `drive-train-2d.scad` | 7 | none |
   | `transfer.scad` (library) | 0 | none |

   Echo values read for this review: c9/c10 0.428625 mm against 0.5; c17
   (column loops worn to 1 %) 5.44165 mm against 5; c22 5 against 5; c28
   [2.29403, 0.5425]; c31 [71.93, 15.72, 109.32, 26.64, 5.82, 15.72] MPa
   against 138; c34 worst path 0.604876; drive-train both transfers
   14.0079 N, column step 15.4428 N, K-01 67.3481 s; shaft-plate tension
   travel 20 against `wear_take_up` 5.78659 mm, carcass screws 24.
2. **Breaking runs.** All 25 listed in `transfer-line-2d.scad`'s header
   (lines 62–86) stop with an ERROR on the check their comment names, for
   example `chain_wear_limit=0.02` gives c17 −0.345 against 5,
   `gear_face=10` gives c12 3.28 against 5, `side_load_share=1` gives the
   bevels 145.8 MPa against 138, `lock_notches=16` gives 0.643 against 0.5.
   I also repeated shaft-plate's changed run `tension_travel=5`: it stops on
   "5 mm does not reach the chain's wear limit (5.78659 mm)".
3. **Renders.** The header's whole view and both zooms (`whole.png`,
   `top.png`, `bot.png`) and shaft-plate's assembly (`shaft-plate.png`). The
   worn column loops are drawn faint under the new ones; the legend names
   them and the half-index crank. In `shaft-plate.png` the relief of lug 0's
   back loop, routed over the full 20 mm travel, still reaches into the box
   "bottom shaft and its bearings" (N1).
4. **Probes.** `len.scad`: all four column loops are 1157.32 mm long, so
   one block mark fits all loops. 1 % gives a 5.79 mm drop; the bottom shaft
   meets lug 0's back loop at an 11.23 mm drop, that is 1.94 % elongation.
5. **Sources read on the web, 2026-12-27.**
   - S-104 (Lobben, runeberg.org pages 0429 and 0430): the Lewis formula
     W = s p f y, s = 8000 psi for cast iron up to 100 ft/min, "for steel
     take ... two and one-half times", so 20 000 psi = 137.9 MPa; y = 0.092
     for 15 teeth (20° involute), so Y = πy = 0.289. S-104 and
     `lewis_factor` match.
   - Ganter GN 617 page (S-102's URL): sizes d1 5 / M10×1, 6 / M12×1.5,
     8 / M16×1.5, 10 / M20×1.5; the smallest has a 5 mm pin (N3).

## Round-2 findings

### architecture-and-adr round 2

| Round 2 | Status | Note |
| --- | --- | --- |
| F1 column end not read | resolved | C1's single notch and feeler (ADR-0044, §6, §10 point 4); drive-train c2 checks whole turns of C1 and C2 |
| F2 deadlock | resolved | The lever rests at once, springs and flags. The flap's catch reads only "the shift rod" (N7) |
| F3 worm's drag | partly | Transfers: 0.8 N stated (14.8 N), but only in the text, not in a check. Columns: the new thrust washers add drag to the column step, which is not counted (N2) |
| F4 stepped and keyed shafts | resolved | One diameter per shaft, sleeves, a keyed catalogue shaft as open point 7 |
| F5 gear face | resolved | `gear_face` 8 from S-101; the line refitted, breaking run `gear_face=10` |
| F6 end axles | resolved | c22, with the note that it holds by construction for the stub; the shared bracket is in §9 |
| F7 half a notch | mostly resolved | Whole notch in c9, 24 radial notches, flap only in "columns". ADR-0046's option 1 still says "the nearest of 24" (N8) |
| F8 pinch grip, K-17 | partly | Stated as a Bad consequence and open point 3; K-17 is still not a driver, and the decided crank fails it until the open point closes |
| F9 crossed pair at the top | resolved | ADR-0043, line 94 |
| F10 bevel rating | resolved | DB1 0.57 N·m and the bevel pair in R-43 |
| F11 handle chain | resolved | Slotted bracket; its slack sits between the pawl and the self-locking worm, so it moves nothing |
| F12 crank hub | not resolved | "The fablab drills [the hub] for a GN 617 plunger": this does not fit (N3) |
| F13 involute pawl | resolved | Radial notches, flat pawl |
| F14 jaws sentence | resolved | Removed; the nudge stays a Bad consequence |
| F15 breaking-run count | resolved | 25 listed, 25 stop; study and CHANGELOG say 25 and 34 checks |
| F16 references | resolved | S-102 link text, S-103 note, "13 mm radius plus 2 mm"; K-01/R-37 kept, with a reason |
| F17 inward handle, idle crank | resolved | Option 6; crank left out is a Bad consequence |
| F18 friction brake | resolved | Option 4 of ADR-0046 |

### openscad-modeling round 2

| Round 2 | Status | Note |
| --- | --- | --- |
| F1 bottom shaft in lug 0's back loop (blocking) | resolved in the model, partly in the hardware | c17 checks the loops worn to `chain_wear_limit` 0.01 (5.44 mm), breaking run at 2 %. Nothing stops the block past the 1 % mark (N1) |
| F2 bevel factor | resolved | L/(L−b) applied: 109.3 MPa against 138 MPa, S-104 checked |
| F3 idlers on bushes | resolved | Idlers pinned to stubs on two ball bearings; worst path 0.605 (c34) |
| F4 lost motion | resolved as a risk | R-44 (0.4–1.3 mm); ADR-0046 keeps the flap shut in "transfers" |
| F5 strand sag | resolved | UHMW-PE guide, c28 2.29 mm to the tips, breaking run `sag_guide_depth=6`. Its log line prints the wrong limit for the width (N9) |
| F6 gear face | resolved | 8 mm, sourced. The G range's 12 mm hub is not placed (N10) |
| F7 end-axle check | resolved | c22 |
| F8 check gaps | resolved | c4 312 mm; c18/c19 include the drive shafts and the handle; the worm's locking gear is a 24-tooth gear, so the hole-pitch question is gone; `spur_out` keeps its ratio, with a reason |
| F9 figures | resolved | Check numbers in the study match the log (spot-checked 1, 2, 6, 7, 9–11, 15–17, 22, 26–34); drive-train line 3 and colours fixed |
| F10 leftovers | resolved | No unused parameter in the transfer section (scripted grep); `handle_shaft_efficiency` named; label offsets kept as drawing literals |
| F11 handle chain, bearing | resolved | Slotted bracket; the handle shaft's bracket is in open point 1 |
| F12 drawing details | resolved | Grip comment, `colour_handle_ghost`, transfer.scad's header |

## New findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| N1 | B4, M1 (ADR); B4, M3 (model) | major | `parameters.scad:664–665` (`chain_wear_limit` 0.01, `tension_travel` 20); `shaft-plate.scad:122, 177, 213`; ADR-0043 line 58; ADR-0042 note line 123; transfer-line.md §8; parts.md P-16 (line 363) and lines 421–426; R-45 | **The 1 % limit is held only by a mark, and the block can still travel into the shaft.** <br>- The tension blocks keep their 20 mm slots. ADR-0042's note says the 20 mm "covers more than the 5.8 mm that 1 % needs". <br>- The bottom shaft keeps 5 mm only up to a 6.2 mm drop (1.08 %), and the chain meets it at an 11.2 mm drop (1.94 %). A user who keeps re-tensioning past the mark, the natural move with a slack chain, drives lug 0's back loop into the bottom shaft. The result is a jammed column step or a damaged shaft or chain. <br>- R-45 rates this Low/Low and gives only the mark as mitigation. <br>- The reliefs are still routed over the 20 mm (`on_relief`, t from 0 to `tension_travel`), into the bottom shaft's box (render). | <br>- Make the stop physical: shorten the slots, or add a stop screw, so that a block cannot go further down than 1 % plus the assembly room. Check it against c17's 5 mm (`tension_travel` derived from `chain_wear_limit` plus a named assembly allowance). <br>- Route the reliefs only over that travel. This frees the bottom shaft's box, and perhaps a carcass screw. <br>- Raise R-45's impact. Put the stop, not only the mark, in its mitigation and in parts.md's maintenance step. |
| N2 | B3, M1 (ADR-0044); M3 (model) | major | ADR-0044 line 48 ("thrust washers to its fixed housing"); transfer-line.md §5 line 265; `drive-train-2d.scad:77–86` (worm efficiency from its thread only) | **The worm's new thrust washers drag on every column step, the motion with the least margin, and this is not counted.** <br>- In "columns" the worm turns under its 670 N thrust. Plain thrust washers between the worm and a fixed housing then slide under that load: 670 × μ (0.05–0.1) × mean radius (7–9 mm) ≈ 0.23–0.60 N·m on the worm (estimate). <br>- Through `handle_efficiency` (0.894) and the 160 mm crank, that is +1.6 to +4.2 N at the handle. The column step goes from 15.4 N to about 17.1–19.7 N, over ADR-0030's 17 N. <br>- No bearing term for the worm's thrust appears anywhere in drive-train-2d. The round-2 correction counted the drag in "transfers" only (0.8 N). | <br>- Carry the thrust on rolling thrust bearings (a thrust ball bearing, or needle thrust bearings with their washers), and say so in ADR-0044 and in the drive slice's open point 2. <br>- Or add a worm thrust-bearing efficiency to drive-train-2d's column force, with a breaking run, and show the margin. |
| N3 | B4 (ADR-0045); B4 (model) | major | ADR-0045 lines 25, 37; transfer-line.md §7 "Crank and height"; S-102; `crank_index_positions` 24 and `crank_hub_radius` 15 (`parameters.scad:715, 719`); c6 | **A GN 617 plunger in the crank's hub cannot index 24 positions.** <br>- GN 617's smallest size has a 5 mm pin and an M10×1 body. The GN 471.3-160 hub is Ø 35 round a 17 mm bore, which leaves 9 mm of wall: less than the M10 body. <br>- 24 holes for a 5 mm pin with about 2 mm between them need a hole circle of radius ≥ 7 × 24 / 2π ≈ 27 mm, outside the hub. <br>- c6 (the park gap, 8.9 mm) rests on 24 positions: the breaking run with 12 fails. | <br>- Put the plunger in the arm at radius ≥ about 27 mm, with an indexing disc of about Ø 60 keyed to the shaft. Re-check c6, c7 and c8 with that disc and a `crank_hub_radius` that is no longer "drawn". <br>- Or choose an indexing part whose pin and pitch fit 24 positions; or accept fewer positions and a wider park angle, rechecking c6. |
| N4 | B4, m4 (ADR-0043); M1 | minor | `parameters.scad:664` ("below the 1.5 % often given for drives that must keep their timing"); R-45 (sources "—"); transfer-line.md §8 line 429 ("The forks' 2 mm play makes an early limit sensible anyway") | The 1 % limit's support is unsourced. The fork-play sentence does not follow: column-chain elongation moves the lugs vertically, along the column. The fork play is along the depth. The vertical drift at the places, about e × the chain length from C1, is what wear changes. | Cite a chain maker's replacement criteria in R-45 and in the parameter. Drop the fork-play sentence, or replace it with the vertical tolerance at the places that the 1 % keeps. |
| N5 | M1 | minor | `parameters.scad:664`, ADR-0043 line 58, transfer-line.md §8, ADR-0042 note, parts.md line 425 ("the four column chains") | "All four together" names one side's four loops. The trays rest on both sides, and the sides are timed at assembly (ADR-0039). A new chain on one side against a worn one on the other shifts the lugs' heights between the sides. | Say "all eight, both sides", or show why one side may be renewed alone. |
| N6 | M1, M6 | minor | ADR-0045 line 45 ("transfers 14.0 N"); mechanism.md line 123 (14.0 N); ADR-0043 line 68 and §5 (14.8 N with the worm's drag) | The transfer force is given as 14.0 N in two places and 14.8 N in two others. The 0.8 N is only in the text, not in drive-train-2d's check. | Quote 14.8 N everywhere, or put the drag into the check (see N2). |
| N7 | B3 (ADR-0046) | minor | ADR-0046 line 38; transfer-line.md §7 ("needs the shift rod home in 'columns'") | The flap's catch reads "the shift rod", in the singular, on side A. If side B's rod lags (a slack cable, or the sides out of time), side B's spurs are still clutched and not pinned. Its forks are then held through the trains' backlash, which is the case ADR-0046 sets out to exclude. | Make the catch need both rods home (side B's through its cable or a second rod), or state the side-A-only reading and its consequence. |
| N8 | B1, B2, M1 (ADR-0046) | minor | ADR-0046 title, lines 30, 51 | (a) Option 1 still says "the nearest of 24 radial notches"; a spring pawl that drives nothing gives no "nearest" (round-2 F7). (b) "X and Y" in the title: the interlock and the lock are coupled (columns-only is what makes 24 notches enough), which is acceptable, but the ADR does not say so. (c) No recovery is stated for a jam in mid-stroke, when the flap stays shut: reversing the stroke to its start is also a stroke's end. | Drop "nearest". Add one line on the coupling. Add a line on reversing a jammed stroke, or on a tool release of the catch. |
| N9 | B2 (log) | minor | `transfer-line-2d.scad:275–276` (c28) | c28 tests `sag_guide[1] >= 0` but prints ">=", `hub_gap` (1). Its log line reads "[2.29403, 0.5425] >= 1 ... ok", so "ok" stands beside a value under the printed limit. | Print both limits, for example `[hub_gap, 0]`, as c8 does. |
| N10 | M1, M3 | minor | `gear_face` comment "G and PG ranges"; `inner_bore` ("the idlers ... pinned to stubs"); transfer-line.md §10 ("G1-20"); c27 | HPC's G range has a 12 mm hub (20 mm overall); PG is plain. c27 places only the 8 mm face, with 1.8 mm to the pins' layer, so a G gear's hub does not fit there. On a PG gear, the idler's pin goes through the 8 mm face's body. | Name the range in §10 and in the parameter (PG for the inner gears), with the pin's size against `gear_web_min`. Or place the G range's hub and check it. |

## Checklist results

### openscad-modeling

| Item | Result | Note |
| --- | --- | --- |
| B1 | pass | 4 files, no ERROR or WARNING |
| B2 | pass, remark N9 | 34 checks listed and passing; c28's printed limit |
| B3 | pass | 25 of 25 runs stop on the named check; shaft-plate's `tension_travel=5` repeated |
| B4 | pass, remark N1, N3 | The geometry matches ADR-0043 to ADR-0046; the stop at 1 % and the hub's plunger are not buildable as decided |
| B5 | pass | No cabinet, material or framing literal |
| M1 | fail (minor) | N4, N6, N10 |
| M2 | pass | Static model; worn loops sampled at the decided limit |
| M3 | fail | N1 (block stop), N2 (worm thrust drag) |
| M4 | pass | Whole view, zooms, legend with the worn loops and the ghost crank |
| M5 | pass | Headers cite SC, F, ADR, K, AS, R and S IDs and the render commands |
| M6 | pass, remark N6 | |
| m1 | pass | Shared colours, new `colour_chain_worn`, `colour_handle_ghost` |
| m2 | pass | No unused parameter in the transfer section |
| m3 | n/a | No render script for this model |

### architecture-and-adr

| Item | ADR-0043 | ADR-0044 | ADR-0045 | ADR-0046 | Note |
| --- | --- | --- | --- | --- | --- |
| B1 | pass | pass | pass | pass, remark N8 | |
| B2 | pass | pass | pass | pass | |
| B3 | pass, remark N1 | fail (N2) | pass | pass, remark N7 | |
| B4 | pass, remark N4 | pass | fail (N3) | pass | S-104 verified |
| B5 | pass | pass | pass, remark | pass | ADR-0045 knowingly fails K-17 until open point 3 closes (round-2 F8) |
| M1 | fail (N1) | fail (N2) | pass, remark N6 | pass | |
| M2 | pass | pass | pass | pass | Confirmations name the checks that exist |
| M3 | pass | pass | pass | pass | `accepted`, Claude on its own recommendation, delegation date, refined maintainer ADRs named |
| M4 | pass | pass | pass | pass | Index row 0046 renamed; no link left to the old file name |
| M5 | pass | pass | pass | pass | |
| M6 | pass | pass | pass | pass | ADR-0042 carries dated notes, nothing rewritten |
| M7 | pass | pass | pass | n/a | |
| M8 | pass | | | | mechanism.md rows updated |
| M9 | pass, remark N4 | | | | Estimates marked; R-45 unsourced |
| m1 | pass | pass | pass | pass | All about one page |
| m2 | pass | pass | pass | pass | |
| m3 | pass | pass | pass | pass | |
| m4 | fail (minor, N4) | pass | pass | pass | |

## Producer's corrections

| ID | Correction |
| --- | --- |
| N1 | `tension_travel` falls from 20 to 6 mm (it covers the 5.8 mm that 1 % needs); the slots' end is the stop. Check 17 now tests the loops with their idlers at the end of the travel (5.2 mm); the breaking run is `tension_travel=8`. The reliefs follow the shorter travel. R-45 raised to Medium/Medium with the stop in its mitigation; parts.md P-16 and its repair step, ADR-0042's note and ADR-0043 follow. |
| N2 | The worm's thrust goes to its housing through a thrust ball bearing at each end (about 0.1 N at the handle, estimate); ADR-0044, the study §5 and §10 (open point 2, parts list) say so, with the plain washers' 1.6–4.2 N as the reason. |
| N3 | The crank idles on a bush; a GN 617 plunger screwed into the arm 27 mm from the axis enters one of 24 holes of an index disc (Ø 66, routed, keyed to the shaft, behind the arm). New check 35 (pitch, hub, disc rim, disc beside the flap's width) with a breaking run; the disc's back face is now the plane that check 5 tests against K-05, and the arm stands from 32 mm (AS-08 updated to 32–140 mm). `crank_hub_radius` is the catalogue hub's 17.5. |
| N4 | The claim about 1.5 % and the fork-play sentence are removed: the 1 % is stated as set by the room, not by the chain's life, which R-45 leaves to the mock-up and a chain maker. |
| N5 | "All eight, both sides" everywhere, with the reason (the trays rest on both sides, timed together). |
| N6 | 14.8 N, the worm's drag included, in the ADRs and CHANGELOG; the study and mechanism.md give 14.0 N from the model and 14.8 N with the drag. |
| N7 | The flap's catch needs both rods home, side B's through a second push-pull cable (ADR-0046, study §7). |
| N8 | "Nearest" removed; a line on the coupling of the two parts; a jam mid-stroke is reversed to the stroke's start. |
| N9 | Check 28 prints `[hub_gap, 0]`. |
| N10 | The inner gears are of the plain PG range, each idler fixed by a 2 mm spring pin through its body (4.75 mm of web); the study and ADR-0043 name the range. |
| Round-2 partly resolved | Arch F3: see N2 and N6. Arch F8: K-17 added to ADR-0045's drivers; the release that a closed fist can work stays open point 3. Arch F7: see N8. Model F1: see N1. Arch F12: see N3. |
