# Review: ADR-0020, its index entry and the Q-01 answer in the scope (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted `docs/decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md`,
  its row in `docs/decisions/README.md` and the changes to
  `docs/00-framing/scope.md` (D-08, Q-01) (`git diff`, `git status`); read
  against `docs/00-framing/spike.md` (summary, plan decision rules, T-01 to
  T-03, T-13 to T-19, proposals, updates to the framing),
  `docs/00-framing/spike/t19-counter-columns.csv`,
  `docs/00-framing/README.md` (goals, K-xx, C-xx, target cabinet),
  `scope.md`, `risks.md`, `concept-study.md`, `glossary.md` and ADRs
  0001 to 0019 (index). The T-19 section of the spike report is under a
  separate review and is not reviewed here; its figures are used as given.
- Checks run: every figure of the ADR compared with the spike report and
  `t19-counter-columns.csv` (45.2 / 49.3 / 50.9 % with 10 mm gaps, 34.4 /
  36.4 / 36.3 % with 25 mm gaps, at most 2 / 3 / 4 cycles = k − 1, A2 38.8–47.3 %,
  B2 37.0–47.5 %, T-17 23.5–32.5 %, drawers about 76 %): all match;
  `git ls-remote origin` and `git ls-tree 4b95666 spike/`: the tag
  `spike-mechanism-final` points to `4b95666`, which holds `b3.py`,
  `b3_cycle.py` and `b3-results.csv`, as the CSV header says; the
  K-01 step budget recomputed from the spike plan (5 steps at 2 s);
  the column load in phase 1 derived from the T-19 rule that the front
  bottom and back top places are empty when the columns move; framing
  documents searched for text that still treats Q-01 as open (`grep` for
  Q-01, Q-02, R-02, "carousel"). No web source checked: the ADR cites no
  external source (see F9).
