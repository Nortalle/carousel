# Review: side-view 2D kinematic model, second pass (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
  `cad/assemblies/side-view-2d.scad`, `scripts/render-side-view.sh`; read
  against the first report `docs/reviews/02-openscad-modeling-side-view-2d.md`
  (F1 to F17) and the maintainer's decisions of 2026-12-26: trays 218 mm deep
  with a 3 mm front clearance (K-19 reach 255 mm), a 40 mm low front wall with
  side walls sloping up to full height at the lugs, forks of two dogs
  straddling the lug for both directions (D-15, ADR-0025); traced to
  `docs/02-design/mechanism.md`, ADR-0020, ADR-0021, ADR-0023, ADR-0024,
  K-05, K-16, K-19, R-25.
- Verdict: **approved with corrections**. No blocking finding; three major
  findings (N1 fork play, N2 sloped side walls and the top transfer forks,
  F4 guarded-gap list still incomplete) to answer before the freeze.

## Checks run

All in the devcontainer image `carousel-dev`, as
`docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev ...`.

1. Gate of every file, `openscad --hardwarnings -o build/review-r2/<file>.echo`
   for `parameters.scad`, `kinematics.scad`, `side-view-2d.scad`: exit 0, no
   warning, no error. The model logs 15 CHECK lines, all "ok", and 12 INFO
   lines.
2. `scripts/render-side-view.sh` from a removed `build/side-view-2d/`: 96
   frames, 7 flap views, `checks.echo`, `index.html` (about 4 min on this
   host); `checks.echo` is identical to the gate's log. Frames 000 (phase 1)
   and 012 (mid-transfer) were looked at: trays with the low front wall and
   sloping side walls, lugs, pins, both loops, the forks straddling the lugs,
   guard discs on all eight sprockets, and the legend are readable.
3. Breaking runs (each prints an `ERROR:` line in the `.echo` file; OpenSCAD
   still exits 0):
   - `-D 'gap=20'`: K-05 assert of `parameters.scad` fires.
   - `-D 'lug_height=40'`: "the bottom transfer loop goes 13 mm below" fires.
   - `-D 'part_clearance=0'`: the fork engagement check fires.
   - `-D 'front_wall_height=120'`: the SC-07 check fires (231.75 > 155.75).
   - `-D 'dog_engagement_min=10'`: the fork engagement check fires.
   - `-D 'lug_thickness=75'`: the dog-to-lug clearance check fires.
   - `-D 'lug_length=60'`: "the straight strand is shorter than the fork
     travel" fires.
   - `-D 'tray_depth_for_reach=230'`: the K-19 check fires (267 mm).
   - `-D 'front_thickness=30'` and `-D 'dog_height=12'`: all checks pass;
     with the thicker front the tray silently becomes 206 mm (N3).
   - `-D 'pins_per_loop=8'`: the lug-to-pin check still passes (85.9 mm);
     no realistic run made it fire (F10).
4. A probe (`build/review-r2/probe.scad`, not part of the deliverable) that
   includes `kinematics.scad`:
   - top transfer loop, front sprocket: 71.8 mm behind the tray front and
     105 mm above the tray bottom at the front top place, where the sloping
     side wall is 113.7 mm high; the dogs swinging round it reach 53.0 mm
     above the side-wall line (dog tips sampled over a cycle), its guard
     envelope 63.8 mm; the front top column sprocket guard stays 5.1 mm
     under the line;
   - fork total play: 10 mm (2 x `part_clearance`), no lead-in.
5. Hand checks: the fork centres follow the lug exactly through phase 2
   (both faces at 5 mm); the waiting fork sits at the lug position at t = 0
   at both ends, so lugs enter and leave vertically; fork positions are
   continuous across cycles, so the cycle run backwards is the forward one
   reversed and each fork carries its lug back (D-12). Sampling: 486 samples
   per cycle, 1.0 mm of stroke and 0.68 mm of pitch apart, transfers 0.5 mm,
   with t = 0, 0.5 and 1.
6. Parameters against the decisions: `front_clearance = 3`, tray depth 218,
   stroke 243, back gap 51, reach 255, `front_wall_height = 40`,
   `side_full_x` at the lug front edge: all match D-15. `reuse` is still in
   neither the image nor the host (F17).

## Status of the first review's findings

