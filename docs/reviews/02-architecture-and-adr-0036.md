# Review: ADR-0036 (tray box joints and top frame corners), section 9 of the stiffness study, and parts slice 2 in parts.md (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes:
  new `docs/decisions/0036-join-the-tray-box-with-wood-screws-and-the-top-frame-with-corner-plates.md`;
  section 9 and the S5 row of section 4 of `docs/02-design/top-transfer-stiffness.md`;
  the "Slice 2" section and the edits of `docs/02-design/parts.md`; the note
  added to ADR-0034; R-36 in `docs/00-framing/risks.md`;
  `docs/decisions/README.md`; `docs/02-design/README.md`; `CHANGELOG.md`.
  For checking: `cad/parts/tray-box.scad`, `cad/parts/top-frame.scad`,
  `cad/assemblies/tray-3d.scad`, `cad/assemblies/side-strip-plan-2d.scad`,
  `cad/assemblies/bill-of-materials.scad`, the diffs of
  `cad/lib/parameters.scad` and `cad/lib/kinematics.scad`,
  `scripts/tray-roll-grillage.py`; the framing (`docs/00-framing/README.md`,
  `scope.md`, `risks.md`); ADR-0029, ADR-0031, ADR-0032, ADR-0033, ADR-0034;
  the report `02-architecture-and-adr-0034.md`; `CLAUDE.md`; the
  `architecture-and-adr` and `project-conventions` skills.
- Verdict: **changes required**. The figures are right: every number that
  the ADR, section 9, parts.md, R-36 and the CHANGELOG quote matches the
  models and the grillage, apart from one comment in `parameters.scad`.
  The errors of the earlier study are found correctly and recorded
  without rewriting history. What needs changing:
  - **Blocking:**
    - the ADR holds two independent decisions, the box's joints and the
      frame's corners, plus the change of H-08 for the whole unit (F1);
    - the status quo is missing. By the deliverable's own grillage, the
      bare box (0.89e6 to 1.06e6) and a frame with plain corners (about
      0.97e6 to 1.18e6) already exceed the design value of 0.7e6. Neither
      "no corner joint" nor "no frame" is weighed, and ADR-0034's note
      says the frame stands without saying why (F2).
  - **Major:**
    - well-known options are missing: routed finger joints, welded
      corners (F3);
    - the changes to ADR-0033, ADR-0031 and ADR-0034 are not named (F4);
    - the model's own limit accepts the 4 mm screw that the ADR rules
      out (F5);
    - the corner's preload and how a user reaches it (F6);
    - the confirmation overstates what the script reproduces, and one
      breaking run does not break (F7);
    - no source for the standards and values the outcome depends on (F8);
    - the context links no framing ID (F9).

## Checks run

1. Rendered with `build/probe/gate.sh` (OpenSCAD `--hardwarnings` in
   `carousel-dev`), no `ERROR` or `WARNING`:
   - the reviewed models: `tray-box.scad` (6 checks), `top-frame.scad`
     (5), `tray-3d.scad` (1), `side-strip-plan-2d.scad` (10),
     `bill-of-materials.scad` (4);
   - the models the H-08 change touches: `runner-rail.scad` (3),
     `lug.scad` (8), `top-lug-rail.scad` (4), `side-frame.scad` (3),
     `frame-bracket.scad` (2), `side-view-2d.scad` (31),
     `tray-side-3d.scad` (1).
2. Figures of the documents against the logs. All of these match:
   - **Box screws:** 26 per tray (8 + 12 + 4 + 2) at pitches of 50,
     54.7 and 62.5 mm ("about every 55 mm"); bite 11 mm against 10.5; the
     most loaded screw 63 N against 250 N.
   - **Lug slots:** 37.8 × 9 mm against the 6.35 mm bit; 5.07 mm of
     plywood above the front slot (F11).
   - **Frame:** side bars 139.3 mm, back bar 306 mm, plates 40 × 60 mm;
     ligament 1.0 mm; bite 16 mm; corner screw 255 N against 375 N
     (margin 1.47); plate edge distances 8, 8, 10 and 8 mm against 5.4.
   - **Volume and mass:** bars 0.397 % and plates 0.157 % of a tray's
     inner volume, 0.554 % against 0.594 % (K-02). Box area 0.159 m² per
     tray, 0.95 m² for six. Box 0.97 kg, frame 0.52 kg, tray 3.30 kg
     against 3.4 kg.
   - **Bill of materials:** three screw sizes (M8, M4, wood 3.5) and two
     tool types (K-08); no glue (K-09).
   - **Geometry quoted in the ADR and section 9:** the side bar ends
     22.7 mm behind the front lug (78.7 − 56); the back wall's mid-plane
     is 157.5 mm behind the front lug (213.5 − 56); 162 mm from the back
     corner to the front lug in the earlier study (218 − 56).
