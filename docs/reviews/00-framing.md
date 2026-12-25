# Review: Step 0 framing (framing)

- Date: 2026-12-25
- Reviewer: subagent, skill `framing`
- Inputs: `docs/00-framing/README.md`, `scope.md`, `concept-study.md`,
  `glossary.md`, `risks.md`, the five `concept-*.svg` sketches,
  `docs/decisions/README.md` and the ADRs 0001 to 0017 (existence, status and
  links only; their content is reviewed separately against the
  `architecture-and-adr` skill), `CLAUDE.md`, the `framing` and
  `project-conventions` skills, and the previous version of
  `docs/00-framing/README.md` (`git show HEAD`).
- Checks run: sources checked on the web on 2026-12-25: S-02 IKEA MAXIMERA
  (56.4 × 54.2 cm, 25 kg: confirmed); S-08 EN 1005-3 Table 1 (domestic 28 N
  seated pull without trunk support and 31 N outwards: confirmed, but see F2);
  S-10 DIN SPEC 3105-1 source text, section 5 (partly supports K-13, see F3);
  S-15 Serrano, 2020-11-19 (confirmed); S-21 ShopBot spec sheet (unreachable,
  TLS certificate error; the current ShopBot page gives 103 × 49 in for the
  PRS5 Alpha 96-48, see F16); S-22 Trotec Speedy 400, 1016 × 610 mm
  (confirmed); S-26 FurnSpin (the URL now serves a Hettich RoomSpin document
  with no FurnSpin sizes or warning: not supported, see F1); S-41 OpenSCAD
  2026.11-RC1, prerelease, 15 December (confirmed); S-42 Debian trixie
  2021.01-8 (confirmed); S-45 OpenSCAD Language Support 2.0.1, 2025-05-28
  (confirmed); S-47/S-48 sca2d 0.4.0, 2026-06-02, README warning about other
  conventions (confirmed through the PyPI JSON API); uncited Antyos.openscad
  1.3.2, 2025-01-30 (true, see F15). Estimates redone: inner volume of the
  reference cabinet, usable volume of A2 and C, and the A1 handle force (method
  in "Notes outside the checklist").
