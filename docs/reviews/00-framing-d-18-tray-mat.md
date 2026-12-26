# Review: D-18, ADR-0032 accepted, the tray staying in the unit and a mat removed to clean it (framing, gherkin-scenarios, project-conventions)

- Date: 2026-12-26
- Reviewer: subagent, skills `framing`, `gherkin-scenarios` and `project-conventions`
- Inputs: the uncommitted diff (`git diff`) touching `CHANGELOG.md`,
  `docs/00-framing/{README,scope,risks,glossary}.md`,
  `docs/01-scenarios/README.md`, `docs/02-design/{README,mechanism,parts,tray-support}.md`,
  `docs/decisions/0031-…md`, `docs/decisions/0032-…md`, `docs/decisions/README.md`,
  `features/use-the-front-and-the-trays.feature`, `features/use-the-unit-seated.feature`.
  Read in full for context: every feature file, `docs/00-framing/concept-study.md`,
  ADR-0024, ADR-0032, the three skills. The whole repository outside
  `docs/reviews/` and `build/` was searched for wording that assumes a removable
  tray (`remov…`, `take out`, `lift out`, `comes out`, `refit`, `clean`,
  `spill`, `K-06`, `IN-06`, `Q-12`), including `features/`, `cad/`, `scripts/`
  and the top-level files; there is no `site/` yet.
- Checks run: every relative link and anchor in the changed Markdown files
  resolved by script (all resolve); `git diff --check` (clean); glossary order
  checked by script; K-02 with the mat redone: 0.246633 × 124.7 / 125.7 =
  0.2447, about 24.5 %, as ADR-0032 and the CHANGELOG say. No Gherkin parser
  is available offline (`npx --offline` has no cached `@cucumber/gherkin`, no
  Python `gherkin` package), so the two changed scenarios were checked by hand:
  only titles and step text changed, the structure is untouched. The diff adds
  no new factual claim about a material or supplier (R-33 and S-87 are
  unchanged apart from the "proposed" tag), so no web source was re-checked.
- Verdict: changes required

## Findings

