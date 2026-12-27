# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the meaning of a version number for this hardware design is still an open
question (Q-07 in `docs/00-framing/scope.md`).

## [Unreleased]

### Added

- Drive layout part 2 (`docs/02-design/transfer-line.md`), shared geometry `cad/lib/transfer.scad`, model `transfer-line-2d.scad` (35 checks, 26 breaking runs) and ADR-0043 to ADR-0046 (decided by Claude on its own recommendation), redesigned after the first draft's review and corrected after the second. Transfer line: each transfer loop driven at its back end sprocket by a train of HPC G1-20 gears (module 1, 8 mm face) inside the loop, the idlers on stubs in ball bearings, a UHMW-PE guide carrying the upper strand over the train; on each top shaft a 27-tooth spur turns a front shaft and a 15/30 bevel pair to the top drive shaft, a second 27-tooth spur turns a back stub, 16/16 miters and a vertical drop shaft to a bottom shaft, and an HPC H1-10/H1-20 right-hand crossed helical pair to the bottom drive shaft; side B's top train has one idler more; all four loops at ratio 2, the same way; longest path 0.60 (estimate); tooth stress by Lewis against 138 MPa (S-104), the bevels the most loaded at 109 MPa; shafts of ground bar, one diameter each, bores reamed or sleeved, the top shaft a catalogue keyed shaft; the column chains replaced at 1 % elongation, all eight together (was 3 %), with the tension blocks' travel cut to 6 mm (was 20) as a stop, so that lug 0's back loop clears the bottom shaft. Selector: two dog clutches a side on one shift rod, pins and a blade holding the parts not coupled (the worm's 24-tooth locking gear, the spurs' single holes reading a stroke's end), a notch on C1 reading a column step's end, flags showing both rods home, the worm's thrust to its housing on thrust ball bearings. Handle: low on side A, a Ganter GN 471.3-160 folding crank (was 150 mm, ADR-0041), idling on the shaft and indexed by a GN 617 plunger in its arm into a 24-hole disc, its hub releasing the flap's catch when parked; the flap opens only in "columns" (both shift rods home) and a spring pawl drops into a 24-notch disc (refines ADR-0023). Column step 15.4 N, transfers 14.8 N with the worm's drag, K-01 67.3 s. New AS-08, R-43, R-44, R-45, S-103, S-104; R-37, R-41, R-42, S-101, S-102 updated; P-16's travel and the repair note follow the 1 % limit; the shaft plate reserves the line's zones (24 carcass screws, was 32).
- Parts slice 3, the shaft plate and the column line's mountings, and ADR-0042 (decided by Claude on its own recommendation): a 6 mm EN AW-6082-T6 plate per side (P-14, H-16), 533 × 682 mm, routed with its track, reliefs and pad pockets, marked for its holes, screwed to the carcass side with 32 wood screws 3.5 × 20 (H-08) on a grid and standing on the carcass bottom; every idler, C1 and C2 on a 6000-2RS bearing (H-18) round a sleeve (H-29) on a DIN 7984 low-head M8 screw (H-17, H-24), its head clear of the pins' layer that the lugs sweep, set near the roller plane by DIN 988 shims 10 × 14 (H-22); the top idlers through spacer discs (P-17), the bottom idlers on tension blocks (P-16, 20 mm of travel for 3 % chain wear) and C1 and C2 on coupler blocks (P-15) that slide in slots, each clamped by four M8 screws (H-25, H-27); C3 on two bearings and an ISO 7379 shoulder screw (H-21), held by a full-plate core and a bridge (P-18) on spacer sleeves (H-20, H-26); each guide a 30 × 6 lip (P-19, H-28) on a 20 × 10 pad (P-20, H-19), M4 × 20 screws (H-23). Steel plate, plywood with inserts, no plate, steel bars and EN AW-5083 were rejected. ADR-0040 amended (bearings and stubs, sliding blocks, the guides' shape) and its loads on C1 and C2 corrected: the strands' pulls add (column-line.md G1, G3, G4 and open points updated); `backing_depth` 30 mm. Model `shaft-plate.scad` with 40 checks and 15 breaking runs, cut, mark and pocket DXF files; the drive's geometry moved to `cad/lib/drive.scad`, shared with `drive-layout-2d.scad`; bill of materials rows; R-39 (aluminium on the fablab's router), R-40 (the aluminium's cost against K-12), S-99, S-100; R-37 and R-38 updated.
- Column line study (`docs/02-design/column-line.md`), ADR-0040 and ADR-0041 (decided by Claude on its own recommendation): each side's worm wheel turns its four column loops through three couplers, 08B plate wheels between facing strands (C1 13 teeth, C3 36 teeth, C2 13 teeth), each set at the height where it meets the rollers of both strands and each strand held at the mesh by a backing guide on which the rollers roll; an 05B link chain from a 9-tooth sprocket by the wheel, now above C3, to a 25-tooth sprocket on C3, so the two columns' weights meet in the couplers ahead of the self-locking worm. A worm per column (19.3 N), couplers in series from C1 (18.8 N) and a link chain to a loop's own sprocket (17.6 N) were rejected. With the worst lug shares, the column step needs a 1:16 worm (the PWG2.0-16-1 wheel, rated 12.69 N·m) and a 150 mm crank, still provisional: 16.5 N, K-01 67.3 s. The top lug rail's flat-bar standoff splits its root either side of the link chain. `drive-layout-2d.scad` checks the couplers' mesh, place and phase (also with the chains moved), the guides, the link chain's peak pull and the standoffs against the drive; `drive-train-2d.scad` computes the wheel's torque through the couplers; `scripts/column-line-options.scad` reproduces the rejected options.
- Drive layout study (`docs/02-design/drive-layout.md`), model `drive-layout-2d.scad` and ADR-0039 (decided by Claude on its own recommendation), corrected after their review: no shaft can cross the cabinet in the trays' 25 mm gaps, so each side has its own self-locking worm, its shaft along the depth in the strip's top band, and an 05B chain behind the back trays links the two worm shafts; the strips keep their width (K-02 24.14 %). The crank becomes 135 mm, provisionally (column step 16.84 N, transfers 13.22 N, K-01 64.2 s), with new stage efficiencies; ADR-0022 and ADR-0030 amended; D-17, K-01, the glossary and the mechanism's time budget follow. Proposed, not decided: couplers between facing strands to tie the four loops of a side, driven by an 05B link chain on the carcass side of C1 in a track of the shaft plate, with open points for a coupler study (carrying torque, phase, the K2 attachments, sprocket bores); the transfer line and the handle are left to part 2. R-37 and S-97; new colours and parameters (`attachment_face`, `chain_pin_length`, `hub_gap`, link chain sizes).
- A later-version note in ADR-0036 and parts.md on joints held by their shape (wedged or pinned through-tenons, finger joints) instead of screws alone.
- Parts slice 2, the tray box and its top frame, and ADR-0036 to ADR-0038 (decided by Claude on its own recommendation), corrected after their review: floor, side, back and front walls of 9 mm plywood (P-07 to P-10) cut on the router from three files (pockets, marks, cuts) and butt-jointed with 3.5 × 30 mm wood screws (H-15) into the edges, without glue (ADR-0036); side and back bars of flat bar 20 × 4 (P-11, P-12, H-13) and corner plates of flat bar 40 × 4 (P-13, H-14) holding the corners' moment by M4 screws preloaded by hand (ADR-0037); models `tray-box.scad`, `top-frame.scad` and `tray-3d.scad` with their checks (screw pull and shear, floor stress and sag, corner slip from the torque by VDI 2230, heads below the tray's top, the parts' mass); the bill of materials. `scripts/tray-roll-grillage.py`, its inputs read from the parameters, and section 9 of the stiffness study: a grillage of the whole box puts the bare tray at 0.67e6 to 0.75e6 N·mm/rad and the framed tray at 1.46e6 to 1.61e6 if its corners are rigid (the side bars end where the wall slopes, the back wall counts); the design value of 0.7e6 stands. Python 3 with numpy and scipy in the devcontainer, checked in CI (ADR-0038); `.gitignore` ignores `__pycache__/`. Sources S-91 to S-96.
- S-32 and a note in the concept study: the Schmid Peoplemover and its patent EP1051347 (expired according to Google Patents), prior art for a hung load kept level through a change of direction; not a candidate.
- Top transfer stiffness study (`docs/02-design/top-transfer-stiffness.md`), ADR-0034 and ADR-0035 (decided by Claude on its own recommendation): the bare plywood tray rolls too much on its lugs (about 0.35e6 N·mm/rad), so each tray gets a steel top frame of flat bar 20 × 4 mm, checked against K-02's margin; the roll is carried in the side view at 0.7e6 N·mm/rad with plywood creep (kdef 0.8, EN 1995-1-1, S-90), to measure by a hang test on the mock-up of Step 2; places 1 and 2 get no tipping restraint, with a test on the mock-up; R-36.
- SC-53 (a spill wiped from a tray in place) and R-34 (refitting the mat).
- Tray support study (`docs/02-design/tray-support.md`), Q-12, R-32, R-33, S-86, S-87 and ADR-0032: a tray as held cannot come out without tools, so the tray stays in the unit and the user pulls out a food-contact silicone mat cut to size to clean it, K-02 at about 24.5 %; tipping is held by the existing lip and runner rail at the places a user reaches, and the lug root's stiffness is left to the parts slice, after a corner test.

### Changed

- H-08 becomes a 3.5 × 20 mm wood screw (was 4 × 20) for the runner rail bases (ADR-0036); the runner rail base is 483.5 mm long. The lug screws are staggered 7.5 mm along the lug and their countersinks sized for ISO 10642 heads (17.92 mm, was 16), with a check of the web between them; the M4 head is 8.96 mm (was 8). The wall bosses over the lug slots rise by the dog-bones' overcut. K-08 counts the hand drill for the pilot holes: three tool types, no margin. K-02's frame check counts the corner plates (0.55 % of the 0.59 % left). ADR-0034, R-36 and the stiffness study's ladder carry the grillage's figures; the tray side assembly draws the new side wall.
- Side strips' plays for the tray's roll (ADR-0034): runner drop 2.0 mm, lip play 1.26 mm, support sag 0.22 mm (the flat-bar standoff checked at 0.108 of 0.11 mm), tilt allowance 5.65 mm; tray mass 3.4 kg; items of 123.05 mm; K-02 24.14 % in the model. ADR-0031 accepted. R-31 and R-32 updated.
- D-19 (decided by the maintainer): K-08 counts the tools and screws needed to put the unit together and to repair it, not the tools that make the parts; the K-08 row, ADR-0031, parts.md and the bill of materials say so.
- Parts slice 1 corrected after two rounds of review: ADR-0031 narrowed to the lugs, side frames and their joint (still proposed, until the top transfer's stiffness study; K-08 read as assembly and repair tools, confirmed by D-19), and ADR-0033 (decided by Claude on its own recommendation) for the transfer rails: a bare 6 mm steel bar greased with an NSF H1 grease at the top (pads in the lugs weighed and kept as the fallback), an 8 mm UHMW-PE strip in the groove of a 12 mm plywood base (P-06) at the bottom, drawn out forwards for replacement; the transfer stage becomes 1:2 (K-01 64.2 s) and the runner drop 1.2 mm. One combined load case at the top transfer (rail and lip together) for the lug and the side frame; tray mass 3 kg; lip play 1.05 mm and tilt allowance 4.1 mm (items of 124.6 mm). Lugs fixed with M8 screws, lead-in chamfers, wall bosses and a relief for the root fillet; 4 mm window chamfers; tapped holes from tap drills; H-04 and H-07 withdrawn; new H-10 to H-12, S-88, S-89, R-35; S-83 and S-84 updated. Two friction values (0.15 greased steel, 0.18 plywood on UHMW-PE). The bill of materials builds its names from the parameters and checks K-08, K-09 and K-15; the side view counts the frame's fit play, the lugs' sag at rest and the strip's growth; `scripts/render-parts.sh` renders the parts and their DXF files; shared colours in `cad/lib/colours.scad`.
- D-18 and ADR-0032 accepted by the maintainer: each tray stays in the unit, and the user pulls out a food-contact silicone mat to clean it. IN-06, IN-16, K-06, OUT-10, SC-16 and SC-49 name the mat; SC-08 and SC-09 no longer remove a tray, and SC-08 no longer traces to IN-06; R-16, the glossary (tray, mat) and the concept study updated.
- ADR-0031 (proposed, being corrected after ADR-0032): parts of slice 1 from stock steel and plywood: lugs (P-01) cut from steel angle L 100 x 50 x 8 and screwed through the tray wall, side frames (P-05) of 6.5 mm plywood held on the lugs by a groove and a frame bracket (P-02), a 6 mm steel square top lug rail (P-03) and a 9 mm plywood runner rail (P-04) under UHMW-PE tape; part models in `cad/parts/` with strength, stiffness and fit checks; tray-side 3D assembly; bill of materials generated by `scripts/bom.sh`; the A2 width stack moved to `parameters.scad`; the side view draws the side frame plate; risk R-31, sources S-83 to S-85; `docs/02-design/parts.md`.
- ADR-0030 and D-17 (part answer to Q-04): a 1:15 module 2 worm, a 125 mm crank and a 1:1.5 transfer ratio, each motion sized to 85 % of K-03; K-01 set at 70 s (61.2 s in the model); new drive-train model checking K-01, K-03 for both motions, the worm's lead angle and torque rating; top transfer loads with the load at the tray front and the lip friction moment (side view); SC-04 with the load at the tray front; risks R-27, R-28 and R-30, sources S-81 and S-82.
- ADR-0029 and D-16 (part answer to Q-04): side strips of 84 mm, trays of about 346 mm, items of about 126 mm with no carrier room, a 15 mm tray front wall, K-02 lowered to 24 % on a fixed base; the plan-view model checks K-02 (SC-11) and the strip; risk R-29 and scenario SC-52 (items in a moving tray); the architecture-and-adr skill covers ADRs decided by Claude under the maintainer's delegation.
- `.gitignore` ignores core dumps (`core`, `core.<pid>`).
- Stiffness requirements of the top transfer supports (support sag, tab give) in the tilt checks; tilt allowance and lug lead-in 4 mm, items of 125.7 mm; review 02-openscad-modeling-transfer-supports-r3 and its producer's corrections.

### Added
- Top lug rail on two standoffs placed clear of every moving part (a post under its back end, a flat bar under its front part), with their check; producer's corrections to review 02-openscad-modeling-transfer-supports-r2; runner layer drawn apart in the plan view.
- ADR-0028: transferring trays carried in the side strips, on a runner rail (bottom), a back-lug rail and a lip (top); side-view checks of the supports, tilt, lip play and sliding forces; runner layer in the plan view; tray height keeps 3 mm for the top transfer tilt.
- Side-view model with two lugs per tray side and four column loops per side (F1-A2), pins on one-attachment brackets followed over seven cycles, and checks of lugs against pins, transfer loops and shaft brackets; review 02-openscad-modeling-two-lug-side-view.

- Repository skeleton: folder layout, community files, CERN-OHL-S-2.0
  licence, devcontainer, GitHub templates, a CI job that builds the
  devcontainer image, and the GitHub Actions lockfile with its verification.
- `CLAUDE.md` recording the project rules.
- `project-conventions` skill (producer guide and reviewer checklist) and its
  reviewer reports.
- `framing` and `architecture-and-adr` skills, and their reviewer report.
- Step 0 framing: vision, goals, success criteria, constraints, target
  cabinet, reference fablab, scope, concept study, glossary and risk
  register, with their reviewer reports.
- ADRs 0001 to 0017, recording every choice made before Step 0 and the
  licences for documentation and scripts.
- Per-file licence declarations: `REUSE.toml` and `LICENSES/`.
- `feasibility-spike` skill, and the feasibility spike plan.
- Feasibility spike results (trials T-01 to T-19), with their evidence, and
  the proposed ADRs 0018 (OpenSCAD 2026.11 from the release AppImage) and
  0019 (warnings as the model gate, without sca2d).
- Answer to Q-01: the mechanism is a stepwise paternoster with
  counter-moving columns and top and bottom transfers (D-08, ADR-0020
  accepted), confirmed after the T-19 review counted carrier room, with 4
  places a column (6 trays).
- Step 1 scenarios: 44 Gherkin scenarios in `features/`, their overview in
  `docs/01-scenarios/README.md`, and their reviewer report; the term "Drive"
  in the glossary.
- K-01 raised to about 60 s, to confirm (D-13); ADR-0021 (selector lever) and
  ADR-0022 (self-locking worm gear) accepted; risks R-27 and R-28.
- ADR-0023 (guards and handle lock) and ADR-0024 (transparent drop-down flap
  at the top place, D-14 replacing D-02) accepted; opening worktop added as
  front option G; scenario SC-51.
- Side-view 2D kinematic model in `cad/` with its checks and render script;
  ADR-0025 (fork-dog transfer loops) accepted; trays of 218 mm with a low
  front wall (D-15); the openscad-modeling skill notes that a failed assert
  exits 0.
- Plan-view model of the side strips (`side-strip-plan-2d.scad`): options A
  and A2 of F1 need 66 to 74 and 48 to 56 mm per side, not 20 mm; F1
  recommendation changed to A2, provisional; sources S-74 to S-77.
- ADR-0026 accepted: two offset loops per side (F1-A2). ADR-0027 accepted:
  08B roller chain for the column and transfer loops, stock parts only; the
  place pitch becomes 13 links (165.1 mm), the stroke 20 links (254 mm), the
  dogs as short as the lug allows; sources S-78 to S-80.
- Step 2: `docs/02-design/mechanism.md` with functions F1 to F6, their
  options and recommendations, and its reviewer report; the
  architecture-and-adr skill covers design documents.
- Accessibility: goal G-09, criteria K-16 to K-19, capability IN-16,
  assumption AS-07, OUT-15, risks R-25 and R-26, sources S-60 to S-63, and
  scenarios SC-45 to SC-50 for a seated user.
- `gherkin-scenarios` skill (producer guide and reviewer checklist) and its
  reviewer report.
- `openscad-modeling` skill (producer guide and reviewer checklist) and its
  reviewer report.
- Answer to Q-02: the project keeps the name "Carousel" (D-09).
- 25 mm closing gaps and a 28 % usable-volume target (D-10, K-02).
- ADR-0018 (OpenSCAD 2026.11-RC1 AppImage) and ADR-0019 (warnings as the
  model gate) accepted (D-11).
- The devcontainer installs OpenSCAD 2026.11-RC1 from the release AppImage,
  and CI checks its version (ADR-0018).
