# Scope

Part of the [framing](README.md). Goals (`G-xx`), success criteria (`K-xx`)
and constraints (`C-xx`) are in the [framing README](README.md); risks
(`R-xx`) in [risks.md](risks.md).

## In scope

| ID    | Capability                                                                                                    | Goals            |
| ----- | ------------------------------------------------------------------------------------------------------------- | ---------------- |
| IN-01 | Store items on trays carried by a hand-driven mechanism inside a base cabinet (mechanism: a stepwise paternoster with counter-moving columns, [D-08](#decisions), [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md)) | [G-01](README.md#goals), [G-02](README.md#goals) |
| IN-02 | Bring any tray to the front opening by hand                                                                   | [G-01](README.md#goals), [G-03](README.md#goals)       |
| IN-03 | Hold a tray at the front opening without drifting while it is loaded or unloaded                              | [G-01](README.md#goals), [G-03](README.md#goals)       |
| IN-04 | Open and close the front flap ([D-14](#decisions))                                                                          | [G-01](README.md#goals)             |
| IN-05 | Load and unload a tray at the front opening                                                                   | [G-01](README.md#goals)             |
| IN-06 | Remove a tray's mat without tools to clean it, wipe the tray in place, and put the mat back (the tray stays in the unit; [D-18](#decisions)) | [G-03](README.md#goals)             |
| IN-07 | Build the unit from the published files: one cut file per sheet part, print files, a bill of materials with at least one alternative per bought item, and illustrated step-by-step assembly instructions in the style of Instructables | [G-04](README.md#goals), [G-07](README.md#goals), [G-08](README.md#goals) |
| IN-08 | Install the unit in an empty standard carcass, fixed with screws only                                         | [G-04](README.md#goals), [G-05](README.md#goals)       |
| IN-09 | Adapt the unit to another cabinet of the range, and to the real thickness of the sheets, by changing parameters | [G-06](README.md#goals)           |
| IN-10 | Replace each wear part on its own, following repair instructions                                              | [G-05](README.md#goals)             |
| IN-11 | Take the unit fully apart, for moving or at the end of its life, with the materials separable                 | [G-05](README.md#goals), [G-07](README.md#goals)       |
| IN-12 | Check the model automatically in CI: build without warnings, lint, parameter asserts, no collision between moving parts at N positions, fit in the cabinet, closed meshes, one cut file per sheet part, generated bill of materials, rendered images and animation | [G-04](README.md#goals), [G-06](README.md#goals), [G-07](README.md#goals) |
| IN-13 | Test a prototype manually with a written protocol: friction, jamming, load, repair                            | [G-03](README.md#goals), [G-05](README.md#goals)       |
| IN-14 | Publish the project site: animation, 3D view, files of each release to download                               | [G-07](README.md#goals)             |
| IN-15 | Publish the documentation of each release as DIN SPEC 3105-1 section 5 requires, and an Open Know-How manifest | [G-07](README.md#goals)            |
| IN-16 | Use the unit seated in a wheelchair beside the front, parallel to it, or with limited hand function: bring a tray to the front, open the front, load and unload the tray, remove and put back the tray's mat | [G-09](README.md#goals) |

## Out of scope

| ID     | Item                                                                         | Reason                                                                                          |
| ------ | ---------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| OUT-01 | Configurator in the browser (cabinet dimensions typed in, model rendered with openscad-wasm) | Planned for later by the maintainer; the first releases publish fixed sizes        |
| OUT-02 | Motor, electronics or sensors | The unit is driven by hand ([D-07](#decisions), [C-11](README.md#constraints)) |
| OUT-03 | Corner cabinets (L-shaped or blind corners)                                  | Different geometry; commercial corner carousels already exist ([concept study](concept-study.md)) |
| OUT-04 | Wall units and tall cabinets                                                 | The brief is a base cabinet                                                                     |
| OUT-05 | Cabinets with a sink, a trap or pipes                                        | Excluded by the maintainer ([D-01](#decisions))                                                  |
| OUT-06 | A drawer or storage in the plinth                                            | Excluded by the maintainer ([D-01](#decisions))                                                  |
| OUT-07 | Building the carcass itself                                                  | The unit goes into an existing or bought standard carcass                                       |
| OUT-08 | Hinged doors over the whole front | The front is fixed except the top flap ([D-14](#decisions)) |
| OUT-09 | Laboratory testing against EN 14749 or EN 15338                              | No test lab; the manual protocol ([IN-13](#in-scope)) borrows their test ideas instead           |
| OUT-10 | Storing unpackaged food directly on the trays                                | The trays themselves are plywood without food-contact certification (only the mat has a declaration, [D-18](#decisions)); items are stored packaged or in containers |
| OUT-11 | Imperial fasteners | Fasteners are metric only ([D-07](#decisions)); imperial sheet sizes fit through parameters anyway |
| OUT-12 | Community-based assessment under DIN SPEC 3105-2                             | Needs external reviewers appointed by an assessment body; reconsider after the first release   |
| OUT-13 | Publishing the instructions on instructables.com                             | The site hosts them ([IN-07](#in-scope)); a mirror can be added later                            |
| OUT-14 | Copying the layout of the Ploopy repositories                                | They are an example of an open-hardware repository under CERN-OHL-S-2.0; the layout follows the project-conventions skill |
| OUT-15 | Knee space under the unit for a forward wheelchair approach | The base cabinet is filled by the trays; a seated user approaches beside the front ([AS-06](#assumptions)). The Swiss guidance asks for a separate 0.60 × 1.10 m work surface with knee space, and expects the run between sink and cooktop to be made knee-accessible, with a removable plinth panel, when the kitchen is adapted ([S-61](risks.md#sources)); the unit is meant for a cabinet outside that run, or is removed there |

## Assumptions

| ID    | Assumption                                                                                          | If false                                                                    |
| ----- | --------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------- |
| AS-01 | The carcass is empty, with flat inner sides and a bottom that can carry the unit and its load | The unit needs its own base standing on the carcass bottom |
| AS-02 | The maker has access to a CNC router, a laser cutter and a 3D printer of the [reference fablab](README.md#reference-fablab) class | Parts are split to fit smaller machines; [K-11](README.md#success-criteria) is revised |
| AS-03 | Stored items are kitchen goods no taller than a tray level allows, at most the design load per tray | The design load and [K-04](README.md#success-criteria) are revised           |
| AS-04 | Birch plywood of 12 and 18 mm nominal thickness can be bought, and the maker measures its real thickness before cutting | Another sheet material is used through the thickness parameter |
| AS-05 | Each bought item is sold by several suppliers in Europe                                             | The bill of materials loses its alternatives; the item is redesigned        |
| AS-06 | The user operates the unit standing, crouching, or seated in a wheelchair beside the front, parallel to it (the ADA parallel approach on a 760 × 1220 mm floor space, §305.3 and §305.5, [S-60](risks.md#sources)); children may also reach it | Handle position, force limits and reach are revised; safe gaps use children's dimensions where they differ ([R-13](risks.md#register)) |
| AS-07 | The carcass bottom stands 100 to 150 mm above the floor on the kitchen plinth (estimate) | The heights of [K-16](README.md#success-criteria) are recalculated for the real plinth |
| AS-08 | Beside side A, the next cabinet's front leaves free the crank's sweep: 113 mm beyond the shared edge (the grip's surface), from 32 to 140 mm in front of the faces (the arm, then the grip out), between 382 and 778 mm from the floor over the plinths of AS-07; door and drawer pulls stand outside it ([ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md)) | The unit goes at the end of a run or beside a tall unit or a wall with a gap, or the next cabinet's pulls are moved; [R-41](risks.md#register) |

## Decisions

| ID   | Decision                                                                                                    | Date       | Recorded in                                                                 |
| ---- | ----------------------------------------------------------------------------------------------------------- | ---------- | --------------------------------------------------------------------------- |
| D-01 | The target is a standard base cabinet, every dimension a parameter, starting from a 600 mm wide cabinet, with no plinth drawer, sink trap or pipe | 2026-12-25 | [C-06](README.md#constraints), [Target cabinet](README.md#target-cabinet) |
| D-02 | The front is drawer-type rather than a hinged door (replaced by D-14)                                                          | 2026-12-25 | [C-06](README.md#constraints), [OUT-08](#out-of-scope)                       |
| D-03 | The skeleton devcontainer installs no OpenSCAD; the spike chooses the version and how it is installed       | 2026-12-25 | [ADR-0010](../decisions/0010-model-the-design-in-openscad.md)                |
| D-04 | Scenarios are written in Gherkin                                                                            | 2026-12-25 | [ADR-0013](../decisions/0013-write-scenarios-in-gherkin.md)                  |
| D-05 | The repository is public on GitHub, as `Nortalle/carousel`                                                  | 2026-12-25 | [ADR-0012](../decisions/0012-host-the-repository-on-github.md)               |
| D-06 | Removed: a process instruction, not a decision about the object                                             | —          | —                                                                           |
| D-07 | The unit is driven by hand whatever the concept, and its fasteners are metric only (answer to Q-10) | 2026-12-25 | [C-04](README.md#constraints), [C-11](README.md#constraints) |
| D-08 | The mechanism is a stepwise paternoster with counter-moving columns and transfers at the top and the bottom (B3), with 4 places a column and 6 trays (answer to Q-01); confirmed by the maintainer after T-19's review counted room for the column carriers, and after ruling out A2, B2, drawers and the continuous paternoster; the closing gap is settled with Q-04 | 2026-12-26 | [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md), [spike](spike.md#results) |
| D-09 | The project keeps the name "Carousel", in English (answer to Q-02) | 2026-12-26 | — |
| D-10 | Every closing gap is at least 25 mm (ISO 13854 finger minimum, [K-05](README.md#success-criteria)), not 10 mm out of reach, for safety and standards; with B3 and 6 trays this sets the usable-volume target [K-02](README.md#success-criteria) to 28 % (36.4 % if the column carriers need no room; lowered to 24 % by D-16); part answer to Q-04 | 2026-12-26 | [spike](spike.md#results), [R-13](risks.md#register) |
| D-11 | OpenSCAD 2026.11-RC1 from the release AppImage, and `openscad --hardwarnings` as the model gate without sca2d (answer to Q-08 except the editor and preview checks) | 2026-12-26 | [ADR-0018](../decisions/0018-install-openscad-2026-11-from-the-release-appimage.md), [ADR-0019](../decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md) |
| D-12 | The drive runs in both directions; a brake or lock against the columns' imbalance ([R-24](risks.md#register)) must allow both | 2026-12-26 | [SC-02](../01-scenarios/README.md#scenarios) |
| D-13 | Bringing any tray forward may take longer than 10 s, so that the handle force stays at 20 N with uneven loads: the phases are chosen with a selector lever ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md)) and the columns are held by a self-locking worm gear ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md)); [K-01](README.md#success-criteria) becomes about 60 s (estimate, Q-04; 70 s since D-17) | 2026-12-26 | [Time budget](../02-design/mechanism.md#time-budget) |
| D-14 | The front is fixed except a transparent flap at the top place that hinges down ([ADR-0024](../decisions/0024-open-the-top-place-with-a-transparent-drop-down-flap.md)); replaces D-02 | 2026-12-26 | [Mechanism F5](../02-design/mechanism.md#f5-front-and-front-tray) |
| D-15 | Trays are 218 mm deep with a 3 mm front clearance, so that the reach of [K-19](README.md#success-criteria) is 255 mm ([R-25](risks.md#register)); their front wall is 40 mm high (15 mm since D-16) and the side walls slope up from it to full height at the lugs | 2026-12-26 | [Side-view model](../02-design/mechanism.md#side-view-model-results) |
| D-16 | Decided by Claude on its own recommendation under the maintainer's delegation (the maintainer may challenge it): the side strip is 84 mm per side (at most 88 mm in part design), so trays are about 346 mm wide; items are about 126 mm high, with no room per place for carriers since the drive sits in the strips; the tray front wall is 15 mm high so that a full-height item lifts out at the front top place (reverses the 40 mm of D-15, a maintainer decision); [K-02](README.md#success-criteria) becomes 24 % of the reference cabinet's 0.201 m³ (replaces the 28 % of D-10; the model gives 24.7 %); the 25 mm gaps of D-10 stay; part answer to Q-04 | 2026-12-26 | [ADR-0029](../decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md) |
| D-17 | Decided by Claude on its own recommendation under the maintainer's delegation (the maintainer may challenge it): the columns run through a 1:15 single-start worm of module 2, the handle has a 125 mm crank and the transfers a 1:1.5 chain ratio, so that each motion needs at most 85 % of the 20 N of K-03 in the worst case; [K-01](README.md#success-criteria) is 70 s (the model gave 61.2 s; replaces "about 60 s, to confirm" of D-13); part answer to Q-04. [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) later set the transfers at 1:2, and the model gives 64.2 s; [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) set one worm per side and, provisionally, the crank at 135 mm (column step 16.84 N, transfers 13.22 N, K-01 unchanged); [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) set the column line, and [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md) a 1:16 worm and a 150 mm crank, still provisional (column step 16.5 N, transfers 11.9 N, K-01 67.3 s) | 2026-12-26 | [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md) |
| D-18 | Each tray stays in the unit, and only a repairer removes it, with the tools of [K-08](README.md#success-criteria); to clean it, the user pulls out a food-contact silicone mat cut to size, washes it, and wipes the tray in place; [IN-06](#in-scope), [IN-16](#in-scope), [K-06](README.md#success-criteria), SC-16 and SC-49 name the mat (answer to Q-12, decided by the maintainer) | 2026-12-26 | [ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md), [tray-support.md](../02-design/tray-support.md) |
| D-19 | [K-08](README.md#success-criteria)'s "building and repairing" counts the tools and screws needed to put the unit together and to repair it; the tools that make the parts (fablab machines, metal saw, file, drill press, taps) are listed apart in the bill of materials and are not counted (decided by the maintainer, confirming the reading proposed in ADR-0031) | 2026-12-27 | [ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md), [parts.md](../02-design/parts.md) |

## Open questions

| ID   | Question and proposal                                                                                                                                                         | Owner      | Answer by           | Blocks Step 1 |
| ---- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------- | ------------------- | ------------- |
| Q-01 | Answered on 2026-12-26: see [D-08](#decisions) | — | — | — |
| Q-02 | Answered on 2026-12-26: see [D-09](#decisions) | — | — | — |
| Q-03 | How does the front work with the chosen mechanism? Answered by [D-14](#decisions): a transparent drop-down flap at the top place that hangs vertically when open; the reach of [R-25](risks.md#register) is settled by [D-15](#decisions) | Maintainer | Step 2 | No |
| Q-04 | Are the estimated values right: design load 10 kg per tray and 60 kg in total, 20 N handle force, 2 stock sheets, 300 EUR? The closing gap (25 mm) is answered by [D-10](#decisions); the side strip, tray width, item height and usable-volume target (24 %) by [D-16](#decisions). A handle force above 22.2 N would give up [G-09](README.md#goals) ([K-18](README.md#success-criteria)); the 255 mm of K-19 and the plinth of AS-07 are estimates too. K-01 is raised by [D-13](#decisions) and set at 70 s by [D-17](#decisions). Proposal: keep the other values until the design | Maintainer | Before Step 2 | No |
| Q-05 | Which fablab is the reference: machines, working areas, router bits, stock sheets? Proposal: the Fab Foundation inventory values in the [README](README.md#reference-fablab) until the maintainer names one | Maintainer | Before Step 2 | No |
| Q-06 | Apply for OSHWA certification at the first release? Proposal: yes; the chosen licences are on OSHWA's recommended lists ([ADR-0014](../decisions/0014-license-the-hardware-design-under-cern-ohl-s-2-0.md)) | Maintainer | Before the first release | No |
| Q-07 | What does a version number mean for a hardware design? Proposal: major when built parts stop being interchangeable with the previous release, minor for new compatible parts or options, patch for fixes that change no built part | Maintainer | Before the first release | No |
| Q-08 | Which preview and which VS Code extension work in the devcontainer? The version, installation, headless rendering and lint are answered by [D-11](#decisions); the editor check ([ADR-0004](../decisions/0004-use-the-openscad-language-support-extension.md)) and the preview check (T-11) remain, by the maintainer | Maintainer | End of the spike | No |
| Q-09 | Answered on 2026-12-26: see [ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md), 08B roller chain for the column and transfer loops | Maintainer | Step 2 | No |
| Q-10 | Answered on 2026-12-25: see [D-07](#decisions) | — | — | — |
| Q-11 | Which technology-specific documentation criteria (TsDC) of DIN SPEC 3105-1 apply? Proposal: the published TsDC for mechanical parts made by CNC routing, laser cutting and 3D printing, chosen when the documentation is planned in Step 3 | Maintainer | Before the first release | No |
| Q-12 | Answered on 2026-12-26: see [D-18](#decisions) | — | — | — |

## References used as examples

The maintainer listed these references; each is placed here.

| Reference                    | Placement                                                                                        |
| ---------------------------- | ------------------------------------------------------------------------------------------------ |
| DIN SPEC 3105-1              | In scope: [IN-15](#in-scope), checked by [K-13](README.md#success-criteria)                       |
| DIN SPEC 3105-2              | Out of scope: [OUT-12](#out-of-scope)                                                             |
| OSHWA certification          | Open question [Q-06](#open-questions)                                                             |
| Open Know-How                | In scope: [IN-15](#in-scope) (an `okh.toml` manifest, OKH-LOSH format)                            |
| Ploopy repositories          | Out of scope: [OUT-14](#out-of-scope)                                                             |
| Instructables                | Style of the assembly instructions: [IN-07](#in-scope); publishing there is [OUT-13](#out-of-scope) |

## Items proposed in `CLAUDE.md`

| Proposed item                                   | Placement                                                                              |
| ----------------------------------------------- | -------------------------------------------------------------------------------------- |
| Metric fasteners, few sizes, few tools | [K-08](README.md#success-criteria), [C-04](README.md#constraints), [D-07](#decisions) |
| No glue                                         | [K-09](README.md#success-criteria)                                                      |
| Off-the-shelf bearings and belts                | [C-04](README.md#constraints), [AS-05](#assumptions), [Q-09](#open-questions)           |
| Hand drive | [C-11](README.md#constraints), [D-07](#decisions), [OUT-02](#out-of-scope) |
| Real sheet thickness as a parameter             | [IN-09](#in-scope), [AS-04](#assumptions)                                               |
| Wear parts replaceable on their own             | [IN-10](#in-scope), [K-07](README.md#success-criteria)                                  |
| Bill of materials with alternatives             | [IN-07](#in-scope)                                                                      |
| References (DIN SPEC, OSHWA, OKH, Ploopy, Instructables) | [References used as examples](#references-used-as-examples)                    |
| Automated checks                                | [IN-12](#in-scope); sca2d in [Q-08](#open-questions)                                    |
| Manual protocol                                 | [IN-13](#in-scope)                                                                      |
| Site, then openscad-wasm configurator           | [IN-14](#in-scope), [OUT-01](#out-of-scope)                                             |
| Documentation and scripts licences              | [ADR-0015](../decisions/0015-license-the-documentation-under-cc-by-sa-4-0.md), [ADR-0016](../decisions/0016-license-the-scripts-under-gpl-3-0-or-later.md) |