| ID  | Checklist item | Severity | Location  | Finding | Proposed correction |
| --- | -------------- | -------- | --------- | ------- | ------------------- |
| F1  | gherkin B4, M2; framing B4 | blocking | `features/move-safely.feature:6`, `:20`, `:26`, `:32`, `:38`; `docs/01-scenarios/README.md:36`, `:116`; ADR-0032:84 | **SC-08 and SC-09 still test the removal and refitting of a tray, which D-18 takes away from the user.** SC-08 has a row "removal and refitting of a tray" for each of the three cabinets, and SC-09's When step runs "the removal and refitting of a tray". This motion is why SC-08 traces to IN-06: the row was added after F5 of `01-gherkin-scenarios.md` precisely to cover tray removal. ADR-0032 says SC-08's trace stays because "it checks closing gaps while the trays move in the unit". That is not what links SC-08 to IN-06; trays moving in the unit are IN-02 and IN-12. With D-18 the scenario tests a motion that no longer exists in normal use, and the coverage table counts it for the new IN-06. Removing the mat has no closing gap: nothing in the mechanism moves. | Remove the three "removal and refitting of a tray" rows from SC-08, and "and the removal and refitting of a tray" from SC-09's When step. Remove IN-06 from the `Traces to:` line of `move-safely.feature`, from SC-08's row in the overview, and from the IN-06 coverage row (leaving SC-16, plus the scenario of F5). Change the ADR-0032 sub-bullet to: "SC-08 and SC-09 also ran the removal and refitting of a tray; those rows are dropped, and SC-08's trace to IN-06 with them." |
| F2  | framing B4; gherkin B4, M5 | blocking | `docs/00-framing/scope.md:26` (IN-16) | **IN-16 still says a seated user can "remove and put back a tray".** This contradicts D-18 (only a repairer removes a tray, with tools), IN-06 and K-06 as now worded. It also contradicts SC-49, which traces to IN-16 and now tests the mat. | Change the end of IN-16 to "… load and unload the tray, remove and put back the tray's mat". Name IN-16 in D-18's list of changed items and in the CHANGELOG entry. |
| F3  | framing M2, m2 | major | `docs/00-framing/scope.md:81` (D-18) | **The D-18 row has two cells instead of four.** The Decisions table has the columns ID, Decision, Date, Recorded in. D-18 puts the date ("on 2026-12-26") and where it is recorded (ADR-0032, tray-support.md) inside the Decision cell, and leaves the Date and Recorded in cells out, so the row renders short and a reader scanning the Date column finds nothing. | Split the row: Decision: "each tray stays in the unit … SC-16 and SC-49 now name the mat (answer to Q-12; decided by the maintainer)"; Date: `2026-12-26`; Recorded in: `[ADR-0032](…), [IN-06](#in-scope), [K-06](README.md#success-criteria)`. |
| F4  | gherkin M5, M4 | major | `features/use-the-front-and-the-trays.feature:3-4` | **The feature's user story still asks to "take out a tray".** "I want to open the flap and take out a tray, so that I reach the items and can clean the trays." D-18 makes this false for the user, and it is the first thing a reader of the feature sees. | "I want to open the flap and take out a tray's mat, so that I reach the items and can clean the trays." |
| F5  | gherkin B4 (lowered: IN-06 has a coverage row, so the table is not false), M6; framing M10 | major | IN-06 (`docs/00-framing/scope.md:16`); `docs/01-scenarios/README.md:116`; R-16 (`docs/00-framing/risks.md:32`) | **The new half of IN-06, "wipe the tray in place", has no scenario.** SC-16 tests only the mat. Yet D-18 and the new R-16 now rest the whole hygiene risk on wiping the tray in place and on its finish: a liquid spill runs past the mat's edges (ADR-0032, "Bad"), and the lugs' short legs stand 8 mm inside each side wall, the front ones down to 3 mm above the floor, with their screw heads, so crevices sit exactly where a spill runs. Nothing checks that a user can reach and clean them at the open top place, standing or seated. The coverage table gives no reason either. | Add a manual scenario, for example SC-53 in `use-the-front-and-the-trays.feature`, tagged `@SC-53 @manual`: "Scenario: A tray is wiped clean in place / Given a prototype with an empty tray at the front opening, the flap open and its mat out / And a spill of the liquid set by the manual protocol on the tray floor against a front lug / When the user wipes the tray with a damp cloth, without tools / Then no liquid or residue remains on the floor, the walls, the lugs or the corners / And the user's hand touches no moving part" (or split the last step). Trace it to IN-06 and R-16, add it to the IN-06 coverage row and to the risks line of the overview. Extend R-16's mitigation: "no crevice around the lugs' short legs and screw heads inside the tray that a cloth cannot reach; checked by SC-53". |
| F6  | gherkin B3, M1 | minor | `features/use-the-front-and-the-trays.feature:16-19` (SC-16) | **SC-16 does not say the flap is open, nor that the mat goes back flat.** SC-07 states "the flap open"; SC-16 does not, though the mat must come out through the flap opening. A refitted mat that is rucked, lifted at an edge or not under the front legs can catch the lip or the tray above at the next transfer; "the mechanism runs through a whole cycle afterwards" catches a jam but not a mat that shifted. | Given: "a prototype with an empty tray at the front opening and the flap open". Add: "And the refitted mat lies flat on the tray floor, under the front legs, and stays so through the cycle". |
| F7  | gherkin B3 | minor | `features/use-the-unit-seated.feature:64-69` (SC-49); overview row SC-49 | **SC-49 traces to K-06 but checks none of its 10 s.** Its Then is a yes/no ("does all of it with one hand from the wheelchair"). That was already so before the diff, but refitting a floppy 1 mm mat one-handed from the side is now the hardest step of SC-49, and K-06 is cited for it. ADR-0032's confirmation plans a timed seated trial. | Add "And removing and refitting the mat each take at most the 10 s of K-06", or drop K-06 from SC-49's trace and keep it on SC-16 only. |
| F8  | framing M5 | minor | `docs/00-framing/risks.md` | **No risk covers the mat's own handling.** What may go wrong with R6 is not only food safety (R-33): the mat may not go back flat under the 3 mm front legs in 10 s, one-handed or seated; it may creep or curl in the front-down tilt of a top transfer and catch the lip or items. These can be settled on the mock-up, which ADR-0032's confirmation already plans. | Add R-34: "The mat cannot be refitted flat in the 10 s of K-06, standing or seated with one hand, or it creeps or curls while the tray moves and catches the lip"; Low/Medium; mitigation "timed trial on the mock-up (SC-16, SC-49), mat edges cut square, a mat 1 to 2 mm short of the walls"; Addressed in "Step 2, mock-up". |
| F9  | framing M1 (format); conventions m4 | minor | `docs/00-framing/README.md:58` (K-06); `docs/00-framing/glossary.md:41` (Mat), `:64` (Tray) | **Table cells lose their spacing.** K-06 and Tray end with `…(scope.md#decisions))\| G-03` / `…\| Avoid "bin"`, without the space before the pipe that every other row has. The new Mat row is not padded, while its neighbours (Made part, Maker, Mock-up) are padded to the column widths. Markdown renders it, but the source tables are no longer aligned. The Mat row's place in the alphabet (Maker, Mat, Mock-up) is right. | Add the missing spaces before the pipes, and pad the Mat row to the column widths of its neighbours (or leave it unpadded and accept the mixed style, which the table already has for Closing gap, Phase, Stock sheet). |
| F10 | conventions M5 | minor | `CHANGELOG.md:13` | **The CHANGELOG entry sits under "Added" and lists the changes incompletely.** Accepting ADR-0032 changes an existing capability and criterion; Keep a Changelog files that under "Changed". The entry lists IN-06, K-06, SC-16, SC-49, R-16 and the glossary, but not Q-12 answered, R-33, the ADR-0031 status note or the design pages, nor (after F1 and F2) IN-16, SC-08, SC-09 and the user story. | Move the entry to "### Changed" and complete its list. |
| F11 | framing B4 (lowered: historical wording, no decision depends on it) | minor | `docs/02-design/tray-support.md:32-35`; ADR-0032:70; `docs/00-framing/concept-study.md:98` | **Some text still speaks as if the tray came out, or as if the ADR were proposed.** tray-support.md says in the present tense that IN-06 and K-06 "ask that a user removes a tray without tools", and that SC-16 and SC-49 "test it". ADR-0032, now accepted, keeps a heading "If the maintainer refuses R6:". The concept study's cleaning criterion "Whether trays lift out without tools" links to K-06, which no longer says that. (ADR-0032's Context section may keep the old wording: it records the situation the decision answered.) | tray-support.md: "asked, before D-18, that a user removes a tray … tested it". ADR-0032: rename the heading "Costs of the other options" or "Fallbacks if R6 fails on the mock-up". Concept study: add "(K-06 before [D-18](scope.md#decisions))" to the criterion, or a footnote that the comparison predates D-18. |
| F12 | framing B4, M2 | minor | `docs/00-framing/scope.md:41` (OUT-10) | **OUT-10's reason now reads against the mat.** It excludes unpackaged food "No food-contact certification of materials", while D-18 makes the mat food-contact. The scope does not change, but a reader may think unpackaged food on the mat is now allowed. | Add to OUT-10's reason: "the mat's food-contact declaration ([D-18](#decisions)) serves hygiene; the tray walls and finish have none". |

