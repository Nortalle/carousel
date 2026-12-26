# Review: F1 option A2, the plan view of the side strips and sources S-74 to S-77 (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted edits to `docs/02-design/mechanism.md` (F1 table row
  A2, recommendation, section "Plan view of the side strips", next steps),
  `docs/02-design/README.md`, `docs/00-framing/risks.md` (S-74 to S-77) and
  `CHANGELOG.md`; read against the log of
  `cad/assemblies/side-strip-plan-2d.scad`, the side-view log, ADR-0023,
  ADR-0025 and the companion model review
  `02-openscad-modeling-side-strip-plan-2d.md`.
- Verdict: **changes required**. The figures in the document match the
  model log. However, the A2 recommendation rests on a claim the model does
  not establish: the second lug clears the top transfer loop, and it does not
  (A-1). The document also has no list of checks that would refute A2. The
  figures will move once three things are fixed: the chain is made 08B
  throughout (A-2), the guards of ADR-0023 are counted (A-3) and the bracket
  logic is computed per option (A-4).

## Checks run

- Every figure in the new section and in the CHANGELOG compared with
  `build/review-plan/side-strip-plan-2d.echo`. All of them match the log,
  rounding aside:
  - strips 65.8 → 66 mm, 55.8 → 56 mm and 52 mm;
  - trays 382.4, 402.4 and 410 mm;
  - volumes 1.037 / 0.799 → +4 % / −20 %, 1.094 / 0.843 → +9 % / −16 % and
    1.116 / 0.860 → +12 % / −14 %;
  - loop spacing 118 mm, rise 30 mm against 21 mm, pins 10 mm, lugs 56 to
    66 mm;
  - widths lost 474 − 402.4 = 71.6 mm and 474 − 382.4 = 91.6 mm;
  - framing tray 564 − 2 × (20 + 25) = 474 mm;
  - items 100.75 and 130.75 mm (side-view INFO).
- S-74 fetched (iwis BS table, read with `pdftotext`). 06B-1: 13.5 mm,
  +3.3 mm. 08B-1: 17.0 mm, +3.9 mm. 04B-1: 3 kN. It supports what the register
  says. S-75, S-76 and S-77 were not re-fetched.
- Consistency of the F1 section with the rest of `mechanism.md` checked: the
  option A row, the side-view results paragraph and the 08B link count.
- The A2 claims checked against the side-view geometry (`kinematics.scad`)
  with a probe file in `build/review-plan/`; see P1 and P2 of the model
  review.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| A-1 | B3, M8 | Blocking | `mechanism.md` F1 recommendation; "Plan view" bullet 2 | The recommendation changes to A2 because "the second lug ... [is] enough to pass the other loop's pins". That holds for the pins only. The upper lug (95 mm above the tray bottom) is outside the 53 to 78.75 mm range of lug heights that the side view says fit both transfer loops. At the top place it lies inside the top transfer loop's envelope and crosses its end pulley and a shaft (model review P1). Two things are not shown: that A2 needs no extra layer, and that the strip is 56 mm. A2 also has no list of checks that would refute it, which M8 asks for. The list under the recommendation still tests A. | Keep A2 as the provisional recommendation, but state what would refute it: (1) each lug clears both transfer loops, their dogs and their shafts in both phases; (2) a raised top loop, if needed, fits under the top rail with its guard; (3) the strip stays below the value proposed for Q-04. Make the bullet say that the height offset clears the pins and that clearing the transfer loops is still to be checked. |
