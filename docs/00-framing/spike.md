# Feasibility spike

Part of the [framing](README.md). It tests, with evidence, the assumptions the
framing could not settle on paper, before Step 1. Method: the
`feasibility-spike` skill. Trials run on `spike/<topic>` branches that are
never merged; raw measurements are in [`spike/`](spike/README.md).

## Summary

The spike has started. This section is written once the trials are done.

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
