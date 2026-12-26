# Review: mechanism functions and open choices, and the Step 2 design section of the skill (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr` (and `project-conventions` section 10 for the skill change)
- Inputs: the uncommitted `docs/02-design/mechanism.md`, `docs/02-design/README.md`
  and the change to `.claude/skills/architecture-and-adr/SKILL.md` (section 5,
  items D1 and D2, triggers) (`git status`, `git diff`); read against
  ADR-0020, `docs/00-framing/README.md` (K-01 to K-19, target cabinet),
  `scope.md` (D-02, D-08, D-10, D-12, Q-03, Q-04, Q-09, AS-05),
  `risks.md` (R-01, R-03, R-13, R-22, R-24, R-25), `glossary.md`,
  `spike.md` (T-19 section), `docs/01-scenarios/README.md` and the feature
  files `bring-a-tray-to-the-front`, `hold-a-tray-at-the-front`,
  `use-the-front-and-the-trays`, `use-the-unit-seated`.
- Checks run: every working figure recomputed (pitch 164.75 mm, depth
  222.5 mm, width 474 mm, items 101 mm, 294.3 N, 48.6 J, 145.7 J,
  10.05 J a turn, 14.5 / 17.0 / 36.2 turns: all match, rounding aside);
  the column imbalance over consecutive cycles brute-forced over all 64
  load patterns of 6 trays (worst single step 3 × 98.1 N; worst three
  consecutive steps 5 × 98.1 N, 81 J); Geneva motion fraction and
  peak-to-mean speed ratio computed for 3, 4, 6 and 8 slots (0.167 / 3.23,
  0.25 / 2.41, 0.333 / 2.00, 0.375 / 1.86) and the handle turns they
  imply at a 20 N peak; chain loop length against the 165 mm pin spacing
  (pitch diameter 52.5 mm with 7 pins, 105 mm with 8; ISO 606 08B: 13 and
  26 teeth, 53.1 and 105.4 mm); R-25 depth (18 + 20 + 25 + 213 = 276 mm);
  F5-A access checked against the glossary's "drawer-type front", SC-07 and
  SC-15; one web search on reverse-input blocking clutches (Google Patents
  US6955251B2, NTN seat-lifter clutch unit, read 2026-12-26). Scripts in the
  session scratchpad only; no OpenSCAD model exists yet to render.
- Verdict: changes required. Two blocking findings: the handle-turn
  estimate ignores the sequencing drive, which makes the K-01 trade-off and
  the F4 recommendation 4 to 10 times too optimistic (F1); and the
  recommended front (F5-A) does not free the opening (F8). Several F1-A
  geometry problems must become explicit checks of the 2D model.

