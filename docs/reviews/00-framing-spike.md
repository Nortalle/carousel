# Review: framing updates from the feasibility spike (framing)

- Date: 2026-12-25
- Reviewer: subagent, skill `framing`
- Inputs: uncommitted changes (`git diff`) to `docs/00-framing/risks.md`,
  `docs/00-framing/scope.md` and `docs/00-framing/concept-study.md`, read
  against `docs/00-framing/spike.md` (sections "Plan", "Results",
  "Proposals" and "Updates to the framing") and its evidence files in
  `docs/00-framing/spike/`; unchanged `docs/00-framing/README.md` and
  `glossary.md` for consistency; `docs/decisions/README.md` and ADR-0018,
  ADR-0019 (status and links only); `.github/workflows/ci.yml` (claim in
  R-23); the `framing`, `project-conventions` and `feasibility-spike` skills
  (the latter for what a spike may close, re-rate or re-date).
- Checks run: usable volume of A2 2 × 2 redone from the reference cabinet
  (564 × 520 mm plan, 684 mm height, 0.2006 m³, 9 mm walls, two levels of
  280 mm): 10 mm gaps, trays 267 × 245 mm outer, 3 × 0.249 × 0.227 × 0.56 =
  0.0950 m³ = 47.3 %; 25 mm gaps, trays 244.5 × 222.5 mm outer,
  3 × 0.2265 × 0.2045 × 0.56 = 0.0778 m³ = 38.8 %: both match T-03 and the
  new "39–47 %". B (T-13, 10 mm gaps): 25.3 % with 3 trays 182 mm deep inside
  and 191 mm item height implies about 487 mm of inner tray width, consistent
  with 564 mm less 2 × 20 mm of chain, 2 × 10 mm of gap and 2 × 9 mm of wall.
  Every range written into the framing (A1 24–29 %, A2 39–47 %, B 20–25 %) was
  compared with `t01-t03-a1.csv`, `t02-t03-a2.csv`, `t13-paternoster.csv`;
  the facts in R-07, R-08, R-10 and R-23 with `t06-t08-rc1.txt`,
  `t11-preview.txt` and `t12-install.txt` (exit 1 / 0, black 3D view, 13
  unpinned Debian libraries: confirmed). The changes add no new web source,
  so no web check was needed. All new relative links and anchors
  (`spike.md#results`, ADR-0018, ADR-0019, `#open-questions`) resolve.
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M2, B4 | major | `scope.md:76` (Q-04) | Q-04 is re-dated as a whole to "Before Step 2", and its proposal keeps "the others until the design", which includes the 50 % usable-volume value. But that value is exactly what Q-01 now turns on: the spike's option 1 "lowers K-02 to 40 %" ([spike](../00-framing/spike.md#proposals)), and Q-01 is due at the end of the spike and blocks Step 1. As written, the K-02 threshold stays open past Step 1 while the mechanism choice depends on it. | Split Q-04: say that the usable-volume value (K-02) is settled together with Q-01 at the end of the spike (a `D-xx` that updates K-02 in `README.md` if option 1 is chosen), and re-date only the design load, handle force, closing gap, sheet count and cost to before Step 2, with the reason already given. |
| F2  | M2, B4 | minor | `scope.md:73` (Q-01); `concept-study.md:172-173` | Q-08 was given the spike's proposal, but Q-01 still proposes "keep the horizontal carousel ... fall back to drawers if the spike refutes it". The spike refuted the 50 % hypothesis (T-03, T-13) and, by its decision rule, puts a trade-off to the maintainer instead (A2 with K-02 at 40 %, or drawers). A reader of `scope.md` alone gets the old proposal. The concept study's last paragraph says the same; its hypothesis 2 does allow "the maintainer accepts a lower value", so it is less misleading. | Replace the Q-01 proposal with a pointer to the spike's proposal (options 1 and 2, models only until T-04 and T-05), keeping owner, date and "Blocks Step 1: yes"; add one sentence after the concept study's recommendation that points to the spike's proposal. |
| F3  | B4 (spike M4) | minor | `risks.md:16`, `risks.md:19`; `spike.md`, "Updates to the framing" | R-04 is rewritten and re-rated from High / Medium to Medium / Low, and R-01's likelihood from High to Medium, but the spike's list does not mention R-04 at all, and lists R-01 without its re-rating. | Add "R-04: re-rated Medium / Low, RC1 passes T-06 to T-08, pinned by checksum (ADR-0018)" and "R-01: likelihood lowered to Medium" to the list. |
| F4  | M5 | minor | `risks.md:21` (R-06); `spike.md`, "Updates to the framing" | The list says R-06 is "re-rated", but its likelihood and impact are unchanged (Medium / Low); only the text changed. The added part "gives no diagnostics" is now a measured fact (T-10), i.e. a known limitation rather than something that may happen. | Write "rewritten" instead of "re-rated" in the list (or re-rate it); keep R-06 to the stall risk, and state the missing diagnostics, with CI as their source, in constraint C-07 when ADR-0004 is decided. |
| F5  | M5, m2 | minor | `risks.md:20` (R-05) | R-05 now describes the Docker Hub tag retention, which its own mitigation removes from the toolchain, so the register no longer says what could still disappear (the GitHub release asset, or the base image pinned by digest). "ADR-0018" in the mitigation is plain text, not a link, unlike in R-04. | Restate R-05 as the residual risk (a pinned release asset or base image removed upstream), keep the Low likelihood, and link ADR-0018. |
| F6  | M5 | minor | `risks.md:25` (R-10) | T-11 failed in the producer's environment (black 3D view, also with software rendering and with 2021.01), yet the likelihood stays Medium. | Raise the likelihood to High until the maintainer's check, or say why Medium is kept. |
| F7  | M5 | minor | `risks.md:17` (R-02) | R-02 is "realised in the models": it is no longer something that may happen but a result. Keeping it open until Q-01 is answered is what the spike says and is acceptable, but the row does not say what happens to it then. | Add "closed when Q-01 is answered: either K-02 is lowered or drawers are chosen". |
| F8  | M7 | minor | `concept-study.md:140`, `concept-study.md:120` | The comparison cell "A1 24–29 % (spike)" covers only 3 trays per level; the spike's best A1 layout is 30.9 % with 2 trays per level (T-03), which the spike summary quotes ("A1 at most 30.9 %"). The usable-volume table above still shows the paper results (A1 "20–25 %, a judgement ... the spike must check", B "about 31 %" with six trays) without a mark in the cell itself. | Write "24–29 % (3 trays per level; at most 31 % with 2)" or similar; add "replaced by the spike, see below" to the A1, A2 and B result cells of the estimate table. |
| F9  | m2 | minor | `spike.md`, "Updates to the framing", first sentence | It says the updates are made in `risks.md` and `concept-study.md`; `scope.md` (Q-04, Q-08) was changed too. | Add `scope.md` to that sentence. |