| ID | Status | Note |
| --- | --- | --- |
| F1 | addressed | Forks straddle the lug (`fork_half`), engagement check on both faces, SC-02 and D-12 cited, the viewer runs backwards. No direction parameter, but positions are pure functions of the phase and the reversed cycle is checked by symmetry; the physical play is N1. |
| F2 | addressed | Dog-to-lug check over the whole cycle (5 mm) and engagement minimum (8 mm against 6 mm). Dogs against tray bodies are left out: they sit in the side strip (plan view). |
| F3 | addressed in the script | The script stops on `ERROR` and no longer discards stderr; the header says OpenSCAD exits 0. The gate of the skill and CI is still the exit status (see N5). |
| F4 | partly | Transfer guards drawn and an INFO list of nips; still missing: dog against lug, pin against lug, flap against fixed front and carcass, and the fact that the guard discs cover the lug path in the side view (so guards sit in another width layer). Stays major, with N2. |
| F5 | addressed | `front_wall_height`, `hand_allowance`, SC-07 check (4 mm margin). |
| F6 | addressed | K-16 and SC-01 checks. |
| F7 | addressed / deferred | Loop-plane check added; guides deferred in the header and an INFO line. |
| F8 | partly | Crossings of the transfer loops with the four column sprockets computed; forks against pins stated as text; guards, column pins and strands against the transfer loops not computed. Acceptable as the plan view's input (minor). |
| F9 | addressed | `front_clearance = 3`, D-15, R-25 and "Side-view model results" in `mechanism.md`; the working-figures table is stale (N4). |
| F10 | partly | Comment added; no breaking run recorded, and none found. |
| F11 | addressed | `plinth_setback` in `parameters.scad`. |
| F12 | addressed | Legend constants named; `+ 4` and `* 1.2` in `legend()` remain (trivial). |
| F13 | addressed | `pin_radius` in the bound. |
| F14 | addressed | `front_thickness` marked estimate; chain-link INFO and note in `mechanism.md`. |
| F15 | not addressed | Legend still says "white: item space"; it renders pale grey over the tray tint. |
| F16 | addressed | CHANGELOG entry. |
| F17 | open, not deferred | `reuse lint` still not run. |

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| N1 | M3, B4 | major | `kinematics.scad:96-104`, `side-view-2d.scad:231-255` | The fork is modelled centred on the lug, 5 mm on each face, through the whole transfer. Physically the pushing dog touches the lug: a transfer ends with the tray up to `part_clearance` off its place, the lug leaves its fork rubbing one face (0 mm) with 10 mm on the other, and the next lug must meet the waiting fork within +/-5 mm, set by the guide openings (not modelled) and by where the transfer loop stops (ADR-0021). Reversing loses 10 mm of travel. None of this is checked, so the "5 mm both sides" and "no dog closer than 5 mm" results are the nominal case only. | Shift the lug by `part_clearance` toward the pushing dog at the end of each transfer (both directions) and check entry and exit against a named positional tolerance (estimate), or give the dogs a lead-in and check it; print the lost motion at reversal as INFO; report the tolerance to `mechanism.md` and ADR-0025. |
| N2 | M3, B4 (ADR-0023) | major | `side-view-2d.scad:84-89, 129-138, 302-303` | The sloping side walls of D-15 open the side strip above the wall line at the front top place, where the user's hand is. The top transfer loop's front sprocket sits 72 mm behind the tray front and 105 mm up; the forks swing round it up to 53 mm above the side-wall line (guard envelope 64 mm) during phase 2. The handle lock stops motion while the flap is open, but ADR-0023 asks for guards as the second barrier, and this nip is neither in the nip list nor checked. | Add a check (or INFO) of moving parts above the side-wall line at the front top place, list "top transfer front sprocket and forks, behind the low side wall" with its guard, or move the sprocket or `side_full_x` so the wall covers it; report it with F4. |
| N3 | B3, M1 | minor | `parameters.scad:60-63`, `side-view-2d.scad:272` | The tray depth is derived from K-19, so the reach check always gives 255 mm and cannot fail on a real input; a thicker front (`front_thickness=30`) silently shrinks the tray to 206 mm instead of failing against the 218 mm decided in D-15. Reach equals the limit with 0 mm of margin on two estimates (front 16-19 mm, clearance 3 mm). | Make `tray_depth = 218` an input citing D-15, assert it fits the usable depth, and let the K-19 check guard it; print the reach margin as INFO. |
| N4 | M6 | minor | `docs/02-design/mechanism.md:19-31` | The working-figures table still gives the 222 mm tray, 247 mm stroke and 520 mm usable depth; the model now uses 218, 243 and 537 mm (back gap 51 mm). | Update the table, or mark it as the T-19 figures superseded by the model results section. |
| N5 | B2 | minor | skill section 5, CI | OpenSCAD exits 0 on a failed assert (confirmed again); the script now tests for `ERROR`, but a gate relying on the exit status (skill section 5, ADR-0019, CI) still passes a failing model. | Report to the maintainer; change the skill and CI gate to also fail on `ERROR` in the log, through their own change. |
| N6 | m1, M4 | minor | `side-view-2d.scad:141` | F15 not addressed: "white: item space" while it renders pale grey. | Say "pale: item space", or draw it opaque white. |
| N7 | producer guide 2 | minor | `.devcontainer/` | F17 still open: `reuse lint` not run. | Run it before the freeze or add `reuse` to the image. |
| N8 | M3 | minor | `side-view-2d.scad:257-266` | F10 remains: the lug-to-pin check has no recorded breaking run and none was found. | Record one (for example a `-D` that puts a return-strand pin in the lug path), or replace it by an INFO line. |

## Checklist results

| Item | Result | Note |
| --- | --- | --- |
| B1 | pass | Three files gate with `--hardwarnings` |
| B2 | pass | 15 CHECK lines run, pass and are logged; exit status caveat (N5) |
| B3 | pass | Eight breaking runs fire, including the header's four |
| B4 | pass with findings | D-15 and ADR-0025 geometry match; guarding (N2, F4) and fork play (N1) incomplete |
| B5 | pass | No decided dimension as a literal outside `parameters.scad` |
| M1 | pass with finding | Sources cited, estimates marked; N3, N4 |
| M2 | pass | Phase functions; 1.0 / 0.68 / 0.5 mm sampling with boundaries |
| M3 | fail | N1, N2, F4 |
| M4 | pass with finding | Renders readable, legend present; N6 |
| M5 | pass | Header cites SC-01, SC-02, SC-07, SC-08, SC-09, SC-46, F1, F2, F5, F6, ADRs, D-12, K-xx, R-xx, render commands |
| M6 | pass with finding | Results in `mechanism.md`, D-15, R-25; N4 |
| m1 | pass | One colour per kind of part |
| m2 | pass | No unused parameter or module found |
| m3 | pass | Works from a removed `build/side-view-2d/` |
