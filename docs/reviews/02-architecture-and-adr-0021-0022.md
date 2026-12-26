# Review: ADR-0021 (selector lever), ADR-0022 (reverse-input lock) and the K-01 change (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted changes (`git status`, `git diff`):
  `docs/decisions/0021-sequence-the-motions-with-a-selector-lever.md` (new,
  accepted), `docs/decisions/0022-hold-the-load-with-a-reverse-input-lock-at-the-handle.md`
  (new, proposed), `docs/decisions/README.md`, `docs/00-framing/README.md`
  (K-01), `docs/00-framing/scope.md` (D-13, Q-04), `docs/00-framing/risks.md`
  (S-70 to S-73, source groups), `features/bring-a-tray-to-the-front.feature`
  (SC-03), `docs/02-design/mechanism.md`, `docs/02-design/README.md`,
  `CHANGELOG.md`; read against ADR-0020, R-03, R-22, R-24, AS-05, D-12,
  K-03, K-17, K-18, `docs/01-scenarios/README.md`, the concept study, the
  review `02-architecture-and-adr-mechanism.md` and `spike/b3_cycle.py` at
  branch `spike/mechanism`.
- Checks run: turns recomputed (worst step 3 × 98.1 N × 0.16475 m = 48.5 J;
  10.05 J a handle turn at 20 N and 80 mm; 4.82 / 5.67 / 12.1 turns a step at
  η = 1 / 0.85 / 0.4, so 14.5 / 17.0 / 36.2 turns for 3 steps, 24 / 28 / 60
  for 5 steps; worm at the Mädler guide efficiencies 0.45 and 0.30: 32 and
  48 turns); transfer work estimated (2 trays × 12 kg, sliding 0.2 or rolling
  0.05, over 247 mm: 11.6 J or 2.9 J, 1.4 or 0.3 turns at η = 0.85); K-01 time
  budget at 1, 1.25 and 1.5 turns a second with 5 lever actions of 1–1.5 s;
  reverse torque at the lock shaft (48.5 J / (5.67 × 2π) = 1.36 N·m);
  handle torque 20 N × 0.08 m = 1.6 N·m; `b3_cycle.py` read for the k − 1
  cycles rule ("turning the shorter way"); `grep` for K-01, 10 s and 2 s
  across the repository; web: the S-70 PDF (text extracted with
  `pdftotext`: IR 12 R 8 N·m, bore 12 mm, maximum 2 × nominal, "not suitable
  for use where the driven side tends to run ahead of the driving side",
  file dated 2019-05-21, no maker name in the text), a web search for the
  current Ringspann catalogue (Freewheels 2025-2026 on DirectIndustry), the
  SUMA IR16 page (same size table IR 12 to IR 35, USD 150–170, MOQ 1,
  100 rpm), the Mädler K43 page 348 (η 0.45 at 4°6′, 0.30 at 2°9′, guide
  values, "Richtwerte"), the Ganter worm gear reducer page (GN 3975 listed,
  "self-locking depending on the gear ratio"); all read 2026-12-26.
- Verdict: changes required. Two blocking findings: the 20 s of K-01 does not
  hold with the figures given once the transfers and the lever actions are
  counted at one turn a second (F1), and ADR-0022 omits the well-known
  options that answer the lock's "driven side runs ahead" limit (F5).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B3, M9 | blocking | 0021 Decision outcome; 0022 Decision outcome and Consequences ("so the 20 s of K-01 holds", "within 20 s"); scope.md D-13; README.md K-01; mechanism.md:62-66 | The 20 s rests on "about 17 turns" of column steps alone. A cycle also has the transfer phase and two lever actions. Bringing the farthest tray forward is 6 phases (C, T, C, T, C, T), so 5 lever actions (6 if the lever starts on the wrong motion, "from any starting position"), each with the hand leaving the crank and coming back (one hand, K-17). Estimate at the mechanism's own rate of one turn a second: 17.0 turns + 3 transfers × about 1.5 turns + 5 lever actions × 1–1.5 s = 27–29 s; even with transfers of 0.5 turn and 1 s lever actions, about 23.5 s; with η = 1, about 26 s. 20 s needs about 1.5 turns a second (90 rpm at 20 N, 15 W), which is not shown to suit the users of G-09 (K-17, K-18). The mechanism document has no time budget for K-01; it says only "the transfers add a few turns" and "at one turn a second, the figures are seconds". | Add a K-01 time budget to mechanism.md "F3 and F4 together": column turns, transfer turns with an estimated transfer ratio, lever actions with an estimated duration, crank rate (all marked estimate, formula shown). Then either (a) state in ADR-0021, ADR-0022 and D-13 that 20 s needs about 1.5 turns a second and make the crank rate a mock-up check (SC-03), or (b) put the corrected figure (about 25–30 s at one turn a second) to the maintainer through Q-04 before ADR-0022 is decided. Rewrite ADR-0021's outcome as "about 17 turns of column steps, plus transfers and 5 to 6 lever actions". |