3. The grillage (`docker run … python:3.12-slim … scripts/tray-roll-grillage.py`)
   prints 0.40e6, 2.72e6, 2.20e6, bare 0.89e6 and 1.06e6, framed 1.64e6
   and 1.85e6. All twelve loads in section 9's second table match to the
   rounding: corner moments 3583, 2809, 2662, 3443, 2652 and 2527 N·mm,
   for example. The script does not print the "corners as free as the
   box's joints" row (0.97e6 and 1.18e6), the plate check (13 %), the
   8 mm mesh (2 %) or a case with the back wall alone (F7).
4. Hand checks:
   - **Corner screw load.** 1.5 × (3600 / 24 + 40 / 2) = 255 N; μ·Fp =
     0.15 × 2500 = 375 N. The side bar's couple and its cross force add
     in the same direction. On the back bar they add at right angles, so
     255 N is the worst screw.
   - **C2's slip.** Two screws on the diagonal of a 20 mm square, 1.2 d0
     from its edges, sit about 6.5 mm from its centre. That gives
     2 × 375 × 6.5 ≈ 4.9 N·m against 5.4 N·m. This matches "about 5 N·m".
   - **Plate mass.** 2 × 40 × 60 × 4 mm³ × 7850 kg/m³ = 0.15 kg per tray
     (used in F2).
5. Breaking and probe runs:
   - **Fail as stated:** `top-frame.scad -D clamp_preload_m4=1500`
     (225 N < 255 N); `-D wood_screw_head=9` (ligament 0);
     `side-strip-plan-2d.scad -D 'top_frame_plate=[40,90]'` (0.646 %);
     `tray-3d.scad -D tray_mass=2.5`.
   - **Passes, though listed as breaking:**
     `tray-box.scad -D 'top_frame_plate=[40,120]'` (6 checks OK, F7).
   - **Probe:** `top-frame.scad -D wood_screw=4 -D wood_screw_head=8`
     passes all 5 checks, ligament 0.5 mm against the limit of 0.5 (F5).
6. Links: every relative link in the changed Markdown files resolves.
7. IDs: P-07 to P-13, H-13 and H-14 do not appear at HEAD, so they are new.
   R-36 is updated in place. No S-xx is added.
