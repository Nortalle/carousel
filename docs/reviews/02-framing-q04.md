# Review: framing amendment for Q-04 (side strip, tray width, item height, K-02) and ADR-0029 (framing, architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skills `framing` (framing changes) and
  `architecture-and-adr` (ADR-0029 and the design document)
- Inputs: the uncommitted changes: new
  `docs/decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md`
  and its row in `docs/decisions/README.md`; `docs/00-framing/scope.md`
  (D-10, D-15, new D-16, Q-04), `docs/00-framing/README.md` (K-02);
  `features/store-items.feature` (SC-11); `docs/02-design/mechanism.md`;
  `CHANGELOG.md`; for checking, the uncommitted diffs of
  `cad/lib/parameters.scad`, `cad/assemblies/side-strip-plan-2d.scad` and
  `cad/assemblies/side-view-2d.scad`, and their logs; `docs/00-framing/spike.md`
  (T-19), `risks.md`, `glossary.md`; `docs/01-scenarios/README.md` and the
  feature files; `docs/02-design/README.md`; ADR-0020, ADR-0023, ADR-0025 to
  ADR-0028; `CLAUDE.md`; the `framing`, `architecture-and-adr` and
  `project-conventions` skills.
- Checks run: both models rendered in `carousel-dev` (see below); every figure
  of the ADR, D-16, K-02 and mechanism.md matched to the logs; T-19's basis
  and the new usable volume recomputed by hand; the new asserts broken on
  purpose; stale figures searched over `docs/`, `features/` and `cad/`.
  No external source is cited by the change, so no web check was needed.
