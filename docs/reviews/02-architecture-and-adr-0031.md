# Review: ADR-0031, lugs, side frames and transfer rails from stock steel and plywood, with its design and framing changes (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes: new
  `docs/decisions/0031-make-the-lugs-side-frames-and-transfer-rails-from-stock-steel-and-plywood.md`
  and its row in `docs/decisions/README.md`; new `docs/02-design/parts.md`;
  `docs/02-design/README.md`; `docs/02-design/mechanism.md`; the note added
  to ADR-0028; `docs/00-framing/risks.md` (R-31, S-83 to S-85);
  `docs/00-framing/glossary.md` (Side frame); `CHANGELOG.md`. For checking:
  the new `cad/parts/{lug,frame-bracket,side-frame,top-lug-rail,runner-rail}.scad`,
  `cad/assemblies/tray-side-3d.scad`, `cad/assemblies/bill-of-materials.scad`,
  `scripts/bom.sh`, and the diffs of `cad/lib/parameters.scad`,
  `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad` and
  `side-strip-plan-2d.scad`; ADR-0023 and ADR-0026 to ADR-0030; the framing
  (`README.md`, `scope.md`, `risks.md`); `docs/01-scenarios/README.md` and
  `features/use-the-front-and-the-trays.feature`; `CLAUDE.md`; the
  `architecture-and-adr` and `project-conventions` skills.
- Checks run: all nine models rendered in `carousel-dev`; every figure of the
  ADR and parts.md matched to the logs; the lug's rail stress recomputed by
  hand; the 18 documented breaking runs and three sensitivity runs; the
  bill-of-materials script run on a copy; the sources fetched where the sites
  allowed it; relative links and anchors of the changed documents checked
  with a script; the framing's success criteria read against the decision.
- Verdict: **changes required**. The figures are right: every number the ADR
  states matches what the models print, and every breaking run stops as
  documented. The decision is marked clearly as Claude's under the
  delegation. But the parts it chooses break three success criteria of the
  framing that the ADR never names: a tray can no longer be removed without
  tools (K-06, in-scope capability IN-06, SC-16; F1), the slice already needs
  four screw sizes where K-08 allows three (F2), and the sliding faces are
  adhesive tape, against the "no glue" driver and K-09, with ADR-0028's own
  choice of UHMW-PE strips from stock sheet missing from the options (F3).
  The ADR also bundles six independent part choices in one record of about
  two and a half pages (F4). C-03 (parts from standard sheet material), K-11
  (two stock sheets with four plywood thicknesses) and the lip margin that
  ADR-0028 requires come out weaker than the ADR says (F5 to F7).

## Checks run

1. Rendered, from the repository root, for each of
   `cad/parts/lug.scad`, `frame-bracket.scad`, `side-frame.scad`,
   `top-lug-rail.scad`, `runner-rail.scad`, `cad/assemblies/tray-side-3d.scad`,
   `bill-of-materials.scad`, `side-strip-plan-2d.scad` and `side-view-2d.scad`:
   `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad --hardwarnings -o build/review/<name>.echo <file>`.
   No `ERROR` or `WARNING` line in any of the nine logs; every run exits 0.