| A-2 | M9 | Major | `mechanism.md` "Plan view" text and table; CHANGELOG; README | The section sizes the columns with 06B (16.8 mm, S-74). The same document sizes the sprocket for 08B (option A row: "ISO 606 08B: 13 or 26 teeth") and counts the pitch in 08B links ("12.97 links of 08B"). With 06B the 52.5 mm sprocket would have 17.2 teeth, and 06B plates are 8.26 mm high, not the 12 mm the model uses. With 08B (20.9 mm), the rows become A 69.9 mm and 374 mm, and A2 59.9 mm and 394 mm. The CHANGELOG's "about 66 and 56 mm" and the README's "about 56 mm per side" move with them. | Use one chain throughout. Either rerun with 08B and update the table, the CHANGELOG and the README, or switch the document to 06B with a recalculated pitch and sprocket. |
| A-3 | B5, M9 | Major | `mechanism.md` "Plan view" table | The strip widths leave out the guards of ADR-0023 (fixed guards over every loop and sprocket). The side view puts the sprocket guards "in their own width layer". The doc mentions guard slots but adds no width for them. The "strip per side" therefore understates the need, by at least 4 mm per guard layer. | Add the guard layer or layers to the model and the table, or say explicitly that the figures exclude guards and by how much they would grow. |
| A-4 | M9 | Major | `mechanism.md` "Plan view" bullet 3 | "The bottom transfer sprockets sit inside the column loops ... (the top ones too, kept for symmetry)" comes from option A's geometry. The model applies that result to A2 as well. In A2 the answer depends on which lug each transfer drives: none, the bottom pair or the top pair is blocked (model review P2). The bracket layer also disappears if the dogs are about 12 mm taller (`dog_height = 37`: A 57.8 mm, A2 47.8 mm). | State the bracket result per option once the model computes it, and list the taller dogs as a way to save 8 mm, with their height cost. |
| A-5 | M9 | Minor | `mechanism.md` "Plan view" table, column 4 | The volume column compares A and A2 with 131 mm items against the framing with 101 mm items. The 30 mm returned from carriers applies to any layout that puts the drive in the strips, including the framing's. At equal item height, the honest comparison is −14 % to −20 %. | Lead with the like-for-like loss (−16 % for A2 with 08B to be recomputed). Give the "+9 %" only as the effect of also returning the carrier allowance. |
| A-6 | M9 | Minor | `mechanism.md` "Plan view" bullet 1 | "The tray loses 72 to 92 mm of width" leaves out the belts-everywhere row, which loses 64 mm. | Say "64 to 92 mm", or name the rows the range covers. |
| A-7 | M9 | Minor | `docs/02-design/README.md` table | The side-view row is now "Done", but its header still says "Not modelled yet: the vertical guides of F1-A and the width layers". It also does not model A2's second lug, which the next steps acknowledge. | Status: "Done for one lug; A2's second lug to add", and update the side-view header. |
| A-8 | m4 | Minor | `risks.md` S-74 to S-77 | S-74 matches the source. S-75 to S-77 were not re-checked in this review. S-74's 04B note and S-75's attachments note are not used by the doc. The dates (2026-12-27) are fine. | Keep them. Cite S-75 where the doc argues that no extended-pin B chain exists. Drop the unused 04B note, or use it. |
| A-9 | m2 | Minor | `CHANGELOG.md` | The new entry sits above the side-view entry it builds on. Elsewhere in the list each step follows the one before it. | Move the entry below the side-view entry, and update its figures after A-2 and A-3. |

## Checklist

| Item | Result |
| --- | --- |
| B1, B2, M1 to M7, m1, m3 | n/a (no ADR in this change; F1's ADR follows the maintainer's choice) |
| B3 | Fail (A-1) |
| B4 | Pass for S-74; S-75 to S-77 not re-checked (A-8) |
| B5 | Fail (A-3: ADR-0023 guards not counted) |
| M8 | Fail (A-1: no refutation criteria for A2) |
| M9 | Fail (A-2, A-4); the figures otherwise show their inputs, estimates are marked, the framing changes go through Q-04, and the README lists the new model |
| m2 | Partial (A-9) |
| m4 | Partial (A-8) |

## Producer's corrections (2026-12-27)

- A-1: A2 recommended as provisional, with its refutation checks; the bullet
  reworded after the model fix (lugs at 54 and 78 mm).
- A-2, A-3, A-4: figures redone with 08B columns and the guard layer; bracket
  result stated per option.
- A-5, A-6: like-for-like volume first; width loss 56 to 108 mm.
- A-7: side-view row "Done for one lug per side"; its header updated.
- A-8: S-75 cited for the chain attachments; the 04B note dropped from use.
- A-9: CHANGELOG entry moved below the side-view entry.
