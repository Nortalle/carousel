# Review: ADR-0025 (fork-dog transfer loops), D-15 and the R-25 closure (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted changes: `docs/decisions/0025-transfer-trays-with-fork-dog-loops.md`
  (new, accepted), `docs/decisions/README.md`, `docs/00-framing/scope.md`
  (D-15, Q-03), `docs/00-framing/risks.md` (R-25),
  `docs/02-design/mechanism.md` (F2, "Side-view model results", next steps),
  `docs/02-design/README.md`, `docs/01-scenarios/README.md`, `CHANGELOG.md`;
  read against ADR-0020, ADR-0021, ADR-0023, ADR-0024, K-19, the side-view
  model and its two reviews. The maintainer chose to try the dog loop,
  proposed the forks, and named the swinging arm as the fallback, not the
  driven rollers. F1 (column step) is not decided.
- Verdict: **approved with corrections**. No blocking finding; four major
  findings (A1 dependency on F1-A, A2 missing consequences, A3 R-25 closed
  with no margin, A4 contradiction in the scenarios README) to fix before
  the freeze.

## Checks run

1. Read ADR-0025 against the MADR template of the skill and the other
   accepted ADRs; checked every link target and anchor (`#f2-transfers`,
   `#side-view-model-results`, `#decisions`, `#register`, `#scenarios`).
2. Checked each figure the ADR and D-15 quote against the model log
   (`build/review-r2/side-view-2d.echo`, gate run of this day): fork clearance
   5 mm both faces, bearing height 8 mm, dog-to-lug 5 mm, lug height 53 to
   78.75 mm (65 chosen), tray 218 mm, stroke 243 mm, reach 255 mm, SC-07
   margin 4 mm, flap 2.1 mm: all match.
3. Checked the maintainer's words as reported in the brief: dog loop tried,
   forks proposed by the maintainer, swinging arm as fallback, driven rollers
   set aside: the ADR context, outcome and option E of `mechanism.md` say so.
4. Searched the changed documents for statements that F1 is decided, and for
   stale R-25 / 276 mm / 222 mm / "2D model first reduces" wording
   (`grep` over `docs/`).
5. Compared the R-25 row with the convention of the other closed risks
   (R-02, R-07 to R-09: "Closed ..." with "—" for likelihood and impact;
   R-21: "Closed" in the mitigation, ratings kept).
