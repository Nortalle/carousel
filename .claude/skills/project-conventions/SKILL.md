---
name: project-conventions
description: >-
  Repository-wide conventions for Carousel: language, folder layout, file
  naming, units, OpenSCAD naming, generated files, scenario, part and hardware
  IDs and traceability, ADRs, reviewer reports, commits, licensing, and the
  shape of project skills. Contains a producer guide and a reviewer checklist.
  Use it before creating, moving or renaming any file, before writing a commit,
  when creating a new project skill, and to review any deliverable or change
  for convention compliance. Triggers: "project conventions", "where does this
  file go", "how do I name", "commit message", "check conventions", "review the
  skeleton", "review this change against the conventions", "create a new
  skill", "reviewer report", "conventions du projet", "où mettre ce fichier",
  "comment nommer", "message de commit", "vérifie les conventions",
  "nouveau skill".
---

# Project conventions

This skill is the single reference for how the Carousel repository is
organized. Other skills (framing, scenarios, OpenSCAD modelling, fabrication,
tests, ADRs) cover the content of their artifacts; this one covers where things
go, how they are named and how they link together. `CLAUDE.md` holds the
process rules; this skill makes them concrete and checkable.

## Producer guide

### 1. Language

- Everything committed is English: docs, code, comments, identifiers, commit
  messages, Gherkin, skills, reviewer reports. Only exception: the French
  trigger phrases in a skill's `Triggers:` list (section 10).
- The maintainer is spoken to in French, outside the repository.

### 2. Layout

```text
.claude/skills/<skill-name>/SKILL.md
.devcontainer/                 pinned toolchain
.github/                       workflows, templates, CODEOWNERS, dependabot
docs/<step>/                   step documents
docs/decisions/                ADRs (MADR)
docs/reviews/                  reviewer reports
features/                      Gherkin scenarios
cad/lib/                       shared parameters, hardware and helper modules
cad/parts/                     one file per made part
cad/assemblies/                assemblies and animations
tests/                         automated checks
scripts/                       tooling scripts
site/                          GitHub Pages sources
build/                         generated files, ignored by git
```

Step folders are exactly: `00-framing`, `01-scenarios`, `02-design`,
`03-testing`. The folders of the tree above from `features/` down are created
at their first use, not before. Do not invent other top-level folders; propose
them in an ADR first.

### 3. File naming

- Folders and files: `kebab-case`, lowercase, ASCII. Exceptions: the standard
  community files (`README.md`, `CLAUDE.md`, `CHANGELOG.md`, `LICENSE`, ...)
  and `SKILL.md`.
- Step documents: one main `README.md` per step folder; extra documents use
  descriptive kebab-case names (`glossary.md`, `risks.md`).
- OpenSCAD files: `cad/parts/<part-name>.scad` for a made part, named after
  the part as the bill of materials names it (`tray.scad`, `drive-pulley.scad`);
  `cad/assemblies/<assembly-name>.scad`; `cad/lib/<topic>.scad`.
- ADRs: `docs/decisions/NNNN-short-title.md`, four digits, never renumbered.
- Feature files: `features/<capability>.feature`.
- Feasibility spikes: work on a branch `spike/<topic>` (for example
  `spike/tray-turn`), never merged into `main`; results in
  `docs/00-framing/spike.md`, raw measurements next to it in
  `docs/00-framing/spike/`. The report and the measurements are written and
  committed on `main` in a commit of their own; nothing else from the spike
  branch reaches `main`.
- Step 4 slices: work on a local branch `slice/<slice>`, merged into `main`
  with `--ff-only` once the maintainer validates the slice; the plan in
  `docs/03-testing/slices.md` (`implementation` skill).
- Photos of prototypes and tests: `<step-folder>/photos/<subject>.jpg`,
  reduced to at most 1600 px on the long side.
- Reviewer reports: `docs/reviews/<NN>-<skill>.md`, where `<NN>` is the step
  number (`00` to `05`), for example `01-gherkin-scenarios.md`. Work that
  belongs to no step (skeleton, tooling) uses `repo` instead of the number:
  `repo-project-conventions.md`. One report per step and skill; a step reviewed
  by several skills has several reports. When a step and skill have several
  reports, a kebab-case suffix names the part reviewed
  (`02-mechanical-review-tray-turn.md`); in Step 4 the suffix is the slice
  name, or `plan` for the slice plan. Re-reviews append `-r2`, `-r3`.

### 4. Units and OpenSCAD naming

