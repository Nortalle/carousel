---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Model the design in OpenSCAD

## Context and problem statement

The maintainer decided on 2026-12-25 to model the design parametrically in OpenSCAD ([C-01](../00-framing/README.md#constraints)). The design must adapt to a range of cabinets ([G-06](../00-framing/README.md#goals)) and be checked automatically ([C-09](../00-framing/README.md#constraints)). Which OpenSCAD version and how it is installed are left to the spike ([D-03](../00-framing/scope.md#decisions), [R-04](../00-framing/risks.md)).

## Decision drivers

- Parametric, text-based model that can be diffed and reviewed
- Runs headless in CI to export and check files
- Free and open source, so makers can use it

## Considered options

- OpenSCAD
- FreeCAD
- CadQuery or build123d (Python)

## Decision outcome

Chosen option: "OpenSCAD", because the maintainer chose it: the model is plain text, fully parametric and runs from the command line.

### Consequences

- Good, because every dimension is a parameter and exports run in CI
- Bad, because the stable release 2021.01 is old and 2026.11 is still a release candidate ([R-04](../00-framing/risks.md))
- Bad, because OpenSCAD exports no STEP for makers using other CAD tools

### Confirmation

From the spike on, every model file in `cad/` is a `.scad` file (the folder is created at first use); the spike records the chosen version in a new ADR.

## Pros and cons of the options

### OpenSCAD

- Good, because text, parametric, CLI export to STL, 3MF, DXF, SVG, PNG
- Bad, because no STEP export and a slow release cycle

### FreeCAD

- Good, because STEP and assemblies
- Bad, because binary files, harder to review and test in CI

### CadQuery or build123d

- Good, because STEP export and Python testing
- Bad, because not the maintainer's choice

## More information

OpenSCAD releases: https://github.com/openscad/openscad/releases; export formats at 2026.11-RC1: https://github.com/openscad/openscad/blob/openscad-2026.11-RC1/src/io/export.cc (both checked 2026-12-25).
