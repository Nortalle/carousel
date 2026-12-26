# Review: Step 1 scenarios, accessibility addition (gherkin-scenarios)

- Date: 2026-12-26
- Reviewer: subagent, skill `gherkin-scenarios`
- Inputs: the uncommitted `features/use-the-unit-seated.feature` (SC-45 to
  SC-49) and the uncommitted changes to `docs/01-scenarios/README.md`; for
  context, the uncommitted framing changes in `docs/00-framing/README.md`
  (G-09, K-16 to K-19, Seated user), `scope.md` (IN-16, OUT-15, AS-06,
  AS-07), `risks.md` (R-25, R-26, S-60 to S-63) and `glossary.md` (Seated
  user); decision D-12 in `scope.md`; the other feature files, for the
  totals.
- Checks run: every feature file parsed with `@cucumber/gherkin` (latest
  from npm) in `node:22-alpine` (10 parsed, 0 failed; the new file has 5
  scenarios, SC-45 to SC-49, with 2 and 2 `Examples:` rows in SC-45 and
  SC-47); the `@SC-xx` and kind tags of all feature files compared with the
  overview table by script (identical; 49 scenarios, 29 `@automated` and 20
  `@manual`, as the overview states); coverage rows K-16 to K-19 and IN-16
  and the risks line checked against the framing by hand; trailing
  whitespace, CRLF, non-ASCII characters and final newline checked on the
  new feature file and the overview (none found, final newline present).
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1 | M1 | major | `features/use-the-unit-seated.feature:9-17` (SC-45), `:20-22` (SC-46); `docs/01-scenarios/README.md:81` | SC-45 and SC-46 check the reference cabinet only, but K-16 depends on the cabinet height (720 to 800 mm in the range) and K-19 on the tray depth, which follows the cabinet depth (460 to 590 mm). Neither scenario is in the overview's list of size-dependent scenarios run by SC-26, and the overview gives no reason for keeping them on the reference cabinet (K-16 and K-19 are not defined on it, unlike K-02). | Add a `cabinet` column to SC-45's `Examples:` (reference, smallest and largest, each with plinth 100 and 150 mm, or at least smallest with 100 mm for the lower bound and largest with 150 mm for the upper bound), and make SC-46 an outline over the three cabinets; or add SC-45 and SC-46 to the size-dependent list on line 81. |
| F2 | M1 | major | `features/use-the-unit-seated.feature:24-33` (SC-47), `:35-39` (SC-48) | Worst cases missing. SC-47 operates the handle with a closed fist without saying the load, although operating the handle depends on the force (K-03, R-24), and without "in each direction", which D-12 and the overview's open points require for the load scenarios. SC-48 measures the front force with no load, although the drawer-type front may carry the tray at the front opening (Q-03, SC-15). | SC-47: run the handle row with every tray at the design load and with the uneven load of SC-05, in each direction. SC-48: add "with the tray at the front opening at the design load" (or an `Examples:` row for it, until Q-03 settles whether the front carries a tray). |
| F3 | B4 | major (lowered from blocking: IN-16 has coverage rows, so the coverage table is not false) | `features/use-the-unit-seated.feature:45-46` (SC-49); overview row IN-16 | IN-16 reads "bring a tray to the front, open the front, load and unload the tray"; SC-49 only puts an item in, so unloading by a seated user has no scenario. | Extend SC-49's When to "... puts an item at the back of that tray and takes it out again", or add the unloading to the title and the Then step. |
| F4 | B5 | minor | `features/use-the-unit-seated.feature:27` (SC-47) | K-17 is checked by "Test with users on a prototype" and R-26's mitigation is "test with users on the prototype", but SC-47 has only a tester performing the closed-fist test. The closed-fist test is valid (K-17 cites it), but the users the framing asks for do not appear. | Add an operator column to SC-47's `Examples:` (a tester with a closed fist; a seated user), or state in the overview's open points that Step 3 runs SC-47 with seated users as well as the tester. |
| F5 | B3 | minor | `features/use-the-unit-seated.feature:12` (SC-45) | "the handle lies between the 380 and 1200 mm" does not say which point of the handle is measured; a crank grip moves through a circle, so the automated check could test its rest position and miss the top or bottom of its path. | Write "every point of the handle's path through a whole cycle lies between the 380 and 1200 mm above the floor of K-16". |
| F6 | m1, m3 | minor | `features/use-the-unit-seated.feature:27-33` (SC-47) | The `<part>` values carry the motion too ("handle, through a whole cycle"), so the expanded steps read "When a tester operates the handle, through a whole cycle with one closed fist ..." and "Then the handle, through a whole cycle completes its motion", which are not well-formed sentences. | Split the column into `<part>` and `<motion>` (handle / through a whole cycle; front / opening and closing) and write "When a tester operates the `<part>` `<motion>` with one closed fist, ..." and "Then the `<part>` completes its motion, as K-17 requires". |
| F7 | M1 | minor | `features/use-the-unit-seated.feature:43-45` (SC-49) | The Given "on a plinth of 100 to 150 mm" is a range, so a manual run cannot tell which height to set; and "a chosen tray" is not the farthest starting position. | Make SC-49 an outline over plinth 100 and 150 mm (or name the worst case), and write "brings the tray farthest from the front opening to the front opening". |
| F8 | M4 | minor | `docs/00-framing/glossary.md:48`; `features/use-the-unit-seated.feature:2`, `:10`, `:43` | The glossary's "Seated user" ("a user in a wheelchair, who approaches the cabinet from the side") leaves out limited hand function, which the framing's Users table, the overview's actor and the feature's user story include. "Plinth", used in SC-45 and SC-49 and in AS-07, is not in the glossary. | Align the glossary definition with the Users table ("a user in a wheelchair or with limited hand function, who approaches the cabinet from the side"), and add "Plinth" (the base under the carcass that sets the carcass bottom height, AS-07); both are framing changes for the producer to make with the framing skill. |
| F9 | B5 | minor | `docs/01-scenarios/README.md` "Open points" | The open points do not say that the plinth height of SC-45 must become a check parameter in Step 2 (it is an assumption, AS-07, not a cabinet parameter), nor that SC-46 is expected to fail on the current concept until R-25 is resolved (R-25 estimates about 265 mm against the 255 mm of K-19), nor which protocol values SC-49 leaves to Step 3 (the item's mass). | Add one open point: "Step 2 adds the carcass bottom height (AS-07) as a check parameter for SC-45 and resolves R-25, which SC-46 checks; Step 3 sets the item of SC-49." |

## Checklist results

### gherkin-scenarios (scope: SC-45 to SC-49 and the overview changes)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | The new file parses; all 10 feature files parse. |
| B2 | pass | SC-45 to SC-49 unique, one kind tag each; overview identical (script); totals 49, 29 automated, 20 manual, correct. |
| B3 | pass (minor note) | Thresholds with unit and ID (380 and 1200 mm of K-16, 255 mm of K-19, 22.2 N of K-18) or yes/no outcomes; F5. |
| B4 | fail (lowered to major) | F3. K-16 to K-19 and IN-16 have coverage rows; no scenario covers OUT-15. |
| B5 | pass (minor notes) | SC-45 and SC-46 are decidable on the model once the plinth height is a parameter (F9); each `@manual` scenario says what is observed or measured; F4. |
| M1 | fail | F1, F2, F7. Both plinth heights of AS-07 are in SC-45. |
| M2 | n/a | The addition introduces no new motion; the existing safety scenarios cover the mechanism's motions. |
| M3 | pass | Only framing terms and values (handle, front, front opening, carcass, AS-07 plinth heights). |
| M4 | fail (lowered to minor) | F8. |
| M5 | pass | User story and `Traces to:` line present and consistent with the overview rows (IN-16, K-16 to K-19, R-25, R-26). |
| M6 | pass | R-25 checked by SC-46, R-26 by SC-47, both cited in the overview's risks line and the `Traces to:` line. |
| m1 | fail (minor) | F6. One behaviour per scenario; outlines used for the plinth heights and the parts. |
| m2 | pass | Kebab-case file name for IN-16; tags per project-conventions section 6. |
| m3 | fail (minor) | F6 (expanded steps). Actors "tester" and "seated user" are named in the overview and used consistently. |
