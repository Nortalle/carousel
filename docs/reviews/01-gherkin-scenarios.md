# Review: Step 1 scenarios (gherkin-scenarios)

- Date: 2026-12-26
- Reviewer: subagent, skill `gherkin-scenarios` (with the applicable items
  of `project-conventions`)
- Inputs: the nine feature files in `features/` and
  `docs/01-scenarios/README.md` (uncommitted working tree); the framing
  `docs/00-framing/README.md`, `scope.md`, `risks.md`, `glossary.md`, and
  `spike.md` (B3 section, to check the empty places and the reverse running);
  ADR-0020; `REUSE.toml`, `.editorconfig`, `CHANGELOG.md`.
- Checks run: every feature file parsed with `@cucumber/gherkin` 30 in
  `node:22-alpine` (9 parsed, 0 failed; 35 scenarios, 35 unique `@SC-xx`
  tags SC-01 to SC-35, each with exactly one of `@automated` or `@manual`);
  feature tags compared with the overview table by script (identical, 20
  automated and 15 manual, as the overview states); `reuse lint` with
  `fsfe/reuse:6.3.0` (compliant, 109/109 files); every relative link and
  anchor of the overview resolved by script (all resolve); trailing
  whitespace, final newline, CRLF and non-ASCII characters checked on the
  ten files (none found).