## Checklist results

Items answered for the changes only; items the changes cannot affect are n/a.

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Changed files keep their link to `README.md`; no file added to the framing set. |
| B2 | n/a | No goal, success criterion or in-scope item changed. |
| B3 | n/a | No success criterion changed. |
| B4 | fail | F1 (Q-04 vs Q-01 and the spike's proposal); otherwise the numbers in the three files agree with the spike and its evidence (checks run). |
| B5 | pass | Q-01, the only question that blocks Step 1, is still assigned to the end of the spike. |
| B6 | pass | Every changed claim cites the spike report and its evidence files, which support it (spot-checked R-07, R-08, R-10, R-23, T-03, T-13 values); estimates stay labelled. |
| B7 | n/a | Provisional list untouched; ADR-0018 and ADR-0019 added as `proposed`. |
| M1 | pass | New text uses glossary terms (tray turn, cross move, column, place, closing gap, paternoster, level); "grid" and "turntable" are generic. |
| M2 | fail | F1; F2 (stale Q-01 proposal). Q-04 re-dating gives a reason; Q-08 keeps owner, date and "Blocks Step 1". |
| M3 | pass | Q-08 links the toolchain ADRs; nothing is presented as a constraint. |
| M4 | n/a | Scope items unchanged. |
| M5 | pass with remarks | Every open risk keeps likelihood, impact, mitigation, step and sources; closed risks (R-07, R-08, R-09) keep their ID, say "Closed by the spike" with the trial and evidence, as the `feasibility-spike` skill allows; R-18 handed to Step 2 as planned; new R-23 is a real risk with a recorded source. Remarks F4 to F7. |
| M6 | n/a | No capability changed. |
| M7 | pass with remark | The comparison now uses model results with their method (spike link); F8. |
| M8 | n/a | Target cabinet and fablab unchanged. |
| M9 | n/a | Unchanged. |
| M10 | n/a | Safety and hygiene risks unchanged. |
| M11 | n/a | Unchanged. |
| m1 | n/a | Vision unchanged. |
| m2 | fail | F5 (bare ADR-0018 in R-05), F9. IDs unchanged and not reused; R-23 is the next free number. |
| m3 | n/a | Unchanged. |
| m4 | pass | This report has a "Checks run" line. |

## Notes outside the checklist

- R-07 is closed on the candidates with Manifold; 2021.01 failed T-08. The
  closure holds only while ADR-0018 (or another Manifold build) is chosen; if
  the maintainer rejected ADR-0018 for the Debian package, R-07 would reopen.
- R-23 says CI already rebuilds the devcontainer image "on every change":
  `ci.yml` builds it on every push to `main` and every pull request, so a
  Debian update between pushes is caught only at the next push. Accurate
  enough; "on every push and pull request" would be exact.
- The "Spike topics" paragraph under the register still lists R-07, R-08 and
  R-09 as the risks for those topics; they are now closed, which counts as
  "explicitly settled", so no change is required.
- `CHANGELOG.md` is not updated yet; the `feasibility-spike` skill puts the
  entry in the freeze commit.