2. Figures of the ADR against the logs (all match):
   - lug: 96.4 mm long leg from a 100 mm leg, 3 mm above the floor,
     36.8 mm slice; pin case 18.3, rail case **39.1**, groove 16.6 N/mm²
     against **156.7**; sag **0.0453** mm against 0.05; wall bearing 1.44 and
     **2.53** N/mm² against 5; loads 56.7 N at 84.4 mm, 182.0 N at 52.5 mm,
     fork push 45.8 N; short legs 0.600 % of the tray volume;
   - frame bracket: 3 mm leg filling 2 + 1 mm, 30 mm in 36.8 mm, window on the
     bracket 0.69 N/mm²;
   - side frame: plate up to **12.6** mm above the side wall, window on the
     groove **1.18** N/mm², tab give **0.0753** mm against its 0.08 mm share,
     218 × 134.7 mm, 0.0241 m² and 0.107 kg each, fits 610 × 305 mm;
   - top lug rail: free span 75.07 mm, **142.3** N/mm² against 156.7, sag
     **0.0707** mm against 0.08, 203.2 mm;
   - runner rail: 468 × 23.7 mm of 9 mm board, 0.27 N/mm², brackets at
     76, 280, 484 mm;
   - tray side: A2 stack 108.3 mm against 109 (25 + 84), so the strip needs
     **83.3** mm; plan view: lug reach **79.4** mm (A2), runner layer adds
     11.5 mm (9.5 + 2);
   - side view: 182.0 N per back lug, lip 246.3 N (so 123 N per tab), lip play
     and runner rail drop 0.273 mm over the worst pin error, frame band 7 mm;
   - bill of materials: 14 rows, 0.35 m² of bounding boxes (12 × 218 × 134.7),
     H-01 1.0 m (24 × 38.8 mm).
   - Percentages of the consequences: rail 142.3 / 156.7 = 91 %, 0.0707 / 0.08
     = 88 %; lug 0.0453 / 0.05 = 91 %; K-02 margin 0.2466 / 0.24 − 1 = 2.8 %.
3. Hand check of the rail stress: 1.5 × 182.0 × 52.5 / (36.8 × 8² / 6)
   = 36.5 N/mm², plus the push 1.5 × 45.77 × 67.95 / (8 × 36.8² / 6)
   = 2.6 N/mm², total 39.1 N/mm². Top lug rail:
   1.5 × 182.0 × 75.07 / 4 / 36 = 142.3 N/mm².
4. Breaking runs (`-D`), all 18 listed in the headers, each printing the
   expected `ERROR: Assertion … failed` (and exiting 0): lug `load_factor=8`,
   `sag_share_lug=0.02`, `plywood_bearing=1`, `lug_angle_long=90`,
   `lug_angle_short=60`, `lug_groove_depth=6.5`; frame bracket
   `frame_bracket_thickness=2`, `frame_bracket_length=40`, `frame_screw=5`;
   side frame `frame_fit_play=0.2`, `plywood_bearing=1`, `laser_bed=[200,100]`;
   top lug rail `rail_bar=5`, `sag_share_rail=0.05`, `load_factor=2`; runner
   rail `runner_rail_board=12`, `plywood_bearing=0.05`; tray side
   `frame_bracket_thickness=4` (109.3 mm).
5. Sensitivity runs: `side_frame_thickness=9` in the plan view fails at
   **85.8** mm, as the ADR says. `plywood_modulus=6000` (the same as taking
   the across-ply modulus as a fifteenth of 9000 instead of a tenth) makes
   the lug sag 0.0547 mm, over its 0.05 mm share: the lug's stiffness
   margin rests on that estimate, as the ADR says.
6. `scripts/bom.sh` run on a copy inside the container: writes the 14-row
   table; the grep for `ERROR` is in place.
7. Sources (2026-12-26):
   - S-23 (Riga Ply datasheet, PDF read with `pdftotext`): 6.5 mm
     (5 plies, 6.1 to 6.9 mm) and 9 mm (7 plies, 8.8 to 9.5 mm) are standard
     thicknesses. It gives no modulus.
   - S-83 BM Steel: 100 × 50 × 8 mm angle, S275JR to BS EN 10025-2, sold as
     a 6 m length at £138.52 each, with free cutting. It does not support
     "sold by the metre". ArcelorMittal e-steel returned HTTP 429, so it was
     not checked.
   - S-84 Kerschgens: square bars to DIN EN 10277, tolerances to EN 10278,
     about 3 or 6 m long; sizes are not listed, so 6 mm is not confirmed.
     The RS PRO page returned HTTP 503, so it was not checked.
   - S-85 (3M): HTTP 403, so it was not checked.