- Verdict: changes required

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1 | B3 | blocking | `features/bring-a-tray-to-the-front.feature:13`; overview row SC-01 | SC-01 traces to K-01, but its Then threshold "within 3 cycles" is not K-01's (10 s) and carries no source ID. The value is right (k − 1 = 3 cycles for 4 places, ADR-0020 and spike T-19), but as written the automated scenario reads as deciding K-01, which only SC-03 can. | Write "within the k − 1 = 3 cycles of ADR-0020" and trace SC-01 to IN-02 (and ADR-0020) only, leaving K-01 to SC-03; update the overview row and the K-01 coverage line. |
| F2 | B5 | major (lowered from blocking: the clause is K-05's own wording, and R-13 leaves reach distances to Step 2) | `features/move-safely.feature:12` | SC-08 is `@automated`, but "or lies where a finger cannot reach" cannot be decided in CI until a reach zone is defined; the overview's open points defer only the sampling of positions. | Add to the open points that Step 2 defines the unreachable zone (reach distances, R-13) as parameters, and write the step as "or lies outside the finger reach zone set in the parameters". |
| F3 | B4 | major (lowered from blocking: each ID is covered at ID level, so the coverage table is not false) | `docs/01-scenarios/README.md` coverage rows IN-12, IN-07, K-05, K-04 | Parts of covered items have no scenario: IN-12 "parameter asserts" (no scenario checks that a value outside the range is refused); IN-07 "print files" (SC-17 checks cut files only, SC-30 checks STL meshes but not one per printed part); K-05 "then on the prototype" (no `@manual` gap check); K-04 "Calculation" (only the prototype load test SC-12). | Add an `@automated` outline "A parameter outside the range stops the build" (e.g. width 399 and 901 mm, side panel 15 and 20 mm); add "each printed part has exactly one print file" to SC-17 or SC-30; add a `@manual` scenario checking every reachable closing gap of the prototype with a 25 mm gauge (K-05); either add an automated K-04 calculation scenario or say in the coverage note why the calculation is left to Step 2. |
| F4 | M1 | major | `features/move-safely.feature:14-21`, `:35-39` | Worst cases missing: SC-08 checks the smallest and largest cabinets for the column step only, although the transfer and front gaps also depend on width, depth and height; SC-10 (jamming) runs only with every tray loaded, while R-01 says "loaded or not" and R-24 makes uneven loads the hard case. | SC-08: one row per motion for each of the three cabinets. SC-10: make it an outline over every tray at the design load, the design load on one column only (each column), and every tray empty. |
| F5 | M2 | major | `features/move-safely.feature:14-21`, `:24-33` | SC-08 covers column step, top and bottom transfers and the front, but not tray removal and refitting, nor the handle's own motion near the front and carcass edges; SC-09 runs "every motion of a whole cycle", which leaves out the front and tray removal, where a front carried on runners (Q-03) can meet a tray. | Add "removal and refitting of a tray" and "turning of the handle" rows to SC-08, and a front opening and closing row (and tray removal) to SC-09. |
| F6 | M3 | major | `features/bring-a-tray-to-the-front.feature:25-29` (SC-02), `:47` (SC-05), `move-safely.feature:38` (SC-10), `store-items.feature:23` (SC-13) | Four scenarios require the drive to run backwards. The framing reports it only from the spike's state model ("turning back runs it backwards"); the drive is left to a Step 2 ADR (ADR-0020, Q-09), and R-24's mitigation (a brake) could be one-way. The scenarios fix a design choice. | Ask the maintainer whether reverse running is required. If not, rewrite SC-02 as "turning the drive backwards either reverses the cycle or is blocked, without jamming", and make "in each direction" in SC-05, SC-10 and SC-13 "in each direction the drive allows". |
| F7 | M6 | major | `features/check-and-publish.feature:25-28`; overview risks line; no scenario for R-15 and R-19 | R-11's check (compare bounding boxes before and after the GLB conversion) is not performed by SC-33, which the overview cites for it; R-15 ("test on the prototype" that the carcass carries the load) and R-19 (`reuse lint` in CI) have checks as mitigation and no scenario. | Add an `@automated` scenario "The 3D view model keeps the model's bounding box" citing R-11; a `@manual` scenario that loads every tray to the design load in an installed prototype and checks that no screw pulls out of the carcass sides and the bottom does not sag (R-15, IN-08); an `@automated` scenario "Every file declares its licence" (`reuse lint` passes, R-19, IN-15). |
| F8 | M4, m3 | minor (lowered from major: no decision depends on the wording) | user stories of `check-and-publish.feature:2`, `repair-and-take-apart.feature:2`; steps using "the drive"; `store-items.feature:11`; overview Actors | "Contributor" and "owner" are neither actors of the overview nor glossary terms; the framing's Repairer is not an actor and the repair scenarios use "a maker"; "drive" (the noun used in most mechanism steps) is not in the glossary; SC-11's "up to the height that passes every closing gap" departs from the glossary's "usable volume" ("up to the height items can have on each level"). | Use Maker (or add Repairer as an actor and use it in SC-28) instead of "owner" and "contributor"; propose "Drive" for the glossary (the producer cannot add it inside this deliverable's scope without the framing skill, so raise it); reword SC-11 with the glossary definition of usable volume. |
| F9 | M5 | minor (lowered from major: the overview table, which is the trace, is right) | `Traces to:` lines of `bring-a-tray-to-the-front.feature:6`, `build-the-unit.feature:6`, `repair-and-take-apart.feature:6`, `use-the-front-and-the-trays.feature:6`; overview rows SC-17, SC-35 | Feature `Traces to:` lines name IDs that none of their scenarios trace to in the overview: IN-01 (bring-a-tray), IN-12 (build-the-unit), K-08 and K-09 (repair-and-take-apart), R-16 (use-the-front-and-the-trays). SC-17 checks "one cut file per sheet part", an IN-12 item, but is not traced to IN-12. SC-35 is "Checked by: Manual protocol on a prototype", but it is a review of the release against a checklist. | Align each `Traces to:` line with the overview (or trace the scenarios to those IDs); add IN-12 to SC-17; write "Review of the release against the checklist" for SC-35. |
| F10 | M1 | minor | `features/adapt-to-a-cabinet.feature:13`; `store-items.feature:10`; `adapt-to-a-cabinet.feature:24` | SC-26 says "every automated scenario passes for this cabinet", but SC-11 and SC-27 are fixed to the reference cabinet (K-02 is defined on it), so it is unclear which automated scenarios run for the smallest and largest cabinets (for example SC-18's 2 stock sheets or SC-22's 300 EUR for a 900 mm cabinet). | List in the overview, under Cabinets, which automated scenarios run for each cabinet of the range and which stay on the reference cabinet. |
| F11 | B5 | minor | `features/move-safely.feature:38` (20 cycles), `store-items.feature:17` (1 hour), `store-items.feature:29` (pull and bump "by hand") | Test parameters with no source or no value: 20 cycles, 1 hour, and an unspecified pull and bump force. None comes from the framing, so a protocol run cannot be reproduced or challenged by ID. | Either cite their source (e.g. a test idea borrowed from EN 14749 or EN 15338, OUT-09) or list them in the open points as protocol parameters that the test strategy (Step 3) sets. |
| F12 | m1 | minor | `features/bring-a-tray-to-the-front.feature:13-14`; `build-the-unit.feature:11-12` | SC-01 checks two behaviours (the tray reaches the front top place; the empty places return after each cycle), and SC-17 two (one cut file per sheet part; every made part fits a reference machine, which also covers printed parts). | Split each into two scenarios with new IDs, or keep them and say in the overview why they belong together. |
| F13 | M5 (project-conventions) | major | `CHANGELOG.md` | The Step 1 scenarios are a process-visible change, and "Unreleased" does not mention them. | Add "Step 1 scenarios: feature files and overview, with their reviewer report" under "Added". |