6. No web source is cited by the outcome; its claims rest on the repository
   model, which was gated again (see the model review r2).

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| A1 | B3, M1 | major | ADR-0025 drivers and outcome | The decision rests on F1-A (chain loops with support pins under the lug): the driver "same parts family as the column loops", the lug and pin geometry, and the confirmed figures all assume it, while F1 is still open (Q-09, `mechanism.md` next step 1). The ADR does not say so. | Add to the context or consequences: "depends on F1-A, which is open; if F1 chooses otherwise, this record is revisited", and link Q-09 and F1. |
| A2 | M1 | major | ADR-0025 consequences | Known gaps missing: (a) the forks have 10 mm of play (2 x 5 mm): the tray ends a transfer up to 5 mm off its place, the lug leaves rubbing one dog, the next lug must meet the waiting fork within +/-5 mm, set by the guides and the stop of the transfer loop (ADR-0021), and reversing loses 10 mm (model review r2, N1); (b) the fork at the front top place holds the lug, so a tray pushed by hand back-drives the top loop (ADR-0023 already asks the interlock to hold the transfers); (c) with the sloping side walls of D-15 the top transfer forks swing above the side-wall line at the front top place and need a guard (model review r2, N2). | Add these as "Bad" or "Neutral" consequences, with the plan view and mock-up that will check them. |
| A3 | framing consistency | major | `risks.md` R-25, `scope.md` D-15 | R-25 is closed although the reach equals the 255 mm limit with 0 mm of margin and rests on two estimates (front 16-19 mm, `front_clearance_min` 3 mm); a 19 mm front gives 256 mm with 218 mm trays. The mitigation still says "test on the mock-up", which a closed risk no longer tracks. The row also keeps "Medium / Medium" where the other closed risks put "—" (R-21 is the only precedent). | Either keep R-25 open at Low likelihood until the front thickness and the mock-up confirm it, or close it with the zero margin stated ("a front thicker than 18 mm costs tray depth"); align the ratings with the closed-risk convention. |
| A4 | consistency | major | `docs/01-scenarios/README.md:133-135` | The accessibility note now says SC-46 is met since D-15, but the next bullet still says "The reach of R-25 is still open (Q-03)". | Replace the end of that bullet by "the reach of R-25 is settled by D-15". |
| A5 | M9 | minor | `mechanism.md` working figures (lines 19-23) and F5 (line 212) | The working-figures table still gives 222 mm trays, 247 mm stroke, 520 mm usable depth; F5 still says "the 2D model first reduces the clearance ... if that is not enough, about 280 mm is accepted". Both are superseded by D-15. | Update the table (218, 243, 537 mm, back gap 51 mm) or mark it as T-19 figures; in F5, cite D-15 for the reach and the 40 mm front wall. |
| A6 | M9 | minor | `mechanism.md` next steps 3, `docs/02-design/README.md` open choices | Next step 3 still asks for the 2D model, which now exists; the F1 row still says "ADR, after the 2D model". | Mark the side view done and name the plan view (width layers, guides, guards) as next; F1 row: "ADR, after the plan view" or as the maintainer decides. |
| A7 | m2, m3 | minor | ADR-0025 outcome and "Pros and cons" | The outcome quotes "Loop with forks of two dogs", the option list says "... straddling the tray lug", and the pros-and-cons headings say "Fork-dog loop" and "Single-dog loop": three names for the same options. | Use the option names of the list everywhere. |
| A8 | M5 | minor | ADR-0025 context | The context does not link R-01 (jamming at transfers, whose mitigation is the column-pair mock-up named in the confirmation) nor R-13 / ADR-0023 (nips of the forks). | Link R-01 and ADR-0023. |
| A9 | M9 | minor | `docs/02-design/README.md` "Decided" | F2 and the tray line are inserted after F5, out of function order; the F5 line still says "reach of R-25 settled by the 2D model" rather than D-15. | Order by function; cite D-15. |
| A10 | m4 | minor | ADR-0025 "More information" | Links the first model review only. | Add the second review (`02-openscad-modeling-side-view-2d-r2.md`). |

## Checklist results

| Item | Result | Note |
| --- | --- | --- |
| B1 | pass | One decision: how trays are transferred; the title says it |
| B2 | pass | Six real options, including the fallback and the set-aside rollers; the outcome names one |
| B3 | pass with finding | Drivers met (both directions, height margins 12 and 13.75 mm, no idle turns); the parts-family driver presumes F1-A (A1) |
| B4 | pass | Claims rest on the repository model, re-gated this day; no external source needed |
| B5 | pass | No contradiction with the framing or ADR-0020 to ADR-0024; dependency on open F1 to state (A1) |
| M1 | fail | A1, A2 |
| M2 | pass | Confirmation (plan view, column-pair mock-up running SC-01 and SC-02) says when it becomes true; supersession by the swinging arm stated |
| M3 | pass | `accepted`, ISO date, `decision-makers: maintainer`, the context says so with the date |
| M4 | pass | Index lists 0025 as accepted; no provisional choice concerned |
| M5 | pass with finding | D-12, SC-01, SC-02, SC-09, ADR-0020, C-04, R-22 linked; A8 |
| M6 | pass | No accepted record rewritten; F2-A of `mechanism.md` (a design document) updated in place, as allowed |
| M7 | n/a | Not a material or bought-part decision |
| M8 | pass | F2 traces to SC and K items; F1 open keeps criteria, options, recommendation and refutation |
| M9 | pass with findings | A5, A6, A9; D-15 and "Side-view model results" name what the plan view checks |
| m1 | pass | About one page |
| m2 | pass with finding | A7; D-15 numbering correct, ADR file name kebab-case |
| m3 | pass | Each option has pros and cons |
| m4 | pass with finding | A10 |

## Notes outside the checklist

- D-15 is a decision of the maintainer and is recorded as such; it moves a
  working figure of the spike (tray depth 222.5 to 218 mm), not a `K-xx`
  value, so the framing skill's Q-04 route is not needed. Q-03 now points to
  D-15 correctly.
- `CHANGELOG.md` covers the model, ADR-0025 and D-15; the R-25 closure could
  be named too.
- The ADR's status `accepted` for a choice the maintainer wants "to try" is
  consistent with the project's use (accepted with a confirmation and a named
  fallback that supersedes it if the confirmation fails).
