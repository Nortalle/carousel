# Review: ADR-0024 (transparent drop-down flap), D-14 and ADR-0023 follow-up (architecture-and-adr, gherkin-scenarios)

- Date: 2026-12-26
- Reviewer: subagent, skills `architecture-and-adr` and, for the feature
  files, `gherkin-scenarios`
- Inputs: the uncommitted changes (`git status`, `git diff`):
  `docs/decisions/0024-open-the-top-place-with-a-transparent-drop-down-flap.md`
  (new, accepted), `docs/decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md`
  (new, accepted, second pass), `docs/decisions/README.md`,
  `docs/00-framing/README.md` (C-06, target cabinet, range), `scope.md`
  (IN-04, OUT-08, D-02, D-14, Q-03), `risks.md` (R-21), `glossary.md`,
  `docs/01-scenarios/README.md`, `features/move-safely.feature` (SC-39,
  SC-51), `features/use-the-front-and-the-trays.feature` (SC-15),
  `docs/02-design/README.md`, `docs/02-design/mechanism.md` (F5, F6, next
  steps), `CHANGELOG.md`; read against the previous report
  `docs/reviews/02-architecture-and-adr-0023.md`, ADR-0020 to ADR-0022,
  K-03, K-05, K-07, K-16 to K-19, R-13, R-25, S-27, S-60, and the other
  feature files.

## Checks run

- Every relative link and anchor of the eleven changed or new documents
  resolved by script: all pass.
- `grep -rni` for `drawer-type`, `D-02`, `front open`, `front closed`,
  `265 mm`, `276`, `280 mm` across `docs/` and `features/` (reviews and
  CHANGELOG history excluded), to find places that still assume a
  drawer-type front.
- Scenario tags counted in `features/*.feature`: 51 `@SC-` tags, no
  duplicate, 29 `@automated` and 22 `@manual`, which matches the overview
  table and its count line. SC-51 has one ID tag and one type tag.
- No Gherkin parser is installed in this environment (`gherkin` Python
  module and `npx` absent) and none was downloaded; the two changed feature
  files were checked by eye (keywords, indentation, tags): no structural
  error seen. B1 of the gherkin checklist is therefore not machine-verified.
- Coverage table, risk-check line and open points of
  `docs/01-scenarios/README.md` compared with the overview rows of SC-15,
  SC-39 and SC-51.
- Each cited ID looked up and its content compared with its use: D-14,
  Q-03, C-06, OUT-08, IN-04, IN-06, K-05, K-17, K-18, K-19, R-13, R-21,
  R-25, S-27, S-60, SC-07, SC-15, SC-39, SC-46, SC-48, SC-50, SC-51.
- ADR-0024 checked item by item (B1 to B5, M1 to M7, m1 to m4);
  `mechanism.md` against M8 and M9; the gherkin checklist (B1 to B5,
  M1 to M6, m1 to m3) applied to SC-15, SC-39 and SC-51.
- ADR-0023 re-read against findings F1 to F10 of the previous report.
- Reach figures recomputed from the working figures of `mechanism.md`
  (place pitch 165 mm) and R-25 (about 276 mm). No web check: ADR-0024 cites
  no external source (see R2-03).

## ADR-0023: follow-up of the previous findings

| Previous ID | Status | Note |
| --- | --- | --- |
| F1 | addressed | "Interlock only" added with its cons; guards stated as the second barrier; first "Good" consequence rewritten |
| F2 | partly addressed | S-27 and R-13 cited for the limit of ISO 13854; ISO 13857, ISO 14120 and ISO 14119 named in the confirmation "to identify, with edition and date" in Step 2, which the checklist accepts (M2: "says when"); they are not yet in the sources of `risks.md` (R2-11) |
| F3 | addressed | Context cites SC-07, SC-15, SC-39; confirmation cites the new SC-51 and SC-39 |
| F4 | addressed | Context states the maintainer's decision of 2026-12-26 |
| F5 | addressed | 40 N, twice K-03, marked estimate |
| F6 | addressed | Option G names D-02 and C-06; now moot since D-14 |
| F7 | addressed | K-19 and ADA §308.3.2 (S-60) cited; guards from above stated |
| F8 | addressed | F6 table has the ADR's four options, row A worded "any F5 option" |
| F9 | addressed | Latch upstream of the selector clutch; holding the transfers left to Step 2 with ADR-0021 |
| F10 | addressed, one nit left | Blank line removed; the F5 row left the open choices because F5 is decided; the new F6 "Decided" line of `mechanism.md` is not wrapped (R2-14) |

