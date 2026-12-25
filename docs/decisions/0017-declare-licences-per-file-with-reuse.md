---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Declare licences per file with the REUSE specification

## Context and problem statement

With three licences ([ADR-0014](0014-license-the-hardware-design-under-cern-ohl-s-2-0.md) to [ADR-0016](0016-license-the-scripts-under-gpl-3-0-or-later.md)), each file must say which one applies, and releases must state their licences ([K-13](../00-framing/README.md#success-criteria)).

## Decision drivers

- Each file's licence is machine-readable
- Checkable automatically
- A standard other open projects use (the Open Know-How repository is REUSE-compliant)

## Considered options

- REUSE specification with SPDX headers or `REUSE.toml`
- A table of folders and licences in the README
- One licence for everything

## Decision outcome

Chosen option: "REUSE specification with SPDX headers or `REUSE.toml`", because `reuse lint` can check every file and the format is standard.

Files that fit none of the three licences get one by this rule: configuration files (workflows, devcontainer, `.editorconfig`, `.gitattributes`, `.gitignore`, issue and pull request templates, the actions lockfile) are `CC0-1.0`, which the REUSE FAQ suggests for files that carry no creative work worth protecting; site code is a script (`GPL-3.0-or-later`); `CLAUDE.md`, the skills and every other Markdown document are documentation (`CC-BY-SA-4.0`).

### Consequences

- Good, because no file is left without a licence
- Bad, because each new file needs a header or a `REUSE.toml` entry
- Bad, because adds a Python tool to the toolchain

### Confirmation

When ADRs 0015 to 0017 are accepted, a `REUSE.toml` and the licence texts in `LICENSES/` are added and the README's licence section is updated; the test strategy (Step 3) adds `reuse lint` to CI. Until then `LICENSE` (CERN-OHL-S-2.0) covers the whole repository, as the README says.

## Pros and cons of the options

### REUSE

- Good, because standard and checkable
- Bad, because some upkeep

### README table

- Good, because simple
- Bad, because not checkable and drifts

### One licence

- Good, because simplest
- Bad, because CERN-OHL-S does not suit documentation or scripts

## More information

REUSE specification 3.3 (2024-11-14): https://reuse.software/spec-3.3/; REUSE FAQ: https://reuse.software/faq/; reuse 6.3.0 (2026-10-30): https://pypi.org/project/reuse/; OKH repository: https://github.com/iop-alliance/OpenKnowHow. All checked 2026-12-25.
