---
name: gherkin-scenarios
description: >-
  Writes and reviews the Step 1 scenarios of Carousel: Gherkin feature files
  in features/, each scenario with a stable SC-xx ID tagged @automated or
  @manual, and the overview in docs/01-scenarios/README.md that traces each
  scenario to the framing's success criteria and capabilities. Contains a
  producer guide and a reviewer checklist. Use it when starting Step 1, when a
  scenario is added, changed or removed, when a success criterion or the
  scope changes, and to review scenarios. Triggers: "scenarios", "Gherkin",
  "feature file", "SC-", "Step 1", "acceptance criteria", "review the
  scenarios", "scénarios", "fichier feature", "critères d'acceptation",
  "étape 1", "relis les scénarios".
---

# Gherkin scenarios

File locations, the `SC-xx` IDs and their tags come from the
`project-conventions` skill (sections 3 and 6). This skill covers what the
scenarios say and how they trace to the framing.

## Producer guide

### 1. Purpose

Scenarios turn the framing's success criteria (`K-xx`) and in-scope
capabilities (`IN-xx`) into observable behaviour, written so that a test, a
generated check or a step of the manual protocol can decide pass or fail.
They describe what the unit does for a user or a maker, not how it is built:
no part names, materials or dimensions that Step 2 has not chosen yet. The
mechanism chosen in the framing ([ADR-0020](../../../docs/decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md))
and its vocabulary in the glossary may be used. Gherkin itself is decided by
[ADR-0013](../../../docs/decisions/0013-write-scenarios-in-gherkin.md); a Gherkin parser or linter added as a CI check needs its
own ADR.

### 2. Files

- One feature file per in-scope capability (`IN-xx`), or per group of
  related ones: `features/<capability>.feature`, in kebab-case
  (`bring-a-tray-to-the-front.feature`). Criteria tied to no single
  capability go with the closest one: bill-of-materials criteria with IN-07,
  model checks with IN-12; the overview names the file of each.
- `REUSE.toml` covers `features/**` (CC-BY-SA-4.0), so no licence header is
  needed. Each file opens with `Feature:` with a short user story ("As a ..., I want ..., so
  that ...") and a line `Traces to: IN-xx, K-xx`.
- `docs/01-scenarios/README.md` holds: the actors, the list of feature files,
  and one table of every scenario: ID, title, feature file, `@automated` or
  `@manual`, the `K-xx` and `IN-xx` it covers, and how it is checked (CI check
  on the model, generated document check, or manual protocol on a prototype).
  It also holds a coverage table: every `K-xx` and `IN-xx` of the framing with
  the scenarios that cover it, or the reason none does.

### 3. Writing a scenario

- Tags on the line above `Scenario:`: `@SC-xx` and exactly one of
  `@automated` or `@manual`. Number scenarios in order across all files; IDs
  are never reused or renumbered (project-conventions M8).
- The tag follows the framing's "How it is checked" column: `@automated`
  when it is decidable in CI on the model, the generated files or the
  documents (geometry, collision at N positions, fit, nesting, bill of
  materials content); a criterion checked by review or observation (K-13,
  K-14) is `@manual` unless the scenario defines the CI check that decides it. `@manual`: needs a built prototype
  or a person (force, time by hand, jamming, repair).
- Given / When / Then, in the third person or with a named actor ("the
  user", "the maker", "the CI"). One behaviour per scenario. Then steps are
  observable: a threshold from the `K-xx` it traces to, or, for a scenario
  that traces only to an `IN-xx`, a yes/no outcome; never a vaguer word
  ("easily", "quickly").
- Every threshold is written with its unit and its criterion ID, for example
  "at most the 20 N of K-03", so that a changed criterion is found by its ID.
- `Scenario Outline` with `Examples:` when the same behaviour is checked over
  several values (each cabinet of the range, each tray, each starting
  position). Every row is part of the same `SC-xx`.
- `Background:` only for givens shared by every scenario of the file.
- Worst cases explicit: the load case (every tray at the design load, or
  uneven loads), the starting position farthest from the goal, and, where a
  criterion depends on size, the reference cabinet plus the smallest cabinet
  (every range parameter at its minimum) and the largest (every one at its
  maximum), as `Examples:` rows; the overview defines them.
- Safety scenarios (gaps, pinch points, drift) are written for every motion
  of the mechanism, not only the main one.

### 4. Scope

- Every scenario traces to at least one `K-xx` or `IN-xx`. Nothing outside the
  framing's scope (`OUT-xx`) gets a scenario; a needed behaviour that the
  framing lacks is raised as a question to the maintainer, not written.
- Every `K-xx` and every `IN-xx` is covered by at least one scenario, or the
  coverage table says why not.
- Risks (`R-xx`) whose mitigation is a check get the scenario that performs
  the check, citing the risk.

### 5. Review report

The reviewer writes `docs/reviews/01-gherkin-scenarios.md` per the
`project-conventions` skill: file name per section 3, content per section 11
and its "Reviewer report format".

## Reviewer checklist

Read the feature files, `docs/01-scenarios/README.md`, the framing
(`docs/00-framing/README.md`, `scope.md`, `risks.md`, `glossary.md`) and
ADR-0020. If a Gherkin parser is available (for example
`npx @cucumber/gherkin` or the Python `gherkin-official` package in a
container), parse every feature file and report the result. Answer each item
pass, fail or n/a.

### Blocking

1. B1 Every feature file parses as Gherkin.
2. B2 Every scenario has a unique `@SC-xx` tag and exactly one of
   `@automated` or `@manual`, and the overview table lists the same IDs with
   the same tags.
3. B3 Every Then step has an observable result with a threshold taken from
   the `K-xx` it cites, with its unit, or a yes/no outcome; no vague words.
4. B4 Every `K-xx` and `IN-xx` of the framing is covered by a scenario, or
   the coverage table gives a reason; no scenario covers an `OUT-xx` item or
   behaviour outside the framing.
5. B5 Each `@automated` scenario can be decided in CI from the model, the
   generated files or the documents; each `@manual` one says what is measured
   on a prototype.

### Major

6. M1 Worst cases are present: every tray at the design load and uneven
   loads where the criterion depends on load; farthest starting position;
   the reference, smallest and largest cabinets, as the overview defines
   them, where the criterion depends on size.
7. M2 Safety scenarios cover every motion of the chosen mechanism (column
   step, top and bottom transfers, front; the trays stay in the unit since
   D-18, so taking out the mat is no motion of the mechanism).
8. M3 Scenarios describe behaviour, not design: no part, material or
   dimension that Step 2 has not chosen, apart from framing values and the
   ADR-0020 mechanism.
9. M4 Terms match the glossary; a new term is added to the glossary.
10. M5 Each feature has a user story and a `Traces to:` line, and the
    overview traces each scenario to its `K-xx` and `IN-xx`.
11. M6 Every `R-xx` whose mitigation is a check has a scenario that performs
    it and cites the risk.

### Minor

12. m1 One behaviour per scenario; Scenario Outlines used for repeated
    values.
13. m2 Names, files and tags follow the project-conventions skill.
14. m3 Each step is one sentence in English, in the third person or with an
    actor named in the overview, and each actor is named the same way
    throughout.
