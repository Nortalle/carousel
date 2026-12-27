# Step 0: Framing

The framing is the contract for every later step. Other files of the framing:

- [Scope](scope.md): in scope, out of scope, assumptions, decisions, open
  questions
- [Concept study](concept-study.md): the candidate mechanisms compared
- [Glossary](glossary.md): the words later documents must use
- [Risks](risks.md): risk register with sources
- [Feasibility spike](spike.md): trials of the riskiest assumptions, after the framing

The decisions it relies on are in [`docs/decisions/`](../decisions/README.md).

## Vision

A storage unit that fits inside a standard kitchen base cabinet and brings
what is stored to the front, so nobody has to kneel and reach to the back, including a person seated in a
wheelchair or with limited hand function. A
maker builds it in a fablab from standard sheets and off-the-shelf parts, and
anyone can repair it part by part or adapt it to another cabinet.

## Users

| User      | Situation                                                                  |
| --------- | -------------------------------------------------------------------------- |
| Household | Stores pots, packaged food and kitchen tools, and takes them out daily     |
| Maker     | Builds the unit in a fablab from the published files and instructions      |
| Repairer  | Replaces a worn part, or adapts the unit to another cabinet, years later   |
| Seated user | Uses a wheelchair or has limited hand function; approaches beside the front, parallel to it, since a base cabinet has no knee space |

The maker and the repairer may be the household itself.

## Goals

| ID   | Goal                                                                                               |
| ---- | -------------------------------------------------------------------------------------------------- |
| G-01 | Stored items are within reach at the front opening, without reaching to the back of the cabinet   |
| G-02 | The cabinet's inner volume is used well                                                            |
| G-03 | The unit is easy and safe to operate by hand, and easy to keep clean                               |
| G-04 | A maker can build the unit in a typical fablab from standard sheets and off-the-shelf parts       |
| G-05 | The unit is repairable: each wear part can be replaced on its own, with few tools                  |
| G-06 | The unit adapts to other standard base cabinets by changing parameters, not by redrawing parts    |
| G-07 | Anyone can see, download, build and modify the design under open licences                          |
| G-08 | Building the unit is a rewarding fabrication project that uses several fablab techniques          |
| G-09 | The unit can be used by a person seated in a wheelchair or with limited hand function             |

## Success criteria

