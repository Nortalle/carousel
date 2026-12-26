# Review: side-view 2D kinematic model (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling` (with the relevant items of
  `project-conventions`)
- Inputs: `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
  `cad/assemblies/side-view-2d.scad`, `scripts/render-side-view.sh`,
  `LICENSES/CERN-OHL-S-2.0.txt`, `LICENSES/GPL-3.0-or-later.txt`; traced to
  `docs/02-design/mechanism.md` (F1, F2, F5, F6, working figures), ADR-0020 to
  ADR-0024, `docs/00-framing/README.md` (target cabinet, K-05, K-16, K-19),
  `docs/00-framing/risks.md` (R-25), `docs/00-framing/scope.md` (D-08, D-10,
  D-12, D-14), `docs/01-scenarios/README.md`
- Verdict: changes required

## Checks run

All commands ran in the devcontainer image `carousel-dev` (OpenSCAD
2026.11-RC1), as
`docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev ...`.

1. Gate of every file: `openscad --hardwarnings -o build/review/<file>.echo`
   for `parameters.scad`, `kinematics.scad` and `side-view-2d.scad`: exit 0,
   no warning, no error. The model's log lists 9 CHECK lines, all "ok", and
   9 INFO lines.
2. `scripts/render-side-view.sh` from a removed `build/side-view-2d/`: 96
   frames (6 cycles x 16), 7 flap views, `checks.echo` and `index.html` in
   about 65 s; its log is identical to the gate's. Frames 000, 012 and the
   flap views at 90 and 180 degrees were looked at.
3. Breaking runs (repeated from the header and added):
   - `-D 'gap=20'`: the K-05 assert of `parameters.scad` fires.
   - `-D 'lug_height=40'`: "the bottom transfer loop goes 17 mm below the
     usable bottom" fires.
   - `-D 'lug_length=120'`: "a transfer loop leaves the usable depth" fires
     (not the lug-to-pin check, see F10).
   - `-D 'dog_height=40'`: the bottom transfer height check fires.
   - `-D 'front_clearance=3'`: all checks pass; the trays deepen to 231 mm and
     the reach becomes 268 mm.
   In every failing run OpenSCAD exited with status 0, for an `.echo` export
   and for a `.png` export (a blank 599-byte image is written). A warning
   (unknown variable, in a scratch file) does give status 1, and a failed
   assert in an STL export gives status 1 only because the top level is empty.
4. A probe file (`build/review/probe.scad`, not part of the deliverable) that
   includes `kinematics.scad` and computes:
   - the tray states over cycles 0 to 6: the state of cycle 6 equals the
     initial state, and the tray at the front top place is 2, 5, 4, 3, 0, 1
     over cycles 0 to 5, so every tray reaches it once;
   - the dog-to-lug clearance (axis-aligned box of each dog against each
     lug, 400 samples per phase): 0 mm in phase 1 (top loop dog 1 against the
     lug of the front top tray at t = 0, and the same contact at the bottom),
     51 mm in phase 2 outside the two pushing pairs, 0 mm (contact) for the
     pushing pairs;
   - the floor of the front top tray: 666.25 mm above the floor;
   - the top of the front top tray: 797 mm; the underside of the top rail:
     822 mm;
   - the depth range of the bottom transfer loop, 100.9 to 455.1 mm, against
     the back column bottom sprocket, 415.8 to 480.2 mm; the lowest point of
     the top transfer loop (dog tips), 726.25 mm, against the top of the top
     sprockets, 750.47 mm;
   - the bound of the `lug_height` assert: 7.2 mm as written, 11.2 mm when
     the pin radius is counted.
5. Hand checks of the kinematics: `next_state` steps the front column down
   and the back column up, then transfers front to back at the bottom and
   back to front at the top (ADR-0020); `slot_position` is continuous across
   the phase boundary and across cycles; the column pins sit at every place
   at t = 0 and t = 0.5 (pin top on the lug bottom); the loaded strands are
   the rear strand of the front loop and the front strand of the back loop,
   with both loops outside the transfer path; the dogs push the bottom tray
   backwards and the top tray forwards. Sampling: 496 samples per cycle, so
   0.66 mm of pitch and 1.0 mm of stroke between samples, with t = 0, 0.5
   and 1 included.
6. Parameters against their sources: carcass 560 x 720 mm and 18 mm boards
   (framing target cabinet), usable depth 520 mm and usable height 684 mm,
   pitch 164.75 mm, tray depth 222.5 mm, stroke 247.5 mm, item height
   100.75 mm, sprocket 52.44 mm (7 pins), reach 276.5 mm: all match the
   working figures of `mechanism.md` and R-25. K-19 255 mm and the accepted
   280 mm match K-19 and ADR-0024.
7. Licences: `LICENSES/CERN-OHL-S-2.0.txt` is identical to `LICENSE`;
   `LICENSES/GPL-3.0-or-later.txt` has the MD5 of the standard GNU text;
   `REUSE.toml` annotates `cad/**` and `scripts/**`. `reuse lint` could not
   be run: `reuse` is neither in the image nor on the host (F17).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B4 | blocking | `cad/lib/kinematics.scad:162-193`, `cad/assemblies/side-view-2d.scad:104-115` | The dogs push one face of the lug only: the bottom dog sits in front of the lug, the top dog behind it. Run backwards (D-12, SC-02 `@automated`, F2 criterion "both directions"), each dog moves away from the lug it last pushed, and no other dog sits on the other face (the next dog is a full stroke away, beyond the loop's end). As drawn, F2-A cannot reverse the cycle, which contradicts D-12; the model neither cites SC-02 nor runs a reverse cycle. | Give each dog two faces straddling the lug (a fork, with `part_clearance` each side), so that the lug enters and leaves it vertically during the column step; add a direction parameter, run the cycle backwards, and check that each transferred lug has a pushing face in both directions; cite SC-02. |
| F2  | M3 | major | `cad/assemblies/side-view-2d.scad` (no check) | The F2-A refutation item "a dog comes round between cycles without hitting the next tray" has no check. The probe finds 0 mm between parked dogs and the lugs that slide past them in phase 1 (front top tray against the top dog that pushed it, front bottom lug descending beside the parked bottom dog, back bottom lug rising beside the dog that pushed it): any play lands a lug on a dog top. The pushing engagement is 4 mm (dog top at lug mid-height, `lug_thickness / 2`). | Park the dogs at `part_clearance` from the lug path; add a check of every dog against every lug and tray over the whole cycle, except the pushing pair, at least `part_clearance`, and an engagement check (dog overlap of the lug face at least a named minimum). |
| F3  | B2, m3 | major | `scripts/render-side-view.sh:256, 267, 279`; skill gate | A failed assert leaves OpenSCAD's exit status at 0 for `.echo` and `.png` exports (checks run 3). The script therefore goes on after a failed check, writes blank frames with stderr discarded (`2>/dev/null`), and prints "Wrote 96 frames"; a CI job using the same gate would pass. The ERROR line only shows in `checks.echo`. | After the checks run, fail if `checks.echo` contains `ERROR:` (for example `! grep -q '^ERROR' "$out/checks.echo"`); stop discarding stderr. Report to the maintainer that the gate of the skill (section 5, ADR-0019) needs the same test; the skill is not changed by this review. |
| F4  | M3, B4 | major | `cad/assemblies/side-view-2d.scad:117-123` | Guards are drawn only as discs around the four column sprockets. ADR-0023 asks for guards over every loop and sprocket: the transfer loops and their sprockets, and the chain strands, have none. The skill asks the model to list each guarded gap and its guard; there is no list. In the side view the guard discs cover the lug and the pin at the top and bottom places, so a guard must lie in another width layer, which is not stated. | List each nip (column sprockets, transfer sprockets, dog against lug, pin against lug, flap against front) with its guard or its 25 mm gap; draw the transfer guards; add an INFO line deferring the guard-in-strip check of ADR-0023 to the plan view. |
| F5  | M3 | major | `cad/assemblies/side-view-2d.scad:80-85`, F5 | The trays have a full-height front wall. At the front top place the wall top is at 797 mm and the top rail underside at 822 mm: 25 mm of clear height above the wall. A 100.75 mm item standing on the floor at 666.25 mm must be lifted over a 131 mm wall within 155.75 mm, which cannot be done. Nothing checks that the opened flap gives a usable opening (F5, SC-07; ADR-0024 driver "the opening is free to load and unload"). | Make the front-wall height of the tray (or of the tray at the top place) a parameter and check that item height plus a hand allowance (estimate) fits between the wall top and the rail; report the result to the maintainer, since it may change the tray design. |
| F6  | M3 | major | `cad/assemblies/side-view-2d.scad` (no check); header line 7; script line 3 | The skill lists the reach of K-16 among the checks: the floor of the front top tray (666.25 mm, within 380-1200 mm) is not checked. The header cites SC-01 and the script says the trays come back after six cycles, but neither is asserted (the probe shows both hold). | Add `assert` and CHECK lines for K-16, for `state_at(tray_count) == initial_state`, and for every tray reaching slot 3 once in six cycles. |
| F7  | M3 | major | model scope, `mechanism.md` F1 | The F1 recommendation is "A with vertical guides that open at the transfer places"; the guides are not modelled, though they cross the lug path at the transfer places. The "loop plane" refutation item (a transferring lug must not cross a return strand or sprocket) is met by construction (both loops lie outside the transfer path) but no check states it. | Draw the guides with their openings and check them against the lugs and dogs, or record in the header that they are left to the next model; add a check that the lug path stays between the loaded strands (front loop entirely in front, back loop entirely behind). |
| F8  | M3 | major | `cad/assemblies/side-view-2d.scad:217-223` | The crossing INFO lines are incomplete. The bottom transfer loop also overlaps the back column bottom sprocket in depth (100.9-455.1 mm against 415.8-480.2 mm), and the top transfer loop reaches 24.2 mm into both top sprockets (dog tips at 726.25 mm, sprocket top at 750.47 mm); neither is reported. The reported 40.2 mm is right, but it is a height difference only, with no depth test. These crossings decide how many width layers the 20 mm strip needs, which can refute F1-A. | Compute the overlap of each pair of envelopes (column sprockets, transfer loops with dogs, lugs, pins, guards) in depth and height and print one INFO line for each crossing pair. |
| F9  | M6 | major | `docs/02-design/mechanism.md`, R-25 | The design document is not updated with the model's results: K-19 is not met even at the 3 mm minimum clearance (259.5 mm with the trays kept, 268 mm with deeper trays), so the 280 mm exception of R-25 applies; and the model gives 130.75 mm of item height if the carriers sit in the side strips, and the lug height range of 57-74.75 mm. The model also keeps `front_clearance = 20`, and `-D front_clearance=3` deepens the trays (derived from the usable depth), so it is unclear which design R-25 adopts. | Report to the maintainer, decide the clearance and whether the trays deepen, set `front_clearance` accordingly, and record the outcome in `mechanism.md` and R-25 (through the `framing` skill if a framing figure moves). |
| F10 | M3 | minor | `cad/assemblies/side-view-2d.scad:186-197` | The lug-to-pin check cannot fail for realistic values: the only pins near the lug path that it does not exclude are on the return strands, at least 33 mm away in depth by construction; with `lug_length=120` the transfer-depth check fires first. The header's breaking runs do not test it. | Keep it, but state in its comment what it guards against (a loop placed on the wrong side of its loaded strand), and record a breaking run that makes it fire. |
| F11 | B5 | major (lowered from blocking: drawn only, no check uses it) | `cad/assemblies/side-view-2d.scad:68` | The plinth set-back, a cabinet dimension, is the literal 60 in `carcass()`. | Move it to `parameters.scad` as an estimate (`plinth_setback`). |
| F12 | m2 (producer guide 3) | minor | `cad/assemblies/side-view-2d.scad:129-135` | Presentation literals in `legend()` (60, 40, 28, 4, 1.2) are not named constants. | Name them at the top of the model with the other presentation constants. |
| F13 | M1 | minor | `cad/lib/parameters.scad:93-94` | The assert "the bottom sprocket would leave the usable height" omits the pin radius: its bound is 7.2 mm where the geometry needs 11.2 mm. The CHECK of the model catches the case, so the assert is wrong but harmless. | Add `pin_radius` to the bound, or remove the assert and rely on the model's check. |
| F14 | M1 | minor | `cad/lib/parameters.scad:17, 35` | `front_thickness = 18` cites the framing range but is not marked as an estimate (R-25 calls it an estimate). Outside the checklist: the pin spacing of 164.75 mm is 12.97 pitches of ISO 606 08B chain (13 links make 165.1 mm), and a 13-tooth sprocket has a 53.07 mm pitch diameter, not 52.44 mm. | Mark `front_thickness` as an estimate; note in `mechanism.md` that the pitch or the place spacing must become a whole number of chain links before parts are drawn. |
| F15 | M4 | minor | `cad/assemblies/side-view-2d.scad:92, 126` | The legend says "white: item space", but the item space renders light grey in every frame; the tray swatch shows one colour for six trays. Otherwise the renders show what the header says and are readable. | Say "light grey: item space", or draw it white and opaque. |
| F16 | project-conventions M5 | minor (lowered from major: it affects no decision) | `CHANGELOG.md` | The first model, render script and licence texts are not in the "Unreleased" section. | Add an entry when the deliverable is frozen. |
| F17 | producer guide 2 (licences) | minor | `.devcontainer/` | `reuse lint` could not be run: `reuse` is not in the `carousel-dev` image nor on the host. The annotations in `REUSE.toml` cover the new files and the licence texts are the standard ones, so it would very likely pass. | Run `reuse lint` before the freeze (or add `reuse` to the image through its own change). |

## Checklist results

`openscad-modeling`:

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All three files gate with `--hardwarnings`, no warning or error |
| B2 | pass | All 9 claimed checks run, pass and are logged; the exit status does not show a failure (F3) |
| B3 | pass | Repeated `gap=20` and `lug_height=40`, both fire; also `lug_length=120`, `dog_height=40` |
| B4 | fail | F1 (reverse direction, D-12); F4 (guards, ADR-0023) |
| B5 | pass with finding | F11, lowered: drawn only |
| M1 | pass with findings | Values match their sources and the working figures; F13, F14 |
| M2 | pass | Pure functions of the phase; 0.66 mm and 1.0 mm sampling with the boundaries |
| M3 | fail | F2, F4, F5, F6, F7, F8, F10 |
| M4 | pass with finding | F15 |
| M5 | pass | Headers cite SC, functions, ADRs, risks and the render commands; SC-02 and SC-07 missing (F1, F5) |
| M6 | fail | F9 |
| m1 | pass | One colour per kind of part; first model, so no comparison |
| m2 | pass | No unused parameter or module found (`worktop_thickness` drawn only, as stated) |
| m3 | pass | Works from a removed `build/side-view-2d/` |

`project-conventions` (relevant items):

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All English |
| B2 | pass | `cad/lib/`, `cad/assemblies/`, `scripts/`, `LICENSES/` |
| B3 | pass | Renders in `build/`, ignored by git |
| B4b | pass | SC IDs cited; no part yet |
| B6 | pass | None |
| M1 | pass | kebab-case file names, `side-view-2d.scad` as the skill names it |
| M3 | pass | mm and degrees, snake_case identifiers |
| M5 | fail | F16 |
| M7 | pass | No third-party material |
| m4 | pass | ASCII, LF, no trailing whitespace |
| others | n/a | No commit, skill, BOM or matrix in this change |

## Notes outside the checklist

- The INFO lines were checked: the lug height range (57 to 74.75 mm, both
  loops move one-for-one with `lug_height`), the three reach figures
  (276.5, 259.5 and 268 mm), the tray depth for K-19 (218 mm), the pin
  crossing of the dogs at the start of a transfer, and the item heights
  (100.75 and 130.75 mm) are correct. The bottom crossing figure is correct
  but incomplete (F8). "Open flap stands out by 18" echoes `front_thickness`
  rather than measuring the drawn flap; it is right for this hinge on the
  outer bottom edge, and slightly at odds with ADR-0024's "neither stands
  out".
- The flap swing check is correct for a pivot on the outer bottom edge (the
  inner top corner rises by 0.9 mm, leaving 2.1 mm under the worktop). The
  closing gaps of the flap (against the fixed front when it hangs, against
  the carcass when it closes) are K-05 gaps and ADR-0024 names the pinch;
  they belong in the guarded-gap list of F4.
- The confirmation of F2-A that the maintainer expects from this model does
  not hold yet: F1 and F2 must be answered first.
