# Architecture decision records

Decisions are recorded with [MADR](https://adr.github.io/madr/), one file per
decision, named `NNNN-short-title.md` (for example
`0001-record-decisions-with-madr.md`). Start from
[`adr-template.md`](adr-template.md).

Status values: `proposed`, `accepted`, `rejected`, `deprecated`,
`superseded by NNNN`.

## Index

| ADR | Title | Status |
| --- | ----- | ------ |

None yet.

## Provisional choices

Choices made before Step 0, for the repository skeleton or by the maintainer.
Each one gets an ADR during Step 0.

- Record decisions as MADR files in `docs/decisions/`.
- Use a devcontainer as the reference environment, based on
  `mcr.microsoft.com/devcontainers/base` (Debian trixie), pinned by tag and
  digest; CI builds the same Dockerfile.
- Use the VS Code extension `Leathong.openscad-language-support` (to verify in
  the spike).
- Use GitHub Actions for CI, with actions locked by `gh actions-lock`.
- Use Dependabot to propose updates of actions and of the devcontainer.
- Model in OpenSCAD, parametric (maintainer's decision; version and
  installation chosen by the spike).
- Publish the project site on GitHub Pages (maintainer's decision).
- Install the GitHub CLI in the devcontainer through the
  `ghcr.io/devcontainers/features/github-cli:1` feature.
- Use the VS Code extension `EditorConfig.EditorConfig`, with `.editorconfig`
  as the formatting reference.
- Use Gherkin for scenarios (maintainer's decision; how they are run is
  decided in the test strategy).
- Hardware licence CERN-OHL-S-2.0 (maintainer's decision), covering the whole
  repository until documentation and scripts licences are chosen.
