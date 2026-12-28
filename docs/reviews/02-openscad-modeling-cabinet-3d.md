# Review: the whole unit in 3D, `cabinet-3d.scad` and its render scripts (openscad-modeling)

- Date: 2026-12-28
- Reviewer: subagent, skill `openscad-modeling` (file placement, naming,
  licences and report shape from `project-conventions`)
- Inputs (uncommitted working tree): `cad/assemblies/cabinet-3d.scad` (new),
  `scripts/render-cabinet-3d.sh` (new), `scripts/cabinet-3d-viewer.py` (new),
  the refactors in `cad/lib/transfer.scad`, `cad/lib/colours.scad`,
  `cad/assemblies/transfer-line-2d.scad`, `cad/assemblies/side-view-2d.scad`,
  `cad/parts/shaft-plate.scad`, and the entries in `CHANGELOG.md` and
  `docs/02-design/README.md`
- Verdict: approved with corrections

The producer edited `scripts/render-cabinet-3d.sh` during the review (01:37,
after the end-to-end run below): the side strip's camera moved from
`290,40,475,84,0,6,1650` to `290,40,480,84,0,6,2050` and its caption got
shorter. In the first run the close-up cut off the top shaft and the worm, and
its caption ran past both edges of the 1280 px frame. The reviewer rendered
the new camera again (`side-strip-a-v2.png`): the whole strip fits now, and
the new caption measures 1038 px at 26 pt. Those two defects are fixed and
are not listed below. The rest of the script did not change, and neither did
`cabinet-3d.scad` (same check log before and after).

## How it was reviewed

All runs used the `carousel-dev` image, from the repository root, writing to
`build/review-cabinet/`:

- Gate of every touched or dependent file:
  `openscad --hardwarnings -o build/review-cabinet/gate/<name>.echo <file>`
  for cabinet-3d, transfer-line-2d, side-view-2d, shaft-plate,
  drive-layout-2d, tray-3d, tray-side-3d, frame-bracket, lug, runner-rail,
  side-frame, top-frame, top-lug-rail, tray-box, `colours.scad` and
  `transfer.scad`. Result: none has a WARNING or an ERROR. CHECK counts:
  cabinet-3d 2, transfer-line-2d 35 (as the CHANGELOG says), shaft-plate 40
  (as the CHANGELOG says), side-view-2d 31, drive-layout-2d 30, tray-3d 1,
  tray-side-3d 1, frame-bracket 2, lug 9, runner-rail 3, side-frame 3,
  top-frame 6, top-lug-rail 4, tray-box 8.
- Refactor checked against HEAD: `git archive HEAD cad` was unpacked into
  `build/review-cabinet/head`, and transfer-line-2d, side-view-2d,
  shaft-plate, drive-layout-2d, tray-3d, lug, top-frame and tray-box were
  gated there. All eight `.echo` logs are byte-identical to the working
  tree's. The top-view PNGs of side-view-2d and transfer-line-2d differ in
  0 pixels (`compare -metric AE`).
- Breaking runs on cabinet-3d. `-D strip_framing=83` stops: "the side
  strip's layers need 108.3 mm, over the 108 mm". `-D cross_chain_x=560`
  stops: "the cross chain leaves the carcass's inner box by 6.3 mm". The
  reviewer's own `-D handle_z=108` stops: "the lock disc leaves the
  carcass's inner box by 32 mm". `-D flap_edge_z=200` passes, as expected,
  because the flap is not checked.
- Cabinet range (SC-26): the smallest cabinet (`carcass_width=400
  carcass_depth=460 board_thickness=16`) stops in `parameters.scad:612`
  ("K-05: back gap below 25 mm"). The largest (`900 / 590 / 800 / 19`)
  stops in `parameters.scad:603` (the pitch leaves less than the closing
  gap between trays).
- Derived values probed: stroke 254 mm, pitch 165.1 mm, strip need 108.3 mm
  against 109 mm, `z_link` 95.6 to 104.2 mm, plate face at 102.3 mm.
