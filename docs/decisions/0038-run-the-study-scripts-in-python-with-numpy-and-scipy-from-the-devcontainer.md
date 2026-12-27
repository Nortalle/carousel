---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Run the study scripts in Python with numpy and scipy from the devcontainer

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It adds a tool to the toolchain of [ADR-0018](0018-install-openscad-2026-11-from-the-release-appimage.md) and [ADR-0019](0019-gate-models-on-openscad-warnings-without-sca2d.md). CLAUDE.md asks for all development inside the devcontainer, and every tool choice in an ADR.

## Context and problem statement

The tray's roll stiffness needs a model of the whole plywood box: a grillage of a few thousand beams (`scripts/tray-roll-grillage.py`, [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 9). Solving it needs a sparse linear solver, which OpenSCAD does not have. Its results feed named estimates in `cad/lib/parameters.scad`: the corner's moment, and the screws' loads.

The first version ran in a `python:3.12-slim` image pulled for the occasion, with numpy and scipy installed unpinned by pip. That was outside the devcontainer, and recorded nowhere.

## Decision drivers

- CLAUDE.md: everything runs inside the devcontainer, identical locally and in CI
- Pinned versions, updated the same way as the rest of the image
- Free licences that fit the scripts' GPL-3.0-or-later ([ADR-0016](0016-license-the-scripts-under-gpl-3-0-or-later.md))
- A tool that a mechanical engineer can read and check
- The study's inputs taken from the models, so that the two cannot drift apart

## Considered options

- **Y1** Python 3 with numpy and scipy from the Debian release of the devcontainer's base image
- **Y2** Python with numpy and scipy from PyPI, pinned in a requirements file
- **Y3** GNU Octave from Debian
- **Y4** No script: the study's figures by hand

## Decision outcome

Chosen: **Y1**.

The devcontainer's Dockerfile installs `python3`, `python3-numpy` and `python3-scipy` from Debian trixie, in a layer after OpenSCAD's: Python 3.13.5, numpy 2.2.4 and scipy 1.15.3 today. Their versions follow the base image, which is pinned by its digest and updated by Dependabot.

CI checks that the image imports both libraries. It does not run the study, which is a design tool, not a gate. The script reads its inputs from `scripts/tray-roll-grillage-inputs.scad`, which echoes them from the shared parameters, so it runs only where OpenSCAD does: in the devcontainer.

### Consequences

- Good: the study runs in the same image as the models, with no network access and no second package manager.
- Good: numpy and scipy are BSD-licensed, which fits GPL-3.0-or-later scripts.
- Bad: the image grows by about 190 MB.
- Bad: numpy and scipy move only when the base image's Debian release moves, so a newer feature has to wait.
- Bad: one more language in the repository beside OpenSCAD and shell.

### Confirmation

- The CI step `python3 -c "import numpy, scipy"` in the devcontainer job.
- `python3 scripts/tray-roll-grillage.py` prints the figures of section 9 from the repository root, in the devcontainer.

## Pros and cons of the options

- **Y2:** newer versions and exact pins. But it adds pip and a requirements file to keep up to date, and it needs the network while the image is built.
- **Y3:** sparse solvers built in, and a smaller image. But Octave is less common among the contributors this project hopes for, and it needs its own packages for some solvers.
- **Y4:** no tool. But the grillage's results, the corner's moment among them, cannot be had by hand, and they would no longer be reproducible.

## More information

- [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 9.
- Review: [02-openscad-modeling-parts-slice-2](../reviews/02-openscad-modeling-parts-slice-2.md), F2.
- Revisit if a later study needs a library that Debian does not package.