- Lengths in millimetres, angles in degrees, everywhere (models, docs,
  bill of materials). Mass in kilograms, force in newtons. A doc that gives
  another unit gives the millimetre value too.
- OpenSCAD identifiers (variables, functions, modules) are `snake_case`.
  A module that draws a part has the part's file name in `snake_case`
  (`drive-pulley.scad` defines `drive_pulley()`).
- Every dimension that the cabinet, the material or the fabrication decides
  (inner width, board thickness, kerf, bit diameter, clearance) is a named
  parameter, never a literal repeated in several places.

### 5. Generated files

- STL, 3MF, DXF, SVG cut files, PNG renders, animations and the generated
  bill of materials are written to `build/` and never committed. CI produces
  them and publishes them on the site.
- Hand-made files (photos, sketches scanned for a doc) are committed next to
  the doc that uses them.

### 6. IDs and traceability

- Scenarios: `SC-01`, `SC-02`, ... In Gherkin, tag each scenario with its ID
  (`@SC-01`) and with `@automated` or `@manual`.
- Made parts: `P-01`, `P-02`, ... Bought items (screws, bearings, belts,
  boards): `H-01`, `H-02`, ... The bill of materials lists every ID with its
  quantity and, for bought items, at least one alternative.
- IDs are never reused or renumbered; a removed item keeps its ID marked as
  removed.
- Every model, test and document that covers a scenario or a part cites its
  ID. A part's OpenSCAD file cites its `P-xx` in its header comment.
- The traceability matrix (scenario → models, tests, manual protocol steps)
  lives in `docs/03-testing/` and is updated whenever an artifact is added.

### 7. Decisions

- An ADR, created from `docs/decisions/adr-template.md`, is needed for: any
  tool choice (modelling, build, test, CI, site), any material or bought-part
  family the design depends on, any new top-level folder, and any deviation
  from this skill.
- A choice the maintainer has decided still gets an ADR; it is written with
  the status `accepted` and records the maintainer as its decider.
- Every choice made before Step 0, whether made for the repository skeleton or
  decided by the maintainer, counts as covered while it is listed as
  provisional in `docs/decisions/README.md`; each one gets its ADR during
  Step 0.
- Status lifecycle: `proposed` → `accepted` | `rejected`; later `deprecated` or
  `superseded by NNNN`. Update the index in `docs/decisions/README.md`.

### 8. Commits and changes

- Conventional Commits: `type(scope): subject` or `type: subject`, imperative,
  lowercase subject, no final period, at most 72 characters. The scope is
  optional; use it when the change belongs to one area.
- Types: `feat`, `fix`, `docs`, `test`, `refactor`, `build`, `ci`, `chore`,
  `perf`, `style`.
- Scopes: the documents of one step (`framing`, `scenarios`, `design`,
  `testing`), or an area of the repository (`cad`, `site`, `tests`,
  `scripts`, `devcontainer`, `ci`, `skills`, `decisions`, `reviews`, `repo`).
- One logical change per commit. A step is frozen by committing the
  deliverable together with its reviewer report.
- Update `CHANGELOG.md` (Keep a Changelog, "Unreleased") for user-visible or
  process-visible changes.
- Never push, create remote resources or open pull requests without the
  maintainer's explicit go.

### 9. Licensing

- Every file has a licence declared per the REUSE specification (ADR-0017):
  hardware design (`cad/` and what is made from it) CERN-OHL-S-2.0 (`LICENSE`);
  documentation, `CLAUDE.md`, skills and scenarios CC-BY-SA-4.0; scripts and
  site code GPL-3.0-or-later; configuration files, and issue and pull request
  templates, CC0-1.0. The licence of tests is chosen in Step 3.
- `REUSE.toml` maps paths to licences, with no catch-all; a new folder or
  file kind that fits no annotation gets one there, following the ADRs. When the first file under a licence appears, its
  text goes in `LICENSES/` (`reuse download <SPDX-ID>`), and `reuse lint`
  passes.
- Never copy code or text from a file under one licence into a file under
  another (risk R-19).
- Third-party material (fonts, libraries, images) is committed only with its
  licence and source recorded, in its own header or in `REUSE.toml`.

### 10. Project skills

- Location: `.claude/skills/<name>/SKILL.md`, `<name>` in kebab-case and equal
  to the frontmatter `name`.
- Frontmatter `description`: what the skill does AND when to use it, with an
  explicit `Triggers:` list of phrases, in English and French.
- Body: a **Producer guide** section and a **Reviewer checklist** section. The
  checklist items are numbered, each one verifiable by reading the
  deliverable (yes/no), and grouped by severity.