| F2  | M1, B3 | major | 0021 Decision outcome and Consequences; features/bring-a-tray-to-the-front.feature:8-13 | The k − 1 = 3 cycles hold only when the user turns the shorter way: `b3_cycle.py` takes `min(fwd, n - fwd)` ("turning the shorter way"). In one fixed direction the farthest tray needs up to n − 1 = 5 cycles: 28 turns of column steps at η = 0.85, about 45 s with transfers and levers. Nothing in ADR-0021 tells the user which way is shorter; the ADR does not name this as a consequence. SC-01 says "runs whole cycles in one direction … within 3 cycles", which is true only if the direction is chosen per tray (pre-existing wording, noted here because K-01 now depends on it). | Add to ADR-0021: "Bad, because the 3 cycles assume the user turns the shorter way; the unit needs a tray-position indicator, or the worst case is 5 cycles". Make the indicator a design item (F3 or F5). Reword SC-01's When as "the drive runs whole cycles in the shorter direction". |
| F3  | M1 | major | 0021 Decision outcome, Consequences | ADR-0021 is accepted on "within about 20 s", but its 17 turns assume η = 0.85, that is the efficient drive of ADR-0022, which is only proposed. With the worm fallback that ADR-0022 names, 36 turns (32–48 with the Mädler guide efficiencies, S-72) give about 45–60 s with transfers and levers. ADR-0021 does not say that its main argument depends on a choice still open. | Add a consequence: "The 20 s holds only with an efficient drive (ADR-0022, proposed); with a self-locking worm the turns double and K-01 is reopened". Link ADR-0022. |
| F4  | B2 | major | 0021 Considered options | Two separate handles (one for the columns, one for the transfers), interlocked so that only one turns and only when the other motion is at its end, is a well-known manual option. The mechanism review asked for it (02-architecture-and-adr-mechanism F3, F4: "separate handles"); neither mechanism.md F3 nor ADR-0021 lists it. It needs no dog clutch and no selector, gives each motion its own ratio, and has the same turns. Lowered from blocking by one level: the outcome's argument (fewest turns, manual sequencing) holds equally for it, so the omission does not change the automatic-against-manual choice, only the lever-against-two-handles choice, which was not weighed (K-17 one hand, re-grip, interlock). | Add the option to ADR-0021 and to mechanism.md F3 with pros and cons (no clutch; two grips to reach seated, K-16, K-17; interlock still needed), and say why the lever is preferred. |
| F5  | B2 | blocking | 0022 Considered options | The options miss the well-known ways to hold an unbalanced load in both directions, and above all the ones that answer the lock's stated limit: (a) a friction drag brake on the drive (spring-loaded disc), whose torque exceeds the worst reverse torque, so the load never drives; (b) the reverse-input lock combined with such a drag on its output side, the usual remedy when the driven side can run ahead; (c) a load-pressure (Weston) brake as in hand winches, which holds one load direction, so two would be needed or the ADR says why not; (d) a wrap-spring no-back. "Two ratios" is not a holding means (the ADR says so itself) and is not a real option for this decision. Without (a) and (b), the ADR cannot show that the lock is the best answer, nor what the jerk would cost to remove. | Replace "Two ratios" by options (a) to (d) with pros and cons and sources. Give the cost of (a)/(b): the drag must exceed about 1.36 N·m × reverse efficiency at the lock shaft (estimate), so when lifting the handle supplies lift and drag, about 1.6 + 1.15 N·m, about 1.7 times the turns (about 29 for 3 steps), close to the worm. |
| F6  | M1, M2 | major | 0022 Consequences ("Bad, because the maker says …"), Confirmation | The limit is stated honestly (the maker's words are quoted, a test and a fallback are named), but incompletely: (1) frequency: with any uneven pattern the load drives in one of the two directions (D-12), so the lock relocks in about half of the uneven column steps, which is daily use with a few loaded trays, not a corner case; (2) effect: each relock is a shock on the rollers and races, so wear and noise, not only a jerk at the handle, and pushing a wedged roller out under load can need more torque than the lift itself; (3) the part would be used where its maker says it is "not suitable", so no maker data covers its life; a force-gauge run of a few cycles cannot show wear; (4) the K-01 time in the overhauling direction is not checked; (5) the only fallback named is the worm, while a drag brake (F5) is the direct remedy, with about the same cost in turns. | Rewrite the Bad consequence with (1) to (3) and state the cost of every remedy ("removing the jerk costs about as many turns as the worm"). Extend the confirmation: uneven loads in the direction the load drives, peak handle force, lowering speed, time against K-01, and an endurance run (number of cycles to fix) with inspection of the rollers. |
| F7  | B3, M7 | major | 0022 Decision drivers, Decision outcome, Consequences | The driver is "two suppliers (AS-05, R-22)", but AS-05 says "several suppliers in Europe". Ringspann is one maker (its distributors are not a second source); SUMA is in China and its page does not claim equivalence, only the same size table (checked: IR 12 to IR 35, 8 to 100 N·m). "A copy" is an inference. The ADR states the quality doubt but not that AS-05 is not met. | Write: "Only one European maker; the second source, in China, has the same size table but no stated equivalence; AS-05 is not met (R-22)". Replace "a copy" by "same size table". |
| F8  | B4, m4 | minor | risks.md S-70 | The claims of S-70 are supported by the PDF (8 N·m, 12 mm, both directions, "not suitable … where the driven side tends to run ahead"), but the file is a distributor-hosted, unbranded PDF dated 2019-05-21, with no edition. A current maker catalogue exists (Ringspann "Freewheels 2025-2026", on DirectIndustry, found 2026-12-26). | Cite the current Ringspann catalogue or ringspann.com product page with its edition, keep the distributor PDF as a secondary link if wanted. |
| F9  | B3, m4 | minor | 0022 Decision outcome ("At the handle the torque is at most about 1.6 N·m") | The check uses the driving torque. The rating that matters for a lock is the reverse torque it must hold: about 1.36 N·m at the lock shaft in the worst step (48.5 J / (5.67 turns × 2π), estimate), plus relock shocks. Both are within 8 N·m nominal and 16 N·m maximum, so the conclusion stands. Speed is not checked: the SUMA page gives 100 rpm, and F1's 20 s needs about 90 rpm; the Ringspann limit (catalogue 84) was not read. | Add the reverse torque and the speed limit with sources. |
| F10 | M8, M9 | major | mechanism.md:90 (F4-B row), 104-107, 64-66, 181-183 | The F4-B row still says "Availability as a separate part to check", and omits the jerk limit (S-70) and the 100 rpm. The refutation sentence names only "no clutch from two suppliers" and "users cannot follow the sequence", not the jerk or wear of F6. "The 10 s of K-01 is out of reach" does not say that K-01 is now 20 s. Next step 1 still asks the maintainer to choose F3 and the way out. The efficiency 0.85, on which the 20 s rests, is still "typical, to confirm" without a source (open since review F14). | Update the F4-B row (one European maker plus a Chinese source; not suitable where the load drives; speed), add "or if the lock jerks above 20 N or wears when the load drives" to the refutation, add "(now 20 s, D-13)" after the 10 s, rewrite next step 1 (F3 and K-01 decided; F4 open), and cite a source for spur and belt efficiency. |
| F11 | M2 | major | features/bring-a-tray-to-the-front.feature:36-41; docs/01-scenarios/README.md:31 | K-01 now says "whatever the loads", but SC-03 runs only with every tray at the design load, the balanced case. With the lock of ADR-0022, the time may differ in the direction where the load drives (F6), and the 3 cycles assume the shorter direction (F2). | Make SC-03 a Scenario Outline with the balanced case and the two uneven cases of SC-05, run in each direction, the user turning the shorter way; keep "at most the 20 s of K-01". |
| F12 | — (framing consistency) | major | risks.md R-24, R-22 | R-24's mitigation still reads "Reduction or brake in the drive"; it does not point to ADR-0021 and ADR-0022. The new risks are not in the register: the lock used where its maker says it is not suitable (jerk, shocks, wear; S-70), the K-01 time budget (F1), and the single European supplier of the lock (R-22). | Update R-24's mitigation (selector lever ADR-0021, lock ADR-0022 proposed, test SC-05, SC-06). Add a risk for the lock under an overhauling load (likelihood high, impact medium, mitigation: mock-up endurance test, drag brake or worm fallback, source S-70), and either a risk on the K-01 budget or a note in R-24. |
| F13 | m4 | minor | README.md:53 (K-01) | The rationale says "10 s and the 20 N of K-03 cannot both hold" with uneven loads, but K-03 is the balanced case; the uneven case enters through SC-05 and R-24 (as the mechanism review F13 noted). | Write "the 20 N of K-03 as applied to uneven loads by SC-05 and R-24". |
| F14 | — (framing consistency) | minor | 0020:50; spike.md T-02, T-13 | ADR-0020's consequence still measures B3 "against the 5 steps at 2 s of K-01", a spike budget derived from the old 10 s. ADR-0020 is accepted and must not be rewritten; the spike trials are historical. No update is needed in the concept study (its K-01 criterion is qualitative). | Leave ADR-0020 and the spike as they are; add one sentence to ADR-0021's context: "D-13's 20 s replaces the spike's budget of 5 steps at 2 s cited in ADR-0020". |
| F15 | M3 | minor | 0021 Context | The maintainer's recorded words are "accept 20 s"; the selector lever was offered with it as one recommendation (mechanism.md "F3-D with F4-B, and way out 1"). The context says "with manual sequencing", which is right, but does not say the lever was part of the package accepted. | Write: "The maintainer accepted on 2026-12-26 the recommendation of the mechanism document: up to 20 s (D-13) with the selector lever". |
| F16 | M9 | minor | docs/02-design/README.md:13-16 | The "Open choices" table now holds a decided choice (F3) under the column "Recommendation". | Move F3 to a "Decided" line or rename the column "Recommendation or decision". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 0021: one decision (the sequencing means). 0022: one decision (the holding means); "at the handle" is its location, not a second decision. |
| B2 | fail | 0021: two handles missing (F4, lowered to major). 0022: drag brake, lock plus drag, load-pressure brake, no-back missing; "Two ratios" is not a holding option (F5). |
| B3 | fail | 0021 and 0022 claim the 20 s of K-01, which the figures do not show once transfers and lever actions are counted (F1); 0022 claims the two-supplier driver while AS-05 asks for Europe (F7). |
| B4 | pass (minor) | S-70 to S-73 support the claims made (checked); S-70 should be the current maker catalogue (F8). Spur and belt efficiency still unsourced (F10). |
| B5 | pass | No contradiction with ADR-0020 (it left the drive to Step 2 and requires no control electronics, which the lever respects), D-07, D-10, D-12, K-03, K-17 or K-18. K-01 is changed by D-13, not contradicted. |
| M1 | fail | 0021: shorter-direction assumption and dependence on ADR-0022 missing (F2, F3). 0022: frequency, shocks, wear and remedy cost of the limit missing (F6). |
| M2 | pass (with F6, F11) | 0021: Step 2 models and the mock-up, said as future. 0022: mock-up with force gauge, future; too narrow to refute wear (F6). |
| M3 | pass | 0021: accepted, ISO date, `decision-makers: maintainer`, context dated (wording, F15). 0022: proposed, ISO date, says the maintainer has not decided. |
| M4 | pass | Index lists 0021 accepted and 0022 proposed; provisional list empty. |
| M5 | pass | Both link K-01, K-03, SC-05/SC-06, R-24, D-12, D-13, K-17; 0021 links C-04, 0022 links AS-05, R-22, K-07. |
| M6 | pass | No accepted ADR rewritten; ADR-0020 untouched (F14). |
| M7 | pass | 0022 has availability (two suppliers) and repairability (K-07) among its drivers; gap against AS-05 (F7). |
| M8 | fail | F4-B row and refutation out of date (F10). |
| M9 | fail | No K-01 time budget (F1); stale "10 s" and next steps (F10); README table (F16). Rough figures otherwise show inputs and formulas and are marked estimates; no `P-xx` or `H-xx` invented. |
| m1 | pass | About 570 and 610 words, one page each. |
| m2 | pass | File names, IDs (D-13, S-70 to S-73, new source group S-70 to S-79) follow the conventions. |
| m3 | pass | Every listed option has pros and cons. |
| m4 | fail (minor) | F8, F9, F13. |

## Notes outside the checklist

- Figures consistent across files: 17 turns (η = 0.85), 36 (worm, η = 0.4),
  14–36 for the lever, 72–349 for Geneva drives, 34 for the ideal sequencer,
  1.6 N·m at the handle, 8 N·m for IR 12 R, all match `mechanism.md` and
  the recomputation above. The worm's "about 40 s" in ADR-0022 counts the
  column turns only; with transfers and levers it is nearer 45–60 s (F3).
- The Mädler efficiencies are guide values for a precision steel/brass set
  rated at 2800 min⁻¹; at hand speed the sliding friction is higher, so the
  worm's turns may be more than double. Worth a word in ADR-0022's worm
  option.
- The CHANGELOG entry is in place.
