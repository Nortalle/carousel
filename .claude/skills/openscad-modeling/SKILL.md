---
name: openscad-modeling
description: >-
  Writes and reviews the OpenSCAD models of Carousel in cad/: shared
  parameters, 2D kinematic models of the mechanism, part models and
  assemblies, with assert() checks on parameters, gaps and room, and renders
  written to build/. Contains a producer guide and a reviewer checklist; the
  reviewer renders every file before reviewing it. Use it before writing or
  changing any .scad file, when a design choice needs a geometric check, and
  to review a model. Triggers: "OpenSCAD", "model", "2D model", "kinematic
  model", ".scad", "parameters", "render", "collision check", "review the
  model", "modèle", "modèle 2D", "modélisation", "paramètres", "rendu",
  "vérifier les collisions", "relis le modèle".
---

# OpenSCAD modelling

File locations, naming, units and licences come from the `project-conventions`
skill (sections 2 to 5 and 9). The OpenSCAD version and the warning gate come
from ADR-0018 and ADR-0019. This skill covers how a model is written, checked
and rendered.

## Producer guide

### 1. Purpose

A model answers a design question with geometry that a machine can check: does
it fit, does anything collide, does every closing gap stay open. In Step 2 the
first models are 2D kinematic models (a side view or a plan view, moving with
a phase parameter) that test a mechanism choice before any part is drawn. Part
models and assemblies follow once the choices are made.

### 2. Files

- `cad/lib/parameters.scad`: every dimension that the cabinet, the material,
  the fabrication or a framing criterion decides, named, with its unit, its
  source (`K-xx`, `D-xx`, ADR, framing table) and a comment if it is an
  estimate. Derived values are computed here from those inputs, never typed.
- `cad/lib/<topic>.scad`: helper functions and modules shared by models
  (for example `kinematics.scad` for positions as functions of the phase).
- `cad/assemblies/<assembly-name>.scad`: a model of several parts, including
  2D kinematic models (`side-view-2d.scad`).
- `cad/parts/<part-name>.scad`: one made part, citing its `P-xx`.
- Each file opens with a header comment: what it shows, the scenarios
  (`SC-xx`), functions (`F1` to `F6` of `docs/02-design/mechanism.md`), ADRs and
  risks it traces to, and how to render it.
- Library files are pulled in with `include` for parameters and `use` for
  modules and functions. A file pulled in with `use` does not see the
  caller's variables, so a library that needs parameters includes
  `parameters.scad` itself.
- The first file under a licence brings its text into `LICENSES/`
  (`reuse download <SPDX-ID>`: CERN-OHL-S-2.0 for `cad/`, GPL-3.0-or-later
  for `scripts/`), and `reuse lint` passes.

### 3. Writing the model

- Positions are pure functions of a phase `t` in [0, 1) for one cycle
  (`$t` when animating), so checks can sample them without drawing.
- No literal dimension in a module except 0, 1 and geometric constants;
  everything else comes from `parameters.scad` (M3 of `project-conventions`).
  Presentation values (line width, marker size) are named constants at the
  top of the model file.
- Estimates stay visible: a parameter whose value is a guess says so in its
  comment and is listed in the model's header.
- Colours: one colour per kind of part, the same in every model (moving trays,
  fixed carcass, drive, guards, front). A legend in the 2D renders names them.
- Keep the model "just enough": draw what the check needs, not more.

### 4. Checks

- `assert()` on every parameter whose value has limits (positive, within the
  cabinet, a pitch that fits).
- Geometric checks are functions that sample the motion at most 1 mm of
  travel apart and at every phase boundary, or compute the minimum exactly,
  and `assert()` the result: closing gaps at least the 25 mm of K-05 or out of
  reach behind a guard (the model lists each guarded gap and its guard, as
  ADR-0023 allows), parts inside the cabinet, no overlap between parts that
  must not touch, room budgets (height, side strip), the reach of the tray at
  the front top place (K-16, K-19, R-25).