In this report, "function F1" to "function F5" are the functions of
`mechanism.md`; F1, F2, ... alone are findings.

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | D2, B3 | blocking | mechanism.md:86-103 | The 14.5 / 17 / 36 turns assume the handle does lifting work at a steady 20 N for every turn. With a sequencing drive (function F3) the columns move only during part of each turn, and not at constant speed. With the recommended 4-slot Geneva, the columns move during 1/4 of the driver's turn and the output speed peaks at 2.41 times its mean, so for a 20 N **peak** the handle needs about 47 / η turns a cycle: 3 cycles = 140 turns (η = 1), 165 (option B, 0.85), 350 (option A, 0.4). A 6-slot Geneva gives 87 / 102 / 217; a cycloidal cam moving over 45 % of the turn 64 / 76 / 161; even an ideal sequencer (half the turn, constant speed) 29 / 34 / 73. The 14.5 turns hold only for a drive with no dwell, which function F3 excludes. So "30–40 s" (way out 1) is far from enough, and the worm option means minutes. | Recompute the turns with the motion fraction `f` and the peak-to-mean ratio of the chosen sequencer: turns = 3 × 48.6 J × (peak/mean) / (f × η × 10.05 J), and show a small table per F3 option and F4 option. State that functions F3 and F4 are one trade-off, and rewrite the ways out and the recommendation from the new figures. |
| F2  | B3 | major | mechanism.md:81-84, 101-103 | The F4 recommendation (worm gear) does not follow once F1 is corrected: its 0.4 efficiency doubles turns that are already in the hundreds. Also, the holding need is narrower than stated: during the column dwell a Geneva locking arc is itself self-locking (output torque gives no torque on the driver), so with function F3-A the columns are held at the end of every cycle (SC-06) whatever the drive; a brake is needed only if the user lets go mid-step. | After F1, recommend the efficient drive (option B) unless the numbers say otherwise, and write that function F3-A already holds the columns at rest, so F4 only has to hold them mid-step. |
| F3  | B2 | major | mechanism.md:81-84, 96-99 | Well-known options are missing for F4: (a) a reverse-input blocking clutch, which passes torque from the input and locks torque fed back from the output, made in series for car seat-height levers, where the reverse torque alternates in both directions (NTN clutch unit, Google Patents US6955251B2, read 2026-12-26); this also contradicts "less common"; (b) a spring pin or pawl that locks the crank and is released by gripping the handle (a dead-man lock), enough if F4 only holds mid-step (F2). Ways out are also missing: a two-ratio drive (fast for balanced loads, slow for the worst case), and separate handles for the column step and the transfers (F4). | Add options C (reverse-input blocking clutch, with the source) and D (crank lock released by the grip), and ways out 4 (two ratios) and 5 (separate handles). Replace "less common" by an availability check against AS-05 with sources. |
| F4  | B2, B3 | major | mechanism.md:65-73 | Function F3 lacks the manual option: two handles, or one handle with a selector lever, interlocked so that only one motion can run and only when the other is locked. It removes the idle turns of F1, lets the column step and the transfers have their own ratio, and needs no Geneva or cam. The recommendation (Geneva) is not tied to a criterion; the binding criterion is the K-03 peak force, which favours a long motion fraction and a low peak ratio (8-slot Geneva 1.86, cam 1.76–2.0) over the 4-slot Geneva (2.41 over a quarter turn, and half of each turn idle with two Genevas half a turn apart). The rest detent the spike asks for at the end of a cycle (T-19) is missing. | Add option D (manual sequencing with an interlock). List the criteria (peak handle force, turns a cycle, locking, part count, reversibility) and choose from them after F1. Add the end-of-cycle detent to function F3. |
| F5  | D1, B3 | major | mechanism.md:47 | In option F1-A each tray lug rests on one pin a side, and the pins of a vertical strand are spaced vertically, so a tray hangs from two points on one transverse axis: it tilts front-to-back under any load off its centre (10 kg at the front edge of a 222 mm tray). Nothing in the option keeps it level. T-17 already noted that level trays need two offset loops or four pins. | Add the anti-tilt provision to option F1-A (two loops a side offset in depth, or a fixed vertical guide in the side strip that the lug runs in and that opens at the transfer places) and count its room and parts. |
| F6  | D2, B3 | major | mechanism.md:47 | The geometry of F1-A has an unstated conflict. With the loop in a plane parallel to the side panel, both strands, the sprockets, the pins and the lugs share the same 45 mm strip (20 mm + 25 mm gap). A lug moving in depth at the top or bottom place then crosses the loop's other strand or its sprocket on one side of the carrying strand. If the front loop's return strand is in front, the forward pull of F5-A (100 mm) hits the top sprocket and chain wrap; if it is behind, both transfers cross it. A loop in a plane square to the side panel avoids this but needs at least one pitch diameter plus the chain width, about 70 mm, more than 45 mm. The 45 mm must also hold the chain (about 17 mm over the pins for 08B, estimate), the pin's reach, the lug overlap and running clearances, so the 25 mm gap D-10 counts as free is used up. The sprocket size is not free either: with pins every 165 mm and the top and bottom places at the tangent points, 2 × 495 + πD = n × 165 gives D = 52.5 mm (7 pins) or 105 mm (8 pins), that is 08B sprockets of 13 or 26 teeth. | Write these as the checks of the 2D model: loop orientation, which side each return strand runs, lug path at the top and bottom places and for the F5 pull, the lateral stack-up within 45 mm with K-05 clearances, and the loop-length condition. Make each a refutation criterion of the recommendation. |
| F7  | D2 | major | mechanism.md:47, 54, 61 | The refutation threshold (turnarounds within "the 120 mm left for carriers") counts function F1 alone. Function F2-A also needs loop room under the bottom place and over the top place, and both need the 25 mm gaps of K-05 to the trays. The 120 mm is 4 × 30 mm inside each pitch, so using it at the top and bottom changes the pitch to (684 − 25 − top zone − bottom zone) / 4, which the document does not say. | State one height budget: top zone + bottom zone (F1 turnarounds, F2 loops, rails, gaps) ≤ 120 mm, with pitch = (684 − 25 − top − bottom) / 4 and item height recomputed; refute F1-A and F2-A together on it. |
| F8  | B3, D2 | blocking | mechanism.md:107-114 | Option F5-A moves the front about 100 mm forward with the tray behind it. The front still stands in front of the tray and the worktop is above it, so the opening is not freed: the glossary's drawer-type front "leaves the whole opening free when open", SC-15 asks that the opening give access to the front tray, and SC-07 that items come out through the opening. The user could reach in only from above, through the strip of tray that leaves the worktop's shadow, a few centimetres. The 100 mm meets K-19 literally (R-25 needs 21 mm: 276 − 255), not access. Option C (the framing's proposal) has the same flaw; only B frees the opening as written. Well-known fronts are missing: a front that pulls out then drops or tilts down, a front that slides up or down (tambour or vertical slide), and the top tray carried fully out like a drawer (about 270 mm or more of travel, on runners). | Rewrite function F5 with the access requirement (SC-07, SC-15, glossary) as a criterion, add the missing options, and redo the recommendation. If a pull-out is kept, give its travel from the worktop overhang and the tray depth, and check reach (K-16, K-19) with the front in its open position. |
| F9  | D2 | minor | mechanism.md:109 | In F5-A the front drags the loaded front tray (SC-48 tests it at the design load): with a sliding friction coefficient of about 0.2 (estimate) on about 12 kg, the opening force is about 24 N, above the 22.2 N of K-18. | Add the figure and require rolling runners or rollers for any option that moves the loaded tray. |
| F10 | D1 | major | mechanism.md:43-114 | Section 5 of the skill and D1 ask, for each open function, the options, the criteria and a recommendation, and the guide adds a sketch or rough figures and what would refute it. No function lists its criteria (only For and Against columns); only function F1 says what refutes it; functions F2, F3 and F5 have no figure (dog spacing and loop length for a 247 mm push, Geneva output rotation a cycle against the sprocket size of F6, F5 travel from geometry). | Add to each function a criteria line (with SC, K and R IDs), a "refuted if" line, and the figures listed. |
| F11 | D1 | major | mechanism.md:30-41, 113 | No function covers guarding: chain and sprocket in-running nips and the transfer dogs sit beside the front top tray, where the user's hand goes, and the 25 mm gap of K-05 does not make an in-running nip safe (R-13 already points to reach distances). The interlock that stops the handle while the front is open appears only under F5-A, but any front option needs it (or guards) if moving parts are within reach. | Add a function "Keep fingers out of moving parts" (K-05, K-17, R-13, SC-08, SC-39): guards and the front interlock, with options, for every F5 option. |
| F12 | D1 | minor | mechanism.md:34-38 | Traces are incomplete: function F4 is where K-01 and SC-03 bite (the conflict) but does not cite them; function F5 lacks K-16, K-17, IN-04, SC-07 and SC-50; function F2 lacks K-05 and SC-14; function F1 lacks K-04 and SC-13. | Add these IDs. |
| F13 | D2 | minor | mechanism.md:86-94 | K-03 as written applies to "every tray at the design load", the balanced case; the uneven case enters through SC-05 and R-24 (and K-18's 22.2 N). The text says "K-01, K-03 … cannot all hold" without citing SC-05. Also, "49 J per cycle and up to 3 cycles: 146 J" is wrong as an energy: one tray leaves each column every cycle, so the worst three consecutive steps lift 5 × 98.1 N × 0.165 m = 81 J. The turn count is still three times the worst step's, because a fixed ratio is sized for that step. | Cite SC-05 and R-24; add as a way out amending SC-05's case. Rewrite: "the ratio is sized for the worst step (294 N over 165 mm), so each cycle takes the turns of 49 J, whatever the loads". |
| F14 | m4 | minor | mechanism.md:47, 83-84 | Unsourced claims: worm efficiency about 0.4 and self-locking in both directions (self-locking needs a lead angle below the friction angle, so η < 0.5, and worms can creep under vibration); spur or belt reduction about 0.85; the brakes being less common (see F3). Option F1-A says "roller-chain loop" while Q-09 (belt or chain) is open. | Cite a gear handbook or maker data for both efficiencies and the self-locking condition. Write "chain or toothed-belt loop (Q-09)". |
| F15 | D2 | minor | mechanism.md:20-21 | (684 − 25) / 4 = 164.75 mm, and 4 × 165 + 25 = 685 mm, 1 mm over the 684 mm; the tray depth is 222.5 mm. | Give 164.75 mm (165 mm rounded) and 222.5 mm, or say the figures are rounded. |
| F16 | m2 | minor | mechanism.md (whole); glossary.md | The glossary defines "Transfer" as a carriage, but F2-A is a loop with dogs. New terms are not in the glossary: pitch, lug, support pin, dog, turnaround, interlock, Geneva drive. | Widen "Transfer" to "the parts that move one tray across…"; add the new terms. |
| F17 | — | minor | README.md:7-12 | Section 5 of the skill asks the index to list the open design choices and the ADRs they lead to; the README lists the document only. The K-01 relaxation proposed in function F4 changes a framing criterion, which needs a framing change (Q-04 or a new D-xx), not only an ADR. | Add a table: function F1 to F5 (and the guarding function of F11), status, ADR to come; note that the F4 trade-off changes K-01 or SC-05 in the framing. |
| F18 | B2 | minor | mechanism.md:58-61 | Function F2 misses a rack on the tray driven by a pinion at each transfer place, and a swinging arm (crank or lever) pushing the tray. F2-A's dog spacing must exceed the 247 mm push plus the dog's engagement, and the top and bottom loops run opposite ways, so "same parts family" needs its figures. | Add the two options with pros and cons; give the dog spacing and loop length. |
| F19 | project-conventions M4 | major | SKILL.md:145-152 | Section 10 of `project-conventions` asks for a numbered checklist grouped by severity. D1 and D2 sit under "Design documents", not under a severity, and their "D" prefix breaks the B/M/m scheme that tells the severity. | Move them under Major as M8 and M9 (keeping "(design documents)"), or give each its severity in the item. |
| F20 | project-conventions M4 | minor | SKILL.md:2-13 | The description's "what" still says only that the skill writes and reviews ADRs; the new triggers are fine but the description does not say it covers the Step 2 design documents. | Add "and the Step 2 design documents (mechanism functions, options and recommendations)" to the description. |
| F21 | — | minor | SKILL.md:84-99, 145-152 | D1 and D2 do not check several producer rules of section 5: what would refute each recommendation, a sketch or figures per option, framing values cited by ID, no `P-xx` or `H-xx` invented in `mechanism.md`, and the content of the README index. | Extend D1 with "a 'refuted if' line and criteria per function", and add a D3 (or M10) for the README index and framing values cited by ID. |
| F22 | project-conventions M5 | minor | CHANGELOG.md | `CHANGELOG.md` has no entry for the Step 2 mechanism document or the skill refinement. | Add the lines in the commit that freezes them. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| D1 | fail | Every function traces to SC, K or R IDs (some missing, F12) and lists at least two options and a recommendation, but no criteria and no refutation except function F1 (F10); a function is missing (F11). |
| D2 | fail | The working figures show inputs and formulas and are marked estimates, and are right; but the turn count omits the sequencer (F1), the F5 travel has no formula (F8), and the F1-A and F2-A geometry checks are named only partly (F6, F7). |
| B2 (applied to the options) | fail | Missing options in F3 (manual sequencing), F4 (reverse-input blocking clutch, crank lock), F5 (drop-down, sliding, full pull-out fronts), F2 (minor). Options listed are real. |
| B3 (applied to the recommendations) | fail | F3, F4 and F5 recommendations do not follow from the binding criteria (F1, F2, F4, F8). |
| B4 / m4 | fail (minor) | Efficiency and availability claims unsourced (F14); framing values cited by ID with links: pass. |
| B5 | pass | No contradiction with D-10, D-12, ADR-0020 or ADR-0019; the proposed K-01 relaxation is flagged as a choice, not made (F17). |
| m2 | fail (minor) | Glossary (F16). |
| m3 | pass | Every option has pros and cons. |
| B1, M1–M7, m1 | n/a | No ADR in this deliverable. |
| project-conventions B1 (English) | pass | |
| project-conventions B2 (layout) | pass | `docs/02-design/mechanism.md` is a descriptive kebab-case name in its step folder. |
| project-conventions M4 (skills) | fail | F19, F20. |
| project-conventions M5 (changelog) | fail (minor) | F22. |
| project-conventions m4 (`.editorconfig`) | pass | No trailing whitespace; final newline. |

## Notes outside the checklist

- The T-19 section of `spike.md` says "up to 4 crank turns" for B3; with
  the figures above that is off by one or two orders of magnitude. It is
  outside this deliverable, but the framing (R-24, Q-04) should not rely on it.
- The sprocket and pin conditions of F6 suggest that the 2D model start
  from a parametric loop (pin spacing = pitch, loop length = n × pitch) so
  that the pitch, the sprocket size and the top and bottom zones are solved
  together rather than chosen one by one.
- A reverse-input blocking clutch on the crank shaft, an efficient
  reduction and manual sequencing with two ratios together look like the
  combination most likely to keep the handle turns in tens rather than
  hundreds; this is a reviewer's remark, not a checked result.
