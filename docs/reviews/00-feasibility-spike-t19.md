# Review: feasibility spike, trial T-19 (feasibility-spike)

- Date: 2026-12-26
- Reviewer: subagent, skill `feasibility-spike`
- Inputs: the uncommitted addition of T-19 (`git diff`): `docs/00-framing/spike.md`,
  `docs/00-framing/concept-study.md`, `CHANGELOG.md` and the new
  `docs/00-framing/spike/t19-counter-columns.csv`; `spike/b3.py`,
  `spike/b3_cycle.py` and `spike/b3-results.csv` at `4b95666` (`git show`),
  which `spike-mechanism-final` points to; read against
  `.claude/skills/feasibility-spike/SKILL.md`, `docs/00-framing/README.md`
  (K-01 to K-04) and `docs/00-framing/risks.md`. Only T-19 is reviewed.
- Checks run:
  - `b3_cycle.py` from `4b95666` re-run in the `spike-model` image
    (`python -I`, folder mounted on `/w`): the six rows match the evidence
    exactly (45.2 / 49.3 / 50.9 % with 10 mm gaps, 34.4 / 36.4 / 36.3 % with
    25 mm gaps, at most 2 / 3 / 4 cycles); the cycle's `assert` that the
    arrangement returns after n cycles holds for k = 3 to 5.
  - `b3.py 25` re-run with a 100 s limit: k = 2 to 4 match the evidence
    (27.4 / 25.8 / 24.3 %, 3 / 5 / 7 moves); k = 5 not reached in that time.
  - Independent check with `b3.moves` and `b3.component`: for k = 3, 4 and 5,
    top transfer only, some arrangement of k trays lets every tray reach the
    front top and no arrangement of k + 1 does; with both transfers, 2k − 2
    trays do and 2k − 1 do not (with one empty place no column move is ever
    possible). With the fixed cycle, the worst number of cycles to any front
    place (not only the front top) is 1, 2, 2 for k = 3, 4, 5.
  - Hand check of the volume formula, inner width 564 − 2 × (20 + gap) − 18,
    depth (520 − 3 gap) // 2 − 18, item height (684 − gap) / k − gap − 9, over
    564 × 520 × 684 = 200.60 dm³: k = 5, 10 mm gaps: 8 × 486 × 227 × 115.8 =
    102.2 dm³ = 50.9 %. Sensitivity: 11 mm gaps 49.8 %, 12 mm 48.8 %, 22 mm
    of chain a side 50.5 %. With the 30 mm a place for the carrier that T-14
    counted: 38.6 / 39.4 / 37.7 % (10 mm gaps) and 28.9 / 28.0 / 25.2 %
    (25 mm gaps) for k = 3 / 4 / 5.
  - Code read: `moves()` indexes each column bottom (0) to top (k − 1); the
    front-down/back-up move needs the front bottom and back top empty, the
    reverse move the front top and back bottom; each transfer swaps a tray
    into the empty one of its two places; all moves are reversible, so the
    component is the set of reachable arrangements. `cycle()` does phase 1
    (front down, back up) then phase 2 (bottom front to back, top back to
    front); run backwards, phase 2 reversed is allowed from the rest state
    (front bottom and back top empty) and then phase 1 reversed is allowed,
    so turning the crank back is valid. Each cycle rotates the ring of
    2k − 2 trays by one place, so every tray passes the front top and the
    worst count either way is k − 1.
  - The evidence file equals `spike/b3-results.csv` at `4b95666` plus its
    header line; every figure in the Summary, the T-19 table and bullets,
    the proposals and `concept-study.md` matches it. The tag
    `spike-mechanism-final` resolves to `4b95666`.

## Checklist