- Verdict: **approved with corrections**. Every figure is right: the model
  and the hand calculation agree (24.69 % against T-19's 28.10 %, −12 %), and
  the decomposition of the loss is correct. One blocking point (F1): the ADR
  also lowers the tray front wall from 40 to 15 mm, which reverses a
  maintainer decision (D-15), but its title does not say so. Its main cost is
  not stated: the front wall then rises only 6 mm above the tray floor, and
  no risk, scenario or intermediate option covers it (F2, F3). Some documents
  still state the old figures or say Q-04 is still open (F4). The strip check
  has 0.2 mm of margin on a width built from estimates (F5). The ADR marks
  clearly that Claude decided on its own recommendation; the status
  `accepted` follows ADR-0028's precedent but not the skill's wording (F6).

## Checks run

1. Rendered, from the repository root:
   `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad --hardwarnings -o build/rq/strip.echo cad/assemblies/side-strip-plan-2d.scad`
   and the same for `cad/assemblies/side-view-2d.scad` into
   `build/rq/side.echo` (57 ECHO lines). No line starts with `ERROR` or
   `WARNING` in either log.
2. Plan-view log: A2 strip 83.8 mm, tray 346.4 mm, usable volume 0.246934;
   option A 81.8 mm, 350.4 mm, 0.249942; A2 with belts on both drives
   68 mm, 378 mm, 0.270695; A2 with belt transfers only 75.9 mm, 362.2 mm,
   0.258815. New checks: `usable volume of option A2 in the reference cabinet
   (K-02, SC-11)` 0.246934 ≥ 0.24; `option A2 fits the framing's side strip
   (ADR-0029)` 83.8 ≤ 84.
3. Side-view log: item height 125.7; SC-07 `needed` 151.7 ≤ 154.7
   (`needed = item_height + (front_wall_height − tray_wall) + hand_allowance`
   = 125.7 + (15 − 9) + 20); lugs stand on the side walls with 2.11582 mm;
   K-16 667.3 mm; K-19 255 ≤ 255; tilt 1.33° with the front 3.91 mm down
   (ADR-0028).
4. Break runs on the plan view: `-D 'k02_target=0.25'` gives
   `ERROR: Assertion '(a2_volume >= k02_target)' failed: "K-02: option A2 stores 0.246934 …"`;
   `-D 'strip_framing=80'` gives
   `ERROR: Assertion '(strip_needed("A2") <= strip_framing)' failed …`. Both
   documented in the file header.
5. Hand recomputation (reference volume 564 × 520 × 684 = 200 603 520 mm³,
   0.2006 m³, from the target-cabinet table):
   - T-19 basis: tray depth (520 − 3 × 25) / 2 = 222.5 mm; place height
     (684 − 25) / 4 = 164.75 mm; items 164.75 − 25 − 9 − 30 = 100.75 mm;
     6 × (474 − 18) × (222.5 − 18) × 100.75 = 56.37 L, **28.10 %** (36.47 %
     with no carrier room). Matches the ADR, D-10 and ADR-0020 (28.0–36.4 %).
   - New: 6 × (346.4 − 18) × (218 − 18) × 125.7 = 49.54 L, **24.69 %**.
     Matches the model.
   - Decomposition: width 328.4 / 456 = 0.720 (−28 %), depth 200 / 204.5 =
     0.978 (−2.2 %), items 125.7 / 100.75 = 1.248 (+25 %); product 0.879,
     **−12.1 %**. Matches the ADR. The "about 5 % below a 474 mm tray with
     96 mm items" claim: 328.4 × 125.7 / (456 × 95.7) = 0.946, −5.4 %:
     right, but on a different basis from the framing (F7).
   - Option "keep the 40 mm wall": largest item 154.7 − 20 − 31 = 103.7 mm,
     24.69 % × 103.7 / 125.7 = **20.4 %**. Matches.
   - Margins: K-02 changes by 0.150 points per mm of strip per side and
     by 0.196 points per mm of item height, so the 0.69-point margin is
     4.6 mm of strip or 3.5 mm of item height. Keeping 28 % by narrowing the
     gaps would need gaps of about 3 mm. Largest front wall that still meets
     K-02 with items limited by SC-07: 21.5 mm from the tray bottom (items of
     122.2 mm).
6. Consistency read: D-10 (25 mm gaps stay), K-05, D-15 (annotated), D-16,
   Q-04, K-02, SC-07 (manual, lift-out), SC-11 (24 %), SC-14 (bump, not
   motion), ADR-0026/0027/0028 (strip and chain unchanged, their old figures
   left as figures of the day). All ADR links and anchors resolve.
7. Stale-figure search (`474`, `20 mm` strip, `28 %`, `40 mm`, `30 mm`,
   `96 mm`, "Q-04 sets") over `docs/`, `features/` and `cad/`, outside the
   reviews and the spike report: results in F4.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | ADR B1, M6; framing M2 | Blocking | ADR-0029 title and context; D-16 | The ADR records two decisions: the framing figures that follow from the model (strip, tray width, item height without carrier room, K-02), and a design choice that reverses a maintainer decision: the tray front wall drops from 40 mm (D-15, maintainer 2026-12-26) to 15 mm. The title names only the first one, and the context does not say that the 40 mm was the maintainer's. A reader scanning the index, or the maintainer checking what Claude decided, would miss the reversal. | Retitle, for example "Widen the side strips to 84 mm, lower the tray front wall to 15 mm and the usable-volume target to 24 %", or split the front wall into its own ADR that ADR-0029 depends on. In both cases say in the context: "the 40 mm front wall was set by the maintainer on 2026-12-26 (D-15); this ADR reverses it on Claude's own recommendation". Say it to the maintainer when the change is shown. |
| F2 | ADR M1; framing M5, M10 | Major | ADR-0029 outcome and consequences; `docs/00-framing/risks.md`; SC-14 | The 15 mm wall is measured from the tray bottom and the floor is 9 mm thick (`tray_wall`), so the front wall stands only **6 mm above the floor**. The ADR never says this. At the top transfer the tray tilts 1.33° with the front down (ADR-0028), and the columns start and stop by hand, so round items (cans, jars on their side) and loose packs can reach the front edge. The consequence says only that "the mock-up must show that items stay in the trays". No risk covers items leaving a tray during the motion: R-14 and SC-14 cover a tray bumped or pulled at rest. | State "6 mm above the floor" in the outcome, D-16 and the consequence. Add a risk ("items roll or slide out of a tray over its low front wall during a step or the tilted top transfer"; mitigation: mock-up with round items, a removable front bar or a raised front lip as fallback; Spike/Step 2), and propose a manual scenario, or extend SC-14 to "during steps and transfers" (gherkin-scenarios skill). Cite the risk in the confirmation. |
| F3 | ADR B2, m3 | Major | ADR-0029 considered options | The front-wall options are only 40 mm or 15 mm. Every millimetre of wall above 18 mm costs a millimetre of item height, and K-02 at 24 % still holds up to a wall of about 21.5 mm (12.5 mm above the floor, items of about 122 mm; check 5). A removable or hinged front bar would keep both the volume and the retention. Without these options, the choice of the lowest possible wall looks set by the volume figure alone, and K-02 at 24 % (just under the model's 24.7 %) then locks the wall at that height. | Add an intermediate option (for example a 21 mm wall: items 122.7 mm, about 24.1 %) and a removable front bar, each with its pros and cons, or say why 6 mm above the floor holds items well enough. If a higher wall is chosen, recompute K-02. |
| F4 | ADR M9; framing B4 | Major | `docs/02-design/README.md` lines 15 and 25–27; `mechanism.md` lines 205–206 and 360–361; `risks.md` R-02 | Old figures and "Q-04 still open" remain as current: the design README "Decided" list says "low front wall of 40 mm (D-15)", and its "Open choices" says the framing figures (strip, tray width, item height, Q-04) are still open. mechanism.md F1 says the strip is "Not yet checked … as a CHECK once Q-04 sets its width" (it is now checked), and "Next steps" item 1 says the strip, tray width and item height "go through Q-04". R-02 ends "the K-02 value is settled with Q-04". Historical mentions that are fine to keep: mechanism.md line 146 ("fit in the 20 mm strip", the plan of the A checks) and line 310 ("they do not fit 20 mm"). ADR-0023, ADR-0025, ADR-0026 and ADR-0028 keep figures of the day, as decided after the ADR-0028 review (R6). | Design README: "low front wall of 15 mm ([D-16](…))"; replace the open-choices sentence with "Framing figures settled by D-16 (ADR-0029); still open: K-01". mechanism.md: "Checked: the A2 strip against the framing's 84 mm (plan view, ADR-0029)"; next step 1: "The maintainer confirms the K-01 value." R-02: add "(24 % since [D-16](scope.md#decisions))". |
| F5 | ADR M1 | Major | ADR-0029 outcome and consequences; `parameters.scad` `strip_framing = 84` | The 83.8 mm strip is a sum of estimates: shaft plate, width clearance, pin bearing, bracket, top-lug-rail and runner-layer widths (plan-view header). The ADR check fails if the strip grows by more than 0.2 mm, while K-02 tolerates 4.6 mm per side (check 5). Part design will move these layers, and each change will then need a framing change. The consequence "a wider strip … would break K-02" does not give these figures. | Say in the consequences that the strip comes from estimated layers, that K-02 allows up to about 88 mm per side (4.6 mm more) and that the 84 mm check has 0.2 mm of margin. Choose one of two rules and record it: the framing figure is "about 84 mm" and the check uses the K-02 limit; or any growth reopens ADR-0029. |
| F6 | ADR M3; framing M2 | Major | ADR-0029 front matter; Q-04 owner | The ADR is `accepted` with `decision-makers: Claude on its own recommendation (the maintainer delegated …)`, and the context says so in its first line: the marking is clear. But the architecture-and-adr skill says a new ADR is `proposed` until the maintainer validates it, and it has no rule for delegated decisions; ADR-0028 set the precedent. Q-04's owner is "Maintainer", and lowering a success criterion (K-02) is more than a design choice. | Either set `status: proposed` until the maintainer confirms, or add a delegation rule to the skill (status `accepted`, `decision-makers: Claude on its own recommendation`, the date of the delegation, and an explicit line to the maintainer). In both cases, ask the maintainer to confirm D-16 when the change is shown, since it answers part of a question that the maintainer owns. |
| F7 | ADR M9; framing B4 | Major | `mechanism.md` plan-view bullet ("win most of it back (−5 %)"); ADR-0029 last paragraph of the outcome | mechanism.md still says the items of 126 mm "win most of it back (−5 %)", while the ADR and K-02 now say 12 % below the framing. The −5 % compares with a 474 mm tray, 218 mm deep, with 96 mm items: a state that was never the framing (T-19 had 222.5 mm trays and 100.75 mm items). A reader can take −5 % as the loss against the framing. | In mechanism.md: "… win part of it back: 24.7 % against the framing's 28.1 % (T-19), −12 %". In the ADR, say that the −5 % of ADR-0028 and earlier runs is on that intermediate basis. |
| F8 | framing M1 | Major | `docs/00-framing/glossary.md`; K-02, D-16, ADR-0029 ("drive strip", "side strip") | "Side strip" is now a framing term (K-02, D-16) with a set width, but it is not in the glossary. The ADR also calls it "drive strip" (T-19's word): two names for one concept. | Add "Side strip: the band of width between the carcass side and the 25 mm gap beside the trays, which holds the drive, the transfer supports and the guard ([D-16](scope.md#decisions))". Use "side strip" in the ADR context. |
| F9 | ADR B2, m3 | Minor | ADR-0029 options "Toothed belts" and "narrowing the gaps" | The belt option is set aside partly because "it is still under 28 %", but the chosen option is further under (24.7 % against 27.1 %). The real reason is the ADR-0027 reversal, which the ADR also gives. The gap option is given no figure: keeping 28 % would need gaps of about 3 mm. Status quo (keep K-02 at 28 % and record it as unmet, SC-11 failing) is not listed. The mixed variant (belt transfers only, 75.9 mm, 25.9 %) is not named. | Drop "still under 28 %" as a con, or compare with the chosen 24.7 %. Add "gaps of about 3 mm" to the gap option. Add a status-quo line and set it aside in one sentence (K-02 must be a target that the model can pass). Name the mixed variant in the belt option. |
| F10 | ADR m2 | Minor | ADR-0029 consequences ("0.7 % over K-02"); outcome ("4 mm per place") | "0.7 %" is 0.7 percentage points (2.9 % relative). The 4 mm is taken once from the tray height, so every tray loses 4 mm; "per place" reads as 4 × 4 mm. | "0.7 point over K-02"; "each tray gives up 4 mm to the tilt". |
| F11 | conventions (CHANGELOG) | Minor | `CHANGELOG.md` | The entry is under "Added", but lowering K-02, widening the strip and lowering the front wall change existing figures. | Put the K-02, strip, item and front-wall changes under "Changed"; keep ADR-0029, D-16 and the two new checks under "Added". |
| F12 | ADR m1 | Minor | ADR-0029 | 116 lines, more than about one page; the last outcome paragraph and the "Neutral" consequence repeat figures given elsewhere. | Shorten once F1 to F3 are in. |

## Checklist: framing

| Item | Result | Notes |
| --- | --- | --- |
| B1 | n/a | No framing file added or removed |
| B2 | pass | K-02 still serves G-02; no goal or scope item changes |
| B3 | pass | K-02 measurable (24 %, "Calculation on the model"), now a CHECK in the plan view |
| B4 | pass with finding | The five framing files agree with each other (K-02, D-10, D-15, D-16, Q-04); R-02's wording, F4; outside the framing, F4 and F7 |
| B5 | pass | Q-04 "Blocks Step 1: No" |
| B6 | n/a | No new claim about tools, materials or standards; figures come from the models and are marked estimates |
| B7 | pass | Provisional list empty |
| M1 | fail | F8 |
| M2 | pass with finding | D-16 gives what, date and ADR; Q-04 rewritten with the rest of its values; owner, F6; front-wall reversal, F1 |
| M3 | pass | D-16 links ADR-0029 |
| M4 | pass | No scope item added |
| M5 | fail | F2: a new hazard with no risk |
| M6 | n/a | No capability changed |
| M7 | n/a | Concept study untouched |
| M8 | n/a | Target cabinet untouched; the reference volume 0.2006 m³ recomputed |
| M9 | n/a | Unchanged |
| M10 | pass with finding | Tray falling (R-14) and pinching (R-13, 25 mm kept) unchanged; items leaving a tray in motion, F2 |
| M11 | n/a | Unchanged |
| m1 | n/a | Vision untouched |
| m2 | pass | D-16 follows D-15; cross-file IDs are links |
| m3 | n/a | Unchanged |
| m4 | pass | "Checks run" present |

## Checklist: architecture-and-adr

| Item | ADR-0029 | Notes |
| --- | --- | --- |
| B1 | fail | F1: front-wall reversal not in the title |
| B2 | pass with finding | Four options, the chosen one among them; intermediate and removable front walls missing (F3); status quo and mixed drive (F9) |
| B3 | pass | The outcome follows the drivers (D-10, ADR-0027, SC-07, K-02 checked); the gaps (thin margins, retention) are stated as consequences, though incompletely (F2, F5) |
| B4 | pass | The outcome depends on model results only; every figure matches the logs and the hand calculation (checks 2 to 5) |
| B5 | pass | Consistent with D-10, K-05, ADR-0026/0027/0028; D-15 is changed openly through D-16 (F1 for the marking) |
| M1 | fail | Honest downsides present, but the 6 mm above the floor (F2) and the strip margin on estimates (F5) are missing |
| M2 | pass | Both model checks exist and pass today, SC-11 quotes 24 %, SC-07 is checked in the side view; the mock-up part is future and stated |
| M3 | pass with finding | ISO date; delegated decision marked clearly in front matter, context and D-16; `accepted` against the skill's wording, F6 |
| M4 | pass | Index row with status; provisional list empty |
| M5 | pass | Context links T-19, D-10, D-15, K-02, K-05, SC-07, SC-11, Q-04, ADR-0025 to 0028 |
| M6 | pass with finding | D-10 and D-15 annotated, not rewritten (as D-02 "replaced by D-14"); accepted ADRs keep their figures of the day; F1 |
| M7 | n/a | Not a material or bought-part decision; repairability enters through ADR-0027 |
| M8 | pass (mechanism.md) | Working figures trace to D-16, ADR-0027/0028, K-04, SC-05 |
| M9 | fail (design docs) | F4, F7; the working-figure rows themselves are right and show inputs |
| m1 | pass with finding | F12 |
| m2 | pass with finding | 0029 is the next free number; file name matches the title; F10 |
| m3 | pass with finding | Each option has pros and cons; F9 |
| m4 | n/a | No external claim |

## Notes outside the checklist

- The model diffs (`parameters.scad`, `side-strip-plan-2d.scad`,
  `side-view-2d.scad`) were not part of the deliverable but carry the figures.
  They are coherent: `carrier_allowance = 0`, `front_wall_height = 15`,
  `strip_framing = 84`, `k02_target = 0.24`, and `usable_ratio` follows the
  glossary's definition of usable volume (trays' inner volume up to the item
  height). The tray width in the model uses the needed strip (83.8 mm, so
  346.4 mm), while the framing quotes 84 mm and 346 mm; that is consistent
  with "about". An openscad-modeling review of these diffs is still due.
- SC-11 is `@automated` ("CI check"), but CI does not run the models yet
  (`ci.yml` only checks the OpenSCAD version). The ADR says "on every render",
  which is true. The CI job belongs to Step 3 and Step 4.
- Q-04's moment is still "Before Step 2", while the project is in Step 2
  (this was already so before the change).
- Three untracked core dumps of about 1 GB each (`core.23771`, `core.23801`,
  `core.23825`) sit at the repository root. Delete them, or ignore
  `core.*`, before committing.
- On the delegation: the ADR states plainly, at its top and in D-16, that
  Claude decided on its own recommendation and that the maintainer may
  challenge it. Apart from F3 and F9, the options are fair: the rejected ones
  are real choices with model figures, not straw men.

## Producer's corrections

The maintainer let Claude decide on its own recommendations. The maintainer is told about every point marked as a choice.

| Finding | Action |
| --- | --- |
| F1 | ADR-0029 is renamed "Widen the side strips to 84 mm, lower the tray front wall to 15 mm and the usable-volume target to 24 %" (new file name, links updated). Its first lines and its context state that it reverses the 40 mm front wall of D-15, a maintainer decision. D-16 says so too. |
| F2 | New risk R-29: items slide or tip out of a moving tray over the 15 mm wall, worse during the tilt of a top transfer. New manual scenario SC-52, "Items stay in a moving tray", in `store-items.feature`, with its row in the scenarios table and coverage of IN-01. The scenario count is now 52 (29 automated, 23 manual). |
| F3 | Two options are added: a front wall of 18 to 21.5 mm, and a removable front bar. An 18 mm wall keeps the full item height but leaves no margin for SC-07; at 21.5 mm the items drop to about 122 mm. The 15 mm wall is kept (choice). Both are recorded as the fallback if the mock-up fails SC-52. |
| F4 | `docs/02-design/README.md` (15 mm wall, D-16 figures, what remains open), mechanism.md (the strip is checked in the plan view; next steps) and R-02 now cite D-16. |
| F5 | ADR-0029, D-16 and mechanism.md say the 83.8 mm strip is a sum of estimated layers. They add a rule: part design may widen the strip up to 88 mm per side, where K-02 still holds; beyond that, the strip needs a new decision. The K-02 check uses the tray of the wider of the needed and the framing strip. |
| F6 | `accepted` is kept, because the maintainer delegated the design choices. The `architecture-and-adr` skill now covers this case in its producer guide and in checklist item M3: `decision-makers: Claude on its own recommendation`, the delegation date, any maintainer decision it reverses, and the maintainer is told. |
| F7 | The "−5 %" is replaced in mechanism.md and ADR-0028 by the figures against the framing: 24.7 % against 28.1 %, about 12 % less. |
| F8 | "Side strip" is added to the glossary. The ADR uses "side strip" and gives "drive strip" only as T-19's name for it. The usable-volume entry now says "reference cabinet's inner volume". |
| F9 | The belt option is now dismissed only because it reverses ADR-0027. A status-quo option is added ("Keep the framing figures"). The gap option keeps only the D-10 reason. |
| F10 | The text now says "0.7 point" and "each tray gives up 4 mm". |
| F11 | The Q-04 and stiffness entries are under "Changed" in the CHANGELOG. |
| F12 | The ADR is cut from 116 to 87 lines. |
