# Review: ADR-0026 (two offset 08B chain loops per side) and the F1 decision (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted changes:
  `docs/decisions/0026-step-the-columns-with-two-offset-loops-per-side.md`
  (new, accepted), `docs/decisions/README.md`, `docs/02-design/mechanism.md`,
  `docs/02-design/README.md`, `docs/00-framing/scope.md` (Q-09),
  `CHANGELOG.md`; read against ADR-0020, ADR-0023, ADR-0025, sources S-56 and
  S-74 to S-77 of `docs/00-framing/risks.md`, and the logs of
  `cad/assemblies/side-view-2d.scad` and `side-strip-plan-2d.scad` gated on
  this day (see the model review `02-openscad-modeling-chain-pitch.md`).
  The maintainer chose F1 option A2 with 08B chains on 2026-12-27; the drive
  of the transfer loops was not chosen and stays open.
- Verdict: **approved with corrections**. One blocking finding (R1: the ADR
  holds two decisions, so the chain-versus-belt axis misses options) and
  four major findings (R2 odd chain length, R3 thin A2 height margins,
  R4 stale figures in `mechanism.md`, R5 unsourced bought-part claims) to fix
  before the freeze.

## Checks run

1. Read ADR-0026 against the MADR template of the skill and the accepted
   ADRs it links (0020, 0023, 0025); checked every link target and anchor
   (`#f1-column-step`, `#decisions`, `#open-questions`, `#register`,
   `#constraints`, `#sources`, `#scenarios`): all resolve.
2. Checked each figure the ADR quotes against the model logs: pitch 165.1 mm
   = 13 × 12.7; 7 pins × 13 = 91 links; 13 teeth, pitch diameter
   12.7 / sin(180°/13) = 53.07 mm; lugs at 50 mm, 54 mm and +23 mm (77 mm),
   inside the range 53 to 77.7 mm; strips 55.9 mm (belt transfers) and
   63.8 mm (chain transfers); trays 402.2 and 386.4 mm; volume 0.843 and
   0.808 of the framing with 99.7 mm items (16 to 19 % less), 1.10 and 1.05
   with 129.7 mm items; tray height 138.7 mm instead of 139.75 mm (1.05 mm
   less): all match.
3. Counted the parts of the consequence "8 chain loops and 16 sprockets":
   2 columns × 2 sides × 2 loops = 8, two sprockets each = 16: correct.
4. Checked the parity of the loop: 91 links is odd (see R2).
5. Looked for stale figures in the changed documents (`grep` for 164.75,
   101, 131, 52.5, 78.75, 79 mm, 666 mm, π × D over `docs/02-design/`).
6. Checked that the decided list, the open-choices table, Q-09, the ADR
   index and the CHANGELOG agree with each other and with the maintainer's
   words ("A2 en chaîne 08B"; transfer drive not chosen).
7. Sources: read the S-74 to S-77 rows; no web access was used in this
   review, so the claims below marked "unsourced" were not checked online.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| R1 | B1, B2 | Blocking | ADR-0026 title, considered options, outcome | The ADR holds two decisions along two independent axes: the mechanism (A2 against A, B, C) and the drive element of the column loops (08B chain against belt). The skill names this pattern ("Use X, with Y"). Because the second axis is folded into one option list, it lacks the well-known alternatives: 06B chain (bent attachments exist from 06B, S-75; 17 links = 161.9 mm is below the 164.75 mm K-05 minimum, 18 links = 171.45 mm costs about 19 mm of tray height: a strong argument for 08B that the ADR does not give), 10B, and GT2 belt (named by R-22). | Split: ADR-0026 "Step the columns with two offset loops per side, the tray held at two lugs" (options A2, A, B, C), and ADR-0027 "Use 08B roller chain for the column loops" (options 08B, 06B, T5/AT5 belt, GT2 belt), which answers Q-09 for the columns and carries the 13-link pitch, the attachments and the lubrication. Both accepted, decision-makers: maintainer, 2026-12-27. |
