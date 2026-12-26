# Review: ADR-0030, drive ratios and K-01 at 70 s, with its framing and design changes (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr` (with the `framing`
  checklist for the framing values the change touches)
- Inputs: the uncommitted changes: new
  `docs/decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md` and its row
  in `docs/decisions/README.md`; `docs/00-framing/README.md` (K-01);
  `docs/00-framing/scope.md` (D-13, new D-17, Q-04);
  `docs/00-framing/risks.md` (R-27, new R-30, new S-81);
  `features/bring-a-tray-to-the-front.feature` (SC-03);
  `docs/02-design/README.md`; `docs/02-design/mechanism.md` (working
  figures, time budget, side-view results, next steps); the notes added to
  ADR-0021, ADR-0022 and ADR-0028; `CHANGELOG.md`. For checking: the new
  `cad/assemblies/drive-train-2d.scad` and the uncommitted diffs of
  `cad/lib/parameters.scad` and `cad/assemblies/side-view-2d.scad`;
  ADR-0020 to ADR-0029; `docs/01-scenarios/README.md`;
  `docs/00-framing/glossary.md`; `CLAUDE.md`; the `architecture-and-adr`,
  `framing` and `project-conventions` skills.
- Checks run: both models rendered in `carousel-dev`; every figure of the
  ADR, D-17, K-01, R-27, R-30 and mechanism.md matched to the logs; forces,
  turns and times recomputed by hand; the six documented breaking runs and
  four sensitivity runs; sources S-72 and S-81 fetched; stale figures
  searched over `docs/`, `features/` and `cad/`.
- Verdict: **approved with corrections**. The arithmetic is right
  everywhere: the model, the hand calculation and the documents agree
  (19.18 N, 19.29 N, 59.7 s, 99.5 s, and the figures of the rejected
  options). The decision is marked clearly as Claude's under the delegation,
  and its main downside (both motions at 96 % of K-03) is stated. The gaps
  are in what the 20 N claim rests on: the 0.30 starting efficiency is
  attributed to a source that does not give it (F1); a stronger worm set may
  change the lead angle that every efficiency figure assumes, and no 1:15
  set of the needed torque is sourced yet (F2); the transfer force, at the
  same 96 %, has no risk and no measurement (F3); and the stages between the
  worm wheel and all the column loops are counted as one 0.97 (F4). R-27 now
  contradicts its own figures (F5). No blocking item fails: the one claim
  that could be blocking (F1) is lowered by one level because R-30 states
  the uncertainty openly.

## Checks run

1. Rendered, from the repository root:
   `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad --hardwarnings -o build/rv30/dt.echo cad/assemblies/drive-train-2d.scad`
   and the same for `cad/assemblies/side-view-2d.scad` into
   `build/rv30/side.echo`. No `ERROR` or `WARNING` line in either log.
2. Drive-train log: 3 cycles the shorter way, 5 the longer way
   (forward `[4, 5, 0, 3, 2, 1]`); output shaft turns `[1, 2]`, worm 15;
   column force 19.178 N (running 12.7853 N); transfer force 19.2913 N;
   K-01 59.7 s = 45 + 7.5 + 7.2; wheel torque 8.6301 N·m; transfer shaft
   torque 2.0497 N·m; K-01 margin 10.3 s (14.7 %); longer way 99.5 s.
   Side-view log: bottom slide 17.658 N, top 82.0887 N (rail 332.489 N, lip
   214.769 N), 166.244 N per back lug, 6.01353 N·m per side.