The driver "Works with any way of opening the cabinet, as F5 is not
decided" is now historical (F5 was decided by ADR-0024 the same day). It is
a true record of what was weighed and can stay.

## Checklist (ADR-0024)

| Item | Result | Note |
| --- | --- | --- |
| B1 one decision | pass, with R2-03 | Opening mode and transparency form one front concept; the material (polycarbonate) slips in as a second choice |
| B2 real options | pass, with R2-09 | Six options; mechanism options A and C (front on short runners, front on a carrier, the framing's own proposal of Q-03) are not listed |
| B3 drivers | pass | The unmet K-19 driver is a stated consequence |
| B4 sources | pass, with R2-03 | The decision rests on geometry, not on sourced facts; the PMMA claim is unsourced |
| B5 no contradiction | pass | C-06, OUT-08 and D-02 updated; the K-19 gap is declared and left to the maintainer (Q-03) |
| M1 downsides | fail | R2-01, R2-02 |
| M2 confirmation | pass, with R2-08 | SC-48 (K-18) missing |
| M3 front matter | pass | accepted, ISO date, maintainer, decision dated in the context |
| M4 index | pass | Row 0024 accepted |
| M5 context links | pass | |
| M6 no rewrite | pass | No ADR superseded; D-02 marked replaced by D-14 |
| M7 material / part | fail | R2-03 |
| M8 design traces | pass, with R2-10 | |
| M9 design figures | pass, with R2-01 | The reach figure ignores the open flap |
| m1 size | pass | |
| m2 conventions | pass | |
| m3 pros and cons | pass, with R2-09 | |
| m4 sources | fail | R2-03 |

## Checklist (gherkin, SC-15, SC-39, SC-51)

| Item | Result | Note |
| --- | --- | --- |
| B1 parses | not verified | No parser available; checked by eye |
| B2 tags and table | pass | 51 IDs, 29 automated, 22 manual |
| B3 observable Then | pass, with R2-07 | SC-51 yes/no; SC-15 "lines up" has no threshold (inherited) |
| B4 coverage | pass | IN-04 by SC-15 |
| B5 decidable | pass | |
| M1 worst cases | pass | |
| M2 safety covers every motion | pass | SC-08 and SC-39 include the opening and closing of the front, so the flap |
| M3 behaviour, not design | fail | R2-04 |
| M4 glossary | fail | R2-05 |
| M5 traces | fail | R2-06 |
| M6 risk checks | pass | R-13 lists SC-51 |
| m1 one behaviour | pass | |
| m2 names and tags | pass | |
| m3 wording | pass, with R2-05 | "front top tray" vs "tray at the front top place" |

## Findings

| ID | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- |
| R2-01 | Major (M1, M9) | ADR-0024, consequences; R-25 | The reach consequence counts only the depth behind the front face (about 276 mm vs 255 mm). It leaves out the open flap. Hinged at the bottom of the top place, the open flap stands out by about its own height, about one place pitch, 165 mm (estimate, `mechanism.md` working figures), at the height of the tray floor. For a seated user parked parallel to the cabinet (SC-49), it is one more obstruction between the user and the tray: the hand must pass over about 165 + 276 ≈ 440 mm, unless the flap itself is the shelf the tray is drawn onto. K-19 and SC-46 measure from "the outer face of the closed front", so they do not see this. The bump hazard is also given as "about elbow height". With a 100–150 mm plinth (AS-07), the open flap lies at about 650–700 mm (estimate). That is elbow height for a seated user, but hip height for a standing adult and face height for a child (AS-06). | State the projection of the open flap (about one pitch, estimate, to check in the 2D model) and say that, unless the flap is the shelf, it adds to the reach of R-25 for a seated side reach. Reword the bump hazard as "at hip height standing, elbow height seated, face height for a child". Add the open-flap projection to R-25 and to the Q-03 question, so that the maintainer's choice (flap as a shelf, or K-19 relaxed) is made with it. |
| R2-02 | Major (M1) | ADR-0024, consequences | The front is now fixed over the lower places, so the mechanism behind it cannot be reached through the front for repair (K-07), for clearing a jam (SC-10), or for taking off the guards of ADR-0023. With a drawer-type front, the opening gave that access. The ADR does not say how the fixed part comes off. | Add a consequence: the fixed part of the front comes off with standard tools for maintenance and repair (K-07, C-04), and it is not a user part, so the interlock of ADR-0023 does not cover it. Or state it as a point for Step 2. |
| R2-03 | Major (M7, m4; B1 note) | ADR-0024, decision outcome | The outcome picks a material: "polycarbonate rather than acrylic (PMMA), which breaks into sharp pieces". This is an unsourced material claim. Repairability and availability, the checklist drivers for a material, are not weighed, although the cost and scratching are noted. "Material to confirm in Step 2" makes it provisional, but it still sits inside an accepted decision. | Either take the material out of this ADR: "a transparent panel; its material is chosen in Step 2 (polycarbonate is the lead, as PMMA can break into sharp pieces)", and add it to the provisional choices of `docs/decisions/README.md`. Or keep it and cite a current source for the breakage behaviour, with availability in standard sheet thicknesses and repairability as drivers. |
| R2-04 | Major (gherkin M3) | `features/move-safely.feature`, SC-51 | The When step pushes "each transfer dog". Dogs belong to option A of F2, which is still open (`docs/02-design/README.md`, open choices), so the scenario names an undecided part. | Write "pushes the front top tray and each transfer by hand at the part that moves the tray", or "each part of the top and bottom transfers that the hand can reach". |
| R2-05 | Major (gherkin M4) | `glossary.md`; SC-15, SC-39, SC-51 | New terms used in scenarios are not in the glossary: "handle lock" (SC-39), "stays" (SC-15), "fixed front" (SC-15), "transfer dog" (SC-51; see R2-04), "guard" (ADR-0023, F6). SC-51 also says "front top tray", while K-16, K-19, SC-45 and SC-46 say "tray at the front top place". The new "Flap" row sits between "Front" and "Front opening", out of alphabetical order. | Add "Handle lock" (or "Interlock": the latch that stops the handle while the flap is open, ADR-0023), "Flap stay", "Fixed front" and "Guard". Use "the tray at the front top place" in SC-51. Move "Flap" after "Fablab". Optionally reword "Front opening" as "behind the open flap". |
| R2-06 | Major (gherkin M5) | `docs/01-scenarios/README.md`, SC-51 row and coverage table | SC-51 traces to IN-06 ("remove a tray without tools"), which it does not check, and the IN-06 coverage row (SC-08, SC-16) does not list it anyway. The capability SC-51 does protect is IN-03 (hold the tray at the front opening while it is loaded). The K-05 note ("SC-08 on the model, SC-39 on the prototype") does not say what SC-51 adds, and SC-51 checks the ADR-0023 lock rather than the 25 mm gap of K-05. | Trace SC-51 to IN-03 and R-13 (with ADR-0023 in the notes), add it to the IN-03 coverage row, and drop IN-06 from its row. Either drop K-05 or extend the K-05 note: "SC-51 checks that nothing moves while the flap is open". |
| R2-07 | Minor | `features/*.feature`: SC-07, SC-08, SC-09, SC-48, SC-49, SC-50 | Several scenarios still say "the front opens", "the front open", or "opening and closing of the front". Under D-14 the front is fixed and only the flap moves. SC-15 now says "flap", so the wording is mixed. SC-15's "lines up with the fixed front" has no threshold (inherited from "lines up with the carcass"). | Replace "front" with "top flap" (or "flap") in these steps and in the SC-48 and SC-50 titles and overview rows. In SC-08 and SC-09, write "opening and closing of the flap". Give SC-15 a yes/no wording ("the closed flap is flush with the fixed front within the tolerance set by the manual protocol"), or leave the tolerance to Step 3 in the open points. |
| R2-08 | Minor (M2) | ADR-0024, confirmation | K-18 (at most 22.2 N) is a driver, but SC-48, which measures the front force, is not in the confirmation. Opening and closing the flap with a closed fist also needs a pull and a catch that K-17 allows, and the ADR does not mention them. | Add SC-48 to the confirmation, and name the flap pull and catch as Step 2 points under K-17. |
| R2-09 | Minor (B2, m3) | ADR-0024, considered options | `mechanism.md` options A (front on short runners) and C (front on a carrier holding no tray, the framing's proposal in the old Q-03) are not listed, although Q-03 proposed C. Also, the transparency of the flap is a choice in itself, but an opaque flap is not weighed against it. | Add one line: "Front on runners, with or without the tray (mechanism A, C): the front still blocks the opening". Add "opaque flap" as an option, or as a pro/con of the chosen option ("cheaper and does not scratch, but the contents cannot be seen"). |
| R2-10 | Minor (M8) | `mechanism.md` F5 options D and E; next steps | Option D's "For" still says "drawer-type front as decided (D-02)" and option E's "Against" says "not drawer-type (D-02)", although D-02 has been replaced. Next steps item 1 still asks the maintainer to choose F5. | Add "(D-02, replaced by D-14)" to D and E, or a line under the table. Change next step 1 to "chooses the F1 and F2 options (F3 to F6 are decided; the reach of R-25 is open, Q-03)". |
| R2-11 | Minor | `risks.md` R-25, R-13 and sources; `docs/01-scenarios/README.md` open points | R-25 still lists "a tray that slides forward, a thinner front, or shallower trays", not the two options now before the maintainer (flap as a shelf, K-19 relaxed). The scenario open points say "about 265 mm against the 255 mm of K-19", but R-25 and ADR-0024 say about 276 mm. The references named in ADR-0023 (ISO 13857, 14119, 14120) are not in the sources (previous F2). | Add "the open flap as a shelf (ADR-0024), or K-19 relaxed (Q-03)" to the R-25 mitigation. Change 265 to 276 mm in the open points. Add the three ISO references to the sources as "to confirm in Step 2", with their current edition, or say in R-13 that Step 2 adds them. |
| R2-12 | Minor | `docs/00-framing/README.md`, target cabinet and range tables | The opening width row justifies 564 mm by "the top flap hinges below the opening". The hinge position does not explain the width. What does is that the flap spans the whole inner width, with no stile of the fixed front at its sides. The range row "Front" no longer gives a parameter, while the old row gave "any height". | Write "Equal to the inner width: the flap spans the whole inner width and hinges below the opening (D-14)". In the range table, give a parameter, for example "Fixed, with a flap one place high at the top place; front thickness 16–19 mm". |
| R2-13 | Nit | `scope.md` Q-03 | Q-03 mixes an answered question with an open one. Other answered questions are rewritten as "Answered on … see D-xx". The deadline changed from "Before Step 2" to "Step 2". | Acceptable as is. Alternatively, mark Q-03 "Answered on 2026-12-26: see D-14" and open a new question for the reach of R-25 (flap as a shelf, or K-19 relaxed), or move it into Q-04 with the other K-19 estimate. |
| R2-14 | Nit | `docs/02-design/README.md`; `mechanism.md` F6; `docs/00-framing/spike.md` | The "Decided" list has F6 before F5. The F6 "Decided" line of `mechanism.md` is not wrapped. `spike.md` (For Step 2) still says "the drawer-type front (Q-03) can carry only the front row". | List F5 before F6 and wrap the line. Leave `spike.md` as a historical report, or add "(now D-14)". |

## Places that still assume a drawer-type front

- Correctly kept as history: D-02 (marked replaced), the "Drawer-type front"
  glossary row (marked no longer used), R-21 (closed), ADR-0024 context,
  mechanism option D, CHANGELOG.
- To update: the feature steps of R2-07, mechanism options D and E and next
  step 1 (R2-10), the R-25 options (R2-11), the opening-width note (R2-12),
  `spike.md` (R2-14, optional).

## Verdict

**Changes required**, documentation only, with no blocking finding. The two
decisions of 2026-12-26 are recorded faithfully. The first is the guards and
the handle lock (ADR-0023, previous findings F1 to F10 addressed, F2 partly).
The second is a fixed front with a transparent drop-down flap at the top
place (ADR-0024, D-14 replacing D-02, with C-06, OUT-08, IN-04, R-21, the
cabinet tables and the glossary updated). The scenario count (51: 29
automated, 22 manual) and the tags are consistent. Before commit:

- In ADR-0024, state the open flap's projection and its effect on the
  seated reach (R2-01), how the fixed front comes off for repair (R2-02),
  and take the material out of the decision or source it (R2-03).
- In SC-51, remove the undecided "transfer dog" and fix its traces (R2-04,
  R2-06).
- Add the new terms to the glossary (R2-05).

The reach of R-25 (about 276 mm, more once the open flap is counted, against
the 255 mm of K-19) remains the maintainer's open decision. It is correctly
left open in Q-03, ADR-0024 and `mechanism.md`.
