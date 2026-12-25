# Review: framing and architecture-and-adr skills (project-conventions)

- Date: 2026-12-25
- Reviewer: subagent, skill `project-conventions`
- Inputs: `.claude/skills/framing/SKILL.md`,
  `.claude/skills/architecture-and-adr/SKILL.md` (untracked); read for
  consistency: `CLAUDE.md`, `.claude/skills/project-conventions/SKILL.md`,
  `docs/decisions/README.md`, `docs/decisions/adr-template.md`,
  `docs/00-framing/README.md`, `docs/reviews/README.md`, `CHANGELOG.md`,
  `.editorconfig`
- Verdict: approved with corrections

Checks run (read-only): both files are UTF-8 with LF and a final newline, no
tab or trailing whitespace; the only non-ASCII text is the French trigger
phrases (`framing/SKILL.md:12-13`, `architecture-and-adr/SKILL.md:11-12`);
neither file contains a Markdown link. No new commit exists, so M2 is n/a.

Prefixes: `F-` framing skill, `A-` ADR skill, `G-` both (the change as a
whole).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| G-1 | M5 | major | `CHANGELOG.md:10-17` | Two new project skills are a process-visible change (section 8), and the `project-conventions` skill already has its own changelog line, but `CHANGELOG.md` is not updated. | Add under "Unreleased / Added": "`framing` and `architecture-and-adr` skills (producer guide and reviewer checklist) and their reviewer report." |
| F-1 | M4 (section 10) | major | `framing/SKILL.md:24-138` | Nothing tells the producer to carry over what `docs/00-framing/README.md` already records: "Inputs gathered before the framing" (cabinet default 600 mm, typical inner 564 × ~520 × ~700 mm, drawer-type front, no plinth, sink trap or pipes) and "Open questions noted before the framing" (what a version number means for a hardware design). The framing could silently drop them, and no checklist item would notice. | Producer guide: "Every input and open question listed in `docs/00-framing/README.md` before the framing becomes a constraint, decision, assumption, scope item or `Q-xx`, and the placeholder text is replaced." Add a major item checking it. |
| F-2 | M4 (section 10) | major | `framing/SKILL.md:16-41`, `140-194` | `CLAUDE.md` ("Order of work", Step 0) puts the first ADRs in Step 0: documentation and scripts licences, and every choice listed as provisional in `docs/decisions/README.md`. The framing skill never mentions them, nor whether the framing can be frozen while provisional choices remain. Project-conventions section 7 allows provisional entries only "until the end of Step 0", but no checklist item of either skill verifies the list is empty when Step 0 ends. | Add a "Decisions and ADRs" section: the framing lists the Step 0 ADRs (licences of documentation and scripts, one per provisional choice), they are written with the `architecture-and-adr` skill, and Step 0 is frozen only when the provisional list is empty. Add a blocking item: "No choice remains in the provisional list of `docs/decisions/README.md`, and the documentation and scripts licences have an ADR." |
| F-3 | M4 (section 10) | major | `framing/SKILL.md:58-62`, `75-78` | "A constraint is not up for debate in later steps; a choice is, and goes into an ADR" clashes with `CLAUDE.md` ("Every tool or material choice is a proposal recorded in an ADR and may be challenged") and with project-conventions section 7 (maintainer decisions still get an `accepted` ADR). The example constraints (OpenSCAD, CERN-OHL-S-2.0, devcontainer, GitHub Pages) are exactly such choices. Likewise, a `D-xx` may be "recorded" in a scope item or constraint when section 7 requires an ADR. | Say: a constraint that is a tool, material, licence or hosting choice links its `accepted` ADR; it can be challenged only by a superseding ADR with the maintainer's go. A `D-xx` that section 7 covers is recorded in an ADR. Extend M3 to check that link. |
| F-4 | M4 (section 10) | major | `framing/SKILL.md:43-65`, `133-135`, `175` | The maintainer's "strong focus on repairability" and the whole "Proposed, to confirm" list of `CLAUDE.md` (repairability rules, references, automated checks, manual protocol, site, licences) are checked only against the risk register (line 133, M5). Most of them are not risks: they are goals, constraints, scope items or open questions. No rule requires a repairability goal or success criterion. | Producer guide: "At least one goal and one success criterion cover repairability. Each item of `CLAUDE.md` 'Proposed, to confirm' is placed as a goal, constraint, `D-xx`, `IN-`, `OUT-`, `Q-xx` or risk." Add a major item checking both. Keep the spike-topic check on the risk register. |
| F-5 | M4 (section 10) | major | `framing/SKILL.md:136-138`, `173-175` | The safety and hygiene rule (pinching between moving trays, a tray falling, load on the cabinet, spills, cleaning) has no checklist item. For a hand-driven mechanism moving trays in a kitchen, this is the gap most likely to matter. | Add to M5, or as a new major item: "The register has safety risks (pinching, falling tray, load on the carcass) and hygiene risks (spills, cleaning) for every in-scope mechanism, or the framing says why none apply." |
| F-6 | outside checklist (project fit) | major | `framing/SKILL.md:58-65` | The framing does not have to describe the fabrication envelope that the design will depend on: the reference fablab machines (CNC router, laser cutter, 3D printer) with their working area, the stock sheet size and the board thickness range, nor a target cost or the maximum load per tray and in total. The concept study then uses "fabrication difficulty" and "cost" (line 97) with no reference to compare against. | In section 2, next to the target cabinet, require "the reference fablab": machine types and working area in millimetres, stock sheet size and thickness range (each named as a future parameter or assumption), the design load per tray and in total in kilograms, and a cost target or an explicit "no cost target". Extend M8 to check them. |
| F-7 | M4 (section 10) | minor | `framing/SKILL.md:45-115` vs `140-194` | Several producer rules have no matching checklist item: the three kinds of users (45-49); goals as outcomes, not features (50); vision of 2-4 sentences without tool names (45-46); the fields of `D-xx` (what, date, where recorded) (75-78); the "Blocks Step 1" column (79-81); the "other well-known solutions" and the sketch for each concept (92-95); alphabetical glossary (107); "Spike" marked on every spike-settleable risk (130-132); the range of cabinets and the front type (63-65). The users matter in particular: they will be the actors of the Gherkin scenarios. | Add the users and "goals are outcomes" to B2 or a new major item; fold the others into M2, M5, M7, M8, m1 and a new minor item for the glossary order. |
| F-8 | M4 (section 10) | minor | `framing/SKILL.md:188-189` | m1 "readable by a newcomer in under a minute" cannot be answered yes/no by reading the deliverable. | Reword: "The vision has two to four sentences, names no tool or material unless it is a constraint, and does not contradict the scope." |
| F-9 | outside checklist | minor | `framing/SKILL.md:50-81`, `190-192` | The ID formats are mixed (`G1`, `K1`, `C1` against `IN-01`, `D-01`, `R-01`, and `SC-xx` in project-conventions). "Never reused" is stated only for answered questions (77-78), while project-conventions section 6 applies it to every ID. | Use one format (`G-01`, `K-01`, `C-01`), or say why the short form is kept. State once that framing IDs are never reused or renumbered and that a removed item keeps its ID marked as removed; add this to m2. |
| F-10 | m2 | minor | `docs/00-framing/README.md:3-6` | The placeholder lists the framing files without `concept-study.md`, which the skill adds. | List `concept-study.md` in the placeholder, or let F-1's rule cover it when the README is rewritten. |
| F-11 | outside checklist | minor | `framing/SKILL.md:93-94` | "well-known solution for corner-free base cabinets" is unclear (it reads as "cabinets without corners"). | Write "for a standard (non-corner) base cabinet" and give one or two examples a reader would expect (pull-out baskets or racks, internal drawers behind a drawer front). |
| A-1 | M4 (section 10) | major | `architecture-and-adr/SKILL.md:102-103` | M4 "the provisional list no longer contains decided choices" is wrong as written: provisional entries are already decided (several are maintainer decisions), and section 7 allows them until the end of Step 0. A reviewer cannot answer it consistently. | Reword: "and the provisional list contains no choice that has an ADR." |
| A-2 | M4 (section 10) | major | `architecture-and-adr/SKILL.md:63-69` vs `75-112` | The lifecycle rules have no checklist item: an accepted ADR's decision is never rewritten (only typos, links and the status line change), a superseded ADR and its replacement link each other, and statuses come from the allowed set. A diff-based review can check this. | Add a major item: "No accepted ADR's decision is changed; a superseded ADR says `superseded by NNNN` and the new ADR links back; every status is one of the values in `docs/decisions/README.md`." |
| A-3 | M4 (section 10) | major | `architecture-and-adr/SKILL.md:42-44` | "For a material or a bought part, repairability and availability are drivers unless the ADR says why not" is the rule that ties ADRs to the maintainer's repairability focus, but no checklist item checks it. | Add a major item: "Every material or bought-part ADR has repairability and availability (standard, several suppliers) among its drivers, or says why not." |
| A-4 | outside checklist (consistency) | minor | `architecture-and-adr/SKILL.md:30-33`, `99-101` | Project-conventions section 7 says a maintainer decision "records the maintainer as its decider"; this skill only says the context mentions the decision and its date, and the template has no field for it. | Add the optional MADR front matter field `decision-makers` to the skill and to `docs/decisions/adr-template.md`, required for maintainer decisions; check it in M3. Or state that the context names the maintainer as decider. |
| A-5 | outside checklist | minor | `architecture-and-adr/SKILL.md:30-33`, `63-69` | The status flow does not match the working loop: the maintainer validates before the freeze commit, so it is unclear whether `proposed` ADRs are ever committed. Also unclear: whether a `rejected` ADR is kept, when `deprecated` applies, and whether `date` is the creation date or the date of the last status change. | Say: an ADR is committed with the status the maintainer gave it at validation (`accepted` or `rejected`), or `proposed` when the maintainer asks to keep it open; rejected ADRs are kept; `deprecated` means no longer relevant and not replaced; `date` is the date of the last status change. |
| A-6 | M4 (section 10) | minor | `architecture-and-adr/SKILL.md:56-58` | Confirmation lists only CI job, assert, test or review item. Hardware decisions (board material, belt, bearing) are often confirmed by a manual protocol step on a prototype. "Pros and cons per option" has no checklist item. | Add "a manual protocol step (`@manual` scenario)" to the confirmation options. Add "every option has pros and cons" to B2 or a minor item. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | English everywhere except the French trigger phrases. |
| B2 | pass | Both files are in `.claude/skills/<name>/SKILL.md`. |
| B3 | n/a | No generated file. |
| B4a | n/a | No scenario. |
| B4b | n/a | No model, test or document covering a scenario or part. |
| B5 | pass | No new tool or material choice. The skills add no top-level folder. |
| B6 | pass | No secret or personal data. |
| M1 | pass | Folder names equal skill names, kebab-case. |
| M2 | n/a | No new commit. |
| M3 | pass | The framing examples use %, N, minutes; no OpenSCAD. |
| M4 | fail | Structure is right for both skills: folder name equals `name`, the descriptions say what and when with a `Triggers:` list in English and French, producer guide and numbered checklist grouped by severity; neither is a model skill. Fails on section 10's "each item verifiable yes/no" (F-8, A-1), and producer rules lack checklist items (F-1 to F-5, F-7, A-2, A-3, A-6). |
| M5 | fail | G-1. |
| M6 | n/a | No framing yet. |
| M7 | n/a | No third-party material. |
| M8 | n/a | No IDs. |
| M9 | n/a | No bill of materials. |
| M10 | n/a | No traceability matrix. |
| M11 | n/a | No spike or slice branch. |
| m1 | n/a | No Markdown link in either file. |
| m2 | fail | F-10 (the existing framing placeholder no longer matches the file list). |
| m3 | n/a | No photo. |
| m4 | pass | UTF-8, LF, final newline, no trailing whitespace. |
| m5 | n/a | No reviewer report in the deliverable. |