3. Hand recomputation:
   - Column: imbalance 3 × 10 × 9.81 = 294.3 N; chain losses
     0.03 × 6 × 12 × 9.81 = 21.19 N; torque 315.49 N × 26.535 mm / 0.97
     = 8.630 N·m; at the handle 8630 / (15 × 0.30 × 100) = **19.18 N**, and
     8630 / (15 × 0.45 × 100) = 12.79 N running.
   - Top transfer, moments about the tab (x = 218 mm), back lug at
     x = 162 mm: rail (98.1 × 168 + 19.62 × 109) / 56 = 332.5 N; lip
     332.5 − 117.7 = 214.8 N; slide 0.15 × 547.3 = 82.1 N; with the bottom
     17.7 N, 99.75 N × 20.549 mm = 2.050 N·m; at the handle
     2050 / (1.25 × 0.85 × 100) = **19.29 N**.
   - Smallest catalogue ratios at 100 mm: worm ≥ 8630 / (0.30 × 100 × 20)
     = 14.38, so 15; transfer ≥ 2050 / (0.85 × 100 × 20) = 1.206, so 1.25
     (1.2 fails). The outcome's "fewest turns" holds.
   - Time: 3 × 15 + 3 × 2.5 + 6 × 1.2 = 59.7 s; longer way
     5 × 15 + 5 × 2.5 + 10 × 1.2 = 99.5 s.
   - Rejected options: 80 mm crank needs a worm ≥ 17.98 and a transfer
     ratio ≥ 1.507, so 1:20 and 1:1.6: 60 + 9.6 + 7.2 = 76.8 s; 125 mm crank:
     15.34 N column, 19.29 N transfer at 1:1, 45 + 6 + 7.2 = 58.2 s. All
     match the ADR. Starting efficiency limit: 8630 / (15 × 100 × 20)
     = 0.288, matching "below about 0.29" (R-30).
4. Breaking runs (`-D`): `worm_ratio=12` (23.97 N), `transfer_ratio=1`
   (24.11 N), `handle_speed=0.8` (72.8 s), `worm_efficiency_run=0.5`,
   `worm_ratio=14.5`, `transfer_sprocket_teeth=9`: each prints the expected
   `ERROR: Assertion … failed`. Sensitivity runs: `load_cog_front=40` gives
   20.31 N on the transfers; `slide_friction=0.2` gives 25.72 N;
   `worm_efficiency_start=0.28` gives 20.55 N; `worm_ratio=20` gives 74.7 s.
   Every run, including the failing ones, exits with status 0 (see the notes).
5. Sources: S-81 (Ondrives PWG1.5-15-1, fetched 2026-12-26): module 1.5,
   15 teeth, bronze CA104, reference diameter 22.5 mm, T2 5.29 N·m at
   n1 = 100 r/min; it also gives a centre distance of 21.25 mm, so the worm's
   reference diameter is 20 mm and its lead angle about 4.3°. No lead angle,
   efficiency or self-locking figure is stated. S-72 (Mädler K43_348, text
   extracted): efficiency guide values 0.45 at 4°6′ (1:50, module 2.5) and
   0.30 at 2°9′ (1:80, module 1.5), given with the maximum torque at
   2800 min⁻¹ and flagged as guide values that depend on bearings,
   lubrication and speed; the sets offered are 6.75, 12, 20, 30, 50 and 80
   to 1, so no 1:15. A guessed Ondrives URL for a module 2, 15-tooth wheel
   returned 404; no module 2 1:15 set was found.
6. Consistency read: K-01, D-13 (annotated), D-17, Q-04, R-27, R-30,
   SC-03 (70 s), SC-04 and SC-05, the design README, mechanism.md, the notes
   in ADR-0021, ADR-0022 and ADR-0028, the decisions index and the
   CHANGELOG agree on 1:15, 100 mm, 1:1.25, 59.7 s and 70 s. Links resolve
   except two (F6, F7).