- End to end: `docker run ... -e OUT=build/review-cabinet/run -e
  FRAMES_PER_CYCLE=4 carousel-dev scripts/render-cabinet-3d.sh` wrote 110
  frames, 4 views and `viewer.html` (157 062 triangles, 1.2 MB). Then, on
  the host, `OUT=build/review-cabinet/run scripts/render-cabinet-3d.sh
  video` captioned the frames and wrote a 1280 × 720 MP4 of 110 frames
  (9.2 s) in 9 s. The reviewer looked at the four still views and at
  contact sheets of the orbit, all 24 cycle frames, the strip close-up and
  the flap frames. `viewer.html` was opened in a browser: it turns, zooms,
  and its check box hides the see-through parts.
- The script's check gate was simulated with a broken input (F1).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | m3, producer guide §4 ("a gate or script must also fail when the output holds a line starting with ERROR") | major | `scripts/render-cabinet-3d.sh:52-53` | With `-o checks.echo`, OpenSCAD writes the `ERROR:` line to the `.echo` file, not to stdout or stderr. `log.txt` stays empty, so the gate's `grep "^(ERROR\|WARNING)" log.txt` never fires. The other half of the gate (`! grep -q CHECK checks.echo`) is useless once check 1 has printed its line. A failing check 2 therefore passes silently, and the script renders the video, the views and the viewer from a failing model. Verified: with `-D cross_chain_x=560` the log holds 0 bytes, `checks.echo` holds 1 ERROR, and the gate passes. `render-side-view.sh` and `bom.sh` grep the `.echo` file and are correct. | Grep the echo file as `render-side-view.sh` does: `if grep -qE "^(ERROR\|WARNING)" "$out/checks.echo" "$out/log.txt" \|\| ! grep -q CHECK "$out/checks.echo"`. Correct the header's "look for ERROR: in the output" to "in the .echo file". |
| F2  | M4 | major | all renders: `render-cabinet-3d.sh`, `cabinet-3d-viewer.py` | No render has a legend: not the video, not the four views, not the 3D viewer. The model uses about 25 colours, and some are close or equal: the dogs and the handle are both `#c0392b`, the transfer loops and the transfer line are both greens, the drive and its shafts are both purples. Without a legend the maintainer cannot tell a coupler from a worm wheel, or a clutch from a spur. The skill asks for "a legend" (M4), and the 2D models have one. | Generate a legend once from the colours actually used (the 3MF's `basematerials` with names, or a list in the script). Show it as a side panel in `viewer.html`, and as a strip composited onto the still views and the captioned frames with ImageMagick (or rendered as a legend PNG next to them). Name each kind as `colours.scad` does. |
| F3  | M4 | major | `render-cabinet-3d.sh` §2 (six cycles, camera `300,300,470,66,0,300,2600`) | The sequence meant to explain the mechanism shows only the front column. The back column, which the caption says moves up, is hidden behind the front trays. The top transfer happens behind the flap, which is drawn almost opaque (alpha 0.85). The bottom transfer is barely visible through the front. At 12 fps with 24 frames a cycle, each phase lasts 1 s and nothing holds at the phase boundaries. A viewer cannot see the counter-moving columns or the transfers that define ADR-0020 and ADR-0021. A trial render with the carcass and plates left out (`try-cut.png`) still hides the back column: side B's strip and the front trays block the view. | Add a `show_strip = [true, true]` (or `show_side_b`) view switch to the model. Add a video segment seen square from side B, with the carcass and side B's strip left out, so that both columns and both transfers read as in the 2D side view. Hold 4 to 6 frames at each phase boundary (t = 0, 0.5). Draw the flap more transparent while the trays move (`colour_flap` alpha about 0.35, or a view parameter). |
| F4  | M3, M6 | major | `cabinet-3d.scad:23-25`, check 2 (`:82-120`) | This is the first model of the whole unit, and its check 2 is exactly what SC-26 asks: "And the unit fits inside the carcass". The skill says that once a model covers the whole unit, its checks run for the reference, smallest and largest cabinets. The header does not cite SC-26, and nothing runs the other two cabinets. Run by the reviewer: the smallest cabinet stops at `parameters.scad:612` (K-05 back gap) and the largest at `parameters.scad:603` (pitch against tray height), before the 3D checks are reached. So the design does not yet adapt to the range (K-10). No design document says so. | Cite SC-26 (and K-10) in the header. Add the three cabinets' runs to the render script or to a listed command, each expected to pass. Until the parameters adapt, say openly in the header and in `docs/02-design/README.md` that SC-26 fails for the smallest and largest cabinets and where. Report it to the maintainer as a moved framing figure (M6), so it is fixed or deferred by decision. |
| F5  | M2 | minor | `cabinet-3d.scad:83, 90` | The comment says the trays are "sampled at most 1 mm of travel apart". With 401 samples over one cycle, phase 2 moves the 254 mm stroke over 200 samples, which is 1.27 mm apart. The result is still exact: positions are monotonic within each phase, their extremes lie at t = 0, 0.5 and 1, and the samples include those. The sample count is also an unnamed literal. | Reword: "the trays' extremes lie at the phase boundaries, which the samples include". Or name a `sample_count = ceil(2 * max(stroke, pitch))` and use it. |
| F6  | M3 | minor | `cabinet-3d.scad:82-88` | The comment says check 2 boxes "every part drawn in both strips". It does not box the shaft plates, the blocks, the spacer discs, C3's bridge, the pins, the sprocket discs, the trays' side frames or the flap. The plate (533 × 682 mm) is the largest of these. Its place is checked in `shaft-plate.scad`, but the claim here is wider than the check. | Add the plate's box (`plate_x`, `plate_y` from `shaft-plate.scad`, layer `z_plate`) and the blocks' boxes, or reword to list what is boxed and what is checked elsewhere. |
| F7  | M5 | minor | `cabinet-3d.scad:23-25` | The header cites no risks. R-41 (the crank's sweep, the AS-08 the INFO line quotes) and R-12 (the cabinet range) apply. Lowered from major: the omission affects no decision. | Add "R-12, R-41" to "Traces to". |
| F8  | M5 (`project-conventions`) | minor | `CHANGELOG.md` (new entry) | "the trays through a cycle and 99 parts' boxes" overcounts by one. The log says 99 boxes, one of which is the trays: 98 parts' boxes plus the trays. | Write "the trays through a cycle and 98 parts' boxes (99 boxes)". |
| F9  | m3 | minor | `render-cabinet-3d.sh:61-129` | (a) The four still views and the 3MF export are not checked for ERROR or WARNING the way `frame()` checks frames: `set -e` sees only the exit status. (b) `rm -rf "$out"` deletes whatever `OUT` names, with no guard. (c) With an odd `FRAMES_PER_CYCLE` the phase label goes wrong: at 5 frames, t = 0.4 is labelled phase 2. The label should follow `t < 0.5`. (d) The crank turns 30° a frame whatever the frame rate: 2 turns a cycle at 24 frames, a third of a turn at 4. Neither figure is the drive's real number of turns per cycle, yet the video presents it as the crank driving the cycle. | (a) Run the views and the 3MF through the same checked helper as `frame()`. (b) Refuse an `OUT` outside `build/`. (c) Label with `awk` on `t < 0.5`. (d) Derive the crank's angle per frame from the drive ratio (`drive-train-2d.scad`), or say "illustrative" in the caption. |
| F10 | m1, m2 | minor | `cad/lib/colours.scad:27, 40`; `cad/assemblies/side-strip-plan-2d.scad:45-46`; `cabinet-3d.scad:194-195`; `transfer-line-2d.scad:140` | After the move, `colours.scad` holds `colour_carcass` and `colour_carcass_side` with the same value. `side-strip-plan-2d.scad` still defines its own `colour_carcass`, and a scalar `colour_tray` that now shares its name with the library's list of six; it would clash if that file ever included `colours.scad`. `colour_dog` and `colour_handle` are the same red, and the 3D model now shows them side by side. `is_in` is defined in both `transfer-line-2d.scad` and `cabinet-3d.scad`. `clutch_names` repeats five names of `line_parts()`: renaming a part in `transfer.scad` would silently drop its clutch colour. | Keep one carcass colour, and make `side-strip-plan-2d.scad` include `colours.scad` (rename its tray-wall colour). Give the dogs or the handle another hue. Move `is_in` to `transfer.scad`, and add a kind (or a clutch flag) to each `line_parts()` entry instead of matching names. |
| F11 | M4 | minor | `scripts/cabinet-3d-viewer.py` (draw loop, `GLASS`) | The viewer opens with the see-through parts shown. They are drawn with both faces, without depth sorting, at alphas from 0.18 to 0.4, so the effective opacity piles up: side A's strip is washed almost white behind its plate and the carcass side, and the whole model looks pale. Whether a part is see-through is decided by `alpha <= 0.41`, which would hide any future part whose own colour is faint (the colours `colour_guard`, `colour_tray_wall` and `colour_context` already exist). | Cull back faces (`gl.enable(gl.CULL_FACE)`) for the see-through pass, or start with the box unchecked. Have the script pass the list of see-through colours (the `*_see` colours) instead of an alpha threshold. |

## Checklist results

### openscad-modeling

| Item | Result | Note |
| ---- | ------ | ---- |
| B1 | pass | 16 files gated with `--hardwarnings`: no WARNING, no ERROR. |
| B2 | pass | Both checks of cabinet-3d run and print CHECK lines. The other files' counts are unchanged from HEAD, with identical logs. The render script's own gate is defective (F1), but the model's checks run. |
| B3 | pass | Both header breaking runs repeated and fired. A third (`handle_z=108`) also fires. |
| B4 | pass | Across the width, each layer sits at `wall_y ∓ z`, with z counted from the tray wall as `a2_layers_from_tray` counts it. The tray wall is at `strip_framing + gap` = 109 mm. The shaft plate's outer face is at 108.3 mm, so it stands 0.7 mm off the carcass side (see notes). Side B mirrors side A and uses `line_parts(1)` (ADR-0043: one more idler). The handle is low on side A in the front region, and the crank parks pointing down, 140 mm out, matching AS-08 (ADR-0045). The cross chain and the handle chain lie in planes across the width between shafts along the depth (ADR-0039, ADR-0045). The flap spans the trays and the K-05 gaps and opens down from the top place. Kinematics come from `kinematics.scad` (ADR-0020, ADR-0021). The geometry contradicts no decision. |
| B5 | pass | No cabinet, material or fabrication dimension is a literal. Only presentation literals remain: the mat's 1 mm inset and the 400 samples (F5). |
| M1 | n/a | No parameter added. Presentation constants are named at the top. |
| M2 | pass (F5) | Positions are functions of `cycle` and `phase`. The crank's angle is a separate view parameter, as documented. Extremes are exact; the comment overstates the sampling. |
| M3 | fail | SC-26's cabinet range is not run (F4). Check 2 covers fewer parts than it claims (F6). |
| M4 | fail | No legend (F2). The cycle sequence hides the back column and the transfers (F3). The viewer is washed out by default (F11). The strip close-up's crop and caption overflow were fixed during the review. |
| M5 | fail (minor) | No risks cited (F7). SC-26 is missing (F4). |
| M6 | fail | SC-26 fails for the smallest and largest cabinets, and no design document reports it (F4). |
| m1 | fail | Duplicate carcass colour, the plan view's own colours, dogs and handle the same red (F10). |
| m2 | fail | `is_in` duplicated, `colour_carcass_side` duplicated (F10). |
| m3 | fail | The script runs from a clean `build/` (OUT created, both steps work), but its check gate misses failures (F1) and the views are unchecked (F9). |

### project-conventions

| Item | Result | Note |
| ---- | ------ | ---- |
| B1 | pass | All new text is English. |
| B2 | pass | `cad/assemblies/`, `cad/lib/`, `scripts/`: as the layout says. |
| B3 | pass | Renders, the 3MF, the MP4 and the HTML go to `build/`, which `.gitignore` ignores. |
| B4a | n/a | No scenario changed. |
| B4b | pass | The header cites SC, F, ADR and P-xx IDs (SC-26 missing, F4). |
| B5 | pass, with a note | ffmpeg and ImageMagick are new tools of the render chain, and they are not in the devcontainer, while CLAUDE.md says "All development inside the devcontainer". The script states the gap openly and the frames, views and viewer work without them, so this is a note, not a blocking finding (see notes). |
| B6 | pass | No secret or personal data. |
| M1 | pass | Kebab-case file names. The report is named `02-openscad-modeling-cabinet-3d.md`. |
| M2 | n/a | Not committed yet. |
| M3 | pass | mm and degrees; snake_case identifiers. |
| M5 | pass (F8) | CHANGELOG updated; one count is off. |
| M6 | pass | Nothing out of scope. |
| M7 | n/a | No third-party material. The viewer is written from scratch, with no library. |
| M8 | pass | No ID reused. |
| M9, M10 | n/a | No BOM change; no matrix yet. |
| m1 | pass | The new link in `docs/02-design/README.md` resolves. |
| m4 | pass | UTF-8, LF, final newline, no trailing whitespace. The scripts are executable. |
| m5 | pass | This report follows the format. |

## Notes outside the checklist

- Video tooling. The MP4 step needs ffmpeg and ImageMagick on the host,
  outside the devcontainer that CLAUDE.md and ADR-0018 make the place of all
  development. Either add both to `.devcontainer` (pinned) with a short ADR
  or an amendment to the toolchain ADR, so CI can produce the video for the
  site, or drop the MP4. The other option is an HTML frame player like the
  one `render-side-view.sh` writes, which needs no new tool. The
  hand-written WebGL viewer is the "3D view" the site plan foresees. It is
  covered by the skill's "a script writes an HTML viewer to build/", but its
  choice over a library such as `<model-viewer>` could be recorded when the
  site is built (Step 4).
- The 3D drawing anchors the strip to the tray wall, so the shaft plate
  stands 0.7 mm off the carcass side (109 against 108.3 mm). The plate is
  drawn without its routed track, so the link chain (z 95.6 to 104.2 mm)
  enters it by 1.9 mm. Both are visual only.
- Check 1 repeats the checks of `tray-side-3d.scad:32` and
  `side-strip-plan-2d.scad:185` on the same stack. That is harmless, and the
  3D placement depends on it.
- The refactor is behaviour-neutral: identical check logs and
  pixel-identical 2D renders against HEAD.
- Rendering cost at the default 24 frames a cycle: 270 frames at 1280 × 720,
  22.5 s of video at 12 fps. The review run (110 frames) took a few minutes
  in the image.

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | The script runs every OpenSCAD call (checks, frames, views, 3MF) through one `run()` helper that fails on an ERROR or WARNING line in the log or in the `.echo` file, or an empty output. Confirmed when a render was spoiled on purpose by a temporary revert of the libraries: it stopped at frame 127. Header wording fixed. |
| F2 | The model echoes a `LEGEND` row per kind of part, its colour taken from `colours.scad`; the script draws a legend panel beside every captioned frame and still view (`*-legend.png`), and the viewer lists it. The handle's colour is now `#c2185b`, no longer the forks' red. |
| F3 | New switches `show_strip` and `flap_see`. The video now has two cycles from the front with the flap more see-through, then six cycles seen square from side A with side A's strip and the carcass left out (both columns and both transfers show, as in the 2D side view), each phase's start held 5 frames. |
| F4 | SC-26, K-10 cited in the header, with what the smallest and largest cabinets do; an INFO line; a "Cabinet range" section in `docs/02-design/README.md`; reported to the maintainer. |
| F5 | Reworded (extremes at the phase boundaries, which the samples include); `sample_count` and `mat_inset` named. |
| F6 | Both shaft plates boxed (`shaft_plate_box()` from `shaft-plate.scad`, 101 boxes); the comment lists what is boxed and what is checked elsewhere. |
| F7 | R-12 and R-41 cited. |
| F8 | CHANGELOG rewritten: 100 parts' boxes and the trays. |
| F9 | (a) all runs checked (F1); (b) `OUT` must lie under `build/`; (c) the phase label follows `t < 0.5` with `awk`; (d) the header and the script say the crank turns at an illustrative speed, and give the real 16 and 4 turns. |
| F10 | `colour_carcass` dropped for `colour_carcass_side`; `side-strip-plan-2d.scad` includes `colours.scad`, its own tray and guard colours renamed (its render is pixel-identical to HEAD); `is_in` moved to `transfer.scad`; each `line_parts()` entry carries a kind, "clutch" or "gear", and `clutch_names` is gone from both models. |
| F11 | The viewer culls back faces in its see-through pass, and hides the parts the legend marks "see" instead of an alpha threshold. |
| Notes | ffmpeg, ImageMagick and the DejaVu fonts added to the devcontainer by ADR-0047 (image 1.9 GB, +240 MB), checked in CI; the whole render now runs in the image. The plate's 0.7 mm off the carcass side and the link chain drawn into the plate's track are left as drawn: visual only. |
