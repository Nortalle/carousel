# Review: ADR-0026 (rewritten) and ADR-0027 (08B chain, stock parts only) (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted changes:
  `docs/decisions/0026-step-the-columns-with-two-offset-loops-per-side.md`
  (rewritten after the split), `docs/decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md`
  (new), `docs/decisions/README.md`, `docs/02-design/mechanism.md`,
  `docs/02-design/README.md`, `docs/00-framing/scope.md` (Q-09),
  `docs/00-framing/risks.md` (S-74 edited, S-78 to S-80 new), `CHANGELOG.md`;
  the earlier reports `02-architecture-and-adr-0026.md` and
  `02-openscad-modeling-chain-pitch.md` with their "Producer's corrections";
  the logs of `side-view-2d.scad` and `side-strip-plan-2d.scad` gated on this
  day (see `02-openscad-modeling-08b-transfers.md`).
  Maintainer decisions on 2026-12-26: "A2 en chaîne 08B", then "Chaîne 08B"
  for the transfer loops, and no special orders ("On ne peut pas se
  permettre de faire des commande spéciale, il faudra trouver une
  solution.").
- Verdict: **approved with corrections**. ADR-0026 is now one decision and
  sound. ADR-0027 records the right decision, but its no-special-order
  solution has one blocking flaw (R1: a rigid bracket bolted to two
  consecutive attachments locks two chain joints, so the chain cannot wrap
  the 13- and 10-tooth sprockets), one major consequence for the forks (R2)
  and an unsourced second supplier (R3). The stock parts themselves check
  out against the Mädler sheets.

## Checks run

1. Read both ADRs against the MADR template and the checklist; resolved
   every link and anchor (`#f1-column-step`, `#decisions`, `#open-questions`,
   `#register`, `#constraints`, `#sources`, `#scenarios`): all resolve;
   ADR-0027 links its own review file, which this report creates.
2. Sources, downloaded and read with `pdftotext` on 2026-12-26:
   - Mädler K43_60 (S-78): "Laschenanordnung 2 x p (Befestigungslasche an
     jedem Außenglied)", 08B-1 one-sided K2 = 105 000 21, holes d4 = 4.5 mm,
     h4 = 8.9 mm; K2 closing links "müssen separat bestellt werden"
     (105 003 21); packaging unit 5 m, special lengths only with a link count;
     "Andere Laschenanordnungen sind kurzfristig lieferbar" (other
     arrangements are an order on request). Confirms the claim.
   - Mädler K43_42 (S-79): 08B-1 connecting link 105 003 00, offset link
     105 004 00; footnote 3: offset links reduce power and breaking load by
     20 %; 08B-1 breaking load 17.8 kN. Confirms the claim (and S-74's
     17.8 kN).
   - Mädler K43_100 (S-80): 08B-1 sprockets from 8 teeth; 10 teeth 41.10 mm
     (105 110 00 / 105 210 00), 13 teeth 53.07 mm (105 113 00 / 105 213 00).
     Confirms the claim.
   - The Mädler article page `maedler.de/Article/10500021` returned HTTP 403
     to the reviewer, so the "stock" status was not seen; the sheets prove
     catalogue items, not stock levels.
   - Second supplier, web search: Bearing Boys (UK) lists "08B1 Donghua
     Attachment Chain Complete with Universal K2X1 Every 2nd Pitch 5m Box"
     (https://bearingboys.co.uk/K2X1-Attachment-Chain/08B1-Donghua-Attachment-Chain-Complete-with-Universal-K2X1-Every-2nd-Pitch-5m-Box-423376-p);
     stock not shown. Not cited by the ADR (R3).
3. Recomputed: 13 × 12.7 = 165.1 mm; 7 × 13 = 91 links; 12.7 / sin(180°/13)
   = 53.07 mm; 12.7 / sin(18°) = 41.10 mm; 20 × 12.7 = 254 mm; 3 × 20 = 60
   links; tray 684 − 50 − 3 × 165.1 = 138.7 mm; gap 26.4 mm; K-05 bound
   4p − 634 ≥ 25 ⇒ p ≥ 164.75 mm (the driver is right); 06B: 17 links
   161.9 mm (< 164.75), 18 links 171.45 mm (tray 119.65 mm, 19 mm less);
   chordal action 1 − cos(13.85°) = 2.9 %, radial jog 0.77 mm; 14.2 kN with
   an offset link against about 150 N. Strip A2 71.8 mm, A 81.8 mm, tray
   370.4 / 350.4 mm, volume 0.773 / 1.005 (log). All match.
4. Parity of the pins on a chain with an attachment every outer link
   (every 2 pitches): pins at 0, 13, 26, … links alternate even / odd, and
   the 91-link loop needs one parity break, which the offset link gives;
   transfer forks at 20 links are always the same parity. The arithmetic of
   the bracket with two holes is right; its mechanics are not (R1).
5. Length bought: 8 × 91 + 4 × 60 = 968 links = 12.3 m, three 5 m units
   of 105 000 21, cut to length in the fablab.
6. Looked for stale figures and links after the split (`grep` for 164.75,
   247, 51 mm, 52.5, "rest of Q-09", "(ADR-0026)" over `docs/02-design/`,
   both ADRs, `scope.md`).
7. Checked the earlier findings R1 to R9 (architecture) and the
   design-document parts of C3, C9 (model) against the new text.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| R1 | B3, M1 | Blocking | ADR-0027 outcome, third bullet ("brackets that span two attachments") | Two consecutive K2 attachments sit on two outer links with one inner link between them. A rigid bracket bolted to both locks the two joints of that inner link, so a 3-pitch section of chain stays straight. The pins go round the 13-tooth column sprockets (27.7° per pitch) and the forks round the 10-tooth transfer sprockets (36° per pitch): a straight 3-pitch section cannot seat on either. The bent attachment faces also turn against each other by 55° to 72° there, so the bolted bracket would be bent or the bolts torn. The no-special-order goal is right, but this solution does not run. | Fix each bracket to one attachment only, with both holes of that K2 (holes 4.5 mm, M4). For a pin over an attachment, the pin sits over that attachment. For a pin between two attachments, the bracket overhangs one pitch (12.7 mm) along the chain from one attachment. On the straight strands the pin is exactly on its 13-link spacing. On the sprocket it moves off the pitch path by about 0.5 p × sin(27.7°) ≈ 3 mm (estimate), which the side view must check. One bracket design, mounted either way round, still serves both cases. Alternatives to weigh in one line each: hollow-pin 08B chain (a bolt through any joint; check that it is a stock item with a second supplier), or a bracket with a pivot and a slot (more parts). Add to the confirmation: "the side view draws the brackets round the sprockets". |
| R2 | M1 | Major | ADR-0027 outcome (forks); ADR-0025; `parameters.scad` `fork_half` | With R1, each dog of a fork needs its own attachment, since a fork of 54 mm overall (2 × 22 mm + 10 mm) covers about 4 pitches, a third of a 10-tooth sprocket. Attachments are 25.4 mm apart, so the two dog centres must be a multiple of 25.4 mm apart: 50.8 mm instead of 44 mm today. With a 30 mm lug and 10 mm dogs, the play becomes 5.4 mm per side, so 10.8 mm of lost motion instead of 4 mm. Or the lug grows to 36.8 mm to keep 2 mm play. The ADR is silent on this. | State it as a consequence of ADR-0027: dogs one per attachment, 4 pitches apart; the lug length (or the play) follows. Ask the model to derive `fork_half` from the attachment spacing (see the model review). |
| R3 | B4, M7 | Major | ADR-0027 drivers ("with a second supplier") and outcome | The first driver asks for a second supplier, and S-78 to S-80 are all Mädler. The confirmation defers it to the bill of materials, but the outcome claims the driver is met now. A second source exists: Bearing Boys, 08B-1 K2 every 2nd pitch, 5 m box (Donghua), checked 2026-12-26, stock not shown. Also, the article page cited for "stock" (maedler.de/Article/10500021) was not reachable for the reviewer (HTTP 403). | Add a source row with a second supplier for the K2 chain and the sprockets (for example Bearing Boys or an iwis / Rexnord dealer), dated, or write in the consequences that the second supplier is still to be confirmed. Write "catalogue item" rather than "stock" unless a page shows stock. |
| R4 | M1 | Major | ADR-0027 outcome (loops) | Things that follow from the Mädler sheets and that the ADR omits: (a) the attachment chain comes in 5 m units, and a loop of a given length is either cut in the fablab (chain breaker, an outer link lost at each cut) or ordered as a "Sonderlänge", which is a special order; (b) the plain connecting link of the 60-link loops has no attachment, and K2 connecting links (105 003 21) exist; (c) the offset link and the connecting link must not fall under a bracket. | Add one line: "bought in 5 m units (3 units for 968 links) and cut in the fablab; each loop closes at a link with no bracket (offset link 105 004 00 or connecting link 105 003 00, or K2 connecting link 105 003 21 where an attachment is needed)". |
| R5 | B2 | Minor | ADR-0027 considered options | Variants within 08B that a reader may ask about are not named: hollow-pin chain (see R1), extended-pin chain (said elsewhere to be absent from European catalogues), and attachments on every link (Mädler: "andere Laschenanordnungen" on request, so a special order). The four options listed are real and complete on the chain-or-belt axis. | Add one sentence in the outcome on why K2 every outer link was chosen over these three, with the special-order reason. |
| R6 | M9 | Major | `docs/02-design/mechanism.md`, next steps item 2 | Says "The maintainer chooses the drive of the transfer loops (chain or belt, the rest of Q-09)", but ADR-0027 already decides 08B for the transfers and Q-09 is answered. Contradiction. | Replace with "The maintainer confirms the K-01 value; the framing changes (strip width, tray width, item height) go through Q-04". |
| R7 | M9 | Minor | `mechanism.md` working figures, "Tray outer depth" row | "the depth left over goes to a 51 mm gap behind the back column": with the 254 mm stroke the back gap is now 44 mm (log: "back gap 44"). | Change to 44 mm (was 51 mm with the 247 mm stroke). |
| R8 | m2 | Minor | `mechanism.md` place pitch row and F2 side-view paragraph ("13 links, 165.1 mm (ADR-0026)") | After the split, the 13-link pitch is decided by ADR-0027, not ADR-0026. | Link ADR-0027 in both places. |
| R9 | M9 | Minor | ADR-0027 consequences ("working load about 150 N per chain") | Rough figure without its inputs. It is presumably 294 N worst imbalance (mechanism.md) shared by two sides; the split between the two A2 loops of a side and the chain tension are not shown. | "about 150 N: 294 N worst imbalance / 2 sides (estimate)". |
| R10 | m2 | Minor | `risks.md` header ("S-70 to S-79 drive parts") | S-80 is now a drive-part source outside the stated range. | "S-70 to S-89 drive parts" (or similar). |
| R11 | m1 | Minor | ADR-0027 | Slightly over one page because the outcome carries the link counts and bracket details. Acceptable; R1 and R4 add lines, so keep them short. | None. |

## Earlier findings

| Earlier finding | Status |
| --- | --- |
| R1 (two decisions in one ADR) | Addressed: ADR-0026 is the mechanism (A2, A, B, C), ADR-0027 the drive element (08B, 06B, T5/AT5, GT2), both accepted with `decision-makers: maintainer` and the date in the context. |
| R2 (odd loop) | Addressed: offset link, sourced (S-79), with its 20 % strength loss; see R4 for where it goes. |
| R3 (thin margins) | Addressed: ADR-0026 states 1.6 to 2 mm, from estimates; mechanism.md names them. |
| R4 (stale figures) | Mostly addressed; R6, R7 and R8 remain. |
| R5 (unsourced parts) | Addressed for existence (S-78 to S-80 check out); "stock" and second supplier not (R3). |
| R6 (width cost of chain) | Addressed: "the 8 mm per drive layer … given up for repairability". |
| R7 (chordal action) | Addressed, figures right. |
| R8 ("superseded if") | Addressed in mechanism.md and ADR-0026's confirmation. |
| R9 (size) | Addressed by the split. |

## Checklist

| Item | ADR-0026 | ADR-0027 | Notes |
| --- | --- | --- | --- |
| B1 | pass | pass | One decision each; titles state them |
| B2 | pass | pass with finding | R5 |
| B3 | pass | fail | R1: the bracket design claimed to meet "stock parts only" and "repairable" does not run on the sprockets |
| B4 | pass | pass with finding | R3; S-74, S-78, S-79, S-80 verified on the sheets |
| B5 | pass | pass | 20 mm framing strip contradicted openly, routed through Q-04; consistent with ADR-0020, 0023, 0025 (but see R2 for ADR-0025's forks) |
| M1 | pass | fail | R1, R2, R4 |
| M2 | pass | pass with finding | Future confirmations, stated; add the bracket check of R1 |
| M3 | pass | pass | accepted, 2026-12-26, decision-makers: maintainer, date in context |
| M4 | pass | pass | Index rows added; provisional list empty |
| M5 | pass | pass | R-01, SC-01, SC-05, D-12, Q-04 / C-04, R-22, Q-09, K-05 |
| M6 | pass | n/a | ADR-0026 was never committed, so the rewrite changes no frozen decision |
| M7 | n/a | pass with finding | Drivers present; R3 |
| M8 | pass (mechanism.md) | — | F1 decided, traced to SC-01, SC-05, R-01 |
| M9 | fail (mechanism.md) | pass with finding | R6 (contradiction), R7 in mechanism.md; R9 in ADR-0027 |
| m1 | pass | pass with finding | R11 |
| m2 | pass with finding | pass | R8, R10 |

## Notes outside the checklist

- The `docs/02-design/README.md` decided list, the empty open-choices table,
  Q-09 ("Answered on 2026-12-26"), the ADR index and the CHANGELOG agree
  with each other and with the maintainer's words.
- The producer avoided the obvious special order (attachments on alternate
  inner and outer links), which the Mädler sheet confirms is an order on
  request; the fix of R1 keeps that.

## Producer's corrections (2026-12-26)

- R1: each pin bracket is bolted to one attachment; the overhanging pin and
  its ~3 mm off-path on a sprocket are stated, and the side view will check
  them (confirmation).
- R2: each dog on its own attachment, dogs 50.8 mm apart, lug 36.8 mm,
  2 mm play kept; derived in parameters.scad.
- R3: "catalogue item" instead of "stock"; second supplier stated as still
  to be confirmed (a Bad consequence).
- R4: 5 m units cut in the fablab; K2 connecting link; neither link under a
  bracket.
- R5: hollow-pin, extended-pin and every-link chains named as set aside.
- R6 to R10: next steps, back gap, ADR-0027 links, 75 N with its inputs,
  sources header range.
- Left for the maintainer: the hardware choices of R1, R2 and R4 are applied
  as proposals and shown to the maintainer.