8. Links: every relative link and anchor in the eight changed documents
   resolves.
9. Framing criteria read against the decision: K-06, K-07, K-08, K-09,
   K-11, K-12, K-15, C-03, C-04, AS-04, AS-05, IN-06, Q-05; SC-16, SC-20,
   SC-21, SC-49.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B5, M1, M5 | blocking | ADR-0031 "The lug" (fitting), "The joint" (assembly order), consequences; parts.md "Assembly of a tray side" and "To repair, the same steps backwards" | K-06 ("A tray is removed without tools and put back in at most 10 s each way"), the in-scope capability IN-06 and scenarios SC-16 and SC-49 require trays to come out without tools. In the chosen design each lug is screwed through the tray wall (2 × M6), and the side frame is screwed to the lugs (2 × M4 per lug) on the far side of the guard sheet. The tray, its lugs and its frame form one rigid body around the guard: the lug cannot be pulled back into the tray (its short leg is inside and the frame is held on it), and the frame cannot slide off outwards (the rail, transfer and pin layers are outboard of it). So a tray comes out only after the guard of each side is taken off, and with tools. Repair has the same problem. The M4 heads are on the frame's guard-side face, 2 mm from the guard. The M6 heads are in the 25 mm gap. The tape on the top lug rail is behind the guard (K-07: 15 minutes, with the unit in the cabinet). The ADR names none of K-06, IN-06, SC-16, SC-49 or K-07. The captivity partly comes from ADR-0026 and ADR-0028 (lugs through guard slots, a frame outboard of the guard). This ADR, though, designs the tray-to-lug joint and makes it permanent. | Add K-06, IN-06 and K-07 to the drivers. Either compare and choose a joint that lets the tray lift out without tools, for example the lugs and frame forming a carrier that stays in the mechanism, the tray dropping into it with locating pins (and count the width or height it costs against K-02 and the strip), or state openly in the consequences that K-06, IN-06, SC-16 and SC-49 can no longer be met. Changing the scope needs a framing decision (D-xx), and the maintainer must be told, since IN-06 is scope, not a design choice. In parts.md, say how a tray, a lug, a frame and a tape are reached in the unit: which guard comes off, which tools, and an estimated time against K-07. |