- Verdict: changes required. The maintainer's choice stands; the record
  overstates the volume advantage and leaves out known costs, and five
  framing items must change in the same commit now that Q-01 is answered.

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B3 | blocking | 0020:30, 0020:36 | The outcome says B3 reaches "45–51 % usable volume with 10 mm gaps (34–36 % with 25 mm gaps), the highest of the modelled mechanisms". That holds only with 10 mm gaps and 4 or 5 places a column. With 3 places, 45.2 % is below A2 (47.3 %) and B2 (47.5 %). With 25 mm gaps, B3 (34.4–36.4 %) is below A2 2 × 2 (38.8 %) and B2 (37.0 %). So the main driver depends on 10 mm gaps, which K-05 allows only out of a finger's reach (R-13), and the ADR does not state this gap. | Write "the highest of the modelled mechanisms with 10 mm gaps and 4 or 5 places a column (49.3–50.9 %); with 3 places or with 25 mm gaps it is 1–4 points below A2 and B2". Add a consequence: "Bad, because the volume lead needs 10 mm closing gaps kept out of a finger's reach (K-05, R-13): guards or covers to design in Step 2; with 25 mm gaps B3 is the lowest of the three stepwise options". |
| F2  | M1 | major | 0020:39 | K-01's budget in the spike is 5 steps at 2 s (plan, T-02 and T-14 criteria). One cycle is two phases. 3 places: 2 cycles = 4 phases, within budget. 4 places: 3 cycles = 6 phases. 5 places: 4 cycles = 8 phases. Both exceed it by the spike's own rule, unless a crank turn takes less than 2 s a phase. The ADR names only the 5-place case. | Write "which exceeds the 5-step budget of K-01 (2 s a step) with 4 and 5 places a column (6 and 8 phases) unless a phase takes under 1.7 s or 1.25 s; to be measured on the mock-up". |
| F3  | M1 | major | 0020:40 | The "Neutral" weight-balance line hides a real cost. When the columns move, the front bottom and back top places are empty (T-19), so each column holds k − 1 trays. With every tray at the design load (K-03's test case) they balance exactly. With uneven household loads, the worst case is k − 1 loaded trays against k − 1 empty ones: 2 × 98 N to 4 × 98 N (about 196–392 N) for 3 to 5 places. That is up to about 3 times the single-tray lift of B2 (118 N, T-14). It also needs a lock so a tray at the front does not drift (IN-03). | Make it "Bad, because the columns balance only for equal loads: in the worst case (k − 1) × 10 kg is unbalanced, about 196–392 N, which needs a reduction or a brake to meet K-03 and IN-03". Also note that K-03's test case, every tray loaded, is the balanced best case for B3 (see F12). |
| F4  | M1 | major | 0020:30-40 | The volume rises with the number of places only because the trays get lower: 206 mm of items with 3 places, 150 mm with 4, 116 mm with 5 (98 mm with 25 mm gaps). With 116 mm, most pots and bottles do not fit (AS-03). This cost of the 50 % case is not stated. | Add "Bad, because 49–51 % needs 4 or 5 places a column, with 150 or 116 mm of item height a tray: tall pots and bottles fit only with 3 places (206 mm, 45 %)". |
| F5  | M2 / B3 | major | 0020:44 | The spike's decision rule says that if Q-01 is answered with T-04 and T-05 pending, "the answer then says which arguments rest on models only, and the mechanism ADR records the mock-up as a condition". The ADR does neither. Also, T-04 and T-05 are a mock-up of one A2 level, so "adapted to this mechanism" means a new mock-up, not a check that already exists. The rest of the confirmation (Step 1 scenarios, Step 2 CI clearances) does not exist yet. The ADR says when, which is acceptable. | Add to the outcome: "Volume, cycle count and clearance rest on models only; jamming, carriage room and handle force are untested". In the confirmation, write "a new mock-up of one column pair and both transfers (replacing T-04 and T-05) checks jamming and the handle force by hand; it is a condition of this decision, and a failure reopens Q-01". |
| F6  | B2 | major (lowered from blocking: the missing options are dominated by the stated drivers and would not change the outcome) | 0020:20-26 | (a) The variant the maintainer explicitly chose against is missing: B3 with a top transfer only (T-19: 31.8–35 %, only one column's worth of trays reachable). (b) The pull-out (concept D, about 65 %) is missing, although Q-01 names it. (c) The continuous carousel (A1, 24–31 %) and the inverted-U track (T-18) are missing; one line saying they are ruled out is enough. | Add "B3 with a top transfer only" with its pros and cons. Add "Pull-out with baskets (D)": good, about 65 %, bought runners; bad, about 500 mm clearance in front, low fabrication interest. Add one line: "A1 and the inverted-U track (T-18) were not kept: at most 31 % and 21.7 % with front access". |
| F7  | M1 / B3 | minor | 0020:18, 0020:30 | The drivers leave out what separates B3 from the others against it: fabrication difficulty, part count, repairability and cost (G-04, G-05, K-07, K-12), and safety (K-05). Only one pros-and-cons line ("the most moving parts") shows them. For a maintainer decision, the drivers should still record what was weighed. | Add a driver "Fabrication effort, part count and repairability (G-04, G-05, G-08)" and link K-05 in the volume driver. The outcome can say that B3 loses on part count and the maintainer accepts it. |
| F8  | B1 | minor | 0020:30, 0020:37 | It is unclear whether the drive is decided here. The outcome uses "one crank can drive it as a fixed two-phase cycle" as a reason, and a consequence lists Geneva drives, cams or partial gears. T-19 also models free-order moves, which are shorter. If the fixed cycle is part of the decision, the title hides a second decision. If it is not, the outcome should say so. | Write "The drive (fixed single-crank cycle or free-order moves, and Geneva drive, cam or partial gears) is not decided here; Step 2 records it in its own ADR, with Q-09". |
| F9  | B4 / m4 | minor | 0020:37, 0020:75 | That one crank can sequence both phases with Geneva drives, cams or gears with partial teeth, each phase locked while the other moves, is a claim the outcome uses. It is neither modelled in T-19 nor sourced. The internal evidence is cited and checks out (tag `spike-mechanism-final` = `4b95666`). | Cite the spike commit (`4b95666`, `b3_cycle.py`). Mark the drive claim as not modelled (F5), or cite a mechanism reference for indexing drives. |
| F10 | M3 | minor | 0020:11, 0020:30 | Front matter is correct (`accepted`, `2026-12-26`, `decision-makers: maintainer`). The date of the maintainer's decision is in the outcome, but the skill asks for it in the context. | Add to the context: "The maintainer chose this mechanism on 2026-12-26." |
| F11 | B5 / framing | major | scope.md Q-04, README K-02 | D-08 and the ADR defer "the number of places a column, the closing gap and the K-02 value" to Q-04 "before Step 2". Q-04 still says "settle the usable-volume target (K-02) with Q-01 at the end of the spike", with "K-02: end of the spike" as its deadline, and it does not mention the number of places. The two now disagree. K-02 still reads "at least 50 % (estimate)". | Rewrite Q-04: "Proposal: settle K-02 with the number of places a column (3, 4 or 5: 45.2 / 49.3 / 50.9 % with 10 mm gaps) and the closing gap (K-05) before Step 2 (ADR-0020); keep the other values until the design". Change the answer-by date to "Before Step 2". Optionally add to K-02: "B3 reaches 45–51 % with 10 mm gaps (ADR-0020)". |
| F12 | framing | major | risks.md R-02, R-01, R-21 | R-02 says it is "closed when Q-01 is answered". Q-01 is now answered, but R-02 is unchanged and does not mention T-19. The spike's "Updates to the framing" claims R-02 says "T-19 reaches 49–51 %", but `risks.md` has no change, and the 3-place case is 45.2 %. R-01 lists the collision models for A1, A2, B and B2, not B3, and still says "fall back to drawers (Q-01)". R-21 still speaks of a carousel. K-03's test case (every tray loaded) does not cover B3's worst case (F3). | R-02: "closed on 2026-12-26: B3 reaches 45–51 % with 10 mm gaps, 34–36 % with 25 mm gaps (T-19); the K-02 value is settled with Q-04 (ADR-0020)". R-01: add "B3: fixed places, clearance holds if the carriers and transfer carriages fit the gaps (T-19, not modelled)" and make the mock-up the B3 one. R-21: "with the chosen paternoster (ADR-0020)". Add to R-03, or as a new risk, the uneven-load imbalance of F3, and propose in Q-04 a K-03 test case with uneven loads. |
| F13 | framing | major | scope.md Q-02 | Q-02's proposal is "keep 'Carousel' if Q-01 keeps the carousel, otherwise rename before Step 1". Q-01 chose a paternoster, so the condition is met and Q-02 now needs the maintainer before Step 1. The spike says "'Carousel' still fits option 1", but option 5 was chosen. | Update Q-02: "Q-01 chose a paternoster (D-08): rename before Step 1, or keep 'Carousel' by the maintainer's decision". Raise it with the maintainer. |
| F14 | framing | major | concept-study.md Recommendation and Comparison | The recommendation still says "Open question Q-01 stays open and blocks Step 1". The comparison's B column says "37–48 % stepwise", without B3's 45–51 %. | Replace with "Q-01 was answered on 2026-12-26 (D-08, ADR-0020): the stepwise paternoster with counter-moving columns and top and bottom transfers". Write "37–51 % stepwise (B2, B3)" in the table. |
| F15 | framing | minor | scope.md IN-01; spike.md Summary and Proposals | IN-01 still says "mechanism chosen by Q-01". The spike summary's Q-01 bullet ("nothing modelled reaches 50 %", "the two best … A2 and B2") is out of date with T-19 (50.9 % with 5 places). The Proposals give no K-02 value for option 5. These are outside the T-19 section. | IN-01: "(mechanism: D-08, ADR-0020)". Spike summary and proposals: add "answered on 2026-12-26: option 5 (ADR-0020)" and correct the "nothing reaches 50 %" sentence. |
| F16 | framing | minor | glossary.md | The ADR, D-08 and the Step 1 scenarios will use "column", "place", "transfer", "cycle" and "phase" with a B3 meaning. The glossary defines "Column" and "Place" for a carousel only, has no "Transfer", "Cycle" or "Phase", and defines "Paternoster" as a loop, which B3 is not. | Generalise "Column" and "Place" to both mechanisms. Add "Transfer" (the carriage that moves a tray between the columns at the top or the bottom), "Cycle" and "Phase". Widen "Paternoster" to stepwise columns, or add "Counter-moving columns (B3)". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | One mechanism decision. The title states it. F8 asks to say that the drive is not decided here. |
| B2 | fail | F6. The outcome names the first listed option. |
| B3 | fail | F1 (volume lead holds only with 10 mm gaps and 4–5 places); F5, F7. |
| B4 | pass, with a note | Every figure matches the spike and the CSV; the evidence is at `4b95666`. F9: the drive claim is not modelled. |
| B5 | pass for the ADR, fail for the framing | No contradiction with C-01 to C-11 or ADRs 0001 to 0019 (C-11 hand drive, OUT-02 no electronics: met). Q-04 contradicts D-08 (F11). |
| M1 | fail | F2, F3, F4. Carriage room and stepwise motion are stated. |
| M2 | fail | F5. Future checks are dated by step, which is acceptable. The mock-up condition is missing. |
| M3 | pass, with a note | F10. |
| M4 | pass | Row 0020 is in the index with status `accepted` and the title matches. The provisional list is "None". |
| M5 | pass | Links Q-01, K-01 to K-03, C-04, D-07 and the spike. K-05 and R-13 should be linked (F1). |
| M6 | n/a | Nothing superseded. |
| M7 | n/a | A mechanism, not a material or a bought part. |
| m1 | pass | About one page. |
| m2 | pass | Number, kebab-case file name and title match; D-08 follows the D-07 pattern; Q-01 is marked answered as Q-10 was. |
| m3 | pass | Each listed option has its pros and cons. |
| m4 | fail | F9. Links are relative and resolve. |

## Notes outside the checklist

- D-08 calls the mechanism a "stepwise paternoster", while the ADR title
  says "counter-moving columns". Pick one name for later documents and put
  it in the glossary (F16).
- Once Q-01 is answered, check whether anything else marked "Blocks Step
  1: Yes" stays open. Q-01 was the only one; Q-02 (F13) is "No" but asks
  for a rename before Step 1.
- `CHANGELOG.md` mentions T-19 but not ADR-0020 or the answer to Q-01. Add
  both in the commit that freezes the decision.