## Checklist results

### gherkin-scenarios

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 9 of 9 files parse with `@cucumber/gherkin` 30. |
| B2 | pass | 35 unique tags SC-01 to SC-35, one kind tag each; overview identical (checked by script). |
| B3 | fail | F1 (blocking). Every other Then step has a K-xx threshold with unit and ID, or a yes/no outcome. |
| B4 | fail (lowered to major) | F3. Every K-xx and IN-xx has a coverage row; no scenario covers an OUT-xx item. |
| B5 | fail (lowered to major) | F2, F11. Other `@automated` scenarios are decidable from the model, generated files or documents; each `@manual` one names what is measured. |
| M1 | fail | F4, F10. Farthest start (SC-01, SC-03), all loaded and uneven loads (SC-04, SC-05, SC-06) and the three cabinets (SC-08, SC-09, SC-26) are present. |
| M2 | fail | F5. |
| M3 | fail | F6. No part, material or dimension beyond the framing and ADR-0020 otherwise. |
| M4 | fail (lowered to minor) | F8. |
| M5 | fail (lowered to minor) | F9. Every feature has a user story and a `Traces to:` line; the overview traces every scenario. |
| M6 | fail | F7. R-01, R-03, R-12, R-13, R-14, R-24 are performed by the scenarios cited. |
| m1 | fail | F12. Scenario Outlines are used for repeated values. |
| m2 | pass | Kebab-case feature names per capability; tags per project-conventions section 6. |
| m3 | pass | One English sentence a step, third person or a named actor (the actor naming issue is in F8). |

### project-conventions (items that apply)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All English. |
| B2 | pass | `features/` and `docs/01-scenarios/` as the layout prescribes. |
| B3 | pass | No generated file. |
| B4a | pass | See gherkin-scenarios B2. |
| B4b | pass | The overview cites every SC-xx. |
| B5 | pass | No new choice: Gherkin is ADR-0013; no parser added to CI. |
| B6 | pass | Nothing secret or personal. |
| M1 | pass | Names follow section 3. |
| M2 | n/a | Uncommitted. |
| M3 | pass | Millimetres and newtons; time in s and minutes, cost in EUR as the framing gives them. |
| M4 | n/a | No skill changed. |
| M5 | fail | F13. |
| M6 | pass | Nothing out of scope. |
| M7 | n/a | No third-party material. |
| M8 | pass | New IDs, none reused. |
| M9 | n/a | No bill of materials yet. |
| M10 | n/a | The traceability matrix does not exist yet (`docs/03-testing/` holds a placeholder). |
| M11 | n/a | No branch merged. |
| m1 | pass | Every relative link and anchor resolves. |
| m2 | n/a | The placeholder README was replaced. |
| m3 | n/a | No photo. |
| m4 | pass | UTF-8, LF, final newline, no trailing whitespace. |
| m5 | pass | This report. |

`reuse lint` (fsfe/reuse 6.3.0): compliant, 109/109 files; `features/**` is
covered by `REUSE.toml` (CC-BY-SA-4.0).

## Notes outside the checklist

- The empty places of SC-01 ("front bottom and back top") match the fixed
  cycle of the spike (front column down, back column up, then both
  transfers); checked against `spike.md`, B3 section.
- The SC-xx numbers follow a logical order (IN-02 first) rather than the
  alphabetical order of the files, so SC-26 and SC-27 open the first file.
  The producer guide's "in order across all files" can be read either way;
  the overview could state the order used.
- SC-15's "the closed front lines up with the carcass" and SC-29's "wood,
  metal and plastic parts end up in separate piles" are yes/no outcomes but
  weak ones: the second is true whenever the maker sorts the parts. Suggested:
  "the closed front covers the whole opening" and "no part joins two
  materials that cannot be separated with the tools of the instructions"
  (IN-11).
- SC-18 writes "2400 x 1200 mm" where the framing writes "2400 × 1200 mm";
  the 2400 × 1200 mm nesting area is a K-11 value and could carry the ID.
