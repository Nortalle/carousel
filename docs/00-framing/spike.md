# Feasibility spike

Part of the [framing](README.md). It tests, with evidence, the assumptions the
framing could not settle on paper, before Step 1. Method: the
`feasibility-spike` skill. Trials run on `spike/<topic>` branches that are
never merged; raw measurements are in [`spike/`](spike/README.md).

## Summary

Trials run on 2026-12-25 and 2026-12-26 on [`spike/toolchain`](https://github.com/Nortalle/carousel/tree/spike-toolchain-final/spike)
(`d84de5b`) and [`spike/mechanism`](https://github.com/Nortalle/carousel/tree/spike-mechanism-final/spike) (`5be251d`; T-19 free-order runs at `4b95666`, T-18 at `068dcbb`, its top-row runs at `6856f4a`, T-15 outputs at `eb70a25`, T-16 at `dc881c8`, T-17 best layouts at `87d0fa8`, T-17 tray counts at `7ce2b7e`).

| Trial | Verdict | In one line |
| ----- | ------- | ----------- |
| T-01 | Confirmed | A continuous loop of 3 rounded trays per level turns without collision, but only as an almost round loop (no straight run) |
| T-02 | Confirmed (2 × 2 only) | Moves never collide; only the 2 × 2 grid brings every tray to the front in at most 5 steps |
| T-03 | Refuted | Best carousel: A2 2 × 2 at 47.3 % with 10 mm gaps, 38.8 % with 25 mm gaps; A1 at most 30.9 % |
| T-04 | Pending maintainer check | Mock-up instructions below |
| T-05 | Pending maintainer check | Same mock-up |
| T-06 | Confirmed for (a) and (b), refuted for (c) | Snapshot 2026.12.21 and release candidate 2026.11-RC1 render with Manifold, closed STL, exact DXF; 2021.01 has no Manifold |
| T-07 | Confirmed | `--hardwarnings` exits 1 on a warning, 0 on a clean file |
| T-08 | Confirmed | PNG renders without a display and without `xvfb-run` on (a) and (b) |
| T-09 | Refuted | sca2d finds the undefined variable but not the unused one, and gives 18 messages on the test model that are not real problems |
| T-10 | Refuted as stated, pending maintainer check | The bundled language server gives completion and formatting but no diagnostics; `Antyos.openscad` has no language server |
| T-11 | Inconclusive, pending maintainer check | The OpenSCAD GUI opens through noVNC, but its 3D view stays black here |
| T-12 | Refuted as stated | Both routes build cleanly, but the system libraries come from Debian without version pins |
| T-13 | Refuted (the geometry passes, the volume does not) | A continuous front-to-back paternoster fits at the highest volume 3 full-width trays 170–200 mm deep (4 if they hold only 151 mm of items): 25 % with 10 mm gaps, 20 % with 25 mm gaps |
| T-14 | Confirmed for the 2 × 2 geometry, refuted for 50 % | A stepwise front-to-back paternoster (B2) with 3 full-width trays 245 mm deep: 47.5 % with 10 mm gaps, 37.0 % with 25 mm gaps; each step lifts a loaded tray |
| T-15 | Confirmed for more trays, refuted for 50 % | In a taller cabinet the continuous paternoster takes more trays (6 at 1934 mm usable height, 13 if each holds 151 mm of items, beyond the 5 pitches of K-01), but its usable volume stays at 23–34 % of that cabinet |
| T-16 | Refuted for 50 %, best continuous layout | Hanging each tray from pins at the top of its side walls instead of a hanger above it raises the continuous paternoster to 28–29 % with 10 mm gaps and 22–23 % with 25 mm gaps (3 trays of 209–221 mm items), if an anti-tilt guide keeps the trays level; lower trays give more trays but less volume (8 trays of 61 mm: 16 %) |
| T-17 | Refuted for 50 %, best continuous layout with level trays | A rounded-rectangle loop with one chain a side, each tray hung at diagonally opposite corners (back on one side, front on the other), so the two loops are identical and offset by the tray depth, keeps trays from tipping by construction and takes them 230 mm deep instead of 200: 32.5 % with 10 mm gaps (3 trays of 211 mm items), 25.8 % with 25 mm gaps (2 trays); rocking about the diagonal needs guided chains and stiff attachments, or four pins (29.8 % / 23.5 %); 5 and 7 trays give 26.0 % and 22.6 % |
| T-18 | Refuted | An inverted-U track (no bottom run, the trays slide as a train) does better only if the back top place counts as accessible, and then the best layout is two fixed 391 mm bins with no motion (42 %); with access at the front, 21.7 %; with 4 trays, 16.8 % |
| T-19 | Descriptive (criterion written after the run); refuted for 50 % once carrier room is counted | Two columns that move in opposite directions by one place, with a separate transfer at the top, use only half the places (31.8–33.9 % with 3 to 5 places a column, 35 % with 2); with a second transfer at the bottom, a fixed two-phase cycle brings every tray to the front top in at most k − 1 cycles: 45.2–50.9 % with 10 mm gaps and no room for the column carriers, 37.7–39.4 % with the 30 mm a place T-14 counted for B2 (25–29 % with 25 mm gaps), below B2 on the same basis |

What the spike proposes:

- **[Q-01 (mechanism)](scope.md#open-questions):** by the decision rule, the trade-off went to
  the maintainer: no continuous mechanism reaches 50 % usable volume (at
  most 33 %, T-17). Among the stepwise ones, on the same basis (30 mm a
  place for whatever lifts the trays, 10 mm gaps kept out of a finger's
  reach): B2 (3 full-width trays) 47.5 %, A2 (flat 2 × 2 grid) 47.3 %, B3
  (counter-moving columns with top and bottom transfers) 38–39 %, or
  45–51 % if its column carriers need no room; with 25 mm gaps 37–39 %,
  25–29 % for B3. Drawers (C) are estimated at about 76 % on paper. The
  maintainer chose B3 on 2026-12-26 for its balanced columns and fixed
  cycle ([D-08](scope.md#decisions), [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md), proposed), before its
  carrier room was counted; the choice is to confirm. All carousel and
  paternoster figures rest on models only.
- **Q-08 (toolchain):** OpenSCAD 2026.11 (RC1 until the final release) from
  the release AppImage in the devcontainer, which CI also builds
  ([ADR-0018](../decisions/0018-install-openscad-2026-11-from-the-release-appimage.md));
  `openscad --hardwarnings` as the CI gate, without sca2d
  ([ADR-0019](../decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md));
  the extension stays `Leathong.openscad-language-support` ([ADR-0004](../decisions/0004-use-the-openscad-language-support-extension.md),
  proposed), to confirm in the editor.

## Plan

Written on 2026-12-25 and committed, with its review
([00-feasibility-spike-plan](../reviews/00-feasibility-spike-plan.md)),
before any trial. Reference values come from the framing: inner plan
564 × 520 mm, usable height 684 mm
([target cabinet](README.md#target-cabinet)), design load 10 kg per tray
([reference fablab](README.md#reference-fablab)).

### Common rules

- T-01 to T-05 start from the three hypotheses of the
  [concept study's recommendation](concept-study.md#recommendation); the
  thresholds are those of the [success criteria](README.md#success-criteria).
- Model trials (T-01 to T-03) report the margin to each threshold and the
  effect of a 10 % change in their own estimated inputs: the 520 mm usable
  depth (468 and 572 mm) for T-01 and T-02, the item height per level for
  T-03.
- Gaps between trays and between a tray and a fixed part close during
  operation, so they are closing gaps under
  [K-05](README.md#success-criteria): every model trial reports the smallest
  one, and checks layouts with 10 mm and with 25 mm gaps.
- Trials that need a person have a date as time box: 2027-01-31 (estimate,
  to agree with the maintainer), and, for the producer's share, hours.

### Trials

| ID   | Hypothesis | Covers | Method and branch | Pass criterion | Time box |
| ---- | ---------- | ------ | ----------------- | -------------- | -------- |
| T-01 | A continuous carousel (A1) of rounded trays turns at both ends without collision inside the usable plan | [R-01](risks.md#register), [R-20](risks.md#register), [Q-01](scope.md#open-questions) | Model: trays on a stadium loop, overlap tested at 360 positions of one loop (at most 5 mm of travel between samples); `spike/mechanism` | For at least one layout with 3 trays per level, every tray stays inside 564 × 520 mm and every pair of trays keeps at least the gap of the layout (10 mm, then 25 mm) at all positions | 4 h |
| T-02 | A stepwise carousel (A2) with one empty place brings every tray to the front by moves along the columns and cross moves, without collision | [R-01](risks.md#register), [R-20](risks.md#register), [Q-01](scope.md#open-questions) | Model: 2 × 2 and 2 × 3 grids of places with one empty place; a step is the move of one tray by one place; positions sampled every 1 mm of travel; `spike/mechanism` | Every moving tray keeps at least the gap of the layout (10 mm, then 25 mm) from the other trays and the carcass sides at every sample, and any tray reaches the front place in at most 5 steps (K-01: 10 s at an assumed 2 s per step) | 4 h |
| T-03 | The best carousel layout reaches 50 % usable volume | [R-02](risks.md#register), [Q-01](scope.md#open-questions), [Q-04](scope.md#open-questions) | Calculation from the layouts that pass T-01 and T-02, with 9 mm tray walls, 2 levels of about 280 mm item height and 60 mm of mechanism per level; `spike/mechanism` | Usable volume ≥ 50 % of 0.201 m³ ([K-02](README.md#success-criteria)), reported for 10 mm and for 25 mm gaps | 2 h |
| T-04 | The loaded trays of one level move a full loop by hand with at most 20 N and without jamming | [R-01](risks.md#register), [R-03](risks.md#register), [Q-01](scope.md#open-questions), [Q-04](scope.md#open-questions) | Physical mock-up of one level of the concept proposed for Q-01, full size, built by the maintainer or a maker (instructions in the report) | Peak reading ≤ 20 N on a force gauge or luggage scale (range at least 0–50 N, resolution 1 N or better) pulling at the loop, with 10 kg in each tray, over one full loop including every tray turn or cross move; and 5 full loops without jamming. The handle's lever comes in Step 2; 1:1 is assumed | 2027-01-31 |
| T-05 | A loaded tray stays on its guide when bumped or pulled at the front | [R-14](risks.md#register) | Same mock-up as T-04 | With 10 kg in the tray, it does not leave its guide under a 50 N sideways push at its front edge or a 50 N forward pull at its handle position (50 N ≈ a firm accidental bump, estimate). A cardboard guide is not the real one: the result informs Step 2 only | 2027-01-31 |
| T-06 | An OpenSCAD build with the Manifold backend runs in a pinned toolchain and exports closed STL and a correct DXF | [R-04](risks.md#register), [R-05](risks.md#register), [Q-08](scope.md#open-questions) | Toolchain trial on three candidates: (a) image `openscad/openscad:trixie.2026-12-21` pinned by digest (snapshot 2026.12.21); (b) release `OpenSCAD-2026.11-RC1-x86_64.AppImage`, extracted and run in the devcontainer; (c) Debian trixie package `openscad` 2021.01-8 in the devcontainer. Test model: a tray 249 × 227 × 120 mm with 9 mm walls, 20 mm corner radii and 20 drilled holes, plus its 2D outline; `spike/toolchain` | Per candidate: the test model renders in under 60 s with Manifold (`--backend=manifold`), the STL is watertight (trimesh `is_watertight`), and the DXF outline has the expected bounding box ± 0.1 mm (ezdxf) | 4 h |
| T-07 | CI can fail on an OpenSCAD warning | [R-08](risks.md#register) | On each candidate that passes T-06, a file that triggers one warning (an undefined variable) and a clean file; `spike/toolchain` | `openscad --hardwarnings` exits non-zero on the first file and zero on the clean one | 1 h |
| T-08 | PNG images render without a display | [R-07](risks.md#register) | On each candidate that passes T-06, with and without `xvfb-run`; `spike/toolchain` | A PNG of the test model is written, and more than 5 % of its pixels differ from the background colour, with at least one of the two methods | 2 h |
| T-09 | sca2d gives useful results on this project's files | [R-09](risks.md#register), [Q-08](scope.md#open-questions) | sca2d 0.4.0 on the spike models and on a test file with two planted issues (an undefined variable and an unused variable); `spike/toolchain` | It runs without crashing on every file, reports both planted issues, and gives at most 5 messages on the spike models that are not real problems (each message listed and judged) | 2 h |
| T-10 | The VS Code extension gives completion, diagnostics and formatting in the devcontainer | [R-06](risks.md#register), [Q-08](scope.md#open-questions) | `Leathong.openscad-language-support` 2.0.1 in the devcontainer, on the spike models; the producer checks what the logs show, the maintainer checks the editor | Completion, a diagnostic on a planted error and formatting each work (yes/no); otherwise the same with `Antyos.openscad` 1.3.2 | 2 h, then 2027-01-31 |
| T-11 | A graphical preview works in the devcontainer | [R-10](risks.md#register) | The `desktop-lite` feature with the OpenSCAD GUI of the installation route chosen in T-12, opened through noVNC on port 6080; `spike/toolchain` | The OpenSCAD GUI opens in the browser and previews the test model (yes/no) | 2 h, then 2027-01-31 |
| T-12 | OpenSCAD can be installed in the devcontainer and rebuilt later | [R-05](risks.md#register), [Q-08](scope.md#open-questions) | Two installation routes in the devcontainer Dockerfile: the extracted RC1 AppImage, and the Debian package; plus the snapshot image used on its own in CI; record Docker Hub's tag retention policy with its source; `spike/toolchain` | For each route: a clean `docker build --no-cache` succeeds from pinned inputs only (digest or checksum), and `openscad --version` gives the expected version | 3 h |

### Decision rules, set before the trials

- **Toolchain (Q-08):** among the candidates that pass T-06, T-07 and T-08,
  prefer a tagged release over a snapshot, then the route of T-12 that keeps
  the devcontainer and CI on the same binary. 2021.01 is chosen only if no
  candidate with Manifold passes. The extension is the first one that passes
  T-10.
- **Mechanism (Q-01):**
  - Propose A2 or A1 if its geometry passes (T-02 or T-01) with 25 mm gaps,
    or with 10 mm gaps out of a finger's reach, and its usable volume
    (T-03) is at least 50 %; if both pass, the higher volume wins.
  - If a carousel's geometry passes but its volume is under 50 %, put the
    trade-off to the maintainer: the carousel's value and items brought to
    the front without clearance, against the 76 % of drawers (C).
  - If no carousel's geometry passes, propose drawers (C).
  - Q-01 may be answered with T-04 and T-05 pending; the answer then says
    which arguments rest on models only, and the mechanism ADR records the
    mock-up as a condition.

### Risks and questions handed to a later step

| Item | Reason | Taken over by |
| ---- | ------ | ------------- |
| [R-18](risks.md#register) kerf and bit diameter | No test cut is made during the spike: it needs the maker's own machines, and the reference fablab is still open ([Q-05](scope.md#open-questions)) | Step 2, with the fabrication skill; listed in the framing updates at the freeze |
| [Q-02](scope.md#open-questions) project name | Follows from the answer to Q-01; renaming the repository needs the maintainer's go | Maintainer, at the end of the spike |
| [Q-04](scope.md#open-questions) design load, cost and sheet count | The spike tests only the handle force, closing gaps and usable volume (T-01 to T-04); the load, cost and sheet count need the design | Maintainer, before Step 2 (re-dated at the freeze) |

T-04 and T-05 need a mock-up, T-10 and T-11 a check by the maintainer. Until
the result is reported, these trials stay "pending maintainer check".

### Change of plan, 2026-12-25

Added after T-01 to T-12 had run, at the maintainer's request: the
maintainer pictures the mechanism as a paternoster turning from front to
back, with trays the full width of the cabinet and a little under half its
depth, which T-01 to T-03 did not model (concept B of the
[concept study](concept-study.md#b-vertical-paternoster)).

| ID   | Hypothesis | Covers | Method and branch | Pass criterion | Time box |
| ---- | ---------- | ------ | ----------------- | -------------- | -------- |
| T-13 | A paternoster with a front and a back column of full-width trays, staying level, turns at the top and bottom without collision and reaches 50 % usable volume | [R-01](risks.md#register), [R-02](risks.md#register), [Q-01](scope.md#open-questions) | Model in the depth-height plane: trays hang from pivots on a vertical stadium loop; envelope of each tray = tray, item space and a 30 mm hanger allowance; sampled at most 5 mm of travel apart; 20 mm of chain on each side; `spike/mechanism` | For at least one layout: every tray envelope stays in 520 × 684 mm and keeps at least the gap (10 mm, then 25 mm) from the other trays and the carcass at every sample; any tray reaches the front in at most 5 tray pitches (K-01 at 2 s per pitch); usable volume ≥ 50 % | 4 h |
| T-14 | A stepwise paternoster turning from front to back (B2: the A2 grid stood on its side, 2 columns front and back × k rows, one empty place, full-width trays) moves every tray to the front without collision and reaches 50 % usable volume | [R-01](risks.md#register), [R-02](risks.md#register), [Q-01](scope.md#open-questions) | Model in the depth-height section reusing the A2 code; each place holds a 9 mm tray bottom, the item space and 30 mm for the lifting carrier; 20 mm of guide on each side; `spike/mechanism` | Same as T-02 and T-03: clearance at every 1 mm sample, any tray at the front in at most 5 steps, usable volume ≥ 50 %, for 10 and 25 mm gaps | 2 h |
| T-15 | In a taller cabinet, the continuous paternoster (B) holds more trays and its usable volume rises towards 50 % | [R-02](risks.md#register), [Q-01](scope.md#open-questions) | The T-13 model and clearance checks for usable heights of 684, 934, 1334 and 1934 mm, 10 mm gaps; two searches: the layout with the highest usable volume, and the one with the most trays of 151 mm item height (190 mm envelope); up to 24 trays, so the limit of 5 pitches is reported, not applied; search grid coarser than T-13 (tray height and straight run in 20 mm steps, tray depth 150–250 mm); volume as a share of each cabinet's own inner volume; `spike/mechanism` | More trays than T-13 as the height grows, and usable volume ≥ 50 % at some height | 1 h |
| T-16 | A continuous paternoster (B) whose trays hang from side pivots, on the chain axis at the top of the side walls, reaches 50 % usable volume | [R-01](risks.md#register), [R-02](risks.md#register), [Q-01](scope.md#open-questions) | The T-13 model and checks with the 30 mm hanger allowance removed (the envelope is the tray, the pin carried on a lug outside the side wall), and a case with 12 mm of material kept above a pin through the wall; best layouts for 10 and 25 mm gaps, and the most trays for tray envelopes of 70 to 210 mm (10 mm gaps, the T-15 search); `spike/mechanism` | Same as T-13 | 1 h |
| T-17 | A continuous paternoster (B) on a rounded-rectangle loop (corner radius 30–130 mm, loop width 160–360 mm, so stadiums wider than 260 mm are not searched), each tray carried by two loops offset horizontally, so it only translates and stays level, reaches 50 % usable volume | [R-01](risks.md#register), [R-02](risks.md#register), [Q-01](scope.md#open-questions) | Model in the depth-height section: loop width, loop height and corner radius searched with the tray depth and height; envelope as T-16 (pins on lugs outside the side walls); 20 mm of chain a side (one loop a side, diagonal attachment) and 40 mm (two loops a side); checks as T-13 with a cheap pre-check on 48 positions; then the best layouts for 5 and 7 trays; `spike/mechanism` | Same as T-13 | 2 h |
| T-18 | A paternoster on an inverted-U track (up at the back, across the top with rounded corners, down at the front, no bottom run), whose trays slide as a train at a fixed pitch, holds more trays than the loop if each tray only has to reach the top row (front or back top place), and reaches 50 % usable volume | [R-02](risks.md#register), [Q-01](scope.md#open-questions) | Model in the depth-height section: track width and column length as large as fit; grid: 2–8 trays, tray depth 150–250 mm in 10 mm steps, envelope height 60–400 mm in 5 mm steps, corner radius 20, 30, 40, 60, 90 or 130 mm, pitch in 5 mm steps; every tray must reach a point of the track at most 25 mm below the top run (top row), or, second rule, within 25 mm of both the front column and the top run (front place); train positions at most 5 mm apart; 20 and 40 mm of chain a side; then 3 and 4 trays imposed; `spike/mechanism` | Same clearance as T-13; more trays than T-17 with usable volume ≥ 50 % | 2 h |
| T-19 | Stepwise paternoster with counter-moving columns (B3): two columns of k places, full-width trays; the columns move together in opposite directions by one place (front down and back up, or the reverse); a separate transfer moves one tray between the front top and back top places; variant with a second transfer at the bottom. Every tray reaches the front top place and the usable volume reaches 50 % | [R-01](risks.md#register), [R-02](risks.md#register), [Q-01](scope.md#open-questions) | State search over all arrangements of n trays in the 2k places (moves in any order), k = 2 to 5; then the bottom-transfer variant run as a fixed cycle (columns step, then both transfers); tray depth (520 − 3 gaps) / 2, tray height the largest that fits k places; 20 mm of chain a side; `spike/mechanism` | Every tray reaches the front top place; usable volume ≥ 50 % | 2 h |

T-14 was added on the same day after the spike report's review pointed out
that T-13 covered only a continuous paternoster. The pass criteria of T-13
and T-14 were written after T-01 to T-03 had run but before their own runs;
their thresholds are those of the success criteria. For T-13, "at most 5
pitches" holds by construction (at most 10 trays, turning either way).

T-15 was added on the same day at the maintainer's request, to see whether
the continuous paternoster is limited by the cabinet's height or by its
principle. It is outside the reference cabinet, so it informs Q-01 but does
not change the decision rule. Its pass criterion was written after its run,
so it is descriptive only.

T-16 was added on the same day after the maintainer said they prefer side
pivots to a hanger above the tray. Its row was written after its run; its
criterion is that of T-13, fixed before.

T-17 was added on the same day after the maintainer proposed a rounded
square loop with four pivots per tray, two on each side, each following its
own loop; its row was written after its run, with T-13's criterion. The
maintainer then pointed out that a building paternoster hangs each cabin on
two chains at diagonally opposite corners (seen from above), from the photos
of a lift consultancy's page (https://www.vecoteas.fr/paternoster.html,
checked 2026-12-25; its text only says the cabins hang from two chains
driven by toothed sprockets): one loop a side is then enough.

T-18 was added on 2026-12-26 after the maintainer proposed an inverted U
with a full front column and a tray at the top of the back column, the two
top places being accessible; its row and pass criterion were written after its
run, so it is descriptive only; the clearance is that of T-13.

T-19 was added on 2026-12-26 after the maintainer proposed that only the up
and down motions be synchronised, one column going up while the other goes
down, with the top transfer moving on its own; the bottom-transfer variant
was added by the producer. Its row and criterion were written after its
run, so it is descriptive only.

The decision rule for Q-01 applies to T-13 and T-14 as to T-01 and T-02.

## Results

Evidence files are in [`spike/`](spike/README.md); the code is on the spike
branches at the tags `spike-toolchain-final` and `spike-mechanism-final`.

### T-01, continuous carousel (A1)

`a1.py` searches layouts (trays per level 2 to 6, tray width 120–280 mm,
length 100–400 mm, turn radius 20–280 mm, straight run 0–400 mm, 10 mm steps;
corner radius 60 % of the half width) and checks the best ones at at least
360 positions per loop, at most 5 mm apart, keeping the layout with the
highest usable volume that keeps the gap
([t01-t03-a1.csv](spike/t01-t03-a1.csv)).

- With at least 3 trays per level: trays 160 × 270 mm, turn radius 150 mm,
  no straight run, smallest distance 10.3 mm (10 mm gaps); trays
  150 × 240 mm, 25.7 mm (25 mm gaps). Pass, with a margin of 0.3 and 0.7 mm, close to the error of the
  polygons that approximate the rounded corners (about 0.2 mm), so the A1
  layouts are at the edge of the gap.
- The best layouts overall have only 2 trays per level.
- Every passing layout has a straight run of 0 to 10 mm: in the reference
  depth A1 is a turntable carrying trays, not an oval loop.
- Depth 468 mm: still passes with 2 trays; depth 572 mm: passes with a 10 mm
  straight run.
- Uncertain: only rounded rectangles with one corner ratio were searched.

### T-02, stepwise carousel (A2)

`a2.py` moves each tray into each neighbouring empty place, sampled every
1 mm, and searches the fewest steps to a front place from every arrangement
([t02-t03-a2.csv](spike/t02-t03-a2.csv)).

- Smallest distance equals the gap (10.0 or 25.0 mm) in every grid: axis
  moves between grid places never bring trays closer than the grid gaps.
- Steps to the front, worst case: 3 (2 × 2), 8 (2 × 3), 14 (2 × 4). Only
  2 × 2 meets the 5-step limit derived from K-01.
- Uncertain: the model has no guides or play; a real tray moving across may
  rack and jam, which only the mock-up shows (T-04).

### T-03, usable volume

| Layout | Gap 10 mm | Gap 25 mm | Meets T-02 |
| ------ | --------- | --------- | ---------- |
| A2 2 × 2, 3 trays per level | 47.3 % | 38.8 % | yes |
| A2 2 × 3, 5 trays per level | 49.4 % | 38.6 % | no (8 steps) |
| A2 2 × 4, 7 trays per level | 48.4 % | 35.7 % | no (14 steps) |
| A1, 3 trays per level | 28.8 % | 23.6 % | n/a |
| A1, 2 trays per level | 30.9 % | 26.9 % | n/a |

Two levels of 280 mm item height and 60 mm of mechanism fit the 684 mm
usable height. Margin to 50 % for the best eligible layout (A2 2 × 2): −2.7
points with 10 mm gaps, −11.2 points with 25 mm gaps. Sensitivity for that
layout: depth 468 / 572 mm gives 41.9 / 52.8 % (10 mm gaps); item height
252 / 308 mm gives 42.6 / 52.1 %, but two levels of 308 mm items and their
mechanism need 736 mm, more than the 684 mm available, so the upper case is
not reachable in the reference height. Every volume is a share of the
reference inner volume (0.2006 m³), also in the depth cases. A2 reaches
50 % only if the cabinet is deeper than the reference.

### T-13, continuous front-to-back paternoster (B)

`pat.py` hangs level trays from pivots on a vertical loop in the
depth-height section (front column, back column, tray turns at the top and
bottom), searches layouts (2 to 10 trays, tray depth 150–270 mm, envelope
height 80–400 mm, turn radius 80–260 mm, straight run 0–600 mm) and checks
the best ones at at least 360 positions per loop, at most 5 mm apart
([t13-paternoster.csv](spike/t13-paternoster.csv)).

- 10 mm gaps: 3 trays, 200 mm deep and 191 mm of item height each, turn
  radius 150 mm, straight run 130 mm: 25.3 %.
- 25 mm gaps: 3 trays, 170 mm deep: 19.8 %.
- Depth 468 / 572 mm: 22.5 / 28.0 % (10 mm gaps), 16.6 / 22.4 % (25 mm
  gaps), as shares of the reference volume.
- Why: a tray crossing at the top or bottom turn hangs between the two
  columns, so the trays below it must be lower than its bottom; with
  trays about 240 mm deep (a little under half the depth), four trays
  collide at the turns. The turns and one tray height take most of the
  684 mm, leaving room for about 3 trays of about 200 mm of items, or 4
  of 151 mm (T-15).
- Geometry passes (no collision, any tray at the front in 1 pitch); usable
  volume is half the target. Margin: −24.7 points with 10 mm gaps.
- Uncertain: hangers modelled as a 30 mm allowance; chains as 20 mm a side.
  The model leaves out that a tray passing a turn sweeps through the
  sprocket axle, so no shaft can join the two side chains: it favours B.
- These figures apply to a continuous paternoster only; T-14 covers the
  stepwise one.

### T-14, stepwise front-to-back paternoster (B2)

`b2.py` reuses the A2 grid, clearance and step search in the depth-height
section ([t14-stepwise-paternoster.csv](spike/t14-stepwise-paternoster.csv)).

- 2 × 2 (3 trays, 245 mm deep, 288 mm of item height, full width less
  guides): 47.5 % with 10 mm gaps, 37.0 % with 25 mm gaps; any tray at the
  front in 3 steps.
- 2 × 3 (5 trays): 48.3 % / 36.2 %, but 8 steps; 2 × 4: 46.0 % / 32.8 %,
  14 steps.
- Margin to 50 % for 2 × 2: −2.5 points with 10 mm gaps, −13.0 with 25 mm.
  Depth 468 / 572 mm: 42.1 / 53.0 %; height 616 / 752 mm: 41.9 / 53.1 %
  (10 mm gaps).
- Not modelled: each step lifts or lowers a loaded tray, about 12 kg or
  118 N. At most 20 N at the handle ([K-03](README.md#success-criteria))
  needs a reduction of at least 6:1 or a counterweight, which lengthens the
  time to bring a tray to the front ([K-01](README.md#success-criteria)).

### T-15, continuous paternoster in taller cabinets (B)

`pat_tall.py` reuses the T-13 model
([t15-paternoster-height.csv](spike/t15-paternoster-height.csv)), with 10 mm
gaps:

| Usable height | Highest volume: trays, item height, volume | Most trays of 151 mm items: trays, volume |
| ------------- | ------------------------------------------ | ------------------------------------------- |
| 684 mm        | 3, 201 mm, 25.1 %                          | 4, 23.7 %                                   |
| 934 mm        | 3, 301 mm, 27.6 %                          | 6, 22.8 %                                   |
| 1334 mm       | 4, 341 mm, 30.8 %                          | 9, 24.0 %                                   |
| 1934 mm       | 6, 341 mm, 33.7 %                          | 13, 23.9 % (6 pitches, beyond K-01)        |

- The number of trays is a trade-off with their height: 684 mm already
  takes 4 trays of 151 mm, or 3 of about 200 mm. Each 100–150 mm of extra
  height adds about one tray, so the tray count is limited by the cabinet's
  height, not by the principle.
- The usable volume does not reach 50 %: trays stay 160–210 mm deep so the
  two columns can pass at the turns, the turns keep their height, and the
  chains take 40 mm of width. It rises slowly, by about 0.5 point per
  100 mm; the margin to 50 % is −16.3 points at 1934 mm.
- With 13 trays, a tray can be 6 pitches away, beyond the 5 of K-01; the
  9 trays at 1334 mm need at most 4.
- Uncertain: the same allowances as T-13; the coarser grid explains the
  25.1 % at 684 mm against 25.3 % in T-13.

### T-16, continuous paternoster with side pivots (B)

`pat_side.py` drops the 30 mm hanger allowance of T-13: each tray hangs
from two pins at the top of its side walls, on the axis of the side chains
([t16-side-pivots.csv](spike/t16-side-pivots.csv)).

- Best layout, pin on a lug outside the side wall (no material above the
  pivot inside the tray width): 3 trays 200 mm deep with 221 mm of items,
  R 150 mm, L 130 mm: 29.2 % with 10 mm gaps (T-13: 25.3 %); with 25 mm
  gaps, trays 170 mm deep: 22.9 % (T-13: 19.8 %). Margin to 50 %: −20.8
  points.
- Pin through the 9 mm wall, with 12 mm of material kept above it: same
  layouts, 209 mm of items, 27.6 % and 21.7 %.
- No 10 % sensitivity run; by T-13's scaling, about ±3 points, far from
  the 50 % threshold.
- Lower trays, 10 mm gaps, most trays that pass:

  | Item height | Trays | Usable volume |
  | ----------- | ----- | ------------- |
  | 61 mm       | 8     | 15.6 %        |
  | 81 mm       | 7     | 19.5 %        |
  | 101 mm      | 7     | 22.6 %        |
  | 121 mm      | 6     | 25.0 %        |
  | 151 mm      | 5     | 26.0 %        |
  | 201 mm      | 4     | 27.7 %        |

  Each tray costs a fixed height (9 mm bottom and the gap), so low trays
  lose volume. This table comes from the coarser T-15 search, which does not
  apply the pitch limit; every row needs at most 4 pitches, within K-01.
- Not modelled:
  - the pins carry the 10 kg design load plus about 2 kg of tray, 118 N,
    about 59 N per pin, on two points of the side walls, which need sizing;
  - a tray hung on one pin axis is level only when its centre of mass is
    right below that axis; an off-centre load tilts it by atan(e/h), with h
    about 120 mm: a 1 kg jar at the front edge tilts it about 4° and moves
    its lower corners about 15 mm, more than the 10 mm gap, and 10 kg in
    the front half about 17°; hanging from the top edge makes this worse
    than T-13's hanger; the swing at the turns (about 1.5°) is not modelled
    either; so an anti-tilt guide (a second pin on a parallel chain, or a
    guide rail) is needed, and its room is not counted;
  - the two side chains must turn together, but no cross shaft can pass
    where the trays sweep at the turns (T-13), so their synchronisation is a
    design problem for Step 2.

### T-17, paternoster on a rounded-rectangle loop, trays carried by two offset loops (B)

`pat_rr.py` searches loops shaped as rectangles with rounded corners; the
stadium of T-13 is the case where the corner radius is half the loop width
([t17-rounded-rectangle.csv](spike/t17-rounded-rectangle.csv)). Each tray
is carried by two identical loops offset horizontally by the tray depth, so
it translates as a parallelogram and cannot tip forward or back whatever its
load: this is the anti-tilt guide T-16 called for, with one limit for the
diagonal attachment (see below).

- One loop a side (20 mm of chain a side), each tray hung at diagonally
  opposite corners, the back corner on one side and the front corner on the
  other: loop 270 × 440 mm, corner radius 40 mm, 3 trays 230 mm deep with
  211 mm of items: 32.5 % with 10 mm gaps; with 25 mm gaps, 2 trays 220 mm
  deep with 281 mm of items: 25.8 %. Margin to 50 %: −17.5 points.
- Two loops a side (40 mm), the maintainer's first idea of four pivots,
  needs two chain planes a side, since two identical offset loops cross:
  29.8 % and 23.5 %. The diagonal attachment saves that width.
- Rocking with the diagonal attachment: the two loops stop the tray from
  tipping forward or back, but not from rocking about the diagonal line
  through its two pins. An off-centre load is then carried as a bending
  moment at the pins, M = m·g·e / sin α with sin α ≈ 0.39: about 26 N·m for
  10 kg in an unhung front quarter, about 5 N·m for a 1 kg jar at an unhung
  corner. A roller chain barely resists it, so the diagonal case needs the
  chains guided over the whole loop and stiff attachments, or a guide on
  the tray. The four-pin case needs none of this. The source does not say
  whether building paternoster cabins also run on guide rails.
- Number of trays ([t17-tray-count.csv](spike/t17-tray-count.csv)), one
  loop a side:

  | Trays | 10 mm gaps                          | 25 mm gaps            |
  | ----- | ----------------------------------- | --------------------- |
  | 3     | 230 mm deep, 211 mm items, 32.5 %   | 2 trays only, 25.8 %  |
  | 5     | 160 mm deep, 151 mm items, 26.0 %   | 131 mm items, 19.7 %  |
  | 7     | 150 mm deep, 101 mm items, 22.6 %   | 71 mm items, 14.9 %   |

  With 5 and 7 trays the best loops have the largest corner radius searched
  (130 mm) and the volumes equal those of T-16's stadium, so the rounded
  rectangle helps only with few deep trays; these layouts sit on the grid
  limits (corner radius 130 mm, tray depth 150 mm).
- The best 3-tray loops have small corner radii (30–40 mm, the 25 mm case
  on the grid limit of 30 mm): trays 230 mm deep
  instead of 200 mm in T-16, because the top and bottom runs are straight
  and the turns no longer take a full tray depth in height.
- Compared with T-16 (29.2 %, but an anti-tilt guide still to add), T-17
  gives 3 points more, or the same with four pins.
- No 10 % sensitivity run; by T-13's scaling, about ±3 points, far from
  the 50 % threshold.
- Not modelled: corners of 30–40 mm radius take sprockets of about 23–31
  teeth for an 8 mm pitch chain, a common size, but each loop needs four of
  them, and a tensioner;
  the horizontal top and bottom runs carry about 59 N per pin across the
  chain and need support rails; in the 30–40 mm turns the trays meet about
  0.1–0.14 g sideways at 0.2 m/s, applied suddenly, about 4 times the
  stadium; the two loops must be driven in step: in the 10 mm layout a
  shaft up to about 18 mm can cross the full width at the loop centre,
  about 40 mm above the bottom run, where no tray comes closer than 19 mm,
  but not in the 25 mm layout, so their synchronisation stays a Step 2
  problem; the 48-position pre-check only discards
  layouts that fail there, the full check decides.

### T-18, paternoster on an inverted-U track (B)

`pat_u.py` models a track that goes up at the back, across the top and down
at the front, with no bottom run; the trays form a train at a fixed pitch
that slides back and forth, carried by two offset tracks as in T-17
([t18-inverted-u.csv](spike/t18-inverted-u.csv)).

| Access rule (10 mm gaps, 20 mm of chain a side) | Best layout | Usable volume |
| ----------------------------------------------- | ----------- | ------------- |
| Top row, any number of trays                    | 2 trays 240 mm deep, 391 mm items | 42.1 % |
| Top row, 3 trays imposed                        | 190 mm deep, 181 mm items | 22.6 % |
| Top row, 4 trays imposed                        | 150 mm deep, 131 mm items | 16.8 % |
| Front place only                                | 2 trays 230 mm deep, 211 mm items | 21.7 % |

With 25 mm gaps: 35.9 % (top row) and 17.1 % (front); with 40 mm of chain a
side, top row: 38.6 % with 10 mm gaps and 32.8 % with 25 mm gaps. Margin to
50 %: −7.9 points for the top row (two fixed bins), −28.3 points for the
front place. No 10 % sensitivity run; by T-13's scaling, about ±3 points.
The best top-row layouts sit at the smallest corner radius searched, 20 mm.

- With the top-row rule, the best layout has 2 tall trays that are both in
  the top row already: they never need to move, so it is two fixed bins,
  not a mechanism, and the back bin is 240 mm behind the front one under
  the worktop, out of reach without a pull-out.
- With 3 or 4 trays, the corner binds: while one tray turns onto the top
  run and the next is still in the column, they are apart neither in depth
  nor in height, so the pitch must be about the tray depth plus the
  envelope height plus two gaps, less (2 − π/2) times the corner radius:
  284 mm predicted for 150 × 140 mm trays at a 60 mm radius, 280 mm in the
  layout found. That is about twice what a column needs, so a full front
  column at one pitch cannot also turn the corner, and the maintainer's
  arrangement (a full front column and one tray at the back top) is not
  possible at a fixed pitch: at 280 mm the front column holds at most 2
  trays. 4 trays 240 mm deep with 205 mm of items touch at every pitch that
  lets all of them reach the top row.
- With access at the front only, every tray must pass the front place, so
  the whole train must fit in the front column and the corner when the last
  tray is there: 2 trays are best (21.7 %), below T-17 (32.5 %).
- Not modelled: the tray-to-access motion is back and forth, not
  continuous; a variable pitch (trays not on one chain, for example
  columns that lift and a separate transfer at the top) could suit columns
  and corner, but is another mechanism, close to the stepwise paternoster
  B2 of T-14.

### T-19, counter-moving columns with transfers (B3)

`b3.py` searches every arrangement of trays in two columns of k places
(moves in any order); `b3_cycle.py` runs the bottom-transfer variant as a
fixed cycle ([t19-counter-columns.csv](spike/t19-counter-columns.csv)).
Trays are 245 mm deep with 10 mm gaps. The volumes are given with no room
for whatever moves the columns, and with 30 mm a place, as T-14 counted
for B2's lifting carrier:

| Places a column | Top transfer only (no carrier room) | Top and bottom transfers, no carrier room | Same, 30 mm carrier room |
| --------------- | ----------------------------------- | ----------------------------------------- | ------------------------ |
| 3               | 3 trays, 206 mm items, 33.9 %       | 4 trays, 206 mm, 45.2 %                   | 176 mm, 38.6 %           |
| 4               | 4 trays, 150 mm, 32.9 %             | 6 trays, 150 mm, 49.3 %                   | 120 mm, 39.4 %           |
| 5               | 5 trays, 116 mm, 31.8 %             | 8 trays, 116 mm, 50.9 %                   | 86 mm, 37.7 %            |

With 25 mm gaps (trays 222 mm deep): 22.7–27.4 % with the top transfer
only; with both transfers 34.4–36.4 % (no carrier room) or 25.2–28.9 %
(30 mm). On the same basis, B2 (T-14) gives 47.5 % with 30 mm of carrier
room (about 52 % with none) and 37.0 % with 25 mm gaps, so B3 holds less
than B2 in every case; its merits are the balanced columns and the fixed
cycle, not the volume.

- Top transfer only: the exhaustive search over 2 to 5 places a column
  finds that at most k trays can all reach the front top place, half the
  places.
- With a bottom transfer, at most 2k − 2 trays. A fixed cycle (1: front
  down and back up; 2: the bottom transfer front to back and the top
  transfer back to front at the same time) returns the two empty places to
  their start, so every tray goes round the circuit; turning back runs it
  backwards, and no control is needed. A tray reaches the front top only at
  the end of a cycle, so the crank needs a rest detent there. To the front
  top place, free-order moves need at most 5, 8 and 11 moves for 3, 4 and 5
  places, against 2, 3 and 4 cycles of three motions (one column step, two
  transfers); to any front place the cycle needs 1, 2 and 2 cycles. Move
  counts do not depend on the gap.
- Margin to 50 % with 10 mm gaps and no carrier room: +0.9 point (5 places),
  −0.7 (4 places); 11 mm gaps give 49.8 %, 22 mm of chain a side 50.5 %.
  With 30 mm of carrier room: −10.6 points at best.
- Drive: the columns could step through a Geneva drive or a cam; each
  transfer always runs the same way, so a carriage must return empty during
  the other phase (crank-slider or cam), or the transfer is a loop with dogs.
  Each phase must be locked while the other moves. Up to 4 cycles; the
  turns of the handle are far more (14 to over 300 for 3 cycles at 20 N,
  depending on the sequencing, [mechanism](../02-design/mechanism.md)).
- The counter-moving columns balance the trays' weight only when the two
  columns carry about the same load (true in K-03's all-loaded case); with
  uneven loads up to (k − 1) × 10 kg, 40 kg for 5 places, is unbalanced.
  Forces are not modelled.
- Not modelled: how a column steps (a rigid frame needs one pitch of
  overtravel, which the cabinet does not have; a chain loop per column needs
  turnarounds at the top and bottom places and a return strand in the side
  strip; a walking beam needs a lift stroke and retractable supports), the
  height of the transfers, and the locking of each phase. The figures depend
  on one of these fitting in the gaps and side strips, or in the 30 mm a
  place of the second case. The free-order search stopped at its 900 s
  limit for 5 places (any front place) and did not run with 25 mm gaps;
  the fixed-cycle run covers both gaps.

### T-06 to T-08, OpenSCAD candidates

| Candidate | Version | T-06 render, STL, DXF | T-07 exit codes | T-08 PNG | Evidence |
| --------- | ------- | --------------------- | --------------- | -------- | -------- |
| (a) `openscad/openscad@sha256:cefe0525…0f15e` | 2026.12.21 | 0.42 s, watertight, 249.000 × 227.000 mm | 1 / 0 | 35.6 % non-background, no `xvfb-run` needed (the image has none) | [log](spike/t06-t08-snapshot.txt) |
| (b) RC1 AppImage on the devcontainer base | 2026.11-RC1 | 0.43 s, watertight, 249.000 × 227.000 mm | 1 / 0 | 35.6 %, no display | [log](spike/t06-t08-rc1.txt) |
| (c) Debian package on the devcontainer base | 2021.01 | fails: `--backend` unknown (no Manifold) | 1 / 0 | fails without a display; `xvfb-run` did not finish in 10 min | [log](spike/t06-t08-debian.txt) |

Checks: trimesh `is_watertight`, ezdxf bounding box, share of pixels that
differ from the most frequent colour (`check.py`, pinned image
`Dockerfile.check`).

### T-09, sca2d

sca2d 0.4.0 reports the undefined variable (`E2001`) but not the unused one,
and on the 19-line test model gives 3 warnings about variables shadowed in a
module (real, intended) and 18 information messages that are not problems
here: 7 ask for upper-case globals (against the snake_case convention), 7 for
braces, 4 for docstrings or expression length
([t09-sca2d.txt](spike/t09-sca2d.txt)). Over the 5-message limit.

### T-10, VS Code extension

The language server bundled with `Leathong.openscad-language-support` 2.0.1
(OpenSCAD-LSP 2.0.1) answers over `--stdio`: 83 completion items, one
formatting edit, hover, definition, rename and symbols; it publishes no
diagnostic, neither for the undefined variable nor for a syntax error.
`Antyos.openscad` 1.3.2 contributes commands, a grammar and snippets but no
language server ([t10-extension.txt](spike/t10-extension.txt)). Neither meets
the criterion, so the toolchain decision rule ("the first one that passes
T-10") selects none; the spike proposes Leathong anyway because it is the
only one with completion and formatting, which departs from that rule; the server ran in a Python image rather than the devcontainer
(it is a static binary). The editor check is the maintainer's.

### T-11, graphical preview

The `desktop-lite` devcontainer starts, noVNC answers on port 6080, and the
OpenSCAD 2026.11-RC1 window opens in the browser and compiles the test model,
but its 3D view stays black, also with Mesa software rendering forced and
with the 2021.01 GUI, while `glxinfo` reports working OpenGL 4.5 (llvmpipe)
([t11-preview.txt](spike/t11-preview.txt)). Time box reached.

### T-12, installation

Route 1 (RC1 AppImage, checksum verified) needed 13 system libraries found
with `ldd`, and `chmod -R a+rX` so the non-root devcontainer user can run it;
then `docker build --no-cache` succeeds in 42 s. Route 2 (Debian package)
builds in 44 s. The base image and the AppImage are pinned; the Debian
packages are not, so the criterion "pinned inputs only" fails for both.
Docker Hub's tag retention for the snapshot images is **unconfirmed**
([t12-install.txt](spike/t12-install.txt)).

## Proposals

- **[Q-01](scope.md#open-questions):** the maintainer chooses between:
  1. stepwise carousel (A2), flat 2 × 2 grid, 3 trays per level on two
     levels, trays 267 × 245 mm: about 39 % usable volume with 25 mm gaps
     ([K-05](README.md#success-criteria) met by width), or 47 % with 10 mm
     gaps kept out of reach; any tray at the front in 3 steps; trays slide,
     no lifting;
  2. stepwise front-to-back paternoster (B2), 3 full-width trays 245 mm deep
     and 288 mm of item height: 37 % or 47.5 %; any tray at the front in 3
     steps; each step lifts a loaded tray, so a reduction or a counterweight
     is needed;
  3. drawers (C): about 76 % on paper, bought runners, but no access without
     clearance in front;
  4. continuous paternoster (B) on a rounded-rectangle loop, trays carried
     by two offset loops (T-17): hung at diagonally opposite corners on one
     chain a side, 25.8 % with 25 mm gaps or 32.5 % with 10 mm gaps, if
     chains guided over the whole loop fit in 20 mm a side; or with four
     pins on two chains a side, 23.5 % or 29.8 %; 2 or 3 trays 220–230 mm
     deep (5 trays: 26 %, 7 trays: 22.6 %, 10 mm gaps), kept from tipping by
     construction; a continuous motion, two chains to keep in step, and K-02
     lowered to about 23–25 %;
  5. stepwise paternoster with counter-moving columns and transfers at
     the top and the bottom (B3, T-19): 45–51 % with 10 mm gaps if the
     column carriers need no room, 38–39 % with 30 mm a place as for B2,
     25–36 % with 25 mm gaps; balanced columns and a fixed cycle that one
     crank could drive, but two transfer carriages, a column drive and a
     sequencing drive to design; K-02 about 35–39 % unless 10 mm gaps and
     no carrier room. Chosen by the maintainer on 2026-12-26 (D-08,
     [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md)),
     before the carrier room was counted; to confirm;
  6. not proposed: the continuous carousel (A1, at most 31 %, only as a
     turntable).
  Options 1 and 2 need [K-02](README.md#success-criteria) lowered to about
  40 %, option 4 to about 23–25 %, decided with Q-01. Jamming and handle force rest on models only until
  T-04 and T-05 are done.
- **Q-08:** [ADR-0018](../decisions/0018-install-openscad-2026-11-from-the-release-appimage.md)
  and [ADR-0019](../decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md),
  both `proposed`. [ADR-0004](../decisions/0004-use-the-openscad-language-support-extension.md) stays `proposed`: the spike proposes to accept it
  once the maintainer has checked completion and formatting in the editor,
  since diagnostics come from CI (T-07) anyway.
- **Q-02:** follows from Q-01; "Carousel" still fits option 1.

## Updates to the framing

Made in [risks.md](risks.md#register), [scope.md](scope.md#open-questions)
and [concept-study.md](concept-study.md) in the same commit:

- [R-01](risks.md#register): rewritten; collision geometry passes in the
  models (T-01, T-02, T-13, T-14, T-16, T-17; for B only with level trays,
  which T-17's offset loops provide, with guided chains or four pins); likelihood stays high until the loaded
  mock-up (T-04).
- [R-02](risks.md#register): closed by the maintainer's choice of B3
  (T-19, D-08); the K-02 value moves to Q-04;
- New [R-24](risks.md#register): uneven loads unbalance B3's columns;
- [R-01](risks.md#register): B3 added; a new mock-up of one column pair
  with both transfers replaces the A2 mock-up;
- [R-21](risks.md#register): reworded for a paternoster;
  closed when Q-01 is answered.
- [R-04](risks.md#register): rewritten and re-rated from high/medium to
  medium/low, since RC1 passes every toolchain trial (ADR-0018).
- [R-05](risks.md#register): rewritten: what remains is the loss of the
  release asset or the base image; mitigated by the checksum pin (ADR-0018).
- [R-06](risks.md#register): rewritten: the extension publishes no
  diagnostics (T-10).
- [R-07](risks.md#register), [R-08](risks.md#register): closed (T-08, T-07).
- [R-09](risks.md#register): closed: sca2d does not fit (T-09).
- [R-10](risks.md#register): re-rated to high likelihood, pending the
  maintainer's check (T-11).
- [R-18](risks.md#register): handed to Step 2 (plan).
- New [R-23](risks.md#register): the AppImage depends on unpinned Debian
  libraries.
- Concept study: A1 usable volume 24–31 %, A2 39–47 %, B 20–33 %
  continuous (T-13, T-16, T-17), B2 37–48 % and B3 25–51 % (T-19, depending
  on carrier room and gap), from T-03 and T-13 to T-19; the paper estimates are marked as
  replaced; T-15 (taller cabinets) changes no figure for the reference
  cabinet.
- [Q-01](scope.md#open-questions): answered by D-08 (B3), to confirm;
  [Q-02](scope.md#open-questions): the rename condition is met;
- [Q-04](scope.md#open-questions): now also asks the number of places a
  column and the closing gap, which set K-02, before Step 2.
- [Q-08](scope.md#open-questions): its proposal points to ADR-0018 and
  ADR-0019; it becomes a decision at the freeze once they are accepted.

## For Step 2

- A2 moves are pure translations along two axes: guides can be straight
  rails in both directions, with the empty place as the only free cell.
- Gaps of 25 mm cost about 8 points of usable volume; walls or covers that
  keep 10 mm gaps out of reach are worth designing.
- The front place of A2 is a whole grid cell: the drawer-type front
  ([Q-03](scope.md#open-questions)) can carry only the front row.
- The AppImage needs `chmod -R a+rX` and 13 system libraries in the
  devcontainer Dockerfile.

## Instructions for maintainer checks

### T-04 and T-05, mock-up of one A2 level

- Build, at full size, a base board 564 × 520 mm (offcut, MDF or cardboard
  on a flat board) with a 10 mm border, and three trays 267 × 245 mm with
  9 mm walls about 60 mm high (cardboard or 9 mm offcuts), arranged in a
  2 × 2 grid with one empty place and 10 mm gaps.
- Guides: strips of offcut along the grid lines, so a tray can only slide
  into the empty neighbouring place; trays slide on the board (no rollers).
- Load each tray with 10 kg (water bottles or bags).
- T-04: hook a luggage scale or force gauge (0–50 N, 1 N resolution) to a
  tray and pull it into the empty place; record the peak force for one move
  along a column and one cross move, then cycle every tray through 5 full
  rounds and note any jam. Pass: peak ≤ 20 N, no jam.
- T-05: with the loaded tray in a front place, push sideways at its front
  edge with 50 N on the gauge, then pull forward with 50 N. Pass: it stays
  in its guides.
- Report the numbers and a photo; the spike adds them to `spike/`.

### T-10, extension

Open the repository in the devcontainer with `Leathong.openscad-language-support`
installed, open a `.scad` file, and check: completion appears while typing
`cyl`; "Format Document" reformats; a syntax error is or is not flagged.

### T-11, preview

On your machine, open the devcontainer with the `desktop-lite` feature of
`spike/toolchain` (`route-appimage/.devcontainer/`), open
`http://localhost:6080` (password `vscode`), run `openscad`, open a file and
press F5. Pass: the model appears in the 3D view.