## Checklist results

### framing

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Five files present and cross-linked; the diff adds no file |
| B2 | pass | IN-06 still serves G-03; K-06 still measures G-03 |
| B3 | pass | K-06 stays measurable (10 s each way, prototype) and adds a yes/no (the tray stays in the unit) |
| B4 | fail | IN-16 contradicts D-18 (F2); OUT-10 reads against the mat (F12); stale wording (F11) |
| B5 | pass | Q-12 answered and closed; it did not block Step 1 |
| B6 | pass | No new factual claim; R-33 keeps S-87 and its caveat |
| B7 | pass | Provisional list untouched and empty |
| M1 | pass with finding | Mat added, alphabetical, notes give synonyms to avoid; table spacing (F9). Pre-existing disorder elsewhere (see notes) |
| M2 | fail | D-18 lacks its Date and Recorded in cells (F3) |
| M3 | pass | D-18 links ADR-0032 |
| M4 | pass | Nothing added beyond G-03 |
| M5 | pass with finding | R-16 and R-33 updated; mat handling risk missing (F8) |
| M6 | pass | Clean remains in scope (IN-06), as the mat |
| M7 | n/a | Concept study not changed (wording note in F11) |
| M8 | n/a | Not touched |
| M9 | pass | K-07 and K-08 unchanged; D-18 leaves tray removal to the repairer with K-08's tools |
| M10 | pass with finding | Spills and cleaning still covered by R-16; its check is missing (F5) |
| M11 | n/a | Not touched |
| m1 | n/a | Vision and users not touched |
| m2 | pass with finding | D-18 sequential, Q-12 kept with its number; links resolve; D-18 row shape (F3) |
| m3 | n/a | Not touched |
| m4 | pass | "Checks run" line present |