7. Stale-figure search (`60 s`, `43–59 s`, `43 to 59`, `80 mm`, `51 N`,
   `115 N`, `3.1 N`, `10 J`, `1.5 turns`, `70–100 s`), outside the reviews
   and the spike report: remaining hits are the history kept on purpose
   (ADR-0021, ADR-0022 and ADR-0028 as figures of the day, the F3/F4
   sequencing table that mechanism.md says uses 10 J, D-13), plus one
   unannotated figure in ADR-0028 (F9).

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B4 (lowered from blocking: R-30 states the uncertainty) | major | ADR-0030 outcome ("starting efficiency of 0.30"); R-30 source; `parameters.scad` `worm_efficiency_start` ("lower guide value of S-72") | The 19.2 N column force, the figure the whole choice rests on, uses a starting efficiency of 0.30, and R-30 and `parameters.scad` cite S-72 for it. S-72 gives 0.30 as the **running** guide value of a different worm (2°9′ lead, 1:80), with ratings at 2800 min⁻¹, and says nothing about starting under load. For the about 4.3° lead of the S-81 set, 0.30 at start means a static friction of about 0.16 at the flank (η = tan λ / tan(λ + φ′), φ′ = atan(μ / cos 20°)); at μ = 0.18 it is about 0.28, which gives about 20.6 N (run 4 with 0.28: 20.55 N). The value is plausible but it is Claude's estimate, not a sourced figure. | In the ADR outcome and R-30, call 0.30 "own estimate: static flank friction about 0.16 on a lead of about 4.3°", show that formula, and keep S-72 only for the running value at 4°6′. Give the limit in friction terms too (above about μ = 0.17 the step exceeds 20 N). In `parameters.scad`, change the comment accordingly. Better: make the model derive both efficiencies from a `worm_lead_angle` and friction parameters, so that the H-xx choice updates them (see F2). |
| F2 | B3, B4, M1 (lowered from blocking: the ADR says Step 2 chooses the set) | major | ADR-0030 consequence on the worm set; driver "Catalogue parts only"; driver "A worm that stays self-locking" | Two drivers are claimed but not shown. (a) Availability: the only 1:15 set cited (S-81, module 1.5) is too weak (5.29 against 8.63 N·m); Mädler's precision sets have no 1:15 (S-72); no module 2 1:15 set is cited, nor a second supplier (AS-05). (b) Self-locking and efficiency: every efficiency figure assumes a lead of about 4°. A module 2 single-start worm on a 20 mm reference diameter has a lead of atan(2 / 20) = 5.7°, which raises the running efficiency above 0.45 and weakens self-locking (R-28); to keep about 4.3° it needs a reference diameter of about 27 mm, which takes strip room. The model's R-28 check tests the parameter `worm_efficiency_run`, not a lead angle, so it would not catch this. | Add a consequence: "the worm set must give 1:15 single start, at least 8.6 N·m on the wheel, and a lead of at most about 4.3° (module 2: reference diameter about 27 mm or more), from two suppliers (AS-05)". Cite one candidate set (or say none was found and that a module 1.5 set rated for intermittent hand duty is the alternative, with its static rating). Add a lead-angle parameter and check (F1). |
| F3 | M1, M2; framing M5 | major | ADR-0030 consequences and confirmation; R-30; `features/bring-a-tray-to-the-front.feature` SC-04 | The transfers are as close to K-03 as the column step (19.3 N, 0.7 N margin), but only the worm has a risk (R-30) and the confirmation measures only "the start of a loaded step". The transfer force rests on three estimates: the load's centre of gravity 50 mm from the tray front (at 40 mm it is 20.3 N, run 4; the limit is about 43 mm), UHMW-PE friction 0.15 (0.2 gives 25.7 N) and a chain efficiency of 0.85. SC-04 and SC-05 measure over a whole cycle, so they include transfers, but neither example puts the load at the tray front, the worst case the ADR uses. | Widen R-30 (or add a risk) to "either motion needs more than 20 N": list the four estimates and their limits (start efficiency 0.29, centre of gravity 43 mm, friction about 0.155, chain efficiency about 0.82). State that the 125 mm fallback covers both motions (15.3 and 15.4 N). In the confirmation, measure the transfer force with the load at the tray front, and propose to the gherkin-scenarios skill an SC-04 example "with the load of each tray against its front wall". |
| F4 | B3, M9 | major | ADR-0030 outcome ("through the spur pair (0.97)"); `parameters.scad` `column_gear_efficiency`; mechanism.md time-budget row | Between the worm wheel and the eight column loops (two columns, two sides, two offset loops per side, ADR-0026) there are at least a pair that turns the columns in opposite directions, a cross shaft that keeps left and right in step, and whatever links the two offset loops of a side (mechanism F1 option A). The model applies one 0.97 to the whole torque. With a 4 % margin, one more stage at 0.97 gives 19.8 N and two give 20.4 N. Dividing the whole torque, rather than only the other column's share, by the pair's efficiency is conservative, which helps, but it does not cover the other stages. | List, in the ADR or mechanism.md, the stages from the wheel to every column loop and what each loses (an estimate), or say that the 3 % chain losses and the 0.97 are meant to cover them all and why. Rename `column_gear_efficiency` to what it covers. If a stage is added, check K-03 again (the 125 mm fallback absorbs about 25 %). |
| F5 | framing B4, M5 | major | `docs/00-framing/risks.md` R-27 | R-27 still reads "Bringing a tray forward takes longer than K-01", then gives 59.7 s, which is within the new 70 s. The risk no longer says what can go wrong. What can: the handle speed is an unmeasured estimate (below about 0.84 turn/s the shorter way exceeds 70 s; at 0.8 it is 72.8 s, run 4), the lever time too, and the longer way (99.5 s) exceeds K-01. | Rewrite: "Bringing a tray forward takes longer than the 70 s of K-01: the model gives 59.7 s the shorter way at one handle turn a second, so a user turning slower than about 0.84 turn/s, or slower lever actions, exceeds it; the longer way takes 99.5 s". Mitigation unchanged, plus "time users of the target group on the mock-up (SC-03)". |
| F6 | m4; framing m2 | minor | `docs/00-framing/README.md` K-01 | The link to ADR-0030 is `./decisions/0030-…`, which resolves to `docs/00-framing/decisions/`, a folder that does not exist. K-02 next to it uses `../decisions/`. | `../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md`. |
| F7 | m4, M2 | minor | ADR-0030 "More information" | It links `../reviews/02-openscad-modeling-drive-train.md`, which does not exist. The figures of the ADR come from a model that no openscad-modeling review has checked yet. | Run the openscad-modeling review of `drive-train-2d.scad` and the parameter diff, and save it under that name before the commit; otherwise drop the link. |
| F8 | M1, M9 | minor | ADR-0030 consequences; mechanism.md "Next steps" | The ADR adds parts that no model places yet: a 1:1.25 chain stage from the handle to both transfer shafts, top and bottom, about 500 mm apart; the selector between them; the worm set (whose fit the ADR names); and the handle. A 200 mm crank circle (250 mm for the fallback) must also stay clear of the flap, which hangs down against the fixed front when open (ADR-0024), and meet the handle lock (ADR-0023). Only K-16 is named. The side strip may grow to 88 mm at most (D-16). "Next steps" now lists none of this. | Add one consequence: "the transfer chain stage, the selector, the worm set and the crank's place on the front (clear of the hanging flap, within K-16) are not modelled yet; the side and plan views place them in Step 2, within the 88 mm strip". Add the same as a next step in mechanism.md, with the worm set choice (H-xx). |
| F9 | M6 (annotations), m2 | minor | ADR-0028 line 40; ADR-0022 consequence | ADR-0028 got an inline note on the 51 N bullet, but the bullet above still says the tipping moment is "about 3.1 N·m per side", while mechanism.md and ADR-0030 now give 6.0 N·m. ADR-0021 got an inline note on its time figures; ADR-0022, whose consequence states the same 43–59 s, got only a line at the end. | Add "(6.0 N·m with the load at the tray front, ADR-0030)" after 3.1 N·m in ADR-0028. Optionally note "(59.7 s since ADR-0030)" inline in ADR-0022, as in ADR-0021. |
| F10 | B2, m3 | minor | ADR-0030 considered options | Two real alternatives are missing. (a) A 1:20 worm with the 100 mm crank: 14.4 N on the column step, a margin against R-30, at 74.7 s (run 4), so K-01 near 80 s. This is the plain "force margin or time" trade-off, and the reason to prefer the 125 mm fallback (same time, a part swap) should be said. (b) Two ratios (F4-D in mechanism.md), set aside nowhere. Also, the 80 mm option sets K-01 at "about 85 s" for 77 s (10 % margin), while the chosen option keeps 15 %: say what margin rule sets K-01. | Add (a) with its figures, and dismiss (b) in one sentence (a second selector, the user judges the load). State the margin rule in the outcome (for example "K-01 is the model time plus about 15 %, rounded up to 10 s") and apply it to the 80 mm option (about 90 s). |
| F11 | framing M1, M5 | minor | `docs/00-framing/glossary.md` "Handle"; R-30 "Step" column | The glossary still says the handle is "Crank or grip, settled in Step 2": ADR-0030 settles a 100 mm crank. R-30 is settled by a mock-up measurement but its step reads "Step 2", while R-29 reads "Step 2, mock-up". | Glossary: "Crank of 100 mm radius ([ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md))". R-30: "Step 2, mock-up". |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | One decision, the drive sizing, with K-01 following from it. The title's "and K-01 at 70 s" names the framing value it sets, as ADR-0029 did. The margin rule behind 70 s is implicit (F10) |
| B2 | pass with finding | Four options, the chosen one among them, rejected ones with model figures, no straw men; the 1:20 at 100 mm and two-ratio options are missing (F10) |
| B3 | pass with finding | The outcome follows the drivers and the arithmetic holds (checks 2 and 3); the self-locking and catalogue drivers are not yet shown for the stronger set (F2); the efficiency chain to the loops (F4) |
| B4 | pass with finding | The outcome depends on model results checked here; the starting efficiency cites a source that does not give it, lowered to major because R-30 states the uncertainty (F1); no 1:15 set of the needed torque is cited (F2) |
| B5 | pass | Consistent with ADR-0020 to ADR-0029: transfers keep their own ratio outside the worm (ADR-0022), whole output turns where the interlock reads (ADR-0021), 13 and 10-tooth sprockets (ADR-0025, ADR-0027); K-01 changed openly through D-17 |
| M1 | fail | The 96 % of K-03 and the module 2 set are stated; missing: the transfer force has no risk (F3), the lead angle of a stronger set (F2), unplaced parts and the flap (F8) |
| M2 | pass with finding | All six breaking runs stop as documented; the mock-up part is future and stated, but measures only the column start (F3); dangling review link (F7) |
| M3 | pass | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`, the delegation date, stated in the first lines; it reverses no maintainer decision (D-13's "about 60 s, to confirm" was left open) |
| M4 | pass | Index row with status; provisional list empty |
| M5 | pass | Context links D-13, K-01, K-03, SC-05, R-24, R-28, AS-05, ADR-0021, ADR-0025, ADR-0027, ADR-0028 |
| M6 | pass with finding | ADR-0021, ADR-0022 and ADR-0028 annotated, not rewritten; one figure left without a note (F9) |
| M7 | pass with finding | The worm set is a bought part: availability is a driver (AS-05), not yet met by a source (F2); repairability comes through ADR-0022 (replaceable standard part) |
| M8 | pass | F3 and F4 trace to SC-03 to SC-06, K-01, K-03, K-18, R-24; no function left open |
| M9 | pass with finding | Time-budget rows show inputs and formula and say "estimates"; K-01 and K-03 cited by ID; the efficiency stages (F4) and the unmodelled parts (F8) are not named |
| m1 | pass | 83 lines, about one page |
| m2 | pass | 0030 is the next free number; file name matches the title; D-17, R-30, S-81 follow D-16, R-29, S-80 |
| m3 | pass with finding | Each option has pros and cons (F10) |
| m4 | fail | Broken links (F6, F7); S-81 dated and canonical |

### framing (the framing values touched)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | n/a | No framing file added or removed |
| B2 | pass | K-01 still serves G-01 |
| B3 | pass | K-01: 70 s, "Measurement on a prototype" (and the model checks the estimate) |
| B4 | pass with finding | K-01, D-13, D-17, Q-04, SC-03 agree; R-27 contradicts its own figures (F5) |
| B5 | pass | Q-04 "Blocks Step 1: No" |
| B6 | pass with finding | S-81 checked and supports its row; the start-efficiency attribution to S-72 does not hold (F1) |
| B7 | pass | Provisional list empty |
| M1 | pass with finding | "Handle" glossary note out of date (F11) |
| M2 | pass | D-17 gives what, date and ADR, and marks the delegation; Q-04 rewritten for K-01 |
| M3 | pass | D-17 links ADR-0030 |
| M4 | n/a | No scope item added |
| M5 | fail | Transfer force without a risk (F3); R-27 (F5); R-30's step (F11) |
| M6 | n/a | Unchanged |
| M7 | n/a | Concept study untouched |
| M8 | n/a | Target cabinet untouched |
| M9 | n/a | Unchanged |
| M10 | n/a | Unchanged |
| M11 | n/a | Unchanged |
| m1 | n/a | Vision untouched |
| m2 | pass with finding | IDs sequential; one cross-file link broken (F6) |
| m3 | n/a | Unchanged |
| m4 | pass | "Checks run" present |

## Notes outside the checklist

- **Exit status of a failed check.** Every breaking run printed
  `ERROR: Assertion … failed` into the `.echo` file, yet `openscad` exited
  with status 0 (also when exporting a PNG). If any gate or future CI job
  relies on the exit status rather than on a grep for `ERROR`, a failed
  K-01 or K-03 check would pass. This predates the change and concerns
  ADR-0019's gate and the Step 3 test strategy. It is worth checking whether
  this build of OpenSCAD returns non-zero on a failed `assert()` with `.stl`
  or `.csg` export, and recording the rule (grep the log, or use an export
  that fails).
- The handle power at the worst column force is 12 W at one turn a second.
  Holding near 20 N for 15 turns, three times, with a closed fist (K-17) is
  plausible but is the least measured assumption of K-01. F5 asks R-27 to
  name it; the mock-up should time users of the target group, not only the
  maker.
- In the worst case the load helps the column step about half the time. With
  a self-locking worm the user then still turns against friction:
  tan(φ − λ) / tan λ of the load torque, about 1.3 at start against 3.3 when
  lifting (for the F1 estimate). Lifting stays the worst case, as the model
  assumes.
- The side-view diff (sliding forces now from `parameters.scad`, load at the
  front) and the new parameters are coherent with the documents; they should
  get their openscad-modeling review (F7) before the commit.
- On the delegation: the ADR states at its top, in D-17 and in K-01 that
  Claude decided and that the maintainer may challenge it. The rejected
  options are fair and computed with the same model. The maintainer should
  be told that both motions sit at 96 % of the force target and that the
  fallback is a longer crank.

## Producer's corrections

The maintainer let Claude decide on its own recommendations. Together with
the openscad-modeling review of the same day (D1: the lip friction moment),
the findings changed the decision, not only its wording: the crank grows to
125 mm, the transfers go to 1:1.5, each motion is sized to 85 % of K-03, and
K-01 stays at 70 s with 61.2 s in the model.

| Finding | Action |
| --- | --- |
| F1 | The starting efficiency no longer cites S-72. The model computes the worm efficiency from the lead angle and a friction angle: the running one derived from S-72's guide value (0.45 at 4°6′), the starting one from a flank friction of 0.18, marked as an estimate (`worm_friction_start`). R-30 names it, and the column step holds K-03 up to a friction of about 0.23 (85 % margin). |
| F2 | The worm set is now a catalogue part, HPC Europe PW2.0-1 / PWG2.0-15-1, module 2, rated 11.30 N·m at 100 rpm (new source S-82, read from the 2025 catalogue PDF). Its 25 mm worm gives a 4.57° lead angle; the model checks it against the running friction angle (4.95°) and the wheel torque (8.99 N·m) against the rating, each with a breaking run. R-28 now states the lead-angle rule. The ADR says that this precision set is expensive and that Step 2 looks for a commercial-grade module 2 set with a second supplier (AS-05); that search stays open. |
| F3 | The transfers get a 1:1.5 stage: 14.1 N with the tray moving backwards, 15 % under the limit even with the friction moment of D1. R-30 now covers the sliding friction and the load position, with the limits (about 0.2) and fallbacks. SC-04 becomes an outline with the load spread evenly and against the front wall, in each direction. |
| F4 | The column drive has three stages after the wheel (0.97 × 0.99 × 0.97, `column_drive_efficiency`) and a handle-side 0.95 (`handle_efficiency`), stated in the ADR, the time budget and the parameters. |
| F5 | R-27 is rewritten: the drive takes 61.2 s, so a handle speed below about 0.86 turn a second fails K-01; the longer way takes 102 s; step "Step 2, mock-up". |
| F6 | The K-01 link is `../decisions/…`. |
| F7 | The openscad-modeling review exists now (`02-openscad-modeling-drive-train.md`); the ADR links both reviews. |
| F8 | ADR-0030 lists what is not modelled yet (transfer stage, selector, worm set, crank sweep against the open flap, the handle lock and K-16), and the mechanism's next steps carry it as item 2. |
| F9 | ADR-0028 gives the worst tipping moment (6.9 N·m), the worst loads under which the stiffness requirements apply, and the new lug figures. ADR-0022 also gets an inline note in its time consequence. |
| F10 | The options now include a 1:20 worm with a 100 mm crank (about 85 s) and two ratios (F4-D), and the 100 mm and 80 mm options are recomputed with the new efficiencies. The ADR states the rules: forces at most 85 % of K-03, K-01 the model time rounded up to the next 10 s with at least 10 % margin. |
| F11 | The glossary's "Handle" note says a 125 mm crank on the worm shaft (ADR-0030); R-30's step is "Step 2, mock-up". |
| Note (exit status) | Known: OpenSCAD exits 0 on a failed assert. `scripts/render-side-view.sh` and every manual run grep for `ERROR`; the Step 3 test strategy must do the same in CI. |
