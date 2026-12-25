---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Use EditorConfig as the formatting reference

## Context and problem statement

Files must have consistent encoding, line endings and whitespace ([project-conventions](../../.claude/skills/project-conventions/SKILL.md), item m4). This tooling decision serves no product goal; it serves [C-09](../00-framing/README.md#constraints). The repository holds Markdown, YAML, OpenSCAD and later scripts. The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Works for every file type, in any editor
- No runtime to install
- Checkable by review today, by a tool later

## Considered options

- `.editorconfig` with the `EditorConfig.EditorConfig` VS Code extension
- Prettier
- No rule

## Decision outcome

Chosen option: "`.editorconfig` with the `EditorConfig.EditorConfig` VS Code extension", because it covers every file type without a Node.js toolchain, which the project does not otherwise need.

### Consequences

- Good, because editors apply it as files are saved
- Bad, because nothing checks it in CI yet; the test strategy may add a checker

### Confirmation

Reviewers check item m4 of the project-conventions skill; the test strategy (Step 3) decides whether CI checks it.

## Pros and cons of the options

### EditorConfig

- Good, because language-agnostic
- Bad, because it does not reformat code

### Prettier

- Good, because it reformats Markdown and YAML
- Bad, because it needs Node.js and does not know OpenSCAD

### No rule

- Good, because nothing to do
- Bad, because mixed line endings and whitespace in diffs

## More information

EditorConfig: https://editorconfig.org/ (checked 2026-12-25).

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