| R2 | M1 | Major | ADR-0026 consequences; outcome ("each loop of 7 pins has 91 links") | A roller chain loop with an odd number of links needs an offset (cranked) link, which is weaker than a plain link and a separate part to stock. 91 is odd; 8 pins (104 links, 26 teeth, 105 mm sprockets) would not fit the 118 mm spacing of the A2 loops. Not stated. | Add a "Bad" consequence: each of the 8 loops needs one offset link (cite a catalogue, for example the iwis B-series table), its strength checked against the load; or state why another layout avoids it. |
| R3 | M1 | Major | ADR-0026 outcome; mechanism.md F1 | The A2 lug positions fixed in the outcome are estimates with very thin margins: lower lug 54 against a minimum of 53 (1 mm), upper lug 77 against a maximum of 77.7 (0.7 mm), rise 23 against 21 needed (2 mm). The change from 24 to 23 mm was forced by the 0.35 mm longer pitch. A 1 mm change of dog height, transfer sprocket or chain half width breaks A2. Neither the ADR nor mechanism.md says so. | Say in the outcome that 50, 54 and 23 mm are estimates from `parameters.scad`, and add a consequence: "the two lugs leave about 3.7 mm of total margin in height; the side view with two lugs and the transfer design must keep it". |
| R4 | M9 | Major | `docs/02-design/mechanism.md` lines 25, 32, 128, 163 to 172, 229, 234 | Figures not updated to the 165.1 mm pitch: item height "101 mm" with formula "`p` − 25 − 9 − 30" (now 99.7 mm, tray = 684 − 2 × 25 − 3 `p`); "Height left …" row formula `p` = (684 − 25 − top − bottom) / 4 (the pitch is now fixed by the chain); option A row "52.5 mm (7 pins)" with 2 × 495 + π × D (now 53.1 mm pitch diameter, 13 teeth, D = 12.7 / sin(180°/13)); plan-view table header "101 mm / 131 mm" (now 100 / 130; A2 08B/belt becomes +10 % instead of +9 %); side-view results "53 to 79 mm" (now 77.7) and "about 666 mm" (now 667.3). The same document already says 100 / 130 mm in line 248, so it contradicts itself. | Update each figure and formula; keep the old value as "was …" only in the pitch row. |
| R5 | B4, m4 | Major | ADR-0026 outcome and consequences | Claims the outcome rests on are unsourced: 13-tooth 08B sprockets as stock parts; K attachments placed on alternate inner and outer links ("may be a special order"); "replaced without removing the shafts" (true with a connecting link, but the connecting link is not cited). S-74 is cited for the pitch only. | Cite a sprocket catalogue (08B-1, 13 teeth) and the S-75 sheet for which link types carry K attachments, with dates; cite S-74 for the connecting link. |
| R6 | B3 | Minor | ADR-0026 decision outcome | The width driver favours belts (48 mm against 56 mm per side, 16 mm of tray width); the outcome justifies chain by repairability only, and the width gap appears only in the pros and cons. | Add to the outcome or consequences: "chain columns cost 8 mm per side against belt columns, accepted for repair link by link and for no welded cleats". |
| R7 | M1 | Minor | ADR-0026 consequences | A 13-tooth sprocket has a chordal action of about 1 − cos(180°/13) ≈ 2.9 % of its radius (0.8 mm) as each link engages; at hand speed it is harmless, but trays jog slightly near the sprockets. | Optional neutral consequence, or a note in mechanism.md. |
| R8 | — | Minor | mechanism.md line 133 to 138 | A decided option keeps "It is refuted if …": for an accepted ADR the wording should say that such a result leads to a superseding ADR. | "If the side view with two lugs shows …, ADR-0026 is superseded." |
| R9 | m1 | Minor | ADR-0026 | About one page plus; acceptable, and the split of R1 shortens it. | None beyond R1. |

## Checklist

| Item | Result | Notes |
| --- | --- | --- |
| B1 | fail | R1 |
| B2 | fail | R1 (missing options on the drive-element axis); the mechanism axis is complete (A2, A, B, C) |
| B3 | pass with finding | R6; width gap is a stated consequence (56/64 mm against 20 mm) |
| B4 | pass with finding | R5; pitch, attachments and belt figures sourced (S-74 to S-77, checked 2026-12-27) |
| B5 | pass | The framing strip of 20 mm is contradicted openly and routed through Q-04; consistent with ADR-0020, 0023, 0025 |
| M1 | pass with finding | R2, R3 |
| M2 | pass | Confirmation is future work, and the ADR says which model and mock-up; mechanism.md next step 1 names it |
| M3 | pass | accepted, 2026-12-27, decision-makers: maintainer, context states the date |
| M4 | pass | Index row added; provisional list empty |
| M5 | pass | R-01, R-22, C-04, D-12, SC-01, SC-05, ADR-0020, Q-09 |
| M6 | pass | No accepted ADR rewritten; ADR-0025 untouched |
| M7 | pass | Repairability and availability are drivers |
| M8 | pass | F1 traces to SC-01, SC-05, R-01; now decided |
| M9 | fail | R4 |
| m1 | pass with finding | R9 |
| m2 | pass | Number 0026, kebab-case file name, title states the decision |
| m3 | pass | Each option has pros and cons |
| m4 | pass with finding | R5 |

## Notes outside the checklist

- Q-09 is updated correctly: answered for the columns, open for the transfer
  loops, with the strip figure of each choice; the open-choices table of
  `docs/02-design/README.md` shows the same open choice, and the decided
  list links ADR-0026. Both agree with the maintainer's words.
- The CHANGELOG entry is accurate; if R1 is applied it should name both ADRs.
- The ADR keeps the framing figures (strip 20 mm, tray 474 mm, item height)
  as consequences to route through Q-04, which is the right path (framing
  skill).

## Producer's corrections (2026-12-27)

- R1: split. ADR-0026 now records the mechanism (two offset loops per side);
  ADR-0027 records 08B chain for the column and transfer loops (the
  maintainer chose chain for the transfers too and ruled out special
  orders), with 06B, T5/AT5 and GT2 as options.
- R2: the odd 91-link loop closes with a stock offset link (S-79), in
  ADR-0027; 8 pins ruled out in mechanism.md.
- R3: lug positions marked as estimates; margins (1.9, 1.6, 2 mm) as a
  consequence and an INFO line.
- R4: stale figures updated (item height 99.7 mm, sprocket 53.07 mm, range
  52.1 to 78.6 mm, 667 mm, stroke 254 mm, plan-view table redone with 08B in
  every layer).
- R5: sprockets, attachments and links cited (S-78 to S-80); plate height
  added to S-74.
- R6: the 8 mm accepted for repairability, stated in ADR-0027.
- R7: chordal action noted in ADR-0027.
- R8: "ADR-0026 is superseded if" in mechanism.md.