## Notes outside the checklist

- Consistency with `CLAUDE.md` and project-conventions is otherwise good: the
  framing skill keeps `SC` free for scenarios (`K` for success criteria), uses
  the spike topics and order of work of `CLAUDE.md`, and the ADR skill uses
  the file naming, status values and index of `docs/decisions/README.md`. The
  ADR skill headings match `adr-template.md`.
- The ADR skill's own B1 ("a title of the form 'Use X, with Y' usually hides
  two decisions") will split several provisional entries of
  `docs/decisions/README.md`: "GitHub Actions for CI, with actions locked by
  `gh actions-lock`"; "a devcontainer as the reference environment, based on
  `mcr.microsoft.com/devcontainers/base`, pinned …; CI builds the same
  Dockerfile"; "CERN-OHL-S-2.0, covering the whole repository until …". The
  producer should plan the Step 0 ADR list with this in mind (or the skill
  should say when a "with" is acceptable, for example a pinning policy that
  only qualifies the main choice).
- The licence ADRs (documentation, scripts) would benefit from named drivers:
  compatibility with CERN-OHL-S-2.0 when files mix, and the requirements of
  OSHWA certification and DIN SPEC 3105-1 if the framing puts them in scope.
  The ADR skill could list these as default drivers for any licence decision.
- The ADR skill describes "mechanism" choices as ADR material, while
  `CLAUDE.md` leaves the carousel/paternoster/drawers choice as an open
  question for the framing and spike. That is consistent (the ADR comes once
  the spike settles it), but the framing skill could say that the concept
  question, once answered, is recorded as an ADR, not only as a `D-xx`.
- The framing reviewer is told to "check sources on the web" and to "redo at
  least one numeric estimate"; this is good practice, but the report format
  has no place to record what was redone. A line in the report ("Checks run")
  as the previous reviews did would make it auditable.