- Model skills require the reviewer to render every OpenSCAD file it reviews
  first, and to check each model against the scenarios and parameters it
  traces to.
- A skill is created just before its first use and refined after maintainer
  feedback. Refinements are committed as `docs(skills): ...`.

### 11. Reviews

- The reviewer is a separate subagent that receives only the deliverable (file
  paths) and the skill, never the producer's reasoning.
- The report uses the format in "Reviewer report format" below and is saved in
  `docs/reviews/`.

## Reviewer checklist

Read the deliverable (files or diff) and this skill only. Answer each item that
applies; mark the others "n/a".

### Blocking

1. B1 All committed text is English (no French in docs, code, comments,
   commits, Gherkin), except the French trigger phrases of a skill's
   `Triggers:` list.
2. B2 Every new file sits in the folder the layout prescribes; no unplanned
   top-level folder.
3. B3 No generated file (STL, 3MF, DXF, cut SVG, render, animation, generated
   bill of materials) is committed; `build/` is ignored by git.
4. B4a Every scenario has a unique, stable ID `SC-xx`, tagged on the Gherkin
   scenario together with `@automated` or `@manual`.
5. B4b Every model, test and document that covers a scenario or a part cites
   its `SC-xx`, `P-xx` or `H-xx` ID.
6. B5 Every choice that section 7 says needs an ADR has one, or, if it was
   made before Step 0, is listed as provisional in `docs/decisions/README.md`
   (allowed until the end of Step 0).
7. B6 No secret, credential or personal data is committed.

### Major

8. M1 File and folder names follow the naming rules (kebab-case, OpenSCAD
   file names, a part's module named after its file, ADR numbering, review
   report naming, branch names `spike/<topic>` and `slice/<slice>`).
9. M2 Every commit subject matches `<type>(<scope>)?: <subject>` with a type
   and, if present, a scope from section 8; the subject is imperative,
   lowercase, without final period, and the whole line is at most 72
   characters. The commit that freezes a step contains the deliverable and
   its reviewer report.
10. M3 Lengths are in millimetres, angles in degrees, mass in kilograms and
    force in newtons; OpenSCAD identifiers
    are `snake_case`; no cabinet, material or fabrication dimension is a
    repeated literal.
11. M4 Each skill: folder name equals the frontmatter `name`; the description
    says what, when and has a `Triggers:` list in English and French; the body
    has a producer guide and a numbered reviewer checklist grouped by
    severity; a model skill makes its reviewer render the OpenSCAD files and
    check them against the scenarios and parameters they trace to.
12. M5 `CHANGELOG.md` is updated when the change is visible.
13. M6 Nothing in the deliverable describes a feature that
    `docs/00-framing/` leaves out of scope (n/a before the framing exists).
14. M7 Third-party material has its licence and source recorded.
15. M8 No `SC-xx`, `P-xx` or `H-xx` ID is reused or renumbered; removed items
    keep their ID marked as removed.
16. M9 The bill of materials gives at least one alternative for every `H-xx`
    item (n/a before it exists).
17. M10 The traceability matrix lists every artifact added by the change that
    covers a scenario (n/a before it exists).

### Minor

18. M11 No spike branch is merged into `main`; slice branches are merged with
    `--ff-only` once the maintainer validates the slice (n/a without such
    branches).
19. m1 Every relative link in Markdown resolves.
20. m2 Placeholder READMEs say what the folder will contain.
21. m3 Photos are at most 1600 px on the long side.
22. m4 Files follow `.editorconfig` (UTF-8, LF, final newline, no trailing
    whitespace outside Markdown).
23. m5 A reviewer report follows the "Reviewer report format" below.

## Reviewer report format

```markdown
# Review: <deliverable> (<skill>)

- Date: YYYY-MM-DD
- Reviewer: subagent, skill `<skill>`
- Inputs: <files reviewed>
- Verdict: approved | approved with corrections | changes required

## Findings

| ID  | Checklist item | Severity | Location  | Finding | Proposed correction |
| --- | -------------- | -------- | --------- | ------- | ------------------- |
| F1  | B3             | blocking | path:line | ...     | ...                 |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |

## Notes outside the checklist

Anything worth raising that no checklist item covers.
```

Verdict rules: any blocking failure means "changes required"; only major or
minor findings mean "approved with corrections"; no finding means "approved".
A reviewer may lower a finding by one severity level when the deliverable
already states the gap openly, or when the claim at fault does not affect any
decision, and says so in the finding.