Values marked "estimate" are proposals to confirm ([Q-04](scope.md#open-questions)).

| ID   | Criterion                                                                                                                                         | Goals      | How it is checked                         |
| ---- | ------------------------------------------------------------------------------------------------------------------------------------------------- | ---------- | ----------------------------------------- |
| K-01 | Any tray reaches the front opening in at most 70 s of hand operation, from any starting position, whatever the loads, turning the shorter way (estimate, set by [D-17](scope.md#decisions) from the drive-train model: 67.3 s at one handle turn a second with a 1:16 worm (1:15 in ADR-0030) and a 150 mm crank (125 mm in ADR-0030, 135 mm by [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md)), both set by [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md) for the column line of [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md), with 16.05 turns a column step) and 1:2 transfers, [ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md) and [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md); raised from 10 s with [D-13](scope.md#decisions) for uneven loads, [SC-05](../01-scenarios/README.md#scenarios) and [R-24](risks.md#register)) | G-01 | Measurement on a prototype |
| K-02 | Usable storage volume is at least 24 % of the [reference cabinet](#target-cabinet)'s inner volume (estimate: B3 with 6 trays and 25 mm gaps, the whole drive in 84 mm [side strips](glossary.md), trays about 346 mm wide with items of about 126 mm, [D-16](scope.md#decisions), [ADR-0029](../decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md); was 28 % from T-19 with [D-10](scope.md#decisions), and 50 % before) | G-02       | Calculation on the model                  |
| K-03 | Bringing a tray to the front with every tray at the design load needs at most 20 N at the handle (estimate; see [R-03](risks.md#register) for how it compares with EN 1005-3; above 22.2 N the unit gives up [G-09](#goals), see [K-18](#success-criteria)) | G-03, G-09 | Force gauge on a prototype |
| K-04 | Each tray carries the design load of 10 kg (estimate) without permanent deformation, and the mechanism runs with every tray loaded               | G-03, G-04 | Calculation, then load test on a prototype |
| K-05 | Every gap between moving parts, or between a moving and a fixed part, that closes during operation stays at least 25 mm wide or cannot be reached by a finger (25 mm is the ISO 13854 minimum gap for a finger; estimate to confirm in Step 2, [R-13](risks.md#register)) | G-03 | Check on the model at N positions, then on the prototype |
| K-06 | A tray's mat is removed without tools and put back in at most 10 s each way; the tray itself stays in the unit ([D-18](scope.md#decisions)) | G-03       | Measurement on a prototype                |
| K-07 | Each wear part (belt or chain, roller, bearing, runner) is replaced on its own in at most 15 minutes, with the unit in the cabinet                  | G-05       | Timed repair on a prototype               |
| K-08 | Building and repairing need at most 3 tool types and at most 3 screw sizes (assembly and repair tools; the tools that make the parts are not counted, [D-19](scope.md#decisions)) | G-04, G-05 | Check of the bill of materials and instructions |
| K-09 | No glue appears in the bill of materials or the instructions                                                                                       | G-05       | Check of the bill of materials and instructions |
| K-10 | The model builds without error or warning and passes every automated check for every cabinet of the [range](#target-cabinet)                       | G-06       | CI over a set of parameter files           |
| K-11 | Every made part fits the working area of a [reference machine](#reference-fablab), and the sheet parts of one unit nest within 2400 × 1200 mm on at most 2 stock sheets of 2440 × 1220 mm (estimate) | G-04 | Generated check in CI |
| K-12 | Materials and bought parts of one unit cost at most 300 EUR (estimate)                                                                             | G-04       | Sum of the bill of materials               |
| K-13 | Each release meets DIN SPEC 3105-1 sections 5.1 to 5.3: its documentation names the authors, the licences, a functional description, the technology-specific documentation criteria (TsDC) applied ([Q-11](scope.md#open-questions)) and the documents they require (here: bill of materials, cut and print files, assembly instructions), and the project name; it has a release date, a release number and the hardware version it applies to; it is downloadable free of charge in its editable format (OpenSCAD) and an export format (STL, DXF or SVG) | G-07 | Review of the release against a checklist |
| K-14 | The project site shows an animation, a 3D view and the download links of the current release                                                      | G-07       | Observation of the published site          |
| K-15 | The build uses at least two fablab processes (CNC routing, laser cutting, 3D printing)                                                             | G-08       | Check of the bill of materials             |
| K-16 | The floor of the tray at the front top place, and every point of the handle's path, lie between 380 and 1200 mm above the floor: the narrower of the ADA reach range for storage and operable parts, 380–1220 mm (§308, applied by §811.3 and §309.3), and the Swiss operable zone, 0.30–1.20 m ([S-60](risks.md#sources), [S-61](risks.md#sources)); for a carcass bottom 100 to 150 mm above the floor ([AS-07](scope.md#assumptions)) | G-09 | Calculation on the model |
| K-17 | The handle and the front are operated with one hand, without tight grasping, pinching or twisting of the wrist (ADA §309.4, [S-60](risks.md#sources)), and with a closed fist, a test the Access Board recommends but the standards do not require ([S-62](risks.md#sources)); this project goes beyond §309.4 on purpose | G-09 | Yes/no closed-fist test on a prototype, then the user tests of the manual protocol ([IN-13](scope.md#in-scope)) |
| K-18 | Every part the user moves (the front and the handle) needs at most 22.2 N (ADA §309.4, applied to storage by §811.4, [S-60](risks.md#sources)); the handle's 20 N of K-03 is stricter | G-09 | Force gauge on a prototype |
| K-19 | Every point of the floor of the tray at the front top place is at most 255 mm behind the outer face of the closed front, the depth of obstruction the ADA unobstructed side reach allows (§308.3.1, [S-60](risks.md#sources)); a cautious project choice, since the ADA allows a deeper reach over a low obstruction (§308.3.2) and covers no reach into a recess (estimate, [R-25](risks.md#register)) | G-09 | Calculation on the model |

## Constraints

| ID   | Constraint                                                                                                  | Source                          |
| ---- | ----------------------------------------------------------------------------------------------------------- | ------------------------------- |
| C-01 | The design is a parametric model in OpenSCAD ([ADR-0010](../decisions/0010-model-the-design-in-openscad.md)) | Maintainer brief                |
| C-02 | The hardware design is licensed CERN-OHL-S-2.0 ([ADR-0014](../decisions/0014-license-the-hardware-design-under-cern-ohl-s-2-0.md)) | Maintainer brief |
| C-03 | Parts are made in a fablab with its common machines, from standard sheet material                           | Maintainer brief                |
| C-04 | Standard metric screws and standard materials only; repairability takes priority | Maintainer brief, [D-07](scope.md#decisions) |
| C-05 | Removed: hand drive is part of the carousel hypothesis only; see [Q-10](scope.md#open-questions)              | —                               |
| C-06 | The unit fits a standard kitchen base cabinet behind its front (fixed, with a top flap, [D-14](scope.md#decisions)), with no plinth drawer, sink trap or pipe to work around | [D-01](scope.md#decisions), [D-14](scope.md#decisions) |
| C-07 | Development happens in the devcontainer, with a VS Code extension for OpenSCAD ([ADR-0002](../decisions/0002-use-a-devcontainer-as-the-reference-environment.md)); which extension stays provisional until the spike ([ADR-0004](../decisions/0004-use-the-openscad-language-support-extension.md), proposed; [Q-08](scope.md#open-questions)) | Maintainer brief |
| C-08 | The project site is published on GitHub Pages ([ADR-0011](../decisions/0011-publish-the-project-site-on-github-pages.md)) | Maintainer brief |
| C-09 | Static checks and automated tests are used wherever feasible                                                | Maintainer brief                |
| C-10 | Scenarios are written in Gherkin ([ADR-0013](../decisions/0013-write-scenarios-in-gherkin.md))               | [D-04](scope.md#decisions)       |
| C-11 | The unit is driven by hand, whatever the concept | [D-07](scope.md#decisions) |

## Target cabinet

Reference cabinet, from which every dimension becomes a parameter in Step 2:

| Dimension             | Reference value | Origin                                                                                                   |
| --------------------- | --------------- | -------------------------------------------------------------------------------------------------------- |
| Carcass width         | 600 mm          | [D-01](scope.md#decisions); IKEA METOD frame 60 cm, Nobilia, EN 1116 nominal widths ([S-01](risks.md#sources), [S-03](risks.md#sources), [S-05](risks.md#sources)) |
| Side panel thickness  | 18 mm           | IKEA METOD frame: 18 mm particleboard ([S-01](risks.md#sources))                                                       |
| Inner width           | 564 mm          | 600 − 2 × 18 mm; matches the 564 mm IKEA MAXIMERA drawer width ([S-02](risks.md#sources))                              |
| Carcass depth         | 560 mm          | Nobilia standard base cabinet ([S-03](risks.md#sources))                                                               |
| Usable inner depth    | 520 mm          | Estimate: carcass depth minus back panel and front clearance                                              |
| Carcass height        | 720 mm          | Nobilia standard base cabinet ([S-03](risks.md#sources))                                                               |
| Usable inner height   | 684 mm          | Estimate: 720 mm minus an 18 mm bottom and an 18 mm top rail                                              |
| Opening width         | 564 mm          | Equal to the inner width: the top flap spans the whole inner width ([D-14](scope.md#decisions))    |

Inner volume of the reference cabinet: 564 × 520 × 684 mm ≈ 0.201 m³
(estimate, from the estimated depth and height). It is the fixed base of
K-02: it does not follow the usable depth of the design (537 mm with the
3 mm front clearance of [D-15](scope.md#decisions), [ADR-0029](../decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md)).

Range the design must adapt to, each one a future parameter:

| Parameter            | Range                    | Origin                                                                         |
| -------------------- | ------------------------ | ------------------------------------------------------------------------------ |
| Carcass width        | 400 to 900 mm            | EN 1116 nominal widths 400, 500, 600, 900 mm ([S-05](risks.md#sources))                     |
| Side panel thickness | 16 to 19 mm              | Nobilia 16 or 19 mm, IKEA 18 mm ([S-01](risks.md#sources), [S-03](risks.md#sources))                           |
| Carcass depth        | 460 to 590 mm            | Nobilia 560 mm (460 mm option), IKEA METOD 590 mm ([S-01](risks.md#sources), [S-03](risks.md#sources))         |
| Carcass height       | 720 to 800 mm            | Nobilia 720 mm, Schüller 715 and 780 mm, IKEA METOD 800 mm ([S-01](risks.md#sources), [S-03](risks.md#sources), [S-04](risks.md#sources)) |
| Front                | Fixed, with a transparent drop-down flap one place high; front thickness a parameter (16–19 mm) | [D-14](scope.md#decisions) |

The usable depth and height follow from these with the clearances set in
Step 2.

## Reference fablab

The maintainer has not described a fablab yet ([Q-05](scope.md#open-questions)).
Until then, the design assumes the machines of the Fab Foundation inventory:

| Item                    | Reference value                                    | Origin                                                         |
| ----------------------- | -------------------------------------------------- | -------------------------------------------------------------- |
| CNC router | ShopBot PRSstandard96 class, 96 × 48 in (2438 × 1219 mm); exact cutting area **unconfirmed**, so nesting keeps to 2400 × 1200 mm | Fab inventory ([S-20](risks.md#sources)) |
| Router bit              | 6 mm end mill (1/4 in, 6.35 mm, is the inventory size) | Estimate from the inventory ([S-20](risks.md#sources))                   |
| Laser cutter | Epilog Mini24 class, 12 × 24 in (305 × 610 mm), the inventory's standard laser; larger lasers such as the Trotec Speedy 400 (1016 × 610 mm) are listed as alternatives | Fab inventory and Trotec ([S-20](risks.md#sources), [S-22](risks.md#sources)) |
| 3D printer              | FDM printer with a 200 × 200 × 200 mm build volume | Estimate                                                       |
| Stock sheet | Birch plywood 2440 × 1220 mm (2500 × 1250 mm is also sold but exceeds the reference router) | Riga Ply datasheet ([S-23](risks.md#sources)) |
| Sheet thicknesses       | 12 mm and 18 mm nominal; real 11.5–12.5 mm and 17.1–18.1 mm | Riga Ply datasheet ([S-23](risks.md#sources))                      |
| Design load             | 10 kg per tray; 60 kg in total                     | Estimate, below commercial ratings: carousel shelves 15–25 kg, drawers 25–30 kg ([S-02](risks.md#sources), [S-03](risks.md#sources), [S-24](risks.md#sources)) |
| Cost target             | 300 EUR for materials and bought parts             | Estimate                                                       |

Every source S-xx is listed in [Risks, Sources](risks.md#sources).
