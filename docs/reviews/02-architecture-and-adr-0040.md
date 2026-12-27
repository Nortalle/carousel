# Review: ADR-0040 (column line) and the column line study (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes:
  new `docs/decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md`;
  new `docs/02-design/column-line.md`; the changes to
  `docs/02-design/drive-layout.md`, ADR-0039 (amendment), ADR-0030 (note),
  `docs/decisions/README.md`, `docs/02-design/README.md`,
  `docs/02-design/mechanism.md`, `docs/02-design/parts.md`,
  `docs/00-framing/risks.md` (R-37, R-38, S-78), `glossary.md`, `scope.md`
  (D-17), the framing `README.md` (K-01) and `CHANGELOG.md`. For checking:
  ADR-0021, ADR-0022, ADR-0023, ADR-0026, ADR-0030, ADR-0039,
  `cad/assemblies/drive-layout-2d.scad`, `cad/assemblies/drive-train-2d.scad`,
  `cad/assemblies/side-view-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`,
  the diff of `cad/lib/parameters.scad`; the `architecture-and-adr` and
  `project-conventions` skills.
- Verdict: **changes required**. The study is careful, and almost every
  figure matches the models: all 14 + 2 breaking runs fail as stated, and
  the sensitivity table is exact. The reasoning on the self-locking worms
  and the columns' weights holds. What needs changing:
  - **Blocking:** the crank's rejected alternative "1:16 is not a catalogue
    ratio" is false. The project's own source S-82 lists a 16-tooth wheel
    rated 12.69 N·m, and the models accept it (F1).
  - **Major:**
    - the crank is a second decision, and the ADR runs to about 1,600
      words (F2);
    - ADR-0026 is a maintainer decision. It is not annotated, and the ADR
      does not say it was the maintainer's (F3);
    - the push limit was raised from 1.0 to 1.2 mm so that C3 passes,
      without saying so (F4);
    - the holding path of SC-06 now runs through a single link chain and
      the backed meshes, and the ADR does not say so (F5);
    - the phase drift goes past its tolerance at about 0.4 % elongation.
      The drift figure has no formula and nothing adjusts it (F6);
    - stale figures in R-27, R-30, drive-layout.md F5 and mechanism.md (F7);
    - an option is missing: driving one loop's own sprocket (F8);
    - the "all catalogue parts" claim has no source, and the guides'
      hardened strip is not shown to be fablab-made (F9).

## Checks run

1. Rendered in `carousel-dev` with `openscad --hardwarnings -o build/review/<name>.echo`:
   - `drive-layout-2d.scad`: 29 CHECK lines and 6 INFO lines;
   - `drive-train-2d.scad`: 7 CHECK lines;
   - `side-view-2d.scad`: 31 CHECK lines;
   - `side-strip-plan-2d.scad`: 10 CHECK lines.

   None gave an `ERROR` or a `WARNING`.
2. Figures of the ADR and the study against the logs. All of these match:
   - **Couplers:** strand gaps 52.93, 148.0 and 52.93 mm, pitch diameters
     53.07, 145.72 and 53.07 mm. C1 and C2 push each strand 0.068 mm and C3
     presses it in 1.142 mm, against ±1.2 mm. The phase misfit is 0 at all
     three. The couplers sit at y 650, 470 and 650, within 249.7 to 694.2.
   - **Guides:** they reach 14.26 mm, against 8, and leave 12.56 mm, against 5.
   - **Wheel and link chain:** the wheel is at (280, 774.2) and turns
     1.00309 times a step. The link chain is 32.49 mm from the loops'
     plates, pulls 869.0 N against 1100 N, and clears the worm by 1.427 mm.
   - **Width:** worm 71.4 to 100.4, wheel 80.9 to 90.9, coupler 86.3 to
     93.5, guide 86.9 to 92.9, link chain 95.6 to 104.2, cross chain's
     sprocket 70.6 to 101.2. The track is 2.9 mm deep, against 3 mm.
   - **Drive train:** wheel 10.163 N·m, column step 16.663 N, transfers
     11.865 N, K-01 64.34 s, 15.046 handle turns a step, equivalent
     efficiency 0.8206. The strand pulls 430.2 N and the guide takes 215.1 N.
   - **K-02:** 24.14 % (CHECK value 0.241434).
   - **Side view:** the transfer loops have 0.502 and 0.602 mm to spare,
     against 1.902 and 1.602 mm at HEAD, rendered from `git archive HEAD`
     under `build/review/head/`. The upper lug sits at 78 mm, its limit
     78.60. No other side-view check changed except the column loops'
     height margins.