### gherkin-scenarios

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass (by hand) | No parser available offline; only titles and step text changed |
| B2 | pass | SC-16 and SC-49 keep their tags; overview titles match the feature titles |
| B3 | pass with finding | SC-16 keeps the 10 s of K-06; SC-49 cites K-06 with a yes/no only (F7) |
| B4 | fail | SC-08 and SC-09 test a tray removal the framing no longer has, and count for IN-06 (F1); IN-16 (F2); "wipe in place" uncovered (F5) |
| B5 | pass | Both changed scenarios are `@manual` and say what is measured |
| M1 | pass | SC-49 keeps both plinth heights |
| M2 | fail | SC-08 and SC-09 list a motion that no longer exists (F1) |
| M3 | pass | "Mat" is now a framing term (D-18, glossary); no Step 2 dimension in the steps |
| M4 | pass | "mat" matches the glossary |
| M5 | fail | User story of `use-the-front-and-the-trays.feature` (F4); `move-safely.feature` traces IN-06 (F1) |
| M6 | pass with finding | R-16's mitigation becomes a check without a scenario (F5) |
| m1 | pass | One behaviour per scenario |
| m2 | pass | |
| m3 | pass | |

### project-conventions

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All English |
| B2 | pass | Only the report is new, in `docs/reviews/` |
| B3 | pass | No generated file |
| B4a | pass | |
| B4b | pass | D-18, ADR-0032 and the design pages cite SC-16, SC-49 |
| B5 | pass | The scope change has its ADR (0032) |
| B6 | pass | |
| M1 | pass | Report named per the caller's request |
| M2 | n/a | No commit yet |
| M3 | pass | Millimetres; no new literal in code |
| M4 | n/a | No skill changed (see notes) |
| M5 | pass with finding | Updated; heading and completeness (F10) |
| M6 | pass | Nothing out of scope (OUT-10 wording, F12) |
| M7 | n/a | |
| M8 | pass | No ID reused; Q-12 kept as answered |
| M9 | n/a | |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | |
| m1 | pass | Every relative link and anchor in the changed files resolves |
| m2 | n/a | |
| m3 | n/a | |
| m4 | pass | `git diff --check` clean |
| m5 | pass | This report |

## Notes outside the checklist

- **The gherkin-scenarios skill still names "tray removal" as a motion.**
  Its reviewer item M2 reads "column step, top and bottom transfers, front,
  tray removal". After D-18 the skill should say "front, mat removal" or drop
  the item, otherwise the next scenario review will ask for the rows F1
  removes. Refine the skill with the maintainer's feedback, as `CLAUDE.md`
  asks.
- **Tray removal by the repairer has no criterion of its own.** D-18 says
  only a repairer removes a tray, with the tools of K-08 (fixed front off,
  lug screws out). K-07 and SC-28 bound the time only when a wear part
  needs it. If a wear part sits behind a tray (the UHMW-PE tape of the top
  lug rail, as the ADR-0031 review noted), the 15 minutes of K-07 include
  taking the tray out; the corrected ADR-0031 and the repair instructions
  should show that.
- **The mat becomes a bought item.** It needs an `H-xx` ID, an alternative
  (two suppliers are listed in S-87) and a price in the bill of materials of
  the next parts slice. Whether it counts as a wear part (glossary, K-07) can
  be stated there; K-06 already covers its handling.
- **Glossary order outside the diff.** "Side strip" comes before "Side
  frame", and "Spike" before "Shelf" and "Sheet part"; this predates the diff.
- **SC-07 with the mat.** ADR-0032 says SC-07 keeps its 3 mm margin with
  items at 124.7 mm; the parts slice confirmation recomputes it, as planned.

## Producer's corrections

Applied on 2026-12-26.

- F1: SC-08's tray-removal rows and SC-09's removal clause dropped; IN-06
  removed from the feature's traces, from SC-08's row and from the IN-06
  coverage row; the ADR-0032 sub-bullet corrected.
- F2: IN-16 names the tray's mat.
- F3: the D-18 row has its four cells.
- F4: the user story of `use-the-front-and-the-trays.feature` names the mat.
- F5: SC-53 (a spill wiped from a tray in place, IN-06, R-16) added; R-16's
  mitigation asks for no crevice out of reach of a cloth, tested by SC-53.
- F6: SC-16 starts with the flap open, and checks that the refitted mat
  lies flat under the front lugs, also after a cycle.
- F7: SC-49 checks the 10 s of K-06 for the mat.
- F8: R-34 (refitting the mat, curling or creeping) added, traced from
  SC-16.
- F9: table spacing of the Mat and K-06 rows.
- F10: the acceptance entry moved under "Changed" and completed; SC-53 and
  R-34 under "Added".
- F11: `tray-support.md` section 1 in the past tense; the ADR heading reads
  "The other options, as they compared"; the concept study's cleaning
  criterion notes D-18.
- F12: OUT-10's reason says that only the mat has a declaration.
- Outside the checklist: the gherkin-scenarios skill's M2 item refined
  (taking out the mat is no motion of the mechanism). The mat's H-xx ID
  comes with the parts slice. A repairer's removal time and the old
  glossary order errors are left for later.
