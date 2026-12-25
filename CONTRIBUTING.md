# Contributing to Carousel

Thanks for your interest. This project is built step by step with a strict,
documented process. Please read this file before opening a pull request.

## Conventions

The detailed conventions (layout, naming, units, IDs, ADRs, commit types and
scopes, reviews) live in
[`.claude/skills/project-conventions/SKILL.md`](.claude/skills/project-conventions/SKILL.md).
This file summarizes them; the skill wins if they differ.

## Language

Everything in the repository is written in English: models, code, comments,
docs, commit messages, scenarios. Only exception: the French trigger phrases
in skill descriptions.

## Process

Work follows a fixed order:

0. Framing (vision, scope, glossary, risks, first ADRs), then a feasibility
   spike (throwaway models and mock-ups, results documented)
1. Scenarios (Gherkin, IDs `SC-xx`, each automated or manual)
2. Design (mechanism, parts `P-xx`, bought hardware `H-xx`, parameters)
3. Test strategy (automated checks, manual protocol, traceability matrix)
4. Implementation in vertical slices, test first, CI green at each slice
5. Retrospective

Each step produces a deliverable, which is reviewed against the matching project
skill in `.claude/skills/` before it is frozen. Keep the design "just enough":
no feature outside the stated scope.

## Development environment

Use the devcontainer (`.devcontainer/`). CI builds the same Dockerfile, so the
tools installed in it are identical locally and in CI.

## Models and generated files

- Lengths in millimetres, angles in degrees.
- OpenSCAD sources live in `cad/`. Generated files (STL, DXF, renders) are
  produced in `build/` and by CI; never commit them.

## Repairability

Prefer standard metric screws in few sizes, no glue, off-the-shelf bearings
and belts, and parts that can be replaced on their own. A design change that
makes a repair harder needs a good reason, written in an ADR.

## Decisions

Significant choices are recorded as MADR files in `docs/decisions/`.

## Commits and pull requests

- [Conventional Commits](https://www.conventionalcommits.org/): `feat:`, `fix:`,
  `docs:`, `test:`, `refactor:`, `build:`, `ci:`, `chore:`, with an optional
  scope such as `docs(framing):`. Allowed types and scopes are listed in the
  project-conventions skill.
- Small commits, one logical change each.
- Fill in the pull request template. CI must be green.
- Update `CHANGELOG.md` under "Unreleased" for visible changes.

## GitHub Actions lockfile

Actions are pinned in `.github/workflows/actions.lock`, checked by the
"Verify actions lockfile" workflow. After changing a workflow, or on a
Dependabot pull request that bumps an action, run `gh actions-lock` on the
branch and commit the updated lockfile, or the check fails. The extension is installed with
`gh extension install github/gh-actions-lock`.

## Reporting issues

Use the issue templates. Give your cabinet's inner dimensions and your board's
real thickness in millimetres.
