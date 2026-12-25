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
| R-01 | Carousel trays collide or jam at the tray turns or cross moves, loaded or not; a continuous loop (A1) only fits the 520 mm usable depth if 2 × (tray width + 5 mm) + straight length ≤ 520 mm | High | High | Model the tray turn at many positions within the depth limit; build a cardboard and offcut mock-up of one level; fall back to drawers ([Q-01](scope.md#open-questions)) | Spike | Own calculation in the [concept study](concept-study.md) |
| R-02 | A carousel's usable volume stays well below drawers and under 50 % ([K-02](README.md#success-criteria))     | High       | High   | Compute the usable volume of the best layout on the model; compare with drawers                                     | Spike             | [Concept study](concept-study.md) estimates |
| R-03 | Friction makes the handle force exceed 20 N with loaded trays ([K-03](README.md#success-criteria)) | Medium | Medium | Measure with a force gauge on the mock-up loaded to the design load. EN 1005-3 gives basic force capacities for domestic use before its reduction factors, for seated postures: 28 N for pulling without trunk support, 31 N for a one-arm outward push; its speed factor alone (0.8) brings 28 N to 22.4 N, and a standing or crouching user ([AS-06](scope.md#assumptions)) is not covered, so 20 N is an estimate to confirm | Spike | S-08 |
| R-04 | The OpenSCAD release changes under the project: the stable 2021.01 is old and lacks the Manifold backend, 2026.11 is only a release candidate (RC1 on 2026-12-15) with no date for the final release | High | Medium | Try 2021.01 (Debian trixie package 2021.01-8) and the 2026.11 snapshots side by side; pin the chosen one by version or digest; record it in an ADR | Spike | S-40, S-41, S-42 |
| R-05 | A pinned `openscad/openscad` image disappears: its `latest` tag is still 2021.01 (2022), snapshots are dated weekly tags, and how long old tags are kept is **unconfirmed** | Medium | Medium | Pin by digest and keep a Dockerfile that can rebuild the toolchain; consider installing a release AppImage instead | Spike | S-43 |
| R-06 | The VS Code extension `Leathong.openscad-language-support` stalls: last release 2.0.1 on 2025-05-28, its inline preview is merged but unreleased | Medium | Low | Check completion, diagnostics and formatting in the devcontainer; keep `Antyos.openscad` (1.3.2, 2025-01-30) as the alternative | Spike | S-45, S-46, S-58 |
| R-07 | Rendering PNG images without a display fails in CI: the docker-openscad README still runs `xvfb-run`; EGL offscreen support in a release is **unconfirmed** | Medium | Low | Try both in the spike; use `xvfb-run` if EGL fails | Spike | S-44 |
| R-08 | CI does not fail on OpenSCAD warnings: `--hardwarnings` stops on the first warning, but whether it sets a non-zero exit code is **unconfirmed** | Medium | Medium | Test the exit code; otherwise parse the log for warnings | Spike | S-52 |
| R-09 | sca2d does not fit the project: last release 0.4.0 (2026-06-02), and its README warns about projects with conventions other than the OpenFlexure ones | Medium | Low | Run it on a spike model; if unusable, rely on warnings and asserts | Spike | S-47, S-48 |
| R-10 | The graphical preview does not work in the devcontainer | Medium | Low | Try the `desktop-lite` feature (Fluxbox, TigerVNC, noVNC on port 6080) with the OpenSCAD GUI | Spike | S-49 |
| R-11 | The conversion to GLB that the site's 3D view needs (OpenSCAD exports no glTF/GLB; `<model-viewer>` displays glTF/GLB) fails or distorts models, or its tool changes its API | Medium | Low | Pin the converter (for example trimesh, MIT, whose README asks users to pin a version); compare bounding boxes before and after; settle in the test strategy | Step 3 | S-50, S-51, S-52 |
| R-12 | The real sheet thickness differs from the nominal one (17.1–18.1 mm for 18 mm birch plywood), so slots are too loose or too tight | High | Medium | Make the real thickness a parameter ([IN-09](scope.md#in-scope)); test slot fits on offcuts | Step 2 | S-23 |
| R-13 | Fingers are pinched between moving trays, or between a tray and the carcass or front edges ([K-05](README.md#success-criteria)); children may reach the open unit ([AS-06](scope.md#assumptions)) | Medium | High | Keep closing gaps at least 25 mm wide (ISO 13854 minimum gap for an adult finger; it covers crushing, not shearing, and asks designers to consider children's dimensions) or out of reach; use reach distances for shear points in Step 2; check on the model at N positions; rotating furniture makers warn of the same hazard | Step 2 | S-26, S-27 |
| R-14 | A loaded tray falls or leaves its guide when pulled or bumped                                               | Medium     | High   | Test on the mock-up with the design load; add a retaining lip or guide in Step 2                                   | Spike, Step 2     | Own judgement    |
| R-15 | The carcass cannot carry the unit's load: screws pull out of 16–19 mm particleboard sides, or the bottom sags | Medium | High | Carry the load to the carcass bottom; compare with kitchen makers' ratings for drawers (25–30 kg) and pull-outs (30–55 kg); test on the prototype | Step 2 | S-02, S-03 |
| R-16 | Spills soak into the wood and the trays stay dirty                                                           | High       | Medium | Removable trays ([IN-06](scope.md#in-scope)) with a washable finish or liner; settle the finish in Step 2          | Step 2            | Own judgement    |
| R-17 | The maker's fablab lacks a machine of the reference class ([AS-02](scope.md#assumptions))                    | Medium     | Medium | Ask the maintainer for the reference fablab ([Q-05](scope.md#open-questions)); keep parts within the laser bed where possible | Step 2 | S-20 |
| R-18 | Kerf and bit diameter of the reference machines are unknown; no published laser kerf for birch plywood was found | Medium | Medium | Measure kerf with test cuts in the spike; make kerf and bit diameter parameters | Spike | S-20 |
| R-19 | A file mixes content under incompatible licences by mistake: CERN-OHL-S-2.0 is not compatible with the GPL, so GPL code pasted into a hardware source file, or the reverse, breaks both licences | Medium | Medium | Separate licences per file and declare them ([ADR-0014](../decisions/0014-license-the-hardware-design-under-cern-ohl-s-2-0.md) to [ADR-0017](../decisions/0017-declare-licences-per-file-with-reuse.md)); check with `reuse lint` once in CI | Step 0, Step 3 | S-15, S-16 |
| R-20 | No product with a horizontal or vertical tray loop in a rectangular base cabinet was found, so there is no proven design to learn from | High | Medium | Build the mock-up early; keep drawers as the fallback | Spike | S-30, S-31 |
| R-21 | A drawer-type front is awkward with a carousel, whose trays do not pull out ([Q-03](scope.md#open-questions)) | Medium | Medium | Sketch both proposals of Q-03 in Step 2 | Step 2 | Own judgement |
| R-22 | A bought item has no second supplier, so the bill of materials loses its alternative ([AS-05](scope.md#assumptions)) | Low | Medium | Prefer items sold in standard sizes: GT2 belt, ISO 606 chains, 608 bearings | Step 2 | S-55, S-56, S-57 |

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
