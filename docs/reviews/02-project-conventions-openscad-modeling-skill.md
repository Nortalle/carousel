# Review: openscad-modeling skill (project-conventions)

- Date: 2026-12-26
- Reviewer: subagent, skill `project-conventions`
- Inputs: `.claude/skills/openscad-modeling/SKILL.md` (uncommitted), read
  against `.claude/skills/project-conventions/SKILL.md` (sections 2 to 5, 9,
  10 and item M4), `CLAUDE.md`,
  `docs/decisions/0018-install-openscad-2026-11-from-the-release-appimage.md`,
  `docs/decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md`,
  `docs/00-framing/spike.md` (T-06 to T-14 and the toolchain trials),
  `docs/00-framing/README.md` (K-05, K-16, K-19), `docs/00-framing/scope.md`
  (D-10, D-14, Q-04), `docs/02-design/mechanism.md`,
  `docs/01-scenarios/README.md`, `.devcontainer/Dockerfile`,
  `.github/workflows/ci.yml`, `REUSE.toml`, `LICENSES/`, `.gitignore`,
  `.editorconfig`, `CHANGELOG.md`
- Verdict: approved with corrections

## Checks run

- `git status`: only `.claude/skills/openscad-modeling/` is new.
- Folder name against the frontmatter `name`; description (692 characters)
  says what and when and has English and French triggers; non-ASCII
  characters only in the French triggers (lines 12–13).
- UTF-8, LF, final newline, no CR (`.editorconfig`).
- Every cross reference: project-conventions sections 2 to 5 and 9 and item
  M3, ADR-0018, ADR-0019, F1 to F6 of `mechanism.md`, K-05, CLAUDE.md working
  loop step 3, spike trial T-11.
- Rendering claims tried in the devcontainer image `carousel-dev` (built from
  `.devcontainer/`, as CI tags it), as uid 1000, on throwaway files in the
  scratchpad (nothing written to the repository):
  - 2D model with `color()`, `text()`, `assert()` and
    `echo("CHECK", ...)`: `openscad --hardwarnings -o out.svg` exits 0; the
    `ECHO: "CHECK", "gap", 30, 25, "ok"` line is printed; `text()` renders
    without a warning (fonts come with the AppImage).
  - The same with `-D gap=10`: the assert fails with its message, exit 1.
  - `-D '$t=0.5'` works (quoting needed in a shell); `--animate 3 -o anim.svg`
    writes `anim00000.svg` to `anim00002.svg`, exit 0.
  - The SVG holds one path with `fill="none" stroke="black"`: the colours of
    `color()` are lost; `-O export-svg/fill=true -O export-svg/fill-color=red`
    gives one fill colour for the whole drawing.
  - Two overlapping coloured squares export as one contour (OpenSCAD unions
    the top-level 2D geometry), so an overlap is not visible in the SVG.
  - PNG of the same 2D model, `--projection=o --camera=0,0,0,0,0,0,100
    --viewall --autocenter --imgsize=600,400`: exit 0, top-down view with the
    colours and the legend text.
  - Library file with only variables, functions and modules:
    `-o lib.svg` exits 1 ("Current top level object is not a 2D object");
    `-o lib.echo` and `-o lib.csg` exit 0.
  - `-o log.echo` writes the ECHO lines to a file.
- Sampling density: cycle travel from the working figures of `mechanism.md`
  (column step 165 mm, transfer stroke 247 mm) against the 24 samples of
  section 4, compared with the spike's sampling (T-13: at most 5 mm, T-14:
  1 mm).
- `LICENSES/` holds `CC0-1.0.txt` and `CC-BY-SA-4.0.txt` only; `REUSE.toml`
  maps `cad/**` and `scripts/**`.