3. Hand checks:
   - **Link chain:** 10 163 / 11.695 = 869 N; 4.4 kN / 869 = 5.06; 3.5 kN / 869 = 4.03.
   - **Turns:** 13/36 × 25/9 = 1.00309.
   - **Hand speed:** 2π × 0.150 = 0.942 m/s.
   - **Crank:** the overhang is 150 − 37.8 = 112.2 mm, and the K-16 figure rises by 15 mm.
   - **S3 torque**, from the model's formula: lever 72.86 × 9/25 = 26.23 mm;
     (202.9/η + 202.9/η³ − 44.1 (η + η³)) × 26.23/0.97 = 10.15 N·m, with
     η = 0.9457.
   - **S1:** the back column's loops are 3 and 5 meshes away, so
     (202.9/η³ + 202.9/η⁵ − 2 × 44.1 η) × 26.53/0.97 = 11.62 N·m (study:
     11.63).
   - **P:** 2 × 202.9/η × 26.53/0.97 = 11.74 N·m (study: 11.75).
   - **Option D (F8)**, the link chain to the lug-1 front loop's own
     sprocket: the loops are 0, 2, 2 and 4 meshes away. The worst case
     gives about 10.9 N·m and about 17.8 N at 150 mm.
4. Probe runs, with `drive-train-2d.scad` unless stated:
   - **Guide friction:** `backing_friction` 0 gives 15.00 N and 9.15 N·m;
     0.083 gives 16.99 N and 10.36 N·m; 0.14 gives 18.51 N and 11.29 N·m;
     0.19 gives 12.17 N·m, past the rating.
   - **Mesh separation:** `mesh_separation=1` gives 18.51 N.
   - **Crank:** `crank_radius=135` gives 18.51 N. All of these match the study.
   - **Worm friction:** `worm_friction_start` 0.19 gives 17.32 N, already
     past the 17 N margin; 0.20 gives 17.97 N; 0.23 gives 19.95 N (F7).
   - **Push limit:** `drive-layout-2d.scad -D coupler_push_max=1`, the value
     at HEAD, stops on C3 (−1.14 mm, over 1) (F4).
   - **1:16 worm:** `-D worm_ratio=16 -D worm_wheel_rating=12.69` gives
     17.36 N with a 135 mm crank, **16.74 N with 140 mm, K-01 67.35 s**, and
     15.62 N with 150 mm. `drive-layout-2d.scad -D worm_ratio=16` passes all
     29 checks, and the worm clears the link chain by 2.43 mm (F1).
   - **1:17 worm:** with a 135 mm crank, 16.34 N but K-01 70.36 s, which fails.
5. Breaking runs: all 14 in the header of `drive-layout-2d.scad` and the
   two new ones in `drive-train-2d.scad` (`backing_friction` 0.15 and 0.09)
   stop with the stated `ERROR`.
6. Links: every relative link and anchor in the changed Markdown files
   resolves, except `../reviews/02-openscad-modeling-column-line.md` (F10).
   This report creates the other missing target.
