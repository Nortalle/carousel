# Review: gherkin-scenarios skill (project-conventions)

- Date: 2026-12-26
- Reviewer: subagent, skill `project-conventions`
- Inputs: `.claude/skills/gherkin-scenarios/SKILL.md` (uncommitted), read
  against `.claude/skills/project-conventions/SKILL.md`, `CLAUDE.md`,
  `docs/00-framing/README.md`, `docs/00-framing/scope.md`,
  `docs/00-framing/risks.md`, `docs/00-framing/glossary.md`,
  `docs/decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md`,
  `docs/decisions/README.md`, `docs/01-scenarios/README.md`, `REUSE.toml`,
  `LICENSES/`, `CHANGELOG.md`, `.editorconfig`
- Checks run: `git status` (only `.claude/skills/gherkin-scenarios/` is new);
  folder name against the frontmatter `name`; description length (692
  characters) and its English and French triggers; non-ASCII characters
  (only in the French triggers, lines 12–13); UTF-8, LF, final newline, no CR;
  the one relative link resolved from the skill's folder; every cross
  reference to project-conventions sections and items (sections 3, 6, 8, M8);
  every `K-xx`, `IN-xx` and `OUT-xx` of the framing read against the skill's
  rules; the ADR-0020 phases and the glossary terms used in M2; the framing's
  cabinet range; `REUSE.toml` annotations for `features/**` and `.claude/**`
  and the licence texts in `LICENSES/`. Not run: `reuse lint` and a YAML
  parser (neither is installed outside the devcontainer); the frontmatter was
  checked by reading.
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M5 | major | `CHANGELOG.md:11-41` | The new skill is a process-visible change, and every earlier skill is listed under "Unreleased, Added"; this one is not. | Add "`gherkin-scenarios` skill (producer guide and reviewer checklist) and its reviewer report." under "Added", in the commit that adds the skill. |
| F2  | m1 (cross reference) | minor | `.claude/skills/gherkin-scenarios/SKILL.md:86-87` | "per the `project-conventions` skill (section 8)": section 8 is "Commits and changes". The report format is in "Reviewer report format" (with section 11 "Reviews"; the file name rule is in section 3). | Write "per the `project-conventions` skill (section 3 for the file name, section 11 and "Reviewer report format" for its content)". |
| F3  | fitness (B3 against B5) | minor | `SKILL.md:53-56` | "release checklist" is listed among `@automated` checks, but the framing's method for K-13 is "Review of the release against a checklist" and for K-14 "Observation of the published site": both need a person, so by the skill's own B5 they are `@manual`. A producer following line 55 would tag them wrongly. | Derive the tag from the "Method" column of the success criteria: calculation or check on the model, generated check in CI, check of the generated bill of materials → `@automated`; measurement on a prototype, review or observation by a person → `@manual`. Name K-13 and K-14 as `@manual` unless a CI check is defined for them. |
| F4  | fitness (producer guide against B3) | minor | `SKILL.md:59-60`, `:104-105` | The producer guide requires every Then step to carry the threshold of the `K-xx` it traces to, but many scenarios will trace only to an `IN-xx` with no measurable criterion (IN-04 open and close the front, IN-11 take apart, IN-08 fixed with screws only). B3 allows "a yes/no outcome"; the producer guide does not. | Add to section 3: "or, when the scenario traces only to an `IN-xx`, an observable yes/no outcome (the front is fully open, no glue is listed)". |
| F5  | fitness | minor | `SKILL.md:61-63` | "Thresholds are not copied as bare numbers when the framing marks them as estimates: the scenario quotes the value and names the criterion" reads as a contradiction (not copied, yet quoted). | Rephrase: "Every threshold is written with its unit and the ID of its criterion, for example `at most 20 N (K-03)`, so that a change to an estimated value is found by searching the ID." |
| F6  | fitness | minor | `SKILL.md:69-70`, `:116-118` | "the smallest and largest cabinet of the range": the framing defines the range per parameter (carcass width 400 to 900 mm, depth 460 to 590 mm, height 720 to 800 mm, side panel 16 to 19 mm), not as a list of cabinets, so "smallest" and "largest" are undefined (narrow and deep, or narrow and shallow?). | Write "the reference cabinet and the extreme values of each parameter of the range ([Target cabinet](../../../docs/00-framing/README.md#target-cabinet)), as `Examples:` rows", and use the same wording in M1. |
| F7  | fitness | minor | `SKILL.md:36-37` | "One feature file per capability" does not say that a capability is an `IN-xx`, nor where the criteria tied to no single capability go (K-08, K-09, K-12 and K-15 are checks of the bill of materials; K-02 is a calculation on the model). Producers may invent capabilities or scatter these. | Write "one feature file per in-scope capability `IN-xx` (several closely related `IN-xx` may share one), named after it", and say that bill-of-materials criteria go with IN-07 and model checks with IN-12, or in a feature of their own named in the overview. |
| F8  | fitness | minor | `SKILL.md:79-80` | Section 4 requires only every `K-xx` to be covered, while section 2 (coverage table) and B4 require every `K-xx` and `IN-xx`. | Write "Every `K-xx` and every `IN-xx` is covered by at least one scenario, or the coverage table says why not." |
| F9  | fitness (checklist completeness) | minor | `SKILL.md:81-82`, `:98-133` | Producer rule 4.3 (risks whose mitigation is a check get a scenario citing the risk, for example R-03 handle force, R-13 pinching) has no checklist item, although the reviewer is told to read `risks.md`. | Add a major item: "Every `R-xx` whose mitigation is a check has a scenario that performs it and cites the risk." |
| F10 | M4 (items verifiable yes/no, section 10) | minor | `SKILL.md:133` | m3 "Steps are short, in plain English, in a consistent voice" cannot be answered yes or no ("short" has no measure). | Write "Each step is one sentence in English, in the third person or with a named actor from the overview, and the same actor is named the same way throughout." |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English throughout; French only in the `Triggers:` list. |
| B2 | pass | `.claude/skills/gherkin-scenarios/SKILL.md`; no new top-level folder (`features/` is in the layout and is created at first use). |
| B3 | n/a | No generated file. |
| B4a | n/a | No scenario yet; the skill restates the `@SC-xx` plus `@automated`/`@manual` rule correctly (lines 50–52, B2). |
| B4b | n/a | No model, test or document covering a scenario yet. |
| B5 | pass | Gherkin is covered by ADR-0013 (accepted). The suggested parsers are for the reviewer, not a CI tool; see the notes. |
| B6 | pass | No secret or personal data. |
| M1 | pass | Folder name equals the frontmatter `name`; the report name `01-gherkin-scenarios.md` in the skill follows section 3. |
| M2 | n/a | Uncommitted. |
| M3 | pass | No unit in the skill other than through the framing's values. |
| M4 | pass with F10 | Description says what and when, with triggers in English and French; producer guide; numbered checklist grouped by severity; not a model skill. One item is not verifiable yes/no (F10). |
| M5 | fail | F1. |
| M6 | pass | The skill forbids scenarios for `OUT-xx` items (section 4, B4). |
| M7 | n/a | No third-party material. |
| M8 | pass | The skill cites project-conventions M8 and forbids reusing or renumbering IDs. |
| M9 | n/a | No bill of materials yet. |
| M10 | n/a | No traceability matrix yet (`docs/03-testing/` is Step 3). |
| M11 | n/a | No spike or slice branch involved. |
| m1 | pass | The link to ADR-0020 (`../../../docs/decisions/0020-...md`) resolves. The section cross reference of line 87 is wrong (F2). |
| m2 | n/a | `docs/01-scenarios/README.md` is unchanged and already says what the folder will contain. |
| m3 | n/a | No photo. |
| m4 | pass | UTF-8, LF, final newline. |
| m5 | n/a | The skill is not a report; its section 5 is checked in F2. |