| F2 | B5, B3 | blocking | ADR-0031 driver "standard metric screws in few sizes" and consequence "M3, M4, M6 ISO 10642, needing 2, 2.5 and 4 mm hex keys"; bill of materials H-05, H-06, H-08, H-09 | K-08 allows "at most 3 tool types and at most 3 screw sizes" for building and repairing. The first slice already uses four screw sizes (M3 × 10, M4 × 10, M6 × 16, chipboard 3.5 × 10). Repair needs three hex keys and a screwdriver for the pan-head H-08, which the consequence leaves out. Building also adds a metal saw, a file, a drill press, taps and a countersink. The ADR claims the driver but does not cite K-08 or say that it fails, before the drive, the carcass parts and the guards add their own screws. | Cite K-08 as a driver. Bring the slice to at most three sizes, for example M4 for the rail (H-09) and the frame (H-06), M6 for the lugs, and an M4 or M6 machine screw into an insert, or a 4 mm chipboard screw, for H-08. Then run the lug and rail checks again. Otherwise state the gap as a consequence, with a framing change proposed to the maintainer. Add a tool count to the BOM check (SC-21 is a CI check). |
| F3 | B2, B3; K-09 | blocking | ADR-0031 "Sliding faces" options and outcome; H-04 "UHMW-PE film tape 0.3 mm, adhesive" | (a) The status quo is missing. ADR-0028 chose "UHMW-PE strips (stock sheet)" on the rails and lip. ADR-0031 replaces it with adhesive film tape but lists only tape, bare faces and PTFE tape. A UHMW-PE strip cut from stock sheet and screwed or clipped on is the plain alternative, and it is the accepted choice it replaces. (b) The driver says "no glue", and K-09 says "No glue appears in the bill of materials or the instructions" (SC-20, a CI check). H-04 is a rubber-adhesive tape, listed as "adhesive". The ADR does not say why a peel-off pressure-sensitive tape is not glue under K-09, nor what is left on the rail when it is replaced (adhesive residue, solvent). | List "UHMW-PE strip from stock sheet, screwed or clipped (ADR-0028)" with its cost in height on the top lug rail (the flat-bar standoff's 3 mm minimum) and its fixing. Then either keep the tape, with an explicit argument against K-09 and SC-20 that the maintainer can challenge, or choose the strip. State the residue and the solvent in the repair steps. |
| F4 | B1, m1 | blocking | ADR-0031 as a whole (213 lines, about 2,600 words) | One record decides six things, each with its own option set: lug stock and fitting, side frame material and shape (which reshapes ADR-0028's side frame), the frame-to-lug joint, the top lug rail, the runner rail and its mounting, and the sliding faces. The skill asks for one decision per ADR. Options that vary along independent axes, and a record over two pages, are its signs of hidden decisions. The lug, frame and joint are coupled through the A2 stack. The rails and the tape are not coupled to them. | Split it into two records. ADR-0031 would make the lug, the side frame and their joint (coupled by the stack and the tab give). A new ADR-0032 would make the transfer rails and their sliding faces (it would also take F3). Keep each to about a page: move the per-part strength figures to parts.md, which already lists the parts, and cite them from the ADRs. |
| F5 | B5 (lowered from blocking: the ADR states the metalwork gap and Q-05), M3 | major | ADR-0031 drivers ("Catalogue stock or parts made in a fablab") and consequence on metalwork | C-03 (maintainer brief) says "Parts are made in a fablab with its common machines, from standard sheet material". This ADR is the first to make parts from steel profiles: 24 lugs, 24 brackets and 2 rails, sawn, filed, drilled and tapped by hand. The ADR says that the reference fablab table does not list these tools (Q-05), but it does not name C-03, nor say that it widens a maintainer constraint. The skill asks a delegated ADR to name any maintainer decision it reverses. | Name C-03 in the context and the consequences: "widens C-03 from sheet material to standard bar and profile stock worked with hand metalworking tools". Propose a framing decision (D-18) to the maintainer, flagged as challengeable, or keep the parts within C-03. Link the maintainer's catalogue-or-fablab constraint to ADR-0027, where it is recorded. |
| F6 | M1, B5 | major | ADR-0031 consequence "Two plywood thicknesses join the 12 and 18 mm of AS-04 … The nesting check of K-11 must count them"; parts.md open points | K-11 sets "at most 2 stock sheets of 2440 × 1220 mm" per unit. With 6.5, 9, 12 and 18 mm plywood, at least four sheets are needed, one per thickness, so K-11 cannot be met if the 12 and 18 mm of AS-04 are still used. The 6.5 mm sheet would carry only 0.35 m² of bounding boxes of its 2.98 m². The ADR presents this as a nesting detail. Also, "9 mm, which the trays already use" rests on a spike parameter (`tray_wall`, T-19), not on a decision. | State it plainly: "with four thicknesses K-11 fails; either the unit keeps to two thicknesses (for example 6.5 and 9 mm for every sheet part, if the carcass parts allow it) or K-11 and AS-04 change (framing decision, maintainer)". Give the cost of a part-used 6.5 mm sheet (K-12), or the half-sheet sizes that suppliers sell. Record the tray board thickness as the decision it is, or cite where it was decided. |
| F7 | B5 (lowered from blocking: the ADR and R-31 state the gap), M2 | major | ADR-0031 consequence "That leaves about 0.22 mm, under the 0.25 mm the side view asks for"; confirmation "pass … with every check"; `side-view-2d.scad` lip-play check | ADR-0028 requires the lip play to exceed the worst pin error by at least 0.25 mm. With the frame's 0.05 mm fit play the margin is 0.273 − 0.05 = 0.22 mm, so this ADR leaves an accepted requirement unmet. The side view still checks 0.273 ≥ 0.25 without the fit play, and `side-frame.scad` only prints an INFO line. So "every check passes" is true only because the requirement is not checked. | Carry `frame_fit_play` into the side view's lip-play check. Then either let it fail until the lip slice, with the run listed as a known failure in the ADR and R-31, or reduce the play (ream or shim the bracket to about 0.02 mm, and say how that is checked). Or record a dated exception in ADR-0028's note saying that the lip slice must restore 0.25 mm with an adjustable lip. Word the confirmation accordingly. |
| F8 | M6, m2 | minor | ADR-0028 note; `side-view-2d.scad` INFO "runner rail on posts from the floor"; `parameters.scad` comment above `rail_bar` ("runner and tab hang from the lugs by stems") | The note says "the function and the supports are unchanged", but ADR-0031 also changes three other things in ADR-0028. The runner rail stands on the carcass bottom instead of posts (ADR-0028's neutral consequence). The sliding faces are tape instead of strips from stock sheet. The runner layer is 11.5 mm instead of "adds 10 mm". The lip margin of ADR-0028's bad consequence goes from 0.27 to 0.22 mm (F7). The model still prints and comments the old wording. | Extend the note: "… the runner rail stands on the carcass bottom instead of posts, the sliding faces are UHMW-PE tape instead of strips (or whatever F3 settles), the runner layer adds 11.5 mm, and the lip margin is 0.22 mm (R-31)". Update the side-view INFO line and the parameters comment. |
| F9 | m4 (B4 for the availability driver, lowered: the item exists, only its form of sale is at fault) | minor | risks.md S-83, S-84, S-85; ADR-0031 "steel angle and bar sold by the metre" | S-83 (BM Steel) sells the angle as a 6 m length, about 54 kg, at £138.52, with free cutting, not by the metre. The BOM asks for 1 m, so cost (K-12) and handling depend on finding a seller of cut lengths. S-84 (Kerschgens) does not list sizes, so 6 mm square bar is not confirmed. The RS PRO page and S-85 (3M) could not be fetched (HTTP 503 and 403), and the ArcelorMittal page answered HTTP 429. The 16.5 m roll of H-04 is not sourced. | Cite a seller of cut lengths for L 100 × 50 × 8 (or price the 6 m length against K-12). Cite a catalogue page that lists 6 mm square bright bar. Add the roll length to S-85. |
| F10 | M9, m4 | minor | ADR-0031 options: "a 10 mm plywood rail on posts would sag about 1 mm between posts"; aluminium lug "about 0.1 mm"; printed lug "tens of times" | Rejected options are dismissed with figures that show no inputs or formula, and none of them is marked as an estimate (the aluminium "three times" follows from the moduli and is fine). | Give the inputs (span between posts, section, modulus, load) and the formula, marked as estimates, or the `-D` run that produced them. |
| F11 | M9 | minor | ADR-0031 "Tab give" | "0.075 mm of the 0.15 mm limit. The other 0.07 mm is left to the lip" does not add up: 0.15 − 0.075 = 0.075 mm. The 0.07 mm comes from the frame's 0.08 mm share. | "0.075 mm, within its 0.08 mm share of the 0.15 mm limit; the other 0.07 mm is left to the lip and its hangers". |
| F12 | M1; K-15 | minor | ADR-0031 consequence "The build now uses laser cutting and CNC routing"; bill-of-materials INFO line | P-04 is "CNC router or laser" and P-05 is "laser (or CNC router)", so a maker could cut both on one machine, and K-15 (two processes) would not be met by this slice. The BOM prints the processes as INFO and checks nothing. A Mini24-class CO2 laser cutting 9 mm birch plywood is also doubtful. | Assign P-04 to the CNC router (9 mm) and P-05 to the laser, or say K-15 is not yet secured. Make the BOM assert K-15 from the processes listed, since K-15's method is "check of the bill of materials". |
| F13 | m2; framing consistency | minor | risks.md R-31 "Step" and "Source" columns | R-31 is mitigated by a fit trial and mock-up measurements, but its step reads "Step 2", while R-29 and R-30 read "Step 2, mock-up". Its source is S-85, the tape, which says nothing on tolerances. | Step: "Step 2, mock-up". Source: "[ADR-0031](…), own judgement". |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | fail | Six independent part decisions in one record (F4) |
| B2 | fail | The status quo of the sliding faces (ADR-0028's UHMW-PE strips) is missing (F3). The other option sets are real and computed with the same models; the metal-sheet frame is dismissed only on the laser, though a CNC router can cut thin aluminium sheet (note) |
| B3 | fail | The repairability driver ("few sizes", "no glue") is claimed but not met (F2, F3), and the gap is not stated. Strength, stiffness and room are shown by the models (checks 2 to 5) |
| B4 | pass with finding | The outcome rests mainly on the models, checked here. S-23 supports 6.5 and 9 mm; S-83 supports the angle's existence but not sale by the metre; three pages could not be fetched (F9) |
| B5 | fail | K-06 and IN-06 (F1) and K-08 (F2) are broken. C-03 (F5), K-11 (F6) and ADR-0028's lip margin (F7) are lowered to major because the ADR states part of each |
| M1 | fail | The thin margins, the metalwork, the lip margin and the K-02 share are stated; tray removal, repair access, screw count and K-11 are not (F1, F2, F6) |
| M2 | pass with finding | All 18 breaking runs stop as documented, and the manual fit trial is future and stated; the lip-margin requirement is not checked with the fit play (F7) |
| M3 | pass with finding | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`, delegation date, stated in the first lines; the maintainer constraint C-03 it widens is not named (F5) |
| M4 | pass | Index row with status; provisional list empty |
| M5 | fail | Links ADR-0023, ADR-0026, ADR-0028 to ADR-0030, K-11, K-15, AS-02, AS-04, Q-05; misses K-06, K-07, K-08, K-09, C-03, IN-06 and the ADR-0027 record of the catalogue constraint (F1, F2, F3, F5) |
| M6 | pass with finding | ADR-0028 annotated, not rewritten; the note understates what changed (F8) |
| M7 | pass | Repairability and availability (catalogue stock, alternatives in the BOM) are drivers |
| M8 | pass | No function reopened; mechanism.md points to parts.md for slice 1 |
| M9 | pass with finding | P-xx and H-xx come after the functions are decided; the design README lists parts.md and ADR-0031; some rough figures lack inputs (F10, F11) |
| m1 | fail | About two and a half pages (F4) |
| m2 | pass with finding | 0031 is the next free number; P-01 to P-05, H-01 to H-09, R-31 and S-83 to S-85 follow on; R-31's step (F13) |
| m3 | pass | Each option has its pros and cons |
| m4 | pass with finding | Links resolve; some sources unchecked or not supporting a detail (F9) |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | `cad/parts/`, `scripts/`, `docs/02-design/` as the layout prescribes |
| B3 | pass | `build/` ignored; nothing generated in `git status` |
| B4a | n/a | No scenario changed |
| B4b | pass | Every part model cites its P-xx and H-xx; parts.md and the BOM cite them |
| B5 | pass | Materials and bought-part families recorded in ADR-0031 |
| B6 | pass | Nothing sensitive |
| M1 | pass with finding | Names follow the rules, but `runner-rail.scad` defines `runner_rail_2d()` and no `runner_rail()` module (note) |
| M2 | n/a | Not committed yet |
| M3 | pass | mm, N, N/mm², kg; snake_case; dimensions named in `parameters.scad` |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG entry under Unreleased |
| M6 | fail | The design gives up an in-scope capability (IN-06) without saying so (F1) |
| M7 | n/a | No third-party material |
| M8 | pass | New IDs, none reused |
| M9 | pass with finding | Every H-xx has an alternative; the M6, M4 and M3 alternatives (DIN 7991) are the same screw under the withdrawn DIN number, not a different supplier or item (note) |
| M10 | n/a | No traceability matrix yet (Step 3) |
| M11 | n/a | No spike or slice branch |
| m1 | pass | All relative links resolve |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass | No trailing whitespace found in the new files |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **Side frame, metal sheet option.** It is dismissed because "the laser is a
  CO2 laser for wood and plastics". The reference CNC router can also cut
  2 to 3 mm aluminium sheet with a single-flute bit, which many fablabs do.
  A 3 mm plate would give back 3.5 mm of strip width (the A2 margin is
  0.7 mm). It may still lose on cost and on effort, but the reason given is
  incomplete.
- **Real plywood thickness.** S-23 gives 6.1 to 6.9 mm for 6.5 mm plywood.
  The lug groove (`side_frame_thickness + 0.2`) and the bracket's short leg
  (sawn to the plate's thickness) follow the nominal value. With a 6.9 mm
  plate the strip needs 83.7 mm, 0.3 mm under 84. AS-04 says the maker
  measures the real thickness: say in parts.md that the groove is cut to the
  measured plate.
- **Lug stiffness estimate.** The lug's sag share rests on taking the
  plywood's across-ply modulus as a tenth of 9000 N/mm². At a fifteenth it
  fails (check 5). The mock-up measurement in the confirmation covers it.
  The literal `10` in `lug.scad` and `side-frame.scad` should become a named
  parameter, so that a sensitivity run is one `-D`.
- **The short legs inside the tray** (8 × 36.8 × 42 mm at each lug) can also
  catch items or a cleaning cloth. The fitting choice (hanging down inside,
  rather than in the 25 mm gap, which D-10 forbids narrowing) is explained
  only for up against down. One sentence on inside against outside would
  help.
- **Glossary.** The new "Side frame" entry uses "lug", "tab" and "lip",
  which have no entries. Its note on "runner" is useful.
- **Exit status.** As noted in the ADR-0030 review, every failing run exits
  0. `scripts/bom.sh` greps for `ERROR`, which is right; the part models
  have no such script yet.
- For the maintainer: the figures are right, and the parts are simple
  catalogue choices. But F1 means that, as designed, a tray is a permanent
  assembly around the guard. That is the decision to look at first.

## Producer's corrections

Status on 2026-12-26: on hold. F1 (tray removal) is a scope matter: the
producer wrote the design study `docs/02-design/tray-support.md`, opened Q-12
and proposed ADR-0032 for the maintainer. ADR-0031 is back to proposed.
Planned once ADR-0032 is decided:

- F2: three screw sizes at most, K-08 counted in the bill of materials,
  the screwdriver in the tool list. The lug screw's size is set together
  with its head bearing on the plywood (P4 of the model review): an M4
  countersunk head alone would bear about 15 N/mm².
- F3: the adhesive tape replaced by UHMW-PE held mechanically, as ADR-0028
  chose: a runner rail cut from UHMW-PE sheet, and a UHMW-PE pad in a
  groove under the lug on a bare steel top lug rail (its effect on the
  lug's resting height and lead-in checked in the side view); the PTFE and
  tape options recorded.
- F4: ADR-0031 split: lug, side frame and joint in one ADR; transfer rails
  and sliding faces in another.
- F5, F6: C-03 named as widened by steel profiles; K-11 stated as not met
  with four thicknesses, pointing at Q-04.
- F7: the frame's fit play counted in the side view's checks.
- F8 to F13: the note in ADR-0028, the sources, the inputs of the rejection
  figures, the tab-give arithmetic, K-15 by process, and R-31 (already
  set to "Step 2, mock-up" with no source).