8. Stale text found by `grep`:
   - "4 mm wood screws" in ADR-0031 (consequence), ADR-0033 (decision
     and consequence) and the S5 row of study section 4;
   - "for 4 x" in `runner-rail.scad`'s cut-list echo (line 95);
   - "1.5e6 to 1.9e6" in `parameters.scad` (lines 411 and 416).

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B1; m1 | blocking | ADR-0036 title, "Considered options", "Decision outcome"; first lines | The record makes two independent decisions, and its option list says so: "For the box's joints" (J1 to J3) and "For the frame's corners" (C1 to C3). Any J works with any C. The title, "Join X with … and Y with …", is the form the skill names as hiding two decisions. A third decision rides along: H-08 goes from 4 to 3.5 mm for the whole unit, the runner rail bases of ADR-0033 included. The record runs to about 1,400 words, against the one-page norm. Each part could be challenged on its own: the maintainer might accept the plates but want finger joints, or the reverse. | Split into two ADRs that link each other and section 9. For example: (a) "Join the tray box with 3.5 mm wood screws into the plywood edges": J options, the H-08 change and the ADRs it changes (F4), and the frame bars' wood screws, whose ligament drives the size (F5). (b) "Join the top frame's back corners with screwed plates under the bars": C options (F2, F3), the preload (F6) and the corner test. Leave the figures in the study. |
| F2 | B2, B3 | blocking | ADR-0036 "Considered options" (corners), drivers, "Decision outcome"; ADR-0034 note; study §9 "What this changes" | The deliverable's own grillage changes the premise of the frame, and the ADR does not weigh the status quo. ADR-0034 fitted the frame because the bare box (0.33e6 to 0.39e6) failed 0.7e6. Section 9 now puts the bare box at 0.89e6 to 1.06e6, and a frame with plain corners at about 0.97e6 to 1.18e6. Both are above the design value. Two plausible options are therefore missing. (a) **C0: plain corners**, the bars butted and screwed down with no moment joint. This saves 12 plates and 48 M4 screws per unit, 0.15 kg per tray and 0.16 % of the 0.59 % that K-02 leaves. (b) **No frame**, which would reverse ADR-0034. The ADR's context does say "If the corner gives, the frame adds next to nothing", which is C0's figure. But it treats that as a reason for rigid corners, not as an option to weigh. No driver names the roll stiffness's margin over 0.7e6 (ADR-0034, R-36), which is what really separates C0 from C1. The ADR-0034 note says the decision "stands" without a reason. The likely reason is sound: the bare margin, 1.27 to 1.5, rests on the shear modulus and a slip modulus whose lower bound of 1000 N/mm is not sourced (EN 1995-1-1 gives Ku = 2/3 Kser for strength checks). C1's margin is about 2.3. But it must be written down. | Add C0 to the corner options, with its stiffness, what it saves and why it is rejected: the margin over 0.7e6 against the two estimates, and the hang test still to come. Add "roll stiffness margin over the design value (ADR-0034, R-36)" to the drivers. In ADR-0034's note, say in one or two sentences why the frame stays now that the bare box exceeds 0.7e6, for example "as margin against the estimates, until the hang test". Or tell the maintainer that the question may deserve its own ADR. |
| F3 | B2 | major | ADR-0036 "Considered options" (both axes) | Two well-known alternatives are missing. (a) **Routed finger (box) joints, or tabs and slots, held by the same screws.** This is the standard CNC joint for plywood boxes. It bears the load in plywood rather than in the screws' slip, which section 9 shows decides the bare figure. Unlike J3, it costs no item height, since the floor stays flush. The grillage's hinged case (2.2e6) gives its upper bound. (b) **Welded corners** (a one-piece frame): the obvious way to make a rigid flat-bar corner. It is probably out because the reference fablab has no welding (C-03, S-20), but that needs saying. | Add (a) with an estimate between the slipping and hinged cases, and its costs: dog-bones at 6.35 mm, fit against the real sheet thickness (R-12), router time, a joint line that traps crumbs. Add (b) with one line and its reason. Say whether finger joints would make C0 enough (F2). |
| F4 | M6, M3 | major | ADR-0036 first lines; ADR-0033 decision (P-06, "Three 4 × 20 wood screws (H-08)") and consequence; ADR-0031 consequence ("4 mm wood screws"); ADR-0034 note; study §7 decision ladder; `runner-rail.scad:95` | ADR-0036 says only that it "changes the wood screw of K-08's count from 4 to 3.5 mm". It changes three accepted ADRs without naming them, against the project's practice: ADR-0033 and ADR-0034 name the ADRs they change in their first lines, and ADR-0030 carries a dated note. (a) **ADR-0033:** the P-06 screws become 3.5 × 20, and P-06 shortens from 484.5 to 483.5 mm (CHANGELOG only). (b) **ADR-0031's** consequence lists 4 mm wood screws. (c) **ADR-0034:** the side bars now start at `side_full_x`, a corner test is added, and the hang test's branch under 0.7e6 now looks at the corners and the box's screws before enlarging the frame. R-36, parts.md and study §9 all say so. Yet the note in ADR-0034 says "the hang test stand[s]", and study §7's ladder still reads "Under 0.7e6: enlarge the frame". The cut-list echo of `runner-rail.scad` still prints "4 x" 20 wood screws. | Name ADR-0033, ADR-0031 and ADR-0034 in ADR-0036's first lines (or in the split ADRs of F1), each with what changes. Add dated notes to ADR-0033 and ADR-0031, as in ADR-0030. In ADR-0034's note, record the changed ladder and the corner test. Add a dated pointer to section 9 under §7's ladder. Build the echo of `runner-rail.scad` from `wood_screw`. |
| F5 | B3 | major | ADR-0036 context ("A 4 mm screw's head reaches 4 mm out …"), Bad consequence on the 1 mm ligament; `top-frame.scad:76` (`ligament >= 0.5`); `parameters.scad` `wood_screw` comment | The change of H-08 rests on the ligament between the countersink and the bar's outer edge: 0.5 mm with a 4 mm screw, 1.0 mm with a 3.5 mm one. But the model's own limit is 0.5 mm. The reviewer's run with `-D wood_screw=4 -D wood_screw_head=8` passes all five checks of `top-frame.scad`. So the record does not show why 4 mm fails, and the only stated driver of a unit-wide change is a preference. `parameters.scad` gives a second reason, 2.75 mm against 2.5 mm of plywood each side in a 9 mm edge, that the ADR does not use. | State the real reasons: the drilled hole's position and the countersink's depth tolerance at a 0.5 mm edge, a 90° countersink breaking through, the plywood each side of the screw in the edge and the risk of splitting. Set the model's limit to match, for example a 1 mm ligament with its reason, so that a 4 mm screw fails. Cite DIN 7997 for the head diameters (F8). Otherwise keep 4 mm. |
| F6 | M1, B3 | major | ADR-0036 outcome ("preload carries the corner's moment by friction") and Bad consequence on the slip margin; Confirmation ("the planned torque"); parts.md assembly step 3 ("tighten them to about 2 N·m"); `parameters.scad` `clamp_preload_m4` | The slip margin of 1.47 is stated as resting on two estimates. Some downsides are still missing. (a) **The countersunk head's cone** raises the friction under the head, by about 1/sin 45° on that term, so 2 N·m into a tapped hole may give nearer 2 kN than 2.5 kN (reviewer's estimate). The margin would then be about 1.2. (b) **No torque tool** is in K-08's kit, and a 2.5 mm hex key turned by hand scatters widely. The user who repairs a tray cannot know "about 2 N·m". (c) **Loosening** over years of handle operation is not mentioned, nor how a loose corner is found. (d) **The graceful fallback is not stated.** A slipped corner leaves about 1.0e6, still above 0.7e6. That is worth a Good consequence, and it is the safety argument for accepting the estimate. | Add the downsides (a) to (c) and the fallback (d) to the consequences. Say how the preload is reached without a torque wrench, for example hand-tight on the key's long arm, and measure that method's torque on the mock-up. Run the corner test with it. Say how a 7.2 N·m corner moment is applied in the test. Put a check of the corner screws in the repair or maintenance notes. Cite a source for torque and preload (F8). |
| F7 | M2 | major | ADR-0036 Confirmation ("`scripts/tray-roll-grillage.py` reproduces the stiffness and the loads"); study §9; `tray-box.scad:34` breaking run | (a) **The script does not print four results** that the ADR and section 9 rely on: the "corners as free as the box's joints" row (0.97e6 and 1.18e6, the basis of "the frame helps only through a rigid corner", and so of C1); the plate check (13 %); the 8 mm mesh (2 %); and "the back wall makes most of the difference" (no back-wall-only case, though `build(ends='back')` would allow one). (b) **The script's inputs are copied by hand** from `parameters.scad` ("keep them in step"), with no check. The screw positions and `side_full_x` already depend on parameters that this slice changed. (c) **One breaking run does not break.** `tray-box.scad -D 'top_frame_plate=[40,120]'` passes (6 checks OK): the back bar's screws move with the plate, so the check of the notches against the screws cannot fail. | (a) Add the four cases to the script's output: a flag for free corners, the plate test, a mesh option and the back-wall-only case. Or reword the confirmation to say what it reproduces. (b) Have the script read or assert its inputs against an echo of the model, or at least list the parameter names beside each input (most are listed already). (c) Fix the breaking run, for example with a fixed screw place, or replace it with one that fails. The `openscad-modeling` review should look at it too. |
| F8 | B4 (lowered one level: the ADR states openly that the slip margin rests on estimates); M7 | major | ADR-0036 "More information" (internal links only); study §9; `parameters.scad` (new estimates) | No external source is cited for the claims the outcome depends on: Kser of a 3.5 mm screw in plywood (EN 1995-1-1, table 7.1, about ρm^1.5·d/23; edition not given); the 1.2 d0 edge distance (EN 1993-1-8, table 3.3); the friction of dry steel and EN 1090-2's 0.2; the head diameters of DIN 7997 and ISO 10642; the torque and preload of an M4 8.8 screw; the plywood's shear modulus (620 N/mm²). H-13 and H-14 have no availability source, unlike H-02 (S-84). The reviewer did not check these on the web. | Add S-xx entries with edition or date, or reuse S-90 with a table reference, and mark any value not opened as such, as S-90 does. Name a stockholder or DIY-store page for 20 × 4 and 40 × 4 flat bar. |
| F9 | M5 | major | ADR-0036 "Context and problem statement", drivers | The context names K-09, K-08, K-02, T-19 and the router bit as bare IDs and links none of them. It does not mention R-36, the risk the frame and its corners serve, or K-05 (used by C3), K-11 (one sheet), C-03 and D-19 (the making tools). | Link K-02, K-05, K-08 with D-19, K-09, K-11, C-03, R-36, T-19 and S-20 where they are used. |
| F10 | B5, M1 | minor | ADR-0036 Good consequence ("the six trays' box parts take one router sheet"); `tray-box.scad:116` echo "(K-11) … ok" | Both read as if K-11 were met. K-11 fails as the framing stands: four plywood thicknesses, the 9 mm of the trays being a spike value outside AS-04 (ADR-0031 consequence, parts.md slice 1, Q-04). This ADR adds no thickness, but it does not say so. | Add a line: no new sheet thickness; K-11 stays open with Q-04. Label the echo as the router-sheet part of K-11, not K-11 itself. |
| F11 | M9 | minor | parts.md slice 2 figures ("5.07 mm, limit 5.07 mm (6 mm less the overcut)"); `tray-box.scad:103` | `wall_above_slot_min` is "least plywood left above a lug slot, so the wall does not break out", 6 mm. The dog-bones at the slot's top corners leave 5.07 mm, and the check lowers its limit by the overcut, so it cannot fail. The figure is shown openly, which is why this is minor. But it redefines an estimate to pass. | Raise the bosses by the overcut (0.93 mm; the lowered top leaves room), or turn the top corners' reliefs along the slot's length (T-bones), and restore the 6 mm limit. |
| F12 | M9 | minor | `cad/lib/parameters.scad:411` and `:416` | "1.5e6 to 1.9e6 with the steel top frame", against 1.6e6 to 1.9e6 everywhere else. The grillage prints 1.64e6 and 1.85e6. | Write 1.6e6 to 1.9e6. |
| F13 | M9 | minor | Study §4, S5 row | Section 9 is cited for the stiffness only. The same row still gives 0.40 % of the volume, 0.5 kg, "three cut parts" and "4 mm wood screws". With the plates it is 0.55 %, 0.52 kg, five cut parts and 3.5 mm screws. | Extend the appended sentence: "and, with the corner plates of ADR-0036, 0.55 %, five cut parts, 3.5 mm screws". |
| F14 | m3, style | minor | ADR-0036 body | Plain-English and accuracy details: (a) "It changes the wood screw of K-08's count from 4 to 3.5 mm" is hard to parse: "It changes H-08, the wood screw that K-08 counts, from 4 to 3.5 mm". (b) C3: give the figure, 25.63 − 4 = 21.6 mm of tilted gap against K-05's 25 mm. (c) J2's "three times the router work" has no basis given. (d) J3's 2.2e6 is the case with every joint hinged, while grooves would fix only the floor's joints, so it is an upper bound. (e) The Bad consequence on making tools names the hand drill only. The bill of materials also adds a countersink, which slice 1 did not list. | Reword (a); add the figure in (b); support or drop (c); say "at most" in (d); list both tools in (e). |
| F15 | M1 | minor | parts.md slice 2 "Repair" | Replacing a side wall means taking the tray out of the unit and removing its two lugs (M8), the side frame and the brackets first. The text says only "the screws that hold it and the frame's screws above it". | Say so, with the tools (5 mm and 2.5 mm keys, screwdriver), as slice 1's repair notes do. |
| F16 | M1 (conventions) | minor | `cad/parts/tray-box.scad` (P-07 to P-10), `cad/parts/top-frame.scad` (P-11 to P-13) | The layout says "one file per made part", named after the part. These files hold four and three parts. `runner-rail.scad` (P-04, P-06) set the precedent, and the modules are named after the files, so this is minor. | Either accept it and say in the `project-conventions` skill that one file may hold the parts of one assembly, or split. |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | fail | Box joints and frame corners in one record, plus the change of H-08 (F1) |
| B2 | fail | The status quo is missing: plain corners, or no frame, both above 0.7e6 on the deliverable's figures (F2). Finger joints and welding are missing (F3). J1 to J3 and C1 to C3 are otherwise real options, with no straw man. |
| B3 | pass with findings | The drivers are cited, and the figures hold. The 3.5 mm driver does not fail the 4 mm screw in the model (F5). Preload is optimistic for countersunk heads (F6). |
| B4 | fail, lowered to major | No external source for the standards and values the outcome uses (F8). |
| B5 | pass with finding | No contradiction with K-02, K-08, K-09 or D-19 (checked in the bill of materials and the plan view). K-11 is stated as if met (F10). |
| M1 | pass with findings | Honest on re-driven screws, the ligament, K-02, the tools and the slip estimate. Missing: preload scatter, loosening, the fallback (F6); K-11 (F10); the repair path (F15). |
| M2 | fail | The model confirmations are true today (checked). The script does not reproduce four of the results relied on, and one breaking run passes (F7). The corner test is not yet measurable as written (F6). |
| M3 | pass | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`; the delegation of 2026-12-26 is named in the first lines; no maintainer decision is reversed. The ADRs it changes are not named (F4). |
| M4 | pass | 0036 is listed as accepted; the provisional list is unchanged. |
| M5 | fail | No framing ID is linked, and R-36 is not mentioned (F9). |
| M6 | fail | ADR-0033 and ADR-0031 are changed without a note. ADR-0034's note omits the changed ladder and the corner test, and study §7 is not annotated (F4). History is otherwise kept: the S5 row and ADR-0034 are annotated, not rewritten. |
| M7 | pass with finding | Repairability is a driver. Availability of H-13 and H-14 is not sourced (F8). |
| M8 | n/a | mechanism.md is unchanged; no function reopened. |
| M9 | pass with findings | The grillage's inputs and checks are given and marked as estimates. Findings: the boss limit redefined (F11), a stale comment (F12), the S5 row's cost (F13). The design README lists the study's section 9 and ADR-0036. P-07 to P-13, H-13 and H-14 come with their decided functions. |
| m1 | fail | About 1,400 words (F1) |
| m2 | pass | 0036 is the next number; the new IDs are unused at HEAD |
| m3 | pass with finding | Each option has pros and cons; details in F14 |
| m4 | pass | Every relative link resolves |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | New files in `cad/parts/`, `cad/assemblies/`, `scripts/`, `docs/decisions/` |
| B3 | pass | Nothing generated in `git status` |
| B4a | n/a | No scenario changed |
| B4b | pass | The models cite P-xx, H-xx, SC-xx, K-xx and R-xx |
| B5 | pass | The choices have their ADR |
| B6 | pass | Nothing sensitive |
| M1 | pass with finding | Several parts per file (F16) |
| M2 | n/a | Not committed yet |
| M3 | pass with finding | Units and snake_case are right. One stale literal, "4 x" in `runner-rail.scad`'s echo (F4) |
| M4 | n/a | No skill changed |
| M5 | pass | Under "Added" and "Changed" |
| M6 | pass | No out-of-scope feature |
| M7 | n/a | No third-party material |
| M8 | pass | No ID reused; H-08 changed with "was 4 × 20" |
| M9 | pass | H-13 and H-14 have alternatives (EN 10278 bright bar) |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | No branches |
| m1 | pass | Links resolve |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass | No trailing whitespace; final newlines present |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **What the work does well.** Drawing the parts caught two real errors of
  the study: the side bar cannot reach the front lug, and the back wall
  was left out. The grillage is checked twice (against a plate, and
  against the plane frame's case), and its loads feed the part checks.
  The corrections are recorded as dated notes and appended sentences, not
  rewrites.
- **The slip modulus** does not count the play of a 3.5 mm screw in its
  4 mm clearance hole. The countersunk head removes most of it once
  tight, but a loose screw would not. This is worth one word in R-36.
- **The box screw's load** is the norm of the tie's force, axial part
  included, but it is checked against a lateral capacity. Pull-out from a
  plywood edge is the weaker mode. At 63 N this is no concern, but the
  check's name says "across".
- **For the maintainer:** the new figures reopen a question that ADR-0034
  closed. With the back wall counted, the bare tray already exceeds the
  design value, so the frame and its corner plates now buy margin rather
  than function (F2). Whether that margin is worth 30 steel parts (5 per
  tray) and 90 screws per unit is a fair call to make before the hang test, or to let
  the test decide.

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | Split into three records. ADR-0036 covers the box's joints and carries the H-08 change. ADR-0037 covers the frame's corners. ADR-0038 covers the analysis tool (asked by the model review, F2). The file of ADR-0036 is renamed to match its title. |
| F2 | ADR-0037 weighs F0 (no frame) and C0 (plain corners), with the corrected grillage. The bare box only reaches the design value (0.67e6 to 0.75e6), before its joints' creep. Free corners give 0.65e6 to 0.74e6. The margin over the design value is a driver, and ADR-0034's note now gives the reason the frame stands. The maintainer's point is answered there: with the corrected figures the frame buys function, not only margin. |
| F3 | ADR-0036 weighs J4, finger joints (the fallback if the hang test falls short). ADR-0037 weighs C4, welded corners. |
| F4 | ADR-0036 names the H-08 change for ADR-0033's P-06 and ADR-0031's K-08 count; ADR-0031 and ADR-0033 themselves are left as accepted records. ADR-0037 names its two amendments to ADR-0034. Study §7's ladder and ADR-0034's note are updated. `runner-rail.scad` prints the screw's size from the parameters. |
| F5 | With the countersinks cut 0.3 mm over the head (K-05), the 4 mm screw leaves 0.35 mm at the bar's edge and fails the 0.5 mm check. ADR-0036 shows it in a table, and `top-frame.scad` has the breaking run. |
| F6 | The preload is computed by VDI 2230 with the countersunk head (1.88 kN). The slip factor 0.2 is argued from EN 1090-2. The spacing is 28 mm, for a margin of 1.48. ADR-0037 states the hand torque, the absence of a torque tool, loosening (steel on steel, a yearly check) and the fallback to the bare box if a corner slips. |
| F7 | The script prints the free-corner case, the plate check, the 8 mm mesh, the back-wall-only case and a 620 N/mm² shear modulus, and reads its inputs from the parameters. The breaking run fires now (model review F10). |
| F8 | Sources S-91 to S-96 are added to the register, each marked as cited or seen, not opened. H-13, H-14 and H-15 name their suppliers' kind, as H-03 does. |
| F9 | ADR-0036 and ADR-0037 link K-02, K-05, K-08, K-09, C-03, D-19, R-12 and R-36. |
| F10 | The router check says that K-11 fails for the unit, and so does parts.md. |
| F11 | The boss rises by the overcut. The check compares with the fixed 6 mm and has a breaking run. |
| F12 | All figures come from the corrected grillage: 1.46e6 to 1.61e6 everywhere. |
| F13 | The S5 row keeps its estimate and adds the slice-2 cost: 0.55 %, five parts, 3.5 mm screws. |
| F14 | Reworded. C2's figure is given (546 N against 375 N). J3's figure is called an upper bound. The countersink is listed among the making tools. |
| F15 | The repair text takes off the side frame, brackets and lugs before a side wall. |
| F16 | Kept. The four box parts share their joints' screws and are drawn from one set of positions, as `runner-rail.scad` holds P-04 and P-06. |