## Notes outside the checklist

- **CLAUDE.md, Skills and Step 1.** `gherkin-scenarios` is in the planned
  skills list; it is created just before its first use (Step 1, after the
  framing, the spike and ADR-0020 are accepted); it has a producer guide and
  a reviewer checklist; its description has what, when and triggers. Its tag
  rule matches Step 1 ("automated (geometric or generated check) or manual
  (protocol on a built prototype)"). Pass.
- **Fit for ADR-0020.** The skill allows the ADR-0020 mechanism and its
  glossary vocabulary while forbidding Step 2 choices (M3), which matches the
  ADR leaving the drive to a Step 2 ADR. M2's motions ("column step, top and
  bottom transfers, front, tray removal") match the glossary terms Phase,
  Transfer and Front. The worst cases (uneven loads, farthest starting
  position) match the ADR's consequences (mock-up "with uneven loads") and
  K-01 ("from any starting position"). Scenarios should name "the handle"
  (glossary) rather than a crank, since the drive is open; M3 already covers
  this.
- **REUSE.** `features/**` is covered by `REUSE.toml` (third annotation,
  CC-BY-SA-4.0, as section 9 requires for scenarios), and
  `LICENSES/CC-BY-SA-4.0.txt` exists; `.claude/**` covers the skill itself.
  The conditional "a REUSE-compliant header if `REUSE.toml` does not cover it"
  (line 38) therefore never applies today; it could say plainly that no
  header is needed because `REUSE.toml` covers `features/**`.
- **ADR-0013.** The skill could cite ADR-0013 (Gherkin) beside ADR-0020. If a
  Gherkin parser or linter becomes a CI check, that tool choice needs its own
  ADR (project-conventions section 7); the skill only suggests one for the
  reviewer, which needs none.
- **Name of this report.** It was written to the path requested,
  `01-project-conventions-skill.md`. Section 3 asks the suffix to name the
  part reviewed; following the earlier
  `00-project-conventions-feasibility-spike-skill.md`,
  `01-project-conventions-gherkin-scenarios-skill.md` would be more precise.