- Verdict: changes required

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B6 | blocking | `risks.md:68` (S-26), `concept-study.md:70-72`, `risks.md:24` | The S-26 URL now serves a Hettich RoomSpin document; it contains neither the FurnSpin sizes (564 to 664 mm square) nor a crushing warning. The claim itself is true (Hettich shop, FurnSpin XL: bounding box 564 × 564 to 664 × 664 mm, warning about pinching and crushing edges), but the cited source does not support it, and it is used to reject a concept and in R-13. | Replace S-26 by the Hettich shop FurnSpin page (for example https://shop.hettich.com/ae_EN/SpinLines/FurnSpin/FurnSpin-XL/FurnSpin-XL-with-Silent-System%2C-installation-position-right/p/9349304), with "checked 2026-12-25". |
| F2  | B6 | major | `README.md:51` (K-03), `risks.md:14` (R-03) | K-03 says 25 N is "below the EN 1005-3 values". The 28 N and 31 N of Table 1 are F_B, the maximal isometric capacity of step A; the standard then reduces them with multipliers (step B: velocity m_v = 0.8 for an evident movement, plus frequency and duration; step C: risk multipliers). With m_v alone, 28 × 0.8 = 22.4 N, already below 25 N. Table 1 also gives 30 N for pushing without trunk support, and its values are for a seated posture while AS-06 assumes standing or crouching. The numbers are right; the conclusion drawn from them is not. | Remove "below the EN 1005-3 values"; derive the limit with steps B and C of EN 1005-3 for the expected motion and frequency (or state an estimate of at most about 20 N, to be confirmed), and say which posture row applies. Keep it in Q-04. |
| F3  | none (accuracy of K-13) | major | `README.md:61` (K-13), `scope.md:25` (IN-15) | DIN SPEC 3105-1 section 5 asks for: authors, licensing terms, a functional description, a mention of the applying technology-specific documentation criteria (TsDC) and the documents they require, a name; per release a release date, a release number and the hardware version; the editable format plus an export format; and permanent free download. K-13 lists editable sources, exported files, bill of materials, assembly instructions, licences and version, and claims this is what section 5 requires: it misses authors, functional description, TsDC, name and release date, and the bill of materials and instructions come from the TsDC, not from section 5 itself. | Rewrite K-13 to list the items of sections 5.1 to 5.3 and name the TsDC to follow (from Annex A); keep the bill of materials and instructions as requirements of IN-07. |
| F4  | B3 | major (lowered from blocking: the gap is stated openly) | `README.md:53` (K-05) | K-05 has no threshold: "threshold in mm set in Step 2". As written it is neither measurable nor a clear yes/no test. | Give a provisional threshold now (for example a minimum gap for fingers from a safety-of-machinery standard such as EN ISO 13857 or EN 349, cited) marked as an estimate in Q-04, to be confirmed in Step 2. |
| F5  | M7 | major | `concept-study.md:93-99`, `concept-study.md:115-116`, `glossary.md:37` | The A2 "about 55 %" uses the outer footprint of the trays (3 × 267 × 245 mm), while the glossary defines usable volume as the inner volume of the trays. Redone: 12 mm tray walls give 3 × 243 × 221 / (564 × 520) × 0.82 ≈ 45 %; 6 mm walls give ≈ 50 %. The recommendation's "A2 is the only carousel that reaches the 50 % ... on paper" therefore depends on an unstated wall thickness. | State the tray wall and bottom thickness used, compute with inner dimensions as the glossary defines, give the result as a range, and reword the recommendation (A2 is at about 45 to 50 %, at the K-02 limit). |
| F6  | M7 | major | `concept-study.md:99` | The usable-volume figures of A1 (30–45 %), B (25–40 %) and D (60–70 %) have no stated method; only A2 and C are calculated. | Give the rough calculation for each (tray shape and count per level, height factor), or label the range as a judgement. |
| F7  | M7 | major | `concept-study.md:70-72` | The rotating carcass is rejected because its largest size needs a 564–664 mm square plan. The smaller FurnSpin sizes fit the 520 mm depth (Hettich shop: S 377–450 mm, M 440–515 mm square), so the stated reason does not justify the rejection. | Give the real reasons: the fitting turns a whole carcass rather than trays inside a fixed one, a 515 mm square box needs a 728 mm swing diagonal in a 564 mm wide opening, it brings the back to the front only as a whole, and it is a bought mechanism rather than a fablab build (G-08). |
| F8  | M7 | minor | `concept-study.md:102`, `README.md:51` | The A1 handle force (30 kg × 0.01–0.05 ≈ 3–15 N, redone: 2.9–14.7 N) assumes one level per drive and ignores the trays' own mass and friction in the tray turns. K-03 asks for every tray loaded; if one handle drives both levels, 60 kg gives 5.9–29 N, which can exceed 25 N. | Say whether each level has its own handle; add the tray and belt mass and a turn-friction allowance, or name these as spike measurements in hypothesis 3. |
| F9  | M3 | major | `README.md:72-73` (C-04, C-05) | C-05 "driven by hand" is sourced to the maintainer brief, but `CLAUDE.md` mentions hand drive only inside the carousel idea, which it calls "a hypothesis to validate, not a fixed decision". "Metric" in C-04 is in the "Proposed, to confirm" list of `CLAUDE.md`, not among the maintainer's decisions. OUT-02 and OUT-11 rest on these two constraints. | Ask the maintainer and record hand drive and metric fasteners as decisions `D-07`, `D-08` with their date, then source C-04 and C-05 from them; or move them to the proposed items. |
| F10 | M3 | minor | `README.md:75` (C-07) | C-07 links ADR-0004 as its ADR, but ADR-0004 is `proposed`; the framing skill (section 4) asks for constraint ADRs to be written `accepted` in Step 0. The maintainer decided "a VS Code extension", not this one. | Write in C-07 that the specific extension is provisional (ADR-0004, proposed, settled by the spike, Q-08); the constraint is "a VS Code extension for OpenSCAD", decided by the maintainer. |
| F11 | M2 | major | `scope.md:65` (D-06) | D-06 records a working-process permission ("commit and push without asking at each step") and says it is "recorded" in a `CLAUDE.md` that is unchanged. It contradicts `CLAUDE.md` ("never start the next step without the maintainer's explicit go", "Ask before ... pushing") and `project-conventions` section 8, and it is not a decision about the object, so it does not belong in the framing scope. | Remove D-06 from `scope.md` (keep its ID marked as removed). If the maintainer wants this rule, it is changed in `CLAUDE.md` and in `project-conventions` by the maintainer. |
| F12 | M1 | major | `glossary.md`; `concept-study.md`; `README.md:55` | Domain terms used with a specific meaning are missing: carousel (horizontal, continuous, stepwise), runner and slide (both used for the same bought part: K-07 and the wear-part definition say "slide", concept C and D say "runners"), guide, full-extension, pull-out (frame), column and place (A2), release (K-13, Q-07). "Basket" and "shelf" are used (`concept-study.md:58-69`) although the glossary lists them as synonyms to avoid; "frame" is used for the pull-out frame, the base frame (AS-01) and the IKEA carcass. | Add the missing terms; pick "runner" or "slide" and use it everywhere; define "pull-out frame" and "basket" as parts of concept D or reword; check the uses of "frame". |
| F13 | M5 | major | `risks.md:22` (R-11), `risks.md:30` (R-19) | R-11 (OpenSCAD exports no glTF/GLB) and R-19 (CERN-OHL-S-2.0 is not compatible with the GPL) state known facts, so they are known limitations, not risks. | Move them to a constraint or a note, or rephrase as real risks (for example "the GLB conversion loses colours or fails on large meshes", "a GPL-licensed file is mixed into the hardware sources by mistake"). |
| F14 | B4 | minor (lowered from blocking: no decision depends on the sketch) | `concept-a1-continuous-carousel.svg`, `concept-study.md:15-18`, `concept-study.md:102` | In A1 all trays turn with the loop and must pass the tray turn, but the sketch shows two tray shapes (rectangles on the sides, trapezoids at the ends), and four trays per level while the force estimate implies three (30 kg at 10 kg per tray). | Draw one tray shape (rounded or tapered ends) and three trays per level, or align the text. |
| F15 | B6 | minor | `risks.md:17` (R-06) | The alternative extension `Antyos.openscad` (1.3.2, 2025-01-30) has no source; the facts are true (VS Code Marketplace, checked 2026-12-25). | Add the Marketplace page as a source with its date. |
| F16 | B6 | minor | `README.md:118`, `risks.md:63` (S-21) | The ShopBot spec sheet cannot be reached (TLS certificate error on `support.shopbottools.com`); the current ShopBot product page gives a cut/movement area of 103 × 49 in (2616 × 1245 mm) for the PRS5 Alpha 96-48, not 105 × 49 in. It is also a movement area, larger than the 2440 × 1220 mm sheet the bed takes. | Cite https://www.shopbottools.com/products/alpha with its date and value, or mark 105 × 49 in **unconfirmed**; for K-11 use the usable sheet size. |
| F17 | m2 | minor | `README.md:86-124`, `concept-study.md:48,56,63,68-71` | IDs referenced across files are not links: `S-xx` sources in the README and the concept study, `OUT-03` in the concept study. | Link them (`[S-01](risks.md#sources)`, `[OUT-03](scope.md#out-of-scope)`). |
| F18 | m3 | minor | `scope.md:91` | The Ploopy repositories are placed as "no requirement", not as a goal, constraint, in-scope or out-of-scope item. | Place it, for example as an out-of-scope item ("following the Ploopy repository layout: an example only") or as a reference of IN-07. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Five files present; the README links to each and each links back; all relative links resolve. |
| B2 | pass | Every goal has an in-scope item and a criterion; every in-scope item lists goals. |
| B3 | fail | F4 (K-05 has no threshold). |
| B4 | fail | F14 (minor, sketch against text). No contradiction found in scope, assumptions or constraints. |
| B5 | pass | Q-01 is the only question that blocks Step 1; answered by the end of the spike. |
| B6 | fail | F1 (S-26 does not support the claim); also F2, F15, F16. Nine sources spot-checked, see "Checks run". |
| B7 | pass | Provisional list replaced by "None"; ADR-0015 (documentation) and ADR-0016 (scripts) exist and are linked from `scope.md`; status `proposed`, see notes. |
| M1 | fail | F12. The glossary is alphabetical, with no duplicate concepts. |
| M2 | fail | F11 (D-06). Out-of-scope reasons, assumptions and questions are complete. |
| M3 | fail | F9, F10. Every constraint names a source; C-01, C-02, C-07, C-08, C-10 link their ADRs; D-03, D-04, D-05 link their ADRs. |
| M4 | pass | Nothing in scope beyond what a goal needs. |
| M5 | fail | F13. Every risk has likelihood, impact, mitigation and a step; every spike topic of `CLAUDE.md` maps to a risk. |
| M6 | pass | Load and unload IN-05, bring to the front IN-02, hold IN-03, clean IN-06, build IN-07, install IN-08, adapt IN-09, repair IN-10, download IN-14. |
| M7 | fail | F5, F6, F7, F8. Every candidate has a sketch; the study ends with Q-01 assigned to the spike and three hypotheses. |
| M8 | pass | Reference dimensions, range, front type and parameters given; fablab with machines, areas, sheets, thicknesses, loads and cost, each with origin (F16 minor). |
| M9 | pass | G-05, K-07, K-08, K-09 on repairability; every "Proposed, to confirm" item is placed. |
| M10 | pass | R-13 pinching, R-14 falling tray, R-15 carcass load, R-16 spills. |
| M11 | pass | Cabinet 600/564/520/700 mm, drawer-type front, no plinth or pipes (D-01, D-02, target cabinet) and the version question (Q-07) are carried over; no placeholder left. |
| m1 | pass | Vision of two sentences, no tool or material; household, maker and repairer listed. |
| m2 | fail | F17. ID formats and sequences are correct. |
| m3 | fail | F18. |
| m4 | pass | This report has a "Checks run" line. |

## Notes outside the checklist

- Estimates redone. Inner volume: 564 × 520 × 684 mm = 200.6 × 10⁶ mm³ ≈
  0.201 m³ (confirmed). A2: plan factor 3 × 267 × 245 / (564 × 520) =
  196 245 / 293 280 = 0.669; height factor 2 × 280 / 684 = 0.819; product
  0.548 ≈ 55 % with outer tray dimensions (confirmed as written), 45 % to 50 %
  with inner dimensions (F5); the layout fits: 2 × 267 + 10 = 544 mm ≤ 564 mm
  and 2 × 245 + 10 = 500 mm ≤ 520 mm. C: 514 × 500 × 594 / 200.6 × 10⁶ =
  0.761 ≈ 76 %, inside the stated 70–80 % (confirmed). A1 force: F = μ · m · g
  = 0.01–0.05 × 30 kg × 9.81 m/s² = 2.9–14.7 N (confirmed), with the
  reservations of F8; with sliding instead of rolling (μ ≈ 0.3, estimate) it
  would be about 88 N, so rolling supports are a condition of K-03.
- ADR-0015, ADR-0016 and ADR-0017 are `proposed`. B7 only asks that they
  exist, but the maintainer must accept them (or choose otherwise) before the
  framing is frozen, since IN-07, IN-15 and Q-06 rely on them.
- Birch plywood is the reference stock sheet (README, AS-04). If the design
  comes to depend on it, `project-conventions` section 7 requires an ADR for
  that material family, in Step 2 at the latest.
- Whether a laser cutter of the Speedy 400 class cuts 12 or 18 mm birch
  plywood is not stated; K-11 and K-15 assume parts can go to either machine.
  Worth a line in R-17 or R-18.
- `CHANGELOG.md` was not checked; it belongs to the `project-conventions`
  review.
