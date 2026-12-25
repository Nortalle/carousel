# CLAUDE.md

Rules for Claude (and any contributor) working in this repository. They are
non-negotiable unless the maintainer changes them here.

## Project

Carousel (working name, to confirm in the framing) is an open-source hardware
storage system for a kitchen base cabinet, built in a fablab. Starting idea: a
horizontal carousel. Trays lie flat and travel around an oval loop, going to
the back on one side and coming back to the front on the other, driven by hand
through a belt or chain lying flat. This is a hypothesis to validate, not a
fixed decision; the alternatives are a vertical paternoster and full-extension
drawers. The goal is both a practical object and a fine fabrication project.

## Language

- Talk to the maintainer in French.
- Everything inside the repository is English: docs, code, comments, commits,
  scenarios, skills, reviewer reports. Only exception: the French trigger
  phrases in skill descriptions (see the `project-conventions` skill).

## Working loop (every step)

1. Produce the deliverable.
2. Have it reviewed by the matching project skill, run by a separate subagent
   that receives only the deliverable and the skill, never the producer's
   reasoning. Save the report in `docs/reviews/`.
3. Show the maintainer the deliverable AND the reviewer's proposed corrections.
   Show models and figures rendered, not only as source.
4. The maintainer validates, or we correct together.
5. Freeze it (commit) and move on.

Never skip a step, never batch several steps, never start the next step without
the maintainer's explicit go. Ask before creating any remote resource or pushing.

## Skills

- Each kind of work has a project skill in `.claude/skills/<name>/SKILL.md`,
  created just before its first use, then refined after maintainer feedback.
- Each skill has a producer guide and a reviewer checklist. Its description says
  what it does AND when to use it, with explicit trigger phrases.
- Model skills make their reviewer render the OpenSCAD files before reviewing,
  and check each model against the scenarios and parameters it traces to.
- Planned skills: project-conventions, framing, feasibility-spike,
  gherkin-scenarios, architecture-and-adr, test-strategy, implementation,
  openscad-modeling, fabrication (kerf, router bit diameter, clearances),
  mechanical-review, repairability.

## Order of work

- Skeleton: repository layout, this file, the `project-conventions` skill,
  devcontainer, GitHub templates and a minimal CI.

0. Framing: vision, goals, success criteria, scope (including the choice
   between carousel, paternoster and drawers as an open question), glossary,
   risk register, first ADRs (licences of documentation and scripts, and
   every choice listed as provisional in `docs/decisions/README.md`).
   - Feasibility spike, after the framing is frozen and before Step 1:
     throwaway work on a `spike/<topic>` branch, never merged; results in
     `docs/00-framing/spike.md`. It tests the framing's riskiest assumptions:
     the toolchain (OpenSCAD version and image, VS Code extension, preview and
     headless rendering, linting) and the mechanism (trays turning at the ends
     of the loop: collisions, jamming), with models and physical mock-ups.
1. Scenarios: Gherkin scenarios with IDs `SC-xx`, each tagged as automated
   (geometric or generated check) or manual (protocol on a built prototype).
2. Design: mechanism, parts with IDs `P-xx`, bought hardware with IDs `H-xx`,
   parameters, assemblies, fabrication choices.
3. Test strategy: automated checks, manual protocol, scenario-to-test
   traceability matrix.
4. Implementation in vertical slices, test first: CI green at each slice,
   site published on GitHub Pages.
5. Retrospective: update docs and skills.

Keep design "just enough": no feature outside the stated scope.

## Decided by the maintainer

- Parametric modelling with OpenSCAD.
- Hardware licence: CERN-OHL-S-2.0.
- Documentation licence: CC-BY-SA-4.0; scripts and site code:
  GPL-3.0-or-later; licences declared per file with REUSE (ADRs 0015 to 0017).
- Strong focus on repairability, with standard screws and standard materials.
- Static checks and automated tests wherever feasible.
- Project site on GitHub Pages.
- All development inside the devcontainer, with a VS Code extension for
  OpenSCAD. The OpenSCAD version and how it is installed are chosen by the
  spike; until then the devcontainer installs no OpenSCAD.
- Scenarios in Gherkin.

## Proposed, to confirm in the framing or an ADR

- Repairability: metric fasteners in few sizes needing few tools, no glue,
  off-the-shelf bearings and belts, the real thickness of the board as a
  parameter, wear parts replaceable on their own, a bill of materials with
  alternatives.
- References: DIN SPEC 3105-1, OSHWA certification, Open Know-How, the Ploopy
  repositories as an example of open hardware, Instructables-style assembly
  instructions.
- Automated checks: compile without warnings, lint (sca2d, if still usable),
  `assert()` on parameters, no collision between trays at N positions, the
  assembly fits in the cabinet, closed (manifold) STL files, one DXF or SVG per
  cut part, bill of materials generated from the code, images and animation
  rendered in CI.
- Manual protocol: friction, jamming, load, repair.
- Site: animation, 3D view, files to download; later, cabinet dimensions typed
  in and rendered with openscad-wasm.

## Conventions

The `project-conventions` skill details and checks all of these.

- **Units:** millimetres for lengths, degrees for angles, everywhere.
- **Models:** OpenSCAD sources in `cad/`; generated files (STL, DXF, SVG, PNG,
  animation) go to `build/`, are never committed, and are produced by CI.
- **Decisions:** MADR records in `docs/decisions/` (status, options,
  consequences). Every tool or material choice is a proposal recorded in an ADR
  and may be challenged.
- **Traceability:** every scenario has an ID `SC-xx`, every made part `P-xx`,
  every bought item `H-xx`; models, tests and the bill of materials cite them.
  The matrix lives in `docs/03-testing/`.
- **Features:** Gherkin `.feature` files in `features/`.
- **Commits:** Conventional Commits, small commits. Update `CHANGELOG.md`.

## Repository map

- `docs/{00-framing,01-scenarios,02-design,03-testing}` step documents
- `docs/decisions/` ADRs, `docs/reviews/` reviewer reports
- `.claude/skills/` project skills, `.devcontainer/` pinned toolchain,
  `.github/` workflows and templates
- Planned, created at first use: `features/` Gherkin, `cad/` OpenSCAD sources,
  `tests/` automated checks, `scripts/` tooling, `site/` GitHub Pages sources,
  `build/` generated files (ignored)