7. Sources checked on the web (2026-12-27):
   - **S-82:** HPC PW_PWG2.pdf, the module 2 wheel table. PWG2.0-15-1 has
     a 27.50 mm centre distance, 11.30 N·m and costs 265.17.
     **PWG2.0-16-1** has 28.50 mm, **12.69 N·m** and costs 280.32.
     PWG2.0-17-1 has 29.50 mm and 14.16 N·m. The table goes on to
     PWG2.0-60-1.
   - **08B-1 plate wheel, 36 teeth:** Bearing Revolution "08B-1 36 P/W"
     (https://www.bearingrevolution.co.uk/08b_1-36-p~w_-platewheel-22247)
     and Mecaline D08B1036 via Rubix.
   - **05B-1 sprocket, 25 teeth:** Bearing Revolution "05B-1 25 P/W" and
     Beltingonline 8MM25P, pitch diameter 63.83 mm
     (https://beltingonline.com/platewheels-c-874_947_1107_970_972/8mm25p-05b1-25-tooth-simplex-platewheel-p-11000.html).
     None of these is cited in the deliverable (F9).
8. Stale text found by `grep` (F7):
   - R-27 and R-30 in `risks.md`;
   - `drive-layout.md` F5, lines 186 and 188;
   - `mechanism.md` line 202;
   - ADR-0026 line 29 (F3).

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B4, B2, B3 | blocking | `column-line.md` §3 ("the worm ratio, since 1:20 takes K-01 to 79 s and 1:16 is not a catalogue ratio"), §4 row "K-03"; ADR-0040 outcome "Crank" and consequences | **The crank's rejected alternative rests on a false claim.** The catalogue the project already cites (S-82, HPC PW_PWG2, module 2) lists PWG2.0-16-1: 16 teeth, 28.50 mm centre distance, 12.69 N·m, 280.32. With it, the models give 16.74 N with a 140 mm crank and K-01 67.35 s. `drive-layout-2d.scad -D worm_ratio=16` passes all 29 checks, the worm clearing the link chain by 2.43 mm instead of 1.43. Against the chosen 1:15 with a 150 mm crank, 1:16 with 140 mm has four effects. (a) The wheel's rating rises 12 %, so the rating limit on μ_b·k moves from about 0.07 to about 0.11, the very margin the ADR calls thin. (b) K-16 and the overhang need 10 mm less. (c) The hand moves at 0.88 m/s instead of 0.94. (d) Against that, K-01 has 2.65 s of margin instead of 5.66 s, and each set costs 15 more. Whichever option wins, the choice was made on a wrong premise. 1:17 with 135 mm gives 16.34 N but K-01 70.36 s, which fails. | Correct the sentence in the study. Weigh "1:16 worm, crank 140 mm" (and 1:16 with 135 mm, which fails at 17.36 N) against "1:15, crank 150 mm" in study §3 and in the ADR's options or a separate ADR (see F2), with the figures above and S-82 as source. Update R-30's fallbacks and ADR-0030's note to match the outcome. |
| F2 | B1; m1 | major | ADR-0040 title, "Considered options", outcome bullets "Lugs" and "Crank"; 1,574 words | **More than one decision.** The options vary along one axis, the feed (P, S1, S3). The outcome also decides four more things: (a) the crank, which restores K-03 with options of its own (crank, worm ratio, margin; see F1); (b) the lug rise, with options too (two links, a pin off its link centre, the loops shifted); (c) how a strand is held (guide, backing sprocket, backing roller, idlers); (d) C3's tooth count. (b) to (d) follow from making S3 work, so they can stay, but their rejected alternatives exist only in study §4. The crank does not depend on the feed. Lowered from blocking: each sub-choice is argued in the study, which the ADR links. | Move the crank into a short ADR of its own that amends ADR-0030, with the options of F1. In ADR-0040, add one line per sub-choice naming what was rejected and why (or the study's §4 table in brief). Move the width list and the force table to the study, so the ADR gets near one page. |
| F3 | M6, M3 | major | ADR-0026 line 29 (unchanged: "54 mm above its bottom … 23 mm higher"); ADR-0040 lines 21 and 79 | **ADR-0026 is not annotated, and its decider is not named.** ADR-0026 has `decision-makers: maintainer`. ADR-0040 changes its lug heights (estimates, so this is not a reversal of A2). Two things are missing. (a) The skill requires naming a maintainer decision the ADR changes, as ADR-0039 did for ADR-0022. (b) ADR-0022 and ADR-0030 got "Amended by" notes, but ADR-0026 got none, so the amendment is recorded only one way. | Add a dated "Amended by ADR-0040 (2026-12-27)" note at the end of ADR-0026: lower lug 52.6 mm, rise 25.4 mm (two links), transfer margins 0.5 and 0.6 mm; choice A2 unchanged. In ADR-0040's bullet, write "(decided by the maintainer; its choice of A2 stands, only the estimated heights change)". |
| F4 | M1, M2 | major | `parameters.scad` `coupler_push_max = 1.2` (was 1); ADR-0040 outcome "C3's guides press each strand in by 1.14 mm"; study G4 ("The model lets a coupler move a strand up to 1.2 mm either way (an estimate)") | **A check was loosened so that the chosen design passes, and nothing says so.** With HEAD's limit of 1.0 mm, `drive-layout-2d.scad` stops on C3 (−1.14 mm). The new limit leaves 0.06 mm. A press-in forced by a guide is arguably a different case from a free push-out, but that argument is not made. Other near-zero margins are not listed either: the link chain's track is 2.9 mm against 3.0 mm (0.1 mm), so `coupler_link_gap` has a window of only about 1.55 to 2.2 mm between the worm check and the track check, and the worm has 0 mm left beyond its clearance to the transfer layer. | State in the ADR and the study that the limit was raised from 1.0 to 1.2 mm for C3, and why. Better, split it into a push-out limit and a guide press-in limit, each with a reason. List the 0.06, 0.1 and 0 mm margins and the `coupler_link_gap` window as a Bad consequence. Add the press-in to the mock-up's measurements (it is already there for wear). |
| F5 | M1; B5 (SC-06) | major | ADR-0040 consequences; R-37, R-38 | **The holding path is not stated.** With S3, a side's whole static hold runs worm → wheel → one 05B link chain → C3's stub → the backed meshes → C1 and C2 on their stubs. A broken link chain, a loose or worn guide (the coupler then jumps under the static imbalance), or a failed stub frees that side's four loops. The trays are then held only by the other side's lugs and racked, possibly dropping a column. The ADR-0039 review (its F5) already raised the link chain in the holding path. ADR-0040 makes the path longer and says nothing about it. | Add a Bad consequence describing the single holding path and its failure modes, and their effect on SC-06. Add it to R-37 or R-38 with mitigations: the chain's factor of 5, guides positively located (dowels, not slots), inspection in the maintenance protocol, and the guard. Add "hold under the design load with a guide removed or loosened" to the mock-up's confirmation, or state why not. |
| F6 | M1, M9 | major | ADR-0040 Bad "chain wear makes the phase drift, about 0.5 mm at 1 % elongation"; study G4 and §5 point 5; R-38 | **The drift's consequence is not drawn, and the figure has no formula.** 0.5 mm at 1 % against ±0.2 mm puts the couplers out of tolerance at about 0.4 % elongation. That is well below the 1 % at which the figure is quoted, so it is a maintenance limit on the column chains. Neither the inputs (which length of chain between a tray's pins and the mesh on each strand) nor the formula are given. No remedy is named. Moving a coupler along the strands does not change the two strands' relative phase. Open point 5 ("set after re-tensioning") does not address wear. | Give the formula and inputs, and the elongation at which the misfit reaches 0.2 mm. Name the remedy: replace the four column chains of a side as a set at that limit, or provide a phase adjustment (for example a slotted pin bracket), with its effect on K-07 and repairability. Put the limit in R-38 and the manual protocol. |
| F7 | M6; B5 | major | `risks.md` R-27, R-30; `drive-layout.md` F5 (lines 186, 188); `mechanism.md` line 202 | **Stale figures.** (a) R-27: "64.2 s … (15 turns a column step …) … slower than about 0.92 turn a second". Now 64.34 s and 15.05 turns, so about 0.91 turn a second (57.1 / 62.8). (b) R-30: "(K-01 64.2 s)". Also "the column step holds up to a starting friction of about 0.23": that is true only against K-03's 20 N (19.95 N at 0.23). The 17 N margin is now gone at about 0.185 (17.32 N at 0.19), which is worth saying next to the guides' thin margin. (c) drive-layout.md F5 still says "with a 135 mm crank … 515 mm" and "about 97 mm". It has no note, while the header says "the figures elsewhere follow the current model". Now 150 mm, 530 mm and 112 mm. (d) mechanism.md line 202: the rise's margin, "2 mm (rise)", is now 25.4 − 21 = 4.4 mm. | Update R-27, R-30 (with both readings of the worm-friction limit), drive-layout.md F5 (or add a note like those on F2, F3 and §4), and mechanism.md line 202. |
| F8 | B2 | major | ADR-0040 "Considered options"; study G2 and §4 | **An option is missing.** The link chain could drive one loop's own column sprocket, a full 180° wrap with no guide, the couplers spreading the torque, like a loop driven conventionally. With the model's load formula and the loop meshed by both C1 and C3 driven (loops at 0, 2, 2 and 4 meshes), the reviewer estimates about 10.9 N·m in the worst case and about 17.8 N at 150 mm. That is worse than S3, so the outcome probably stands. But it is the obvious alternative, and a reader would ask. Lowered from blocking: the reviewer's estimate supports the outcome. | Add it as option D, or as a row of study §4, with its figures and the reason it loses (four meshes to the far loop, the margin). Check its room in the top band if it is kept. |
| F9 | B4 (lowered), M7, C-03 | major | ADR-0040 Good "all catalogue parts … steel strip for the guides, cut in the fablab"; study §3 ("a hardened steel strip rather than UHMW-PE") and §5 point 3 ("still to find in the bill of materials"); `parameters.scad` `backing_width` comment ("UHMW-PE or steel") | **The catalogue claim has no source, and the guide's material is not settled.** (a) Neither the 36-tooth 08B plate wheel nor the 25- and 9-tooth 05B sprockets has an S-xx. The study itself says they are still to find, which contradicts "all catalogue parts". The reviewer found two suppliers each for the first two (Checks 7). Lowered from blocking for that reason. (b) The guide is "hardened steel", "cut in the fablab". Hardened stock cannot be drilled or tapped with fablab tools, and hardening is not a fablab process (C-03). No catalogue form is named. The model's comment still allows UHMW-PE, which the study rules out. | Add sources (an S-xx with two suppliers each) for the 36-tooth 08B plate wheel and the 9- and 25-tooth 05B sprockets, with their bores. Name the guide's material as a standard stock item, and say how its holes are made (for example a bought hardened wear strip, or bright mild steel accepted until the mock-up measures it). Align the `backing_width` comment. Reword "all catalogue parts" to what is checked. |
| F10 | m4; working loop | minor | ADR-0040 "More information" | The link to `../reviews/02-openscad-modeling-column-line.md` does not resolve. `CLAUDE.md` requires the model review before the step is frozen. | Run that review (its reviewer renders the models) before the commit. |
| F11 | m3; B3 | minor | ADR-0040 "Pros and cons of the options" | (a) S3's entry lists no cons. They sit only in the consequences (six guides, C3's press-in, the larger crank, a 36-tooth wheel). (b) P is given only at 135 mm (22.9 N), while S3 is given at both cranks; at 150 mm P needs 20.6 N (study table), past K-03 itself. (c) S1's 11.63 N·m is over the 11.30 rating, which is not said. (d) P's rating problem alone could be fixed by a link ratio, as S3 does. The handle force is the decisive argument. | Add S3's cons. Give P and S1 at 150 mm and state S1 over the rating. Lead P's rejection with the force. |
| F12 | M9 | minor | study G2 ("The P and S1 rows come from the same load model, run as a script before the model was rewritten") | The figures that reject P and S1 cannot be reproduced from the repository. The reviewer reproduced them by hand (Checks 3: 11.74 and 11.62 N·m). | Give the formula and the mesh counts for P and S1 in the study (as in Checks 3), or make `coupler_loop_meshes` per column so that `drive-train-2d.scad` reproduces S1 with `driven_coupler=0`. |
| F13 | M9 | minor | study G4; `drive-layout-2d.scad` | **Not modelled: the press-in moves loaded pins.** C3's strands (x 206 and 354) are loaded. They carry the front column's back lugs and the back column's front lugs. Pressed in by 1.14 mm, their pins shift 1.14 mm along the depth while they pass y 470, and a pin may rest in a guide's 38 mm zone between steps. No check relates this to the lugs' bearing (`rail_support_min` 2.5 mm, `fork_play` 2 mm) or to the tray's position. | Add a sentence with the figures, or a check in `side-view-2d.scad` or `drive-layout-2d.scad`, that a pin shifted by the press-in still bears its lug and does not drag the tray. |
| F14 | M1 | minor | ADR-0040 last Bad consequence; `drive-train-2d.scad` CHECK text ("whole worm ratio") | With 15.05 turns a step, the handle's rest angle moves 0.046 turn (16.7°) each step. ADR-0023's handle lock, a folding crank or any detent on the handle side must not assume a fixed handle angle. "The interlock … reads each step's end on the column sprockets" states as fact what part 2 has still to design. The model's check still talks of a whole worm ratio. | Write "must read", and add the handle lock and crank-angle consequence. Reword the CHECK text to the column sprocket's whole turn. |
| F15 | M1 (K-12); m2 | minor | ADR-0040 drivers (K-12) and consequences; study G6 table; model headers | (a) K-12 is a driver, but no cost figure is given for S3's additions (a 36-tooth plate wheel, a 25-tooth sprocket, six guides, three bearings, stubs). P's extra worm sets (about 830 a unit at S-82's prices) are its strongest cost argument and are not quantified. (b) G6 says the link chain goes "1.9 mm into the shaft plate", and the text says "routed 2.9 mm deep". The 1 mm clearance is not stated. (c) `drive-train-2d.scad` and `drive-layout-2d.scad` trace to R-37 but not to R-38, whose figures they check. | Add a rough cost line. State the track's clearance. Add R-38 to both models' "Traces to". |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass with finding | The feed is one decision; the crank is a second one, and the sub-choices' options sit only in the study (F2) |
| B2 | pass with finding | P, S1 and S3 are real options. Driving a loop's own sprocket is missing (F8); the crank's alternatives are mis-stated (F1) |
| B3 | fail | The crank's justification rests on a false premise (F1); minor gaps in the pros and cons (F11) |
| B4 | fail | "1:16 is not a catalogue ratio" contradicts S-82 (F1); the catalogue parts have no source (F9) |
| B5 | pass with findings | No contradiction with K-01, K-02, K-03 or K-16 in the models; SC-06's holding path not stated (F5); stale text (F7) |
| M1 | pass with findings | Honest on the guides' margins, the press-in, the phase drift, the lugs' margins and the crank's effects; missing: the loosened push limit (F4), the holding path (F5), wear as a maintenance limit (F6), the handle angle (F14), cost (F15) |
| M2 | pass | 29 checks and 14 breaking runs, 2 more on the guides, all verified; the mock-up's measurements are named |
| M3 | pass with finding | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`, delegation of 2026-12-26 in the first lines; ADR-0026 not named as a maintainer decision (F3) |
| M4 | pass | 0040 listed as accepted; the provisional list is unchanged |
| M5 | pass | Drivers link K-01, K-02, K-03, K-12, C-03, C-04, SC-06, ADR-0022, ADR-0030 and S-82 |
| M6 | fail | ADR-0030 and ADR-0039 carry dated notes and nothing is rewritten; ADR-0026 has no note (F3); stale records (F7) |
| M7 | pass with finding | Repairability (guides replaceable on their own) and availability are drivers; sources and the guide's material are missing (F9) |
| M8 | pass | mechanism.md's next steps and time budget point to the study; no function is reopened |
| M9 | pass with findings | Inputs, formulas and estimates are shown and the sensitivity is exact; missing: the drift's formula (F6), the P and S1 script (F12), the press-in on pins (F13). The design README lists the study and ADR-0040; no P-xx or H-xx is invented |
| m1 | fail | About 1,600 words (F2) |
| m2 | pass | 0040 is the next number; R-38 is new; new parameters are snake_case |
| m3 | pass with finding | S3 has no cons in its entry (F11) |
| m4 | pass with finding | Links resolve except the model review (F10) |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | New files in `docs/decisions/` and `docs/02-design/` |
| B3 | pass | Nothing generated in `git status`; renders go to `build/` |
| B4a | n/a | No scenario changed |
| B4b | pass with finding | Models and docs cite SC-05, SC-06, K-xx and R-37; R-38 missing from the model headers (F15) |
| B5 | pass | The choice has its ADR |
| B6 | pass | Nothing sensitive |
| M1 | pass | Names follow the rules |
| M2 | n/a | Not committed yet |
| M3 | pass | Millimetres, newtons, N·m, snake_case; no repeated cabinet literal found in the diff |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG "Added" entry present |
| M6 | pass | No out-of-scope feature |
| M7 | n/a | No third-party material |
| M8 | pass | No ID reused; R-38 new |
| M9 | n/a | No bill of materials yet |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | No branches |
| m1 | pass with finding | One missing review link (F10) |
| m2 | n/a | No placeholder |
| m3 | n/a | No photos |
| m4 | pass | UTF-8, LF, final newlines |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **The self-locking argument is sound.** In P, the falling column's
  weight is stopped at its own worm. The rising column's worm then lifts
  its full 394 N (3 × 13.4 kg × 9.81), and the falling one must still be
  driven to lower 100 N. In S1 and S3 the two weights meet in the couplers
  ahead of the worm. The model's formula carries the rising load up through
  the meshes (÷ η^n) and the falling load back down (× η^n). That is the
  right way round for losses in both directions. The worst case, three
  loaded trays rising and three empty ones falling, is still the worst for
  S3, which is symmetric between the columns.
- **Two estimates now share the 17 N margin.** The worm's starting friction
  must stay under about 0.185 and μ_b·k under about 0.042 at the same time.
  The mock-up should measure both before the crank or the worm ratio is
  frozen. F1's 1:16 option would widen both margins.
- **K-01 at a larger crank.** K-01 assumes one handle turn a second
  whatever the crank. With 150 mm the knob moves at 0.94 m/s, so a user
  may turn more slowly. R-27's threshold of about 0.91 turn a second then
  matters more.
- The CHANGELOG entry is one bullet of about 250 words. It is accurate,
  but would read better split into the decision and the follow-on changes.

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | Accepted. The claim is corrected in column-line.md and, with a note, in drive-layout.md section 4. With the worst lug shares of the model review's F3, 1:16 with 140 mm gives 17.6 N, so ADR-0041 chooses 1:16 with 150 mm: 16.5 N, 10.72 against 12.69 N·m, K-01 67.3 s. It weighs 1:15 with 155 mm, 1:16 with 140 mm, 1:20 and a smaller margin. |
| F2 | The crank and the worm ratio moved to ADR-0041, which amends ADR-0030 and ADR-0039. ADR-0040 is shorter, and points to column-line.md section 4 for each sub-choice. |
| F3 | Moot: the model review showed that the lug change was not needed (a wrong phase measure), so ADR-0026's lugs stand and ADR-0040 no longer amends them. |
| F4 | The limit is split: `coupler_push_max` back to 1 mm for a push-out, `coupler_press_max` 1.2 mm for a press-in set by the guides, each with its reason. The thin margins are a table in column-line.md section 3 and a Bad consequence in ADR-0040. The spacer window is now about 0.23 to 2.2 mm, the 16-tooth wheel giving the worm more room. |
| F5 | The holding path, its failure modes and their effect on SC-06 are in column-line.md G3, ADR-0040's consequences and R-37. Mitigations: the link chain's factor, dowelled guides, inspection, and the mock-up holding the load with a guide loosened. |
| F6 | The drift is derived in column-line.md G4: e × 223 mm for C1 and C2, 0.2 mm at 0.09 % elongation. Under the corrected phase measure, moving a coupler along the strands does re-phase it. The remedy is each coupler and its guides on one slotted bracket, re-phased after re-tensioning in the maintenance protocol. C3 needs none. In R-38 and ADR-0040. |
| F7 | R-27 (67.3 s, 16.05 turns, 0.96 turn a second, 112 s) and R-30 (17 N up to about 0.19, 20 N up to about 0.23) are updated. drive-layout.md F5 now gives 150 mm, 530 and 112 mm. mechanism.md is back to its lug figures, with the new time budget. |
| F8 | Option D added to ADR-0040 and column-line.md: 11.46 N·m and 17.6 N, beaten by S3. |
| F9 | S-98 lists the reviewer's two suppliers each for the 36-tooth 08B and 25-tooth 05B plate wheels; the 9-tooth 05B sprocket is stated as still to find. The guide is bright mild steel flat bar drilled in the fablab, or a bought hardened wear strip, and the `backing_width` comment matches. "All catalogue parts" is reworded. |
| F10 | Both review reports exist and resolve. |
| F11 | S3's cons are listed. P and S1 are given at the chosen worm and crank, with the 15-tooth wheel's rating stated for S1. P's rejection leads with the force. |
| F12 | The formula and mesh counts are in column-line.md G2. `scripts/column-line-options.scad` reproduces the P, S1, D and S3 rows from the shared parameters. |
| F13 | The press-in's 1.14 mm shift of the loaded pins, within the 2 mm fork play, is in column-line.md G4 and ADR-0040, for the mechanical review. |
| F14 | "must read" in ADR-0041, with the handle's rest angle moving 18° a step and the handle lock's consequence. The CHECK text names the column sprockets' whole turn. |
| F15 | A rough cost line in column-line.md, open point 3. The track's 1 mm clearance is stated in G6. R-38 is in both model headers. |
