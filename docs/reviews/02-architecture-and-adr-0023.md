# Review: ADR-0023 (guards and handle lock) and F5 option G (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: the uncommitted changes (`git status`, `git diff`):
  `docs/decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md`
  (new, accepted), `docs/decisions/README.md`, `docs/02-design/mechanism.md`
  (F5 option G, F5 note, F6 decided, next steps), `docs/02-design/README.md`,
  `CHANGELOG.md`; read against ADR-0021, ADR-0022, `docs/00-framing/README.md`
  (K-03, K-05, K-07, K-16, K-17, K-19, C-04, C-06), `docs/00-framing/scope.md`
  (D-02, D-10, OUT-08, Q-03), `docs/00-framing/risks.md` (R-13, S-26, S-27,
  S-60), `docs/00-framing/spike.md` and `docs/01-scenarios/README.md`.
- Checks run: every relative link and anchor of the five changed files
  resolved by script (all pass); each cited ID looked up (SC-08, SC-39,
  SC-47, K-03, K-05, K-07, K-16, C-04, R-13 all exist; their content compared
  with the use made of them); `grep` for `0023`, `interlock`, `worktop`,
  `D-02` across `docs/`; index row and CHANGELOG entry checked against the
  ADR title and status; the ADR checked item by item (B1 to B5, M1 to M8).
  No web check: the ADR cites no external source.
- Verdict: **changes required**, documentation only. The maintainer's
  decision (fixed guards, handle locked while the cabinet is open, opening
  still undecided) stands and is recorded faithfully; two blocking findings
  concern how the ADR justifies it (F1, F2).

## Checklist

| Item | Result | Note |
| --- | --- | --- |
| B1 one decision | pass, with F1 | Guards and lock form one guarding concept, but the options vary on two axes |
| B2 real options | fail | "Interlock only" is missing (F1) |
| B3 drivers | pass | |
| B4 sources | fail | F2 |
| B5 no contradiction | pass for the ADR; option G conflicts with D-02 and C-06 (F6) | |
| M1 downsides | pass | |
| M2 confirmation | fail | F3, F5 |
| M3 front matter | fail | F4 |
| M4 index | pass | Row 0023 accepted; F6 removed from the open choices |
| M5 context links | pass, with F3 | |
| M6 no rewrite | pass | |
| M7 material / part | n/a | |
| M8 design traces | pass, with F7, F8 | |

## Findings

| ID | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- |
| F1 | Blocking (B2) | ADR-0023, options and outcome | The options vary on two axes (guards yes/no, lock yes/no) and "interlock only" is missing. It is a real option: with the cabinet closed no hand is inside, and with it open the lock stops every motion, so the ADR's reason for guards ("keep fingers away ... when it is closed and the handle turns") does not hold. | Add "Interlock only" with its cons: one failure of the latch leaves the nips exposed; mid-step states before the latch engages; maintenance or a child with the front removed or a gap at the front. State that the guards are the backup when the lock fails (guards before interlocks in the usual order of risk reduction), and rewrite the first "Good" consequence. |
| F2 | Blocking (B4) | ADR-0023, context and "More information" | No source. The claim that 25 mm gaps do not make a sprocket nip safe is backed only by R-13 (ISO 13854 covers crushing, not drawing-in or shearing); the guard and interlock design and the "test finger" have no reference. | Cite S-27 and R-13 for the limit of ISO 13854; name the references to confirm in Step 2, with edition and date (ISO 13857 for reach distances, ISO 14120 for fixed guards removable only with a tool, ISO 14119 for interlocks, the test probe chosen). Add them to `risks.md` sources. |
| F3 | Major (M2, M5) | ADR-0023, context and confirmation | Wrong scenarios. SC-08 is an `@automated` check of closing gaps on the model, not a prototype test. SC-47 is "the handle works with a closed fist". Neither covers a hand in the cabinet or a locked handle. Loading and opening are SC-07 and SC-15. No scenario checks the lock. | Context: cite SC-07, SC-15 and SC-39. Confirmation: SC-39 on the prototype for the nips, and a new `@manual` scenario "the handle does not turn while the cabinet is open" (K-05, R-13), to add in Step 1 with the gherkin skill. Or say that it is added when F5 is decided. |
| F4 | Major (M3) | ADR-0023, context | Accepted with `decision-makers: maintainer`, but the context does not say the maintainer decided on 2026-12-26. | Add: "Decided by the maintainer on 2026-12-26: the guards over chains and sprockets are certain and the handle is locked while one reaches into the cabinet; how the cabinet opens is still open (F5)." |
| F5 | Major (M2) | ADR-0023, confirmation | "20 N of K-03 plus a margin" cannot be checked. K-03 is the largest operating force, not the force a user, or a child leaning on it, can put on a locked handle. | Give a figure, marked as an estimate (for example 2 × K-03 = 40 N at the handle radius), or link a new K or a note in R-13 that sets it. |
| F6 | Major (B5, framing) | `mechanism.md` F5 option G | Option G (fixed front, worktop lifted) goes against D-02 (drawer-type front), C-06 (fits a base cabinet behind a drawer-type front) and OUT-08. Option E cites D-02 for the same reason; G does not. | Add to "Against": "not drawer-type (D-02, C-06): choosing G needs a framing decision replacing D-02 (through Q-03)". |
| F7 | Minor | `mechanism.md` F5 option G | "Likely beyond the reach limits behind K-16 (to check)": K-16 is a height range. The limit that applies is ADA §308.3.2: side reach over an obstruction at most 865 mm high and 610 mm deep (S-60). A 900 mm worktop edge is above it, and K-19 notes the ADA covers no reach into a recess. With G, the top transfer loops lie directly under the hand. | Cite K-19 and §308.3.2 (S-60) in place of K-16, and state that with G the guards must also cover the top transfers from above. |
| F8 | Minor | `mechanism.md` F6 | The table still has 2 options, against 3 in the ADR. Row A still says "the front interlock (F5)" while the ADR works with any opening. | Add "B. Fixed guards only", and word A as "plus a handle lock while the cabinet is open (any F5 option)". |
| F9 | Minor | ADR-0023, consequences (link with ADR-0021) | It does not say where the latch acts. If it locks the handle wheel downstream of the ADR-0021 dog clutch, the motion that is not selected is held only by the ADR-0021 interlock. The transfers keep an efficient, back-drivable ratio (ADR-0022), so a pushed tray could drive them. | State that the latch holds the handle shaft upstream of the selector clutch and that the transfers cannot be back-driven while the cabinet is open, or list it as a point to design with ADR-0021. |
| F10 | Nit | `docs/02-design/README.md`; `mechanism.md` F5 | A blank line before the F6 item splits the "Decided" list in two. The new F5 recommendation line is not wrapped like the rest. The F5 row of the open choices does not say that G is being weighed. | Remove the blank line; wrap the line; add "(option G under consideration)" to the F5 row. |

The index row, the CHANGELOG entry and every link and anchor are correct.
ADR-0023 is consistent with ADR-0021's rest positions; its second "Bad"
consequence already names the interaction.