- `CHANGELOG.md` "Unreleased" lists the earlier skills but not this one.

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M4 (usability) | major | SKILL.md:82 | "3D models export PNG with the method the spike validated (T-11)": T-11 is the graphical preview through noVNC, and it was inconclusive (3D view stays black). Headless PNG was validated by T-08 (ADR-0018: "PNG renders need no `xvfb-run`"). A producer following T-11 would look for a desktop setup that does not work. | "3D models export PNG headless (`openscad --hardwarnings -o build/x.png --autocenter --viewall`), as T-08 validated (ADR-0018); the GUI preview of T-11 is not available." |
| F2  | M4 (usability) | major | SKILL.md:57–59, 79, 119 (M4), 127 (m1) | The skill asks for one colour per kind of part and a legend in the 2D renders, and names SVG as the 2D render. Tested in `carousel-dev`: SVG export drops every `color()` (one black stroke, or one fill colour for the whole drawing via `-O export-svg/fill-color`) and unions overlapping shapes into one contour. The maintainer and reviewer cannot tell the kinds of part apart, and a collision disappears in the outline. Items M4 and m1 cannot be checked on an SVG. | Make the viewing render a PNG: top-down orthographic camera on the 2D geometry, for example `openscad --hardwarnings --projection=o --camera=0,0,0,0,0,0,<distance> --viewall --autocenter --imgsize=1200,800 -o build/<model>.png` (tested: colours and `text()` legend kept). Keep SVG (or DXF) for exact outlines and cut files only. Say so in section 3 and in the reviewer intro. |
| F3  | M4 (purpose: checks) | major | SKILL.md:66–67, 117–118 (M2) | "At least 24 phases per cycle" is too coarse for a 25 mm gap: one cycle moves a tray 165 mm (step) and 247 mm (transfer), so 24 samples are about 17 mm of travel apart on average, more than half the gap; a gap can close between two samples and the check still passes. The spike sampled at most 5 mm apart (T-13) and 1 mm (T-14). | Sample by travel: "sample so that no point moves more than 1 mm between two samples (or compute the minimum analytically), plus every phase boundary"; derive the sample count from the parameters; change M2 to match. |
| F4  | M4 (usability) | major | SKILL.md:79, 99–100, 108 (B1) | "Render every `.scad` file with `--hardwarnings`" does not say how for library files. Tested: `cad/lib/parameters.scad`-like files have no top-level geometry, so `-o x.svg` exits 1 ("not a 2D object") and B1 fails on a correct file; `-o x.echo` exits 0. ADR-0019's confirmation (CI runs every `.scad` file of `cad/`) needs one form that works for all files. | Gate every file with `openscad --hardwarnings -o build/<path>.echo <file>`, which also saves the CHECK log for B2; export SVG, PNG, STL, 3MF or DXF only for models and parts. Put the command in section 5 and the reviewer intro. |
| F5  | M4 | major | SKILL.md:106–125 | Section 10 and M4 ask a model skill to make its reviewer check each model against the scenarios and the parameters it traces to. Scenarios and decisions are covered (B4, M3), but for parameters the checklist only asks for a cited source (M1), not that the value agrees with it (K-xx, D-10, the framing tables, the working figures of `mechanism.md`). | Add an item (blocking, or major): "Every parameter's value equals its cited source, and every derived value (pitch, tray depth, item height) matches the design document's figure within its rounding, or the difference is reported (section 6)." |
| F6  | M4 (usability) | minor | SKILL.md:78, 99–100 | "Run OpenSCAD in the devcontainer image" gives no command, and a reviewer subagent usually runs on the host. CI tags the image `carousel-dev`. | Give the command: in the devcontainer terminal `openscad ...`; from the host, `docker build --tag carousel-dev .devcontainer` once, then `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad --hardwarnings ...`; quote `-D '$t=0.25'` so the shell does not expand `$t`. |
| F7  | M4 (usability) | minor | SKILL.md:79–81 | Frames are made "by setting the phase with `-D`". OpenSCAD has `--animate N` (tested: writes `name00000.svg` ... with `$t = i/N`), which is simpler for the render script; the phase boundaries still need their own `-D` runs if they do not fall on `i/N`. | Mention `--animate N -o build/<model>/frame.png` for the frames and `-D '$t=<boundary>'` for the boundaries. |
| F8  | M4 (purpose: checks) | minor | SKILL.md:67–68 | "Closing gaps at least the 25 mm of K-05" leaves out K-05's alternative ("or cannot be reached by a finger") and ADR-0023's guards: a sprocket nip behind a fixed guard would fail a check that it should pass. | "Closing gaps at least 25 mm (K-05, D-10), except gaps a guard of ADR-0023 makes unreachable, which the model lists as guarded with the guard that covers them." |
| F9  | M4 (purpose: checks) | minor | SKILL.md:62–69 | The examples of checks miss two things the traced documents ask of the first models: the reach of the front top tray (K-19, 255 mm, and K-16 heights; `mechanism.md` F5 and Q-03 say the 2D model settles R-25), and the cabinet range (SC-26 runs SC-08, SC-09 and others for each cabinet). Item M3 covers them generically. | Add "reach and height of the front top tray (K-16, K-19)" to the list, and "parameters set per cabinet (`-D` or a parameter set with `-p`/`-P`), and the checks run for each cabinet of the range (SC-26)". |
| F10 | B4b | minor | SKILL.md:90–92 | "The scenario overview's automation column": the overview in `docs/01-scenarios/README.md` has a "Checked by" column, and project-conventions section 6 puts the scenario-to-model links in the traceability matrix in `docs/03-testing/`. | "Once Step 3 creates the traceability matrix in `docs/03-testing/`, the model is listed there; until then its header cites the `SC-xx`." |
| F11 | M4 (consistency with section 9) | minor | SKILL.md:16–17, 37–41, 80–81 | The skill defers licences to project-conventions section 9 but the first `cad/` file and the first script are exactly the case section 9 singles out: `LICENSES/` has no `CERN-OHL-S-2.0.txt` nor `GPL-3.0-or-later.txt` yet, so `reuse lint` will fail. | Add to section 2: "The first file in `cad/` adds `LICENSES/CERN-OHL-S-2.0.txt`, the first script `LICENSES/GPL-3.0-or-later.txt` (`reuse download`); `reuse lint` passes." |
| F12 | M4 (usability) | minor | SKILL.md:44–45 | "`include` for parameters and `use` for modules and functions" misses OpenSCAD's main trap: a file pulled in with `use` does not see the caller's variables, so a `use`d `kinematics.scad` that needs the pitch must itself `include <parameters.scad>`. | Add that sentence. |
| F13 | M5 | minor | CHANGELOG.md | The earlier skills each have a line in "Unreleased"; this one has none. | Add "`openscad-modeling` skill (producer guide and reviewer checklist) and its reviewer report" in the commit that adds the skill. |
| F14 | M3 | minor | SKILL.md:54–55 | "No literal dimension in a module except 0, 1 and geometric constants" also forbids presentation values (legend text size, line width, label offsets), which no cabinet, material or framing criterion decides; it is stricter than project-conventions M3 and B5 of this skill without saying so. | "... except 0, 1, geometric constants and presentation values (text size, line width), which are named constants at the top of the file." |
| F15 | M4 (usability) | minor | SKILL.md:93–95 | "A framing change goes through its own record" does not say which: the framing skill, Q-04 for the estimated values, or an ADR. | "A framing change follows the `framing` skill (Q-04 for the estimated values) and, where a decision changes, an ADR." |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1  | pass | English; French only in the triggers |
| B2  | pass | `.claude/skills/openscad-modeling/SKILL.md`; the files it plans (`cad/lib`, `cad/parts`, `cad/assemblies`, `scripts/`, `build/`) are in the layout |
| B3  | pass | Nothing generated added; the skill writes renders to `build/` (ignored) |
| B4a | n/a | No scenario |
| B4b | pass | The skill requires headers to cite `SC-xx`, `P-xx`; F10 on where the link goes later |
| B5  | pass | No new tool: OpenSCAD and its version come from ADR-0010 and ADR-0018, the gate from ADR-0019 |
| B6  | pass | None |
| M1  | pass | Kebab-case folder and file names, `cad/` naming as section 3 |
| M2  | n/a | Not committed yet |
| M3  | pass | Millimetres and degrees; snake_case left to section 4; F14 |
| M4  | pass with corrections | Name, description, triggers, producer guide, numbered checklist by severity and render-first reviewer are there; parameter values not checked against sources (F5); usability gaps F1 to F4, F6 to F9, F11, F12, F15 |
| M5  | fail | F13 |
| M6  | pass | Nothing out of scope |
| M7  | n/a | No third-party material |
| M8  | n/a | No IDs |
| M9  | n/a | No bill of materials |
| M10 | n/a | No matrix yet |
| M11 | n/a | No branch |
| m1  | n/a | No relative links |
| m2  | n/a | No placeholder README |
| m3  | n/a | No photo |
| m4  | pass | UTF-8, LF, final newline |
| m5  | n/a | No reviewer report in the deliverable |

## Notes outside the checklist

- The structure (purpose, files, writing, checks, rendering, traceability)
  and the render-first, break-one-input reviewer steps (B3) suit the first 2D
  kinematic model of F1, F2 and F5 that `mechanism.md` asks for.
- The `echo("CHECK", name, value, limit, "ok")` line should be printed after
  its `assert()` so that "ok" never appears for a failing check; saving it
  with `-o build/<model>.echo` (F4) gives the result table the skill wants.
- The phase `t` covers one cycle; with the selector lever (ADR-0021) a cycle
  is a column step then a transfer, so the skill could say that the phase
  boundaries include the switch between F1 and F2 and the rest position (F3
  of `mechanism.md`).
