# Review: Step 0 framing, accessibility additions (framing)

- Date: 2026-12-26
- Reviewer: subagent, skill `framing`
- Inputs: the uncommitted diff of `docs/00-framing/README.md`, `scope.md`,
  `risks.md`, `glossary.md` and `CHANGELOG.md` (vision sentence, Seated user
  row, G-09, K-16 to K-19, IN-16, AS-06 changed, AS-07, OUT-15, R-25, R-26,
  S-60 to S-63, source-group sentence, glossary entry "Seated user"); for
  consistency: K-03, K-05, C-06, D-01, D-10, Q-04, R-03, R-13, R-24,
  `concept-study.md`, `spike.md` (T-19), ADR-0020; the `framing` and
  `project-conventions` skills. Scenarios SC-45 to SC-49 and
  `features/use-the-unit-seated.feature` were not reviewed.
- Checks run: sources checked on the web on 2026-12-26. S-60, ADA 2010
  Standards (access-board.gov/ada): §305.3 (760 × 1220 mm), §305.5 (forward
  or parallel approach), §306.2 and §306.3 (toe and knee clearance),
  §308.3.1 (side reach 380–1220 mm; exception 1: obstruction 255 mm deep
  maximum), §308.3.2 (over an obstruction at most 865 mm high and 610 mm
  deep: high reach 1220 mm for a reach depth up to 255 mm, 1170 mm up to
  610 mm), §309.3, §309.4 (one hand, no tight grasping, pinching or wrist
  twist, 22.2 N), §804.5 (50 % of shelf space complies with 811), §811.3 and
  §811.4: all confirmed. S-62, Access Board guide chapter 3, operable parts:
  U-pulls and levers comply, knobs needing a full grip and turn do not, the
  closed-fist test is "a reliable test of usability, but is not required by
  the standards"; cranks are not addressed: confirmed. S-61, Merkblatt 016
  PDF: 0.30–1.20 m "bedienbarer Bereich" (given for the refrigerator), U-pulls
  recommended and knobs discouraged, "kein starrer Sockel" (removable plinth
  panel), SIA 500/2009 chapter 10 cited, additional knee-space work surface
  0.60 × 1.10 m: confirmed; the footer reads "Januar 2026", the PDF was
  created 2026-07-28. S-63, ISO 24553:2023 preview: title, 4.4 dexterity,
  4.5 avoid simultaneous operations such as pressing and rotating, minimum
  suitable force, 5.3 avoid shapes needing high dexterity: confirmed.
  Calculations redone: K-16 range (narrower of 380–1220 and 300–1200 =
  380–1200 mm, correct); height of the tray floor at the front top place
  (estimate 631–741 mm above the floor, see notes); depth of the tray floor
  at the front top place (see F1).
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M5, B6 | major | `risks.md:41` (R-25), `README.md:71` (K-19) | The depth arithmetic of R-25 does not add up and the reference plane of K-19 is not tied to the clear floor space. "A 222 mm tray behind the front and a 25 mm gap" is 247 mm, not "about 265 mm"; 265 mm needs a term that is not named. With T-19's geometry (tray outer depth (520 − 3 × 25)/2 = 222 mm, 9 mm walls) the back edge of the tray floor lies 25 + 222 − 9 = 238 mm behind the front of the 520 mm usable depth, which itself starts some 20–30 mm behind the carcass front face (560 − 520 = 40 mm for back panel and front clearance): about 260–270 mm from the carcass front face, and some 280–290 mm from the outer face of a closed drawer-type front, which is where the wheelchair's clear floor space (§305) can begin. Depending on the plane, K-19 is met (238 mm) or missed by 5 to 35 mm; R-25 cannot be rated as written. | In K-19, measure from the plane where the clear floor space begins (the outer face of the front, closed or in its open position, or the worktop edge if it projects further), and in R-25 give the chain of terms (front thickness, front clearance, D-10 gap, tray depth, wall) with the result. Keep "estimate". |
| F2  | B6 | minor | `risks.md:41` (R-25), `README.md:71` (K-19) | K-19 quotes §308.3.1 correctly (exception 1: obstruction 10 in, 255 mm, maximum), but R-25 concludes that beyond 255 mm "a seated user cannot reach its back". The ADA does not say so: §308.3.2 allows a side reach over an obstruction up to 610 mm deep (high reach 1170 mm, obstruction at most 865 mm high), and the tray floor sits at about 630–740 mm. Neither section describes reaching into a recess under a worktop, which is the actual situation. Lowered from major: K-19 is already labelled an estimate. | Present 255 mm as a conservative project choice derived from §308.3.1, note that §308.3.2 would allow more over a low obstruction but does not model a recess under the worktop, and write in R-25 "may not reach the back comfortably; to test on the mock-up". |
| F3  | B4 | minor | `README.md:55` (K-03), `README.md:70` (K-18), `risks.md:40` (R-24) | K-18 caps only the front at 22.2 N, but §309.4 applies to every operable part, including the handle (§811.4). K-03's 20 N is stricter today, but it is an estimate that Q-04 may raise, and R-24 foresees 196–392 N with uneven loads; neither K-03 nor R-24 refers to G-09. | Extend K-18 to every operable part the user moves (front, handle, tray release), keeping K-03's 20 N as the stricter handle value; add G-09 to K-03's goals; in R-24 note that the force also breaks K-18 and G-09; in Q-04 note that the handle force cannot go above 22.2 N without giving up G-09. |
| F4  | B4 | minor | `risks.md:19` (R-03) | R-03 still says that EN 1005-3's seated values do not cover "a standing or crouching user ([AS-06])"; AS-06 now includes a user seated in a wheelchair, to whom seated values do apply. | Rewrite: the seated values apply to the seated user of AS-06, but EN 1005-3 is for the general population and its seated postures are not wheelchair postures; standing and crouching users stay uncovered; the 22.2 N of §309.4 (K-18) is the relevant cap for G-09. |
| F5  | B6 | minor | `README.md:68` (K-16), `risks.md:98` (S-60) | K-16 cites §308 for both the tray and the handle. §308 gives reach ranges for elements; what makes storage and operable parts subject to them are §811.3 (storage elements within a §308 range) and §309.3 (operable parts within a §308 range). S-60 lists §804.5 and §811 but no criterion uses them; §804.5 only asks 50 % of shelf space to comply. | Cite §811.3 for the tray and §309.3 for the handle in K-16; keep §804.5 in S-60 only if a criterion or note uses it. |
| F6  | M1 | minor (lowered from major: no decision depends on the wording) | `glossary.md:48`, `README.md:29`, `scope.md:26,57` (IN-16, AS-06), `scope.md:58` (AS-07) | The glossary defines "Seated user" as a wheelchair user only, while the Users row also includes "limited hand function". "From the side" can be read as from the cabinet's side panel, impossible in a run of cabinets; the meant situation is the ADA parallel approach alongside the front (§305.5) on a 760 × 1220 mm clear floor space (§305.3). "Plinth" is used with a specific meaning (the base under the carcass, AS-07, C-06, OUT-06) and is not in the glossary. | Align the glossary with the Users row (or move "limited hand function" to a separate phrase), write "beside the front, parallel to it (parallel approach)" in the Users row, IN-16, AS-06 and the glossary, and add "Plinth" to the glossary. |
| F7  | B4 | minor | `README.md:82` (C-06), `scope.md:64` (D-01), `scope.md:58` (AS-07) | C-06 and D-01 say the target cabinet has "no plinth"; AS-07 says the carcass stands on a kitchen plinth 100–150 mm high. The intended meaning (nothing in the plinth to work around, OUT-06) is compatible, but as written the two read as a contradiction. | Reword C-06 (and the summary of D-01 where it is quoted) as "with no plinth drawer, sink trap or pipe to work around", without changing the decision. |
| F8  | B6, M2 | minor | `risks.md:99` (S-61), `scope.md:46` (OUT-15) | S-61 says "Revised 2026-07-28"; the document itself is dated "Januar 2026" (the file was created 2026-07-28). OUT-15's reason says the Swiss guidance "puts knee space at a separate lowered worktop": the Merkblatt asks for an additional knee-space work surface of 0.60 × 1.10 m and also expects the run from sink to cooktop to be made knee-accessible when the kitchen is adapted, with a removable plinth panel. A Carousel unit placed in that run would then be removed. | Give S-61 as "January 2026 edition, file of 2026-07-28". Complete OUT-15's reason with both points, and add to AS-06 or a note that the unit is meant for a cabinet outside the sink–cooktop run. |
| F9  | B3 | minor | `README.md:69` (K-17) | K-17 is observable, but "test with users on a prototype" gives no pass condition (how many users, which failure counts). The closed-fist test is not a requirement of the ADA (S-62 says so); K-17 makes it a project requirement, stricter than §309.4, without saying so. | Write the check as "closed-fist test on the prototype for the handle and the front (yes/no), plus the user test of the IN-13 protocol"; say that the closed-fist condition goes beyond §309.4. |
| F10 | M1 | minor (lowered from major: no decision depends on the wording) | `README.md:68,71` (K-16, K-19), `risks.md:41` (R-25) | "The tray at the front opening" is used where ADR-0020 and the glossary ("Place") speak of the front top place; "front opening" is defined as an area, not a position. | Write "the tray at the front top place". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | No file added; new links use existing anchors (`#goals`, `#success-criteria`, `#assumptions`, `#register`, `#sources`). |
| B2 | pass | G-09 is an outcome; IN-16 serves it; K-16 to K-19 measure it. |
| B3 | pass | K-16, K-18, K-19 have a unit, threshold and method; K-17 is a yes/no test (pass condition to sharpen, F9). |
| B4 | pass | No item in and out of scope (IN-16 vs OUT-15 are distinct); inconsistencies of wording F3, F4, F7 are minor. |
| B5 | n/a | No new open question. |
| B6 | pass | Four sources and twelve ADA sections checked; all figures match (22.2 N, 380–1220 mm, 255 mm, 0.30–1.20 m); interpretation and dating remarks F2, F5, F8. |
| B7 | n/a | No decision added. |
| M1 | fail | F6, F10 (lowered to minor). |
| M2 | pass | OUT-15 has a reason (to complete, F8); AS-06 and AS-07 say what happens if false. |
| M3 | n/a | No constraint added. |
| M4 | pass | IN-16 is needed by G-09. |
| M5 | fail | F1; R-25 and R-26 otherwise have likelihood, impact, mitigation and step. |
| M6 | pass | Seated loading and unloading, bringing a tray, opening the front are in IN-16; removing a tray seated (K-06) is not mentioned (note). |
| M7 | n/a | Concept settled by ADR-0020; no change needed (note). |
| M8 | pass | AS-07 adds the floor-to-carcass height as an estimate. |
| M9 | n/a | Not affected. |
| M10 | pass | Not affected; R-13 unchanged. |
| M11 | n/a | Not affected. |
| m1 | pass | Vision still two sentences, no tool or material; Seated user added to users. |
| m2 | pass | G-09, K-16 to K-19, IN-16, AS-07, OUT-15, R-25, R-26, S-60 to S-63 follow on sequentially; cross-file IDs are links. |
| m3 | n/a | The ADA, SIA 500 guidance and ISO 24553 were not maintainer-listed references; they are cited as sources. |
| m4 | pass | This report has a "Checks run" line. |

## Notes outside the checklist

- K-16 is met with a wide margin for the tray: with a carcass bottom
  100–150 mm above the floor, an 18 mm bottom and 4 places in 684 mm (pitch
  about 171 mm), the tray floor at the front top place is at about
  631–681 mm; in an 800 mm carcass (pitch about 191 mm) about 691–741 mm.
  K-16 binds mainly the handle position; saying so would help Step 2.
- AS-07's 100–150 mm is plausible but narrow (adjustable cabinet legs commonly
  start lower and plinths go higher); since K-16 has a margin of more than
  250 mm, widening it (for example 80–200 mm) costs nothing.
- The concept study and ADR-0020 need no change now: the concept is settled.
  ADR-0020's consequences (Step 2 checks) could name K-19 and R-25, and Q-04
  could list the 255 mm of K-19 and AS-07 among the estimates to confirm.
- IN-16 does not cover removing a tray seated (K-06, cleaning); add it or
  state it out of scope.
- The new vision line and the Users row are not wrapped or aligned like the
  rest of the file (cosmetic).
- Outside this diff: in the glossary, "Spike" sits before "Shelf", which is
  not alphabetical (pre-existing).
