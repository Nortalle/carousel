---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Gate models on OpenSCAD warnings, without sca2d

## Context and problem statement

The maintainer wants static checks wherever feasible, including a lint step with sca2d "if still usable" ([CLAUDE.md](../../CLAUDE.md), "Proposed, to confirm"; [C-09](../00-framing/README.md#constraints)). This tooling decision serves no product goal; it serves C-09. The spike checked sca2d 0.4.0 (T-09) and the exit code of `openscad --hardwarnings` (T-07) ([spike report](../00-framing/spike.md#results), [R-08](../00-framing/risks.md#register), [R-09](../00-framing/risks.md#register)).

## Decision drivers

- Catches real errors such as undefined variables
- Few messages that are not problems, so the gate is trusted
- Agrees with the project's naming convention (snake_case)

## Considered options

- `openscad --hardwarnings` as the gate, no sca2d
- `openscad --hardwarnings` plus sca2d with some message codes ignored
- sca2d as the main gate

## Decision outcome

Chosen option: "`openscad --hardwarnings` as the gate, no sca2d", because it exits 1 on a warning and 0 on a clean file in the OpenSCAD chosen by [ADR-0018](0018-install-openscad-2026-11-from-the-release-appimage.md) (T-07), while sca2d missed an unused variable and gave 18 messages on a 19-line file that are not problems here, 7 of them against the snake_case convention (T-09).

### Consequences

- Good, because one tool, already in the toolchain
- Bad, because unused variables and style issues are not reported
- Neutral, because sca2d can be reconsidered by a new ADR if a later release fits

### Confirmation

The test strategy (Step 3) runs every `.scad` file of `cad/` with `--hardwarnings` in CI and fails on a non-zero exit code.

## Pros and cons of the options

### --hardwarnings only

- Good, because exact exit codes, no false positives seen
- Bad, because OpenSCAD warns only about what it evaluates

### --hardwarnings plus sca2d with ignores

- Good, because sca2d finds undefined variables without rendering
- Bad, because the ignore list must be maintained, and it still missed the unused variable

### sca2d as the main gate

- Good, because static, fast
- Bad, because too many messages that are not problems, and conventions that differ from the project's

## More information

sca2d 0.4.0 (2026-06-02): https://pypi.org/project/sca2d/, checked 2026-12-25. Evidence: [t09-sca2d.txt](../00-framing/spike/t09-sca2d.txt), [t06-t08-rc1.txt](../00-framing/spike/t06-t08-rc1.txt).
