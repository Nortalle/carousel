# Risks

Part of the [framing](README.md). Likelihood and impact are low, medium or
high. "Spike" in "Addressed in" means a model, a calculation, a mock-up or a
toolchain trial in the feasibility spike can settle the risk. Sources are
listed at the end, all checked 2026-12-25 unless stated. Source IDs are
grouped by topic (S-01 to S-09 cabinets and standards, S-10 to S-19 open
hardware and licences, S-20 to S-29 fabrication and products, S-30 to S-39
other mechanisms, S-40 to S-59 software and bought parts); missing numbers
were never used.

## Register

| ID   | Risk                                                                                                         | Likelihood | Impact | Mitigation or next action                                                                                         | Addressed in      | Sources          |
| ---- | ------------------------------------------------------------------------------------------------------------ | ---------- | ------ | ----------------------------------------------------------------------------------------------------------------- | ----------------- | ---------------- |
| R-01 | Trays collide or jam at the tray turns, cross moves or lifts, loaded or not | High | High | Spike: the collision models pass for A1, A2 (2 × 2), B, B2 (2 × 2) and B3 (T-01, T-02, T-13, T-14, T-16; for B they assume level trays, which two offset loops provide, with chains guided over the whole loop for the diagonal attachment or four pins (T-17); [spike](spike.md#results)); B3, the chosen mechanism ([ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md)), uses fixed places and transfers whose carriages are not modelled (T-19); jamming under load needs a new mock-up of one column pair with both transfers, and if it fails Q-01 is reopened | Spike | [Spike report](spike.md#results) |
| R-02 | Closed by the maintainer's decision: no continuous mechanism reached 50 % usable volume ([K-02](README.md#success-criteria)) in the models (T-03, T-13 to T-18); the chosen B3 reaches 38–39 % with 10 mm gaps and 30 mm of carrier room, 45–51 % with none, and 25–36 % with 25 mm gaps (T-19; [D-08](scope.md#decisions), [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md)); the K-02 value is settled with [Q-04](scope.md#open-questions) | — | — | — | Spike | [Spike report](spike.md#results) |
| R-03 | Friction makes the handle force exceed 20 N with loaded trays ([K-03](README.md#success-criteria)) | Medium | Medium | Measure with a force gauge on the mock-up loaded to the design load. EN 1005-3 gives basic force capacities for domestic use before its reduction factors, for seated postures: 28 N for pulling without trunk support, 31 N for a one-arm outward push; its speed factor alone (0.8) brings 28 N to 22.4 N, and a standing or crouching user ([AS-06](scope.md#assumptions)) is not covered, so 20 N is an estimate to confirm | Spike | S-08 |
| R-04 | The OpenSCAD release changes under the project: 2026.11 is only a release candidate (RC1 on 2026-12-15) with no date for the final release | Medium | Low | Spike: RC1 passes every toolchain trial (T-06 to T-08, [spike](spike.md#results)); pin RC1 by checksum and move to the final release when it ships ([ADR-0018](../decisions/0018-install-openscad-2026-11-from-the-release-appimage.md), proposed); the closure of R-07 also depends on this choice | Spike, Step 4 | S-40, S-41, S-42 |
| R-05 | A pinned toolchain input disappears: the OpenSCAD release asset on GitHub or the pinned base image | Low | Medium | Spike: install from the GitHub release pinned by SHA-256 rather than from a Docker Hub snapshot tag of **unconfirmed** retention (T-12, [spike](spike.md#results); [ADR-0018](../decisions/0018-install-openscad-2026-11-from-the-release-appimage.md), proposed); keep a copy of the AppImage's checksum and URL in the Dockerfile | Spike | S-43 |
| R-06 | The VS Code extension `Leathong.openscad-language-support` stalls (last release 2.0.1 on 2025-05-28) | Medium | Low | Spike: its language server gives completion and formatting but publishes no diagnostics, a limitation to record in C-07 when ADR-0004 is decided; `Antyos.openscad` 1.3.2 has no language server (T-10, [spike](spike.md#results)); diagnostics come from CI ([ADR-0019](../decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md)); editor check pending with the maintainer | Spike | S-45, S-46, S-58 |
| R-07 | Closed by the spike: PNG images render without a display and without `xvfb-run` in OpenSCAD 2026.11-RC1 and the 2026.12.21 snapshot (T-08, [spike](spike.md#results)) | — | — | — | Spike | S-44 |
| R-08 | Closed by the spike: `openscad --hardwarnings` exits 1 on a warning and 0 on a clean file (T-07, [spike](spike.md#results)) | — | — | — | Spike | S-52 |
| R-09 | Closed by the spike: sca2d 0.4.0 does not fit (it missed an unused variable and gave 18 messages that are not problems on a 19-line file, T-09, [spike](spike.md#results)); not adopted ([ADR-0019](../decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md), proposed) | — | — | — | Spike | S-47, S-48 |
| R-10 | The graphical preview does not work in the devcontainer: through `desktop-lite` and noVNC the OpenSCAD window opens but its 3D view stayed black in the spike (T-11, [spike](spike.md#results)) | High | Low | Maintainer's check on their own machine (instructions in the spike report); otherwise preview with the OpenSCAD installed on the host or with rendered PNGs | Spike | S-49 |
| R-11 | The conversion to GLB that the site's 3D view needs (OpenSCAD exports no glTF/GLB; `<model-viewer>` displays glTF/GLB) fails or distorts models, or its tool changes its API | Medium | Low | Pin the converter (for example trimesh, MIT, whose README asks users to pin a version); compare bounding boxes before and after; settle in the test strategy | Step 3 | S-50, S-51, S-52 |
| R-12 | The real sheet thickness differs from the nominal one (17.1–18.1 mm for 18 mm birch plywood), so slots are too loose or too tight | High | Medium | Make the real thickness a parameter ([IN-09](scope.md#in-scope)); test slot fits on offcuts | Step 2 | S-23 |
| R-13 | Fingers are pinched between moving trays, or between a tray and the carcass or front edges ([K-05](README.md#success-criteria)); children may reach the open unit ([AS-06](scope.md#assumptions)) | Medium | High | Keep closing gaps at least 25 mm wide (ISO 13854 minimum gap for an adult finger; it covers crushing, not shearing, and asks designers to consider children's dimensions) or out of reach; use reach distances for shear points in Step 2; check on the model at N positions; rotating furniture makers warn of the same hazard | Step 2 | S-26, S-27 |
| R-14 | A loaded tray falls or leaves its guide when pulled or bumped                                               | Medium     | High   | Test on the mock-up with the design load; add a retaining lip or guide in Step 2                                   | Spike, Step 2     | Own judgement    |
| R-15 | The carcass cannot carry the unit's load: screws pull out of 16–19 mm particleboard sides, or the bottom sags | Medium | High | Carry the load to the carcass bottom; compare with kitchen makers' ratings for drawers (25–30 kg) and pull-outs (30–55 kg); test on the prototype | Step 2 | S-02, S-03 |
| R-16 | Spills soak into the wood and the trays stay dirty                                                           | High       | Medium | Removable trays ([IN-06](scope.md#in-scope)) with a washable finish or liner; settle the finish in Step 2          | Step 2            | Own judgement    |
| R-17 | The maker's fablab lacks a machine of the reference class ([AS-02](scope.md#assumptions))                    | Medium     | Medium | Ask the maintainer for the reference fablab ([Q-05](scope.md#open-questions)); keep parts within the laser bed where possible | Step 2 | S-20 |
| R-18 | Kerf and bit diameter of the reference machines are unknown; no published laser kerf for birch plywood was found | Medium | Medium | Measure kerf with test cuts on the maker's machines once the reference fablab is set ([Q-05](scope.md#open-questions)); make kerf and bit diameter parameters; handed over by the spike | Step 2 | S-20 |
| R-19 | A file mixes content under incompatible licences by mistake: CERN-OHL-S-2.0 is not compatible with the GPL, so GPL code pasted into a hardware source file, or the reverse, breaks both licences | Medium | Medium | Separate licences per file and declare them ([ADR-0014](../decisions/0014-license-the-hardware-design-under-cern-ohl-s-2-0.md) to [ADR-0017](../decisions/0017-declare-licences-per-file-with-reuse.md)); check with `reuse lint` once in CI | Step 0, Step 3 | S-15, S-16 |
| R-20 | No product with a horizontal or vertical tray loop in a rectangular base cabinet was found, so there is no proven design to learn from | High | Medium | Build the mock-up early; keep drawers as the fallback | Spike | S-30, S-31 |
| R-21 | A drawer-type front is awkward with a paternoster, whose trays do not pull out ([Q-03](scope.md#open-questions)) | Medium | Medium | Sketch both proposals of Q-03 in Step 2 | Step 2 | Own judgement |
| R-22 | A bought item has no second supplier, so the bill of materials loses its alternative ([AS-05](scope.md#assumptions)) | Low | Medium | Prefer items sold in standard sizes: GT2 belt, ISO 606 chains, 608 bearings | Step 2 | S-55, S-56, S-57 |
| R-23 | The OpenSCAD AppImage depends on 13 Debian system libraries that are not version-pinned, so a Debian update could break the toolchain | Low | Medium | Rebuild the devcontainer image in CI on every push to `main` and every pull request (already done) and on a weekly schedule (Step 4); pin the packages with snapshot.debian.org if a break happens | Step 4 | T-12 in the [spike](spike.md#results) |
| R-24 | With uneven loads, a column of k − 1 trays moving against the other is unbalanced by up to (k − 1) × 10 kg, about 196–392 N, so the handle force exceeds [K-03](README.md#success-criteria) | Medium | High | Reduction or brake in the drive; a K-03 test case with uneven loads; measure on the B3 mock-up ([ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md)) | Step 2 | [Spike report](spike.md#results) |

Spike topics of `CLAUDE.md` ("Order of work", Step 0): OpenSCAD version and
image ([R-04](#register), [R-05](#register)), VS Code extension
([R-06](#register)), preview and headless rendering ([R-07](#register),
[R-10](#register)), linting ([R-08](#register), [R-09](#register)), tray turn
([R-01](#register)).

## Sources

| ID   | Source                                                                                                                         | Date or version            |
| ---- | ------------------------------------------------------------------------------------------------------------------------------ | -------------------------- |
| S-01 | IKEA METOD base cabinet frame 60×60×80: https://www.ikea.com/fi/en/p/metod-base-cabinet-frame-white-50205626                  | Checked 2026-12-25         |
| S-02 | IKEA MAXIMERA high drawer, 56.4 × 54.2 cm, 25 kg: https://www.ikea.com/ee/en/p/maximera-drawer-high-white-90204639/           | Checked 2026-12-25         |
| S-03 | Nobilia, Technische Produktbeschreibung: https://www.nobilia.de/fileadmin/assets/downloads/nobilia-Technische-Produktbeschreibung.pdf | Index 14, 2026-01-08 |
| S-04 | Schüller kitchen systems, carcass heights: https://schueller.de/cz/systeme.htm                                                 | Checked 2026-12-25         |
| S-05 | DIN EN 1116:2018-03 (https://www.dinmedia.de/de/norm/din-en-1116/275325871) and the CATAS summary (https://catas.com/uploads/media/unien1116-eng.pdf) | 2018 |
| S-06 | EN 14749:2016+A1:2022: https://www.sis.se/en/produkter/domestic-and-commercial-equipment-entertainment-sports/furniture/ss-en-147492016a12022/ | 2022 |
| S-07 | EN 15338:2024: https://www.evs.ee/en/evs-en-15338-2024                                                                         | 2024                       |
| S-08 | EN 1005-3:2002+A1:2008, Table 1 (official preview): https://cdn.standards.iteh.ai/samples/31655/634bfdeff8734b6b9a14f48568844ef6/SIST-EN-1005-3-2002-A1-2008.pdf | 2008 |
| S-10 | DIN SPEC 3105-1:2020-07: https://www.dinmedia.de/en/technical-rule/din-spec-3105-1/324805763; source text https://gitlab.com/OSEGermany/OHS-3105 | 2020 |
| S-11 | OSHWA certification, hardware licences: https://certification.oshwa.org/process/hardware.html                                | Checked 2026-12-25         |
| S-12 | OSHWA certification, documentation licences: https://certification.oshwa.org/process/documentation.html                      | Checked 2026-12-25         |
| S-13 | OSHWA certification, software licences: https://certification.oshwa.org/process/software.html                                | Checked 2026-12-25         |
| S-14 | Open Know-How (OKH-LOSH): https://github.com/iop-alliance/OpenKnowHow                                                         | Ontology 1.1.0, checked 2026-12-25 |
| S-15 | J. Serrano, CERN-OHL-S and -W are not compatible with the GPL: https://lists.opensource.org/pipermail/license-review_lists.opensource.org/2020-November/004961.html | 2020-11-19 |
| S-16 | Creative Commons, compatible licences (BY-SA 4.0 to GPLv3, one way): https://creativecommons.org/compatible-licenses/ | Checked 2026-12-25 |
| S-17 | REUSE specification 3.3: https://reuse.software/spec-3.3/; `reuse` tool 6.3.0: https://pypi.org/project/reuse/                | 2024-11-14; 2026-10-30     |
| S-18 | CERN OSPO licensing recommendations: https://ospo.docs.cern.ch/recommendations/licensing/                                      | Checked 2026-12-25         |
| S-20 | Fab Foundation inventory (marked obsolete, moving to https://inventory.fabcloud.io/): https://docs.google.com/spreadsheets/d/1U-jcBWOJEjBT5A0N84IUubtcHKMEMtndQPLCkZCkVsU | Checked 2026-12-25 |
| S-21 | Removed: the ShopBot spec sheet could not be reached; the reference CNC router now cites S-20 | — |
| S-22 | Trotec Speedy 400: https://www.troteclaser.com/en/laser-machines/laser-engraver/speedy-400-fastest-laser-engraver-cutter       | Checked 2026-12-25         |
| S-23 | Riga Ply birch plywood datasheet: https://www.finieris.com/wp-content/uploads/2025/10/Riga-Ply-datasheet-EN.pdf                | October 2025               |
| S-24 | Kesseböhmer corner units, 25 kg per shelf: https://www.kesseboehmer.com/en/storage-solutions/kitchen/corner-units/overview    | Checked 2026-12-25         |
| S-25 | Blum LEGRABOX programme, 40 and 70 kg: https://blum.com/ie/en/products/boxsystems/legrabox/programme                           | Checked 2026-12-25         |
| S-26 | Hettich shop, FurnSpin M (440–515 mm square, crushing hazard warning): https://shop.hettich.com/de_DE/SpinLines/FurnSpin/FurnSpin-M/FurnSpin-M-mit-Silent-System%2C-Einbauposition-rechts/p/9349288 | Checked 2026-12-25 |
| S-27 | ISO 13854, minimum gaps to avoid crushing (finger 25 mm, Table 1): preview of the 1996 edition https://cdn.standards.iteh.ai/samples/22598/44d1054ccf4f41e1adefb8020dbaaa13/ISO-13854-1996.pdf; current edition ISO 13854:2017 (EN ISO 13854:2019) https://www.iso.org/standard/66459.html | 1996 preview; 2017 edition, values to confirm against it |
| S-30 | Motorised vertical closet carousel (AutoPantry): https://www.jlconline.com/products-tools/accessible-kitchen-cabinet-accessory_o | Checked 2026-12-25       |
| S-31 | Hänel, paternoster glossary: https://www.haenel.ch/en/storage-glossary/paternoster/                                            | Checked 2026-12-25         |
| S-40 | OpenSCAD releases (2021.01 published 2021-02-07): https://github.com/openscad/openscad/releases                                | Checked 2026-12-25         |
| S-41 | OpenSCAD 2026.11-RC1, prerelease: https://github.com/openscad/openscad/releases/tag/openscad-2026.11-RC1                       | 2026-12-15                 |
| S-42 | Debian `openscad` versions (trixie 2021.01-8): https://qa.debian.org/madison.php?package=openscad                              | Checked 2026-12-25         |
| S-43 | Docker Hub `openscad/openscad` tags: https://hub.docker.com/r/openscad/openscad                                                 | Checked 2026-12-25         |
| S-44 | docker-openscad README, PNG through `xvfb-run`: https://github.com/openscad/docker-openscad                                    | Checked 2026-12-25         |
| S-45 | VS Code Marketplace, OpenSCAD Language Support 2.0.1: https://marketplace.visualstudio.com/items?itemName=Leathong.openscad-language-support | 2025-05-28 |
| S-46 | Extension repository and unreleased inline preview: https://github.com/Leathong/openscad-support-vscode                       | Checked 2026-12-25         |
| S-47 | sca2d repository: https://gitlab.com/bath_open_instrumentation_group/sca2d                                                     | 0.4.0, 2026-06-02          |
| S-48 | sca2d on PyPI: https://pypi.org/project/sca2d/                                                                                  | 0.4.0, 2026-06-02          |
| S-49 | devcontainers `desktop-lite` feature: https://github.com/devcontainers/features/tree/main/src/desktop-lite                    | 1.2.11, checked 2026-12-25 |
| S-50 | Google `<model-viewer>`: https://github.com/google/model-viewer                                                                 | 4.4.0, 2026-10-09          |
| S-51 | trimesh: https://github.com/mikedh/trimesh                                                                                      | 5.2.6, 2026-12-21          |
| S-52 | OpenSCAD command-line options and export formats at 2026.11-RC1: https://github.com/openscad/openscad/blob/openscad-2026.11-RC1/src/openscad.cc | 2026-12-15 |
| S-55 | GT2 belt sold open-ended: https://openbuildspartstore.com/gt2-2m-timing-belt/                                                  | Checked 2026-12-25         |
| S-56 | ISO 606:2015, roller chains: https://www.iso.org/standard/61232.html                                                          | 2015                       |
| S-57 | SKF 608 bearing, 8 × 22 × 7 mm (RS Components listing): https://uk.rs-online.com/web/p/ball-bearings/1262352                  | Checked 2026-12-25         |
| S-58 | VS Code Marketplace, `Antyos.openscad` 1.3.2: https://marketplace.visualstudio.com/items?itemName=Antyos.openscad | 2025-01-30 |