| Item | Result | Note |
| ---- | ------ | ---- |
| B1, B2 | n/a | Plan items; the T-19 row was written after the run, and the report says so |
| B3 | fail | "Confirmed" rests on 0 mm for the column carriers, where T-14 counted 30 mm a place, and on a 0.9 point margin (F1, F2) |
| B4 | pass | Evidence and tag exist; the fixed-cycle run and the 25 mm top-only run reproduce |
| B5 | pass | No spike branch merged; only the report, evidence and framing files change |
| M1 | fail | The 900 s limit of the free-order run is not in the script and the command is not recorded (F11) |
| M2 | fail | No 10 % sensitivity; +0.9 point margin falls to −0.2 with 11 mm gaps (F4); mechanism allowances not stated against T-14 (F1) |
| M3 | n/a | No ADR or answer to an open question changes |
| M4 | fail | `risks.md` R-02 not updated, though "Updates to the framing" lists T-19 under R-02 (F5) |
| M5 | n/a | No maintainer check pending |
| M6 | pass | Header line present; nothing generated committed |
| M7 | pass | No part ID, scenario or parameter defined |
| M8 | n/a | Freeze not reached |
| M9 | n/a | Plan item |
| m1 | pass | T-19 placed in the Summary, the trial table, the notes and the Results |
| m2 | fail | Wording (F7, F9, F10, F12, F13, F14) |
| m3 | pass | The free-order k = 5 run hit its limit and is reported as such; the fixed-cycle run covers the case |

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| -- | ---- | -------- | -------- | ------- | ------------------- |
| F1 | B3 | Blocking | `spike.md` Summary row, T-19 results, proposal 5; `concept-study.md`; `b3.py` volume | Each place gets the tray bottom and the item height only: 0 mm for whatever moves the column. T-14 (B2, also a stepwise column) counted 30 mm a place "for the lifting carrier". B3 needs at least as much, since every tray in a column is moved by it. With T-14's 30 mm, B3 gives 38.6 / 39.4 / 37.7 % with 10 mm gaps and 28.9 / 28.0 / 25.2 % with 25 mm gaps, below B2 (47.5 / 37.0 %). The docstring's "pins on lugs outside the walls (as T-16)" moves the carrier into the 20 mm side strips, but T-16 is a continuous chain; a stepping column with such lugs is not shown to fit (F2). So "Confirmed" and "the best stepwise option in volume" do not follow. The trial is also descriptive only, by the report's own note. | Verdict: "Descriptive: 50.9 % in the model (5 places, 10 mm gaps), with no room counted for the column carriers; 37.7–39.4 % with T-14's 30 mm a place; refuted with 25 mm gaps". Give both figures in the T-19 table, the proposals and `concept-study.md`; drop "the best stepwise option in volume" or limit it to "if the carriers fit in the side strips". |
| F2 | B3 | Major | `spike.md`, T-19 results, last bullet | "Places are fixed slots, so clearance holds as long as the carriers fit the gaps" hides how a column steps. A rigid column frame moving one place needs one pitch of overtravel (116–206 mm plus its shelf) above or below the k places, and 684 mm has none. A chain loop per column needs its carriers to turn round at the top and bottom places (sprocket radius in those places, or extra height) and a return strand in the same 20 mm strip without hitting the tray lugs. A walking beam (lift, shift, set down, return) needs retractable supports and a lift stroke within the gap. None of this is in the model. | Replace with: "Not modelled: how a column steps. A rigid frame needs one pitch of overtravel that the cabinet does not have; a chain loop per column needs turnarounds at the top and bottom places and a return strand in the side strip; a walking beam needs a lift stroke and retractable supports. The figures hold only if one of these fits in the gaps and the 20 mm strips (F1)." |
| F3 | B3 | Major | `spike.md`, T-19 results, Geneva bullet; proposal 5 | In forward running, the bottom transfer always moves front to back and the top transfer back to front. A carriage that pushes a tray must come back empty every cycle. That return stroke needs room under (bottom) or over (top) the trays, and a crank-slider or a cam with dwells. A Geneva drive gives one-way indexed rotation: it suits the columns and a transfer made as a chain or belt loop with dogs, not a reciprocating carriage. Neither transfer's height is modelled. (The hand-over itself is consistent: carriers open towards the middle gap receive and release in both directions.) | "One crank can drive the columns through a Geneva drive or a cam with dwells. Each transfer always runs the same way, so it is either a loop with dogs (indexed like the columns) or a carriage that returns empty during the other phase (crank-slider or cam). Each phase must be locked while the other moves. The room for either transfer above the top and below the bottom trays is not modelled." |
| F4 | M2 | Major | `spike.md`, T-19 results | No margin and no 10 % sensitivity are given. The margin is +0.9 point (5 places, 10 mm gaps). 11 mm gaps give 49.8 %, 12 mm give 48.8 %, and 22 mm of chain a side gives 50.5 %. 4 places is −0.7 point. | Add: "Margin to 50 %: +0.9 point (5 places), −0.7 (4 places); 11 mm gaps instead of 10 bring 5 places to 49.8 %, 22 mm of chain a side to 50.5 %, and 30 mm a place for the carrier (as T-14) to 37.7 %." |
| F5 | M4 | Major | `docs/00-framing/risks.md` R-02; `spike.md`, "Updates to the framing" | The report says the R-02 update is made in `risks.md` in the same commit, but `risks.md` is not in the diff. Its R-02 text stops at T-17. | Add T-19 to R-02 in `risks.md`: "stepwise counter-moving columns with two transfers reach 49–51 % with 10 mm gaps if the carriers take no room, 38–39 % with T-14's carrier allowance, 34–36 % with 25 mm gaps (T-19)". Use the same words in "Updates to the framing". |
| F6 | M2 | Minor | `spike.md`, T-19 results, balance bullet | The columns balance when both carry about the same load. That holds for K-03's case (every tray at 10 kg, k − 1 trays a column). With uneven loads, the net lift reaches (k − 1) × 10 kg = 40 kg for 5 places. "Far less lifting than T-14" is then not true. Balance also needs the two columns to be mechanically coupled. | "With every tray at the design load (K-03), the coupled columns balance; with uneven loads the net lift reaches (k − 1) × 10 kg (40 kg for 5 places), held by the phase lock; forces not modelled." |
| F7 | m2 | Minor | `spike.md`, T-19 results, cycle bullet | "Free-order moves are a little shorter (at most 3 or 4 moves to any front place, against 2–4 cycles of two phases to the front top)" compares two different targets. To the front top, free order needs 5 / 8 / 11 single moves, against 2 / 3 / 4 cycles (6 / 9 / 12 moves, a cycle being one column move and two transfers). To any front place, the cycle needs 1 / 2 / 2 cycles. | "To the front top, free order saves one move (5 / 8 / 11 moves against 2 / 3 / 4 cycles of three motions); to any front place the cycle needs at most 1 / 2 / 2 cycles." |
| F8 | B3 | Minor | `spike.md`, T-19 results, cycle bullet | The fixed cycle itself checks out. It returns the two empty places, every tray passes the front top, the worst count is k − 1, and running it backwards is valid. But a tray reaches the front top only at the end of a cycle (after phase 1 that place is empty), so the crank needs a rest detent there. | Add "the crank stops at a detent at the end of each cycle, when a tray is at the front top". |
| F9 | m2 | Minor | `spike.md`, T-19 results, 50 % bullet | "Up to 4 cycles (8 phases), which may exceed K-01's 10 s" is not a model result: 4 crank turns can take well under 10 s, depending on the crank ratio chosen for K-03 (20 N). | "Up to 4 crank turns (8 phases); whether this meets K-01 depends on the ratio chosen for K-03, to be measured on a prototype." |
| F10 | m2 | Minor | `spike.md`, T-19 results, top-transfer bullet | The explanation names only one column move (front down: front bottom and back top empty) and is not a proof. The result comes from the exhaustive search (k = 2 to 5), which this review confirmed for k = 3 to 5. | "Top transfer only: a tray reaching the front bottom can only leave it by going back up the front column, and the exhaustive search (2 to 5 places) finds that at most k trays, one column's worth, can all reach the front top." |
| F11 | M1 | Minor | `t19-counter-columns.csv`, comment of the free-order block; `spike.md` last bullet | The 900 s limit is not in `b3.py` and the command is not recorded. Move counts and tray counts do not depend on the gap, only the volume does, so the missing 25 mm free-order run loses nothing. | Write the command (for example `timeout 900 python -I b3.py 10 bottom`) in the comment, and in the report: "the move counts do not depend on the gap, so the 25 mm free-order run would give the same trays and moves." |
| F12 | m2 | Minor | `spike.md`, proposal 5 and the K-02 sentence after the list | The text does not say which K-02 option 5 needs. With 25 mm gaps (36.4 %), it is below B2 (37.0 %). | Add "option 5 meets K-02 only with 10 mm gaps kept out of reach and no carrier allowance; otherwise K-02 lowered to about 35–39 %". |
| F13 | m2 | Minor | `concept-study.md`; `spike.md` Summary line | "B3" is used in the report but not in the concept study, where B2 is defined. The Summary still says "Trials run on 2026-12-25", but T-19 ran on 2026-12-26. | In `concept-study.md`, name it: "B3, stepwise columns moving in opposite directions…", with the caveat of F1. In the Summary, write "Trials run on 2026-12-25 and 2026-12-26 (T-19)". |
| F14 | m2 | Minor | `spike.md` Summary row | "31.8–35 %" for the top transfer alone includes 2 places a column, which the T-19 table leaves out (it shows 3–5). | "use only half the places (31.8–33.9 % for 3 to 5 places a column, 35 % for 2)", or add the 2-place row to the table. |

## Verdict

Changes required. The figures match the evidence, and the evidence
reproduces. The move rules in `b3.py` match the description. The limits are
right: at most k trays with a top transfer only, 2k − 2 with both transfers.
The fixed cycle is correct and reversible, with at most k − 1 cycles.

The "Confirmed" verdict and the claim "best stepwise option in volume" do not
follow, because the volume counts no room for whatever steps the columns.
T-14 counted 30 mm a place for that; with it, B3 falls to 37.7–39.4 %, below
B2 (F1). Before committing, correct F1 to F5: carrier allowance and verdict,
how a column steps, the transfer return stroke and the Geneva claim, margin
and sensitivity, and `risks.md`. F6 to F14 are minor and wording.