- Cabinet dimensions are parameters; the checks run for the reference,
  smallest and largest cabinets of the scenarios (SC-26) once a model covers
  the whole unit.
- Each check prints one line with `echo("CHECK", name, value, limit, "ok")`
  after its `assert()`, so that the log reads as a result table and "ok"
  never appears for a failing check; a failed check stops the render with its
  name. A value worth reporting with no pass limit prints `echo("INFO", ...)`.
- A check must be able to fail: the producer breaks one input on purpose
  (`-D`) and sees the assert fire, then records the command in the header.
- The gate is `openscad --hardwarnings` (ADR-0019): any warning fails.
- OpenSCAD 2026.11-RC1 exits 0 when an `assert()` fails: a gate or script
  must also fail when the output holds a line starting with `ERROR`.

### 5. Rendering

- Run OpenSCAD in the devcontainer image, never a local install. From the
  host: `docker build --tag carousel-dev .devcontainer`, then
  `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad ...`;
  quote `-D '$t=0.5'`.
- Gate every file, libraries included, with
  `openscad --hardwarnings -o build/<path>.echo <file>`, which also saves the
  CHECK log; a library with no top-level geometry fails an SVG export.
- For viewing, export PNG headless (validated by T-08, ADR-0018); SVG export
  drops colours and merges overlapping shapes. A 2D model is viewed from the
  top: `-o build/x.png --projection=o --camera=0,0,0,0,0,0,<distance>
  --viewall --autocenter --imgsize=<w>,<h>`.
- Animation frames come from `--animate N`, plus `-D '$t=...'` runs for phase
  boundaries that fall between frames. A script in `scripts/` renders the
  frames and writes an HTML viewer to `build/`.
- STL or 3MF for printed parts, DXF or SVG for exact outlines and cut parts.
- Nothing rendered is committed; the reviewer and the maintainer look at the
  renders (CLAUDE.md, working loop step 3).

### 6. Traceability and decisions

- Scenario-to-model links go in the traceability matrix of
  `docs/03-testing/` once it exists; until then the model header cites the
  `SC-xx`.
- When a check fails or a parameter moves a framing figure (pitch, tray
  depth, item height, reach), report it to the maintainer and update the
  design document; a change of an estimated framing value goes through the
  `framing` skill (Q-04), a changed decision through an ADR.

## Reviewer checklist

Before reviewing, gate every `.scad` file of the deliverable in the
devcontainer image with `openscad --hardwarnings -o <file>.echo`, render the
models as the producer guide says (all frames for a kinematic model), look at
the renders and read the check log. Then answer each item;
mark the others "n/a".

### Blocking

1. B1 Every file renders with `--hardwarnings`, with no warning and no `ERROR` line
   (the exit status alone does not show a failed assert).
2. B2 Every check the model claims runs and passes, and the log lists it.
3. B3 At least one check was shown to fail when its input is broken (the
   reviewer repeats one such run).
4. B4 The model matches the decisions it traces to (ADRs, `D-xx`, the design
   document): no geometry contradicts a decided choice.
5. B5 No dimension decided by the cabinet, material, fabrication or a framing
   criterion is a literal outside `parameters.scad`.

### Major

6. M1 Every parameter cites its source or is marked as an estimate, and its
   value equals its source; derived values match the figures of
   `docs/02-design/mechanism.md`, or the difference is reported.
7. M2 Positions are functions of the phase; checks sample at most 1 mm of
   travel apart and every phase boundary, or compute the minimum exactly.
8. M3 The checks cover what the traced scenarios and functions ask
   (gaps of K-05 or guarded gaps, room budgets, collisions, reach); a missing
   check is a finding.
9. M4 The renders show what the header says, with a legend, readable by the
   maintainer.
10. M5 Each file's header cites the `SC-xx`, functions, ADRs and risks it
    traces to, and how to render it.
11. M6 A failed check or a moved framing figure is reported in the design
    document.

### Minor

12. m1 Colours follow one kind-of-part scheme across models.
13. m2 No unused parameter, module or file.
14. m3 The render script works from a clean `build/`.
