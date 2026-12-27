# Review: ADR-0034 (tray roll budget and hang test), the top transfer stiffness study, and the acceptance of ADR-0031 (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes:
  new `docs/decisions/0034-budget-the-tray-roll-and-confirm-it-with-a-hang-test.md`;
  new `docs/02-design/top-transfer-stiffness.md`; ADR-0031 set to `accepted`;
  the notes added to ADR-0028 and ADR-0033; `docs/02-design/mechanism.md`,
  `parts.md`, `tray-support.md`; `docs/00-framing/risks.md` (R-31, R-32,
  R-36, S-90); `docs/decisions/README.md`; `CHANGELOG.md`. Checked for
  consistency: D-19 in `docs/00-framing/scope.md` and the K-08 row of
  `docs/00-framing/README.md` (commit 5f1732e). For checking: the diffs of
  `cad/lib/parameters.scad`, `cad/assemblies/side-view-2d.scad`,
  `cad/parts/lug.scad` and `cad/parts/top-lug-rail.scad`;
  `docs/02-design/README.md`; `docs/01-scenarios/README.md`; the earlier
  reports `02-architecture-and-adr-0031-0033.md` and
  `02-openscad-modeling-parts-slice-1-r2.md`; `CLAUDE.md`; the
  `architecture-and-adr` and `project-conventions` skills.
- Verdict: **changes required**. The figures are right: every number that
  the ADR and the study quote matches the models, and the breaking run
  fails as stated. The physics of the roll is set out clearly, and the
  hang test is the right kind of answer to an estimate this rough. What
  needs changing:
  - **Blocking:** the ADR holds three decisions under one title. The
    tipping decision for places 1 and 2 is independent of the roll (F1).
  - **The design value is not presented honestly enough** (F2).
    1.0e6 N·mm/rad lies above every estimate, and the estimates leave out
    the joints. The central estimate is below the 0.74e6 floor. On the
    study's own figures, the bare tray is more likely to fail the test
    than to pass it.
  - **The reserve, S5, is costed low** (F3). Its back angle is left out
    of its volume. Even the 1.3 % quoted puts K-02 under 24 % once
    deducted, which is the reason given for rejecting R3.
  - **The 0.74e6 floor is conservative** (F7). Once the front lug's rise
    is measured and credited, re-tuning could reach about 0.6e6, below
    the central estimate.
  - **Other majors:**
    - options are missing: joint design and S3 (F4);
    - the hang test and its ladder are not yet measurable as written (F5);
    - the test comes late, in Step 4 (F6);
    - the confirmation of P0 tests a case already known not to tip, and
      P0 is not reconciled with tray-support.md (F8);
    - every margin of the side view is now at its limit (F10);
    - the design README is stale (F9).

## Checks run

1. Rendered with `build/probe/gate.sh` (OpenSCAD `--hardwarnings` in
   `carousel-dev`): `side-view-2d.scad` (31 checks), `lug.scad` (8),
   `top-lug-rail.scad` (4), `side-strip-plan-2d.scad` (9). No `ERROR` or
   `WARNING`. Logs in `build/probe/last-<name>.echo`.
2. Figures of the ADR and the study against the logs. All of these match:
   - **Side view:**
     - runner margin 0.3173 mm (roll 0.5757);
     - lip margin 0.2639 mm (tab rise 0.1587);
     - front drop 5.2452 of 5.25 mm, tilted gap 25.677 mm;
     - lug low 3.919 (top) and 2.527 (bottom) of 4 mm;
     - back lug flat 2.514 of 2.5 mm; tilt 1.606°;
     - roll at the top transfer: front 0.4834 mm down, front lug's end
       0.2240 mm up;
     - hang-test predictions: 0.2150, 0.3199 and 0.0882 mm, root moment
       4995 N·mm;
     - tipping: 40.1 mm and 3.555 kg/l;
     - item height 123.45 mm.
   - **Lug:** wall-strip estimates 1.215e6 and 0.804e6, floor 0.727e6;
     back lug root moment 1934 N·mm.
   - **Top lug rail:** flat bar 0.1063 of 0.11 mm; rail 153.3 N/mm² and
     0.076 mm.
   - **Plan view:** K-02 24.22 %.
3. HEAD for comparison (the model at commit 5f1732e, rendered from a
   `git archive` in a scratch folder): item height 124.6 mm; front drop
   4.055 mm; lug low 3.433 and 1.927 mm; tray-to-tray gap 30.5 mm; rail
   393.1 N, lip 265.6 N, back lug 196.6 N; tipping moment 7.44 N·m.
   ADR-0034's "was" values match.
4. Breaking and probe runs of `side-view-2d.scad`:
   - `-D tray_roll_stiffness=0.8e6` fails on the runner margin
     (0.173 mm), as the header says.
   - `0.74e6` with `hold_down_gap=1.243`, `runner_rail_drop=2.0` and
     `tilt_allowance=5.6` passes, with a lip margin of 0.2512. So the
     0.74e6 floor of S2 and its cost (about 0.35 mm of item height) hold.
   - `0.70e6` with `hold_down_gap=1.26`, `runner_rail_drop=2.1` and
     `tilt_allowance=5.8` fails on the lead-in: 4.033 mm against 4. The
     overshoot is 0.033 mm, less than the front lug's uncrept rise at that
     stiffness (about 0.09 mm), which the model does not count (F7).
5. Hand checks:
   - **Study §2.** Softest case: 4995/1.215e6 + 5385/0.727e6 =
     11.5 mrad, so 0.43e6. Stiffest: the wall ×2.5 and the floor halved
     give 0.93e6. Both as stated.
   - **Tipping density.** 10 kg × (56 − x) > 3 kg × 53 mm gives
     x < 40.1 mm. For a full-width, full-height block d mm deep against
     the 9 mm wall, the density needed is least at d = 47 mm,
     159 / (0.0405 l/mm × 47 × 23.5): 3.555 kg/l. A uniform block over
     the whole width and item height is the worst case for a given
     density, so the threshold is a true lower bound for uniform loads.
   - **Top transfer with creep from a back-loaded rest.** By the model's
     formulas the front drop is 21.54 t1 + 63.18 t0. Taking the creep from
     a rest with the load at the back gives 0.33 mm, against 0.48 mm for
     the case the model uses. The model's case is the worst.
   - **S5's volume:**
     - side angles 2 × 130 × 400 mm³ = 1.28 % of 328 × 200 × 123.45 mm³;
     - the back angle along 288 mm adds 1.42 %, if it sits inside the
       tray (F3).
   - **Lug steel at the groove.** The cantilever ratio
     a²(3L − a)/(2L³) at a = 41.35 and L = 84.4 is 0.30, so about
     0.03 mm of the 0.097 mm at the pin, 14 % of the 0.215 mm signal (F5).
6. Links: every relative link in the changed Markdown files resolves,
   except two in ADR-0034. This report's link resolves once the report is
   saved. `02-openscad-modeling-top-transfer-stiffness.md` does not exist
   yet (F14).
7. Sources: S-90 is cited from memory. A web search (2026-12-27) found no
   open page giving the kdef table. It found the University of Galway /
   Swedish Wood guide *Design of timber structures, Volume 2* (rules and
   formulas according to Eurocode 5), which reproduces EC5's tables:
   https://www.universityofgalway.ie/media/timberengineeringresearchgroup/Design-of-timber-structures_Volume2_Rules-and-formulas-according-to-Eurocode-5.pdf.
   It also found EN 12369-2:2025, whose clause 7 adds plywood properties
   for use with EN 1995-1-1:
   https://standards.iteh.ai/catalog/standards/cen/cb05b7d6-5d7d-446c-8587-7c35af7226c9/en-12369-2-2025.
   The reviewer did not open either page (F11).
8. Framing consistency:
   - D-19 and the K-08 row agree with each other, with ADR-0031's
     consequence and with ADR-0034's drivers.
   - S5's "no new screw size or tool" holds under D-19: M4 and 4 mm wood
     screws are already in slice 1, and the making tools are not counted.
   - K-05 reads "at least 25 mm wide or cannot be reached by a finger".
     R-32's "K-05 applies where a hand reaches" is therefore a fair
     reading.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B1; m1 | blocking | ADR-0034 title, "Considered options", "Decision outcome" | The record makes three decisions: R (how the roll is carried and confirmed), F (the standoff's share of the support sag) and P (no tipping restraint at places 1 and 2). The title states only the first. F is part of the same side-view budget, since it moves the tilt allowance and the lead-in, so it can stay if the title says so. P is independent. It answers R-32 and tray-support.md §2, not the roll. It has its own options, risk, fallback and confirmation, and it could be challenged or superseded alone. Folding it in also makes the record about 1,800 words, against the one-page norm. | Move P0, P1 and P2 to their own ADR, for example "Leave places 1 and 2 without a tipping restraint", linked both ways. Retitle ADR-0034 to name the standoff share, for example "Budget the tray's roll and the standoffs' sag in the side strips' plays, and confirm the roll with a hang test", or move F into the study and keep only its parameter in the ADR. |
| F2 | B3, M1 | major | ADR-0034 "Decision outcome" ("the value at which the side strips keep a margin"), Bad consequence ("at the stiff end of their range"); study §2 and §3; R-36 likelihood; `parameters.scad:409` comment | The design value of 1.0e6 is not an estimate. It is the stiffness the plays were sized for, and it lies **above** the whole estimated range (0.43e6 to 0.94e6). That range is itself an upper bound, because the screwed joints are left out, and the study's own hinge case gives about 0.1e6. The central estimate, about 0.7e6, is below the 0.74e6 floor of re-tuning. On the study's figures, then, the bare tray will more likely end in S5 than pass. The ADR does say "R1 may well end in S5". But "at the stiff end of their range" understates the gap, and R-36 rates the likelihood Medium. The comment in `parameters.scad` says "the study's estimates span 0.7e6 to 1.2e6", which contradicts the study and makes 1.0e6 look central. Every automated check of the side view passes only at this target, so the confirmation "counts the roll" proves consistency with the target, not with the tray. | State plainly in the ADR and the study that 1.0e6 is a design target, above every estimate, chosen because it is what the plays can take. Say that the estimates point to S2 at best and more likely S5. Rate R-36's likelihood High. Correct the `parameters.scad` comment to 0.43e6 to 0.94e6, joints not included. In the confirmation, say that the automated checks hold at the target, and that only the hang test ties them to the real tray. |
| F3 | B3, M1 | major | ADR-0034 "R1 rather than R2" ("R3 and R4 cost K-02 more than its margin"), Bad consequence on S5's 1.3 %; study §4 S5 row | (a) S5's volume cost leaves out its third angle. Two side angles of 20 × 20 mm over about 130 mm are 1.28 % of the tray's usable volume (328 × 200 × 123.45 mm). The back angle along about 288 mm adds about 1.4 %, if it sits on the inner face. That is about 2.7 %, close to the 3.1 % for which S1 (R3) was rejected. S1's figure does include its back member, so the two are compared unevenly. (b) Even at 1.3 %, S5 puts K-02 at 24.22 × 0.987 ≈ 23.9 % once deducted, and 23.8 % with the lugs' short legs. That is the very reason given for rejecting R3 ("K-02 under its target once deducted"). tray-support.md §1 states the rule that a part the items stand inside takes its footprint off. (c) If the back angle sits on top of the back wall instead, it stands in the 25 mm gap (K-05, the tilted gap of 25.68 mm). Since S5 is the likely outcome (F2), the ADR's real downside is that K-02 is probably met only if S5's corners are not counted. | Say where the back angle sits. Give S5's volume with all three angles. State K-02 with S5 deducted. Either decide that top-corner stiffeners do not count against K-02 (a framing reading for the maintainer, like D-19) or record that S5 takes K-02 under 24 %. Restate R2 against R3 on the same counting. |
| F4 | B2 | major | ADR-0034 "Considered options" (roll); study §4 | Two known alternatives are missing. (a) **S3, a couple into the floor** (the short leg extended down and bolted through the floor). tray-support.md §3 listed it, and ADR-0031's old consequence named it ("a couple through the tray floor"). It is dropped without a word. (b) **The floor-to-wall joint itself.** The joint is the one compliance the study could not estimate, and it may dominate (hinge case about 0.1e6). Yet no option acts on it. Options include a housing (dado) or rebate routed on the CNC router so that the floor is captured in the wall, more or closer screws, or screws placed to give a couple. None needs glue (K-09), a new tool or volume. The hang test's tray is "screwed as the tray slice will specify", so the joint is still open. A cross-tie under the floor between the two sides is also plausible, but it costs item height in the 25 mm gap. One line is enough. | Add the joint design as an option, or better as the first rung of the ladder before S5, so that the tray slice designs the joint for stiffness and the hang test measures that design. Give S3 a line and a reason (for example: it relieves the wall but loads the floor, which is the largest term). |
| F5 | M2, B3 | major | Study §7 (rig, reading, decision ladder); ADR-0034 "The hang test" | The test is sound in principle but not yet measurable as written. (a) **The creep criterion is ambiguous.** The lowest rung reads "or creep above that" without saying what "that" is. The case "at least 1.0e6 but the 7-day ratio over 1.4" is not covered. The model applies (1 + kdef) to the instant value, so the natural criterion is an effective held stiffness: k_inst divided by the measured 7-day ratio, extrapolated to kdef. (b) **Step 6 has no predicted values and no pass criterion.** Give the instant top-transfer values at 1.0e6 (front drop from the roll, front lug's rise) and what decides. (c) **The lug's own steel bends.** About 0.03 mm at the groove (cantilever ratio 0.30 of the 0.097 mm at the pin) is 14 % of the 0.215 mm signal. The two-gauge turn also includes the lug's slope. "Adds a little" is too vague at thresholds 26 % apart: the reading should subtract computed values. (d) **Resolution.** A 0.005 rad turn over a 30 mm base is 0.15 mm, so 0.01 mm gauges give about ±13 %. (e) **The stiffness is taken against the model's 4995 N·mm,** not the weighed load at its measured centroid. (f) **Drift over 7 days.** Temperature and humidity change plywood and the rig; they are not recorded. (g) **Only one tray of six is measured,** with no check on the others. | Write the ladder on one measured quantity, k_eff = k_inst / (1 + creep extrapolated from the 7-day reading), with explicit bounds, and cover every combination. Give predicted values and a criterion for step 6. Subtract the lug's computed bending at each gauge. Use 0.001 mm indicators or a longer base. Compute the root moment from the weighed load and its measured centroid. Log temperature and relative humidity, with a reference gauge on the rig. Add a one-load, one-reading check of each tray at assembly. |
| F6 | B3, M5 | major | ADR-0034 "The hang test … first test of Step 4"; R-36 "Step 4, first build"; parts.md open points | The side strips, the lip, the standoffs and the shaft plate will be designed in Step 2 slices, and the Step 3 strategy written, on a value that the estimates say is probably not met (F2). The ladder then re-tunes or adds S5 in Step 4. The risk register handles similar unknowns on the Step 2 mock-up (R-30, R-31, R-34, R-35). The test needs one plywood tray, four lugs and a frame of bars, all from slice 1's parts. | Run the hang test in Step 2, as a mock-up test of the tray slice, before the side-strip slices fix the plays. Or keep it in Step 4 and state as a consequence which Step 2 and Step 3 work is redone if S2 or S5 applies. Align R-36's "when". |
| F7 | B3 | major | Study §3 "The limit"; ADR-0034 Good consequence ("below 0.74e6 the tray needs a stiffener, not more plays"); `side-view-2d.scad` (the front lug's rise not counted) | The floor of 0.74e6 rests on a deliberate simplification. The front lug's end rises at the top transfer (0.224 mm at 1.0e6, crept), and the model does not count this "so the check also holds for a stiffer tray". After the hang test the stiffness is known, and step 6 measures the front lug's end directly. So the rise can be credited when the plays are re-tuned. Reviewer's estimate: the lip play must cover the crept tab rise, 1.027 + 0.159/k′ mm, with k′ = k/1e6. The lead-in, crediting only the **uncrept** rise (62.5/k mm), gives 1.893 (g + 0.15) + 1.363 − 0.0625/k′ ≤ 4. Together these hold down to about k′ = 0.58. The probe run agrees: at 0.70e6 the lead-in fails by 0.033 mm, against an uncrept rise of about 0.09 mm. Re-tuning (S2) could therefore reach about 0.6e6, below the central estimate. That changes the likely outcome from S5 to S2, at about 0.6 mm more item height (to be checked against K-02). | Check the claim in the model, for example with a switch that credits the uncrept front-lug rise in `front_lug_low`. If it holds, state the floor as "0.74e6 without credit, about 0.6e6 with the measured rise", and move the S2 rung down accordingly. Otherwise give the reason the rise cannot be credited, such as the scatter between trays. |
| F8 | B3, M2, M1 | major | ADR-0034 P0 and its confirmation; study §6; tray-support.md §2 ("a loading rule (T3) is not a safeguard"); R-32 | (a) **tray-support.md §2 asked for one of two answers:** show that a tipped tray stays clear until a restrained place, or extend a restraint over the columns. It also said that a loading rule is not a safeguard. P0 is a third answer: accept the risk, on a density argument plus a user instruction. The density argument is sound, and is the real reason: the reviewer re-derived 3.555 kg/l, and it is a lower bound for uniform loads. But the ADR and the study do not say that they set aside the study's own two options and its T3 remark, or why. (b) **The confirmation proves nothing about P0.** A row of tins is centred at 46.5 mm, beyond the 40.1 mm threshold, so the study already shows it cannot tip the tray. (c) **What happens when a user cranks a jammed column** through the 1:15 worm is not stated. R-32 keeps impact High, but neither the ADR nor R-32 says what fails first, or the time to free a column against K-07. | (a) State that P0 departs from tray-support.md's two options, and that the density argument carries it, not the instruction. (b) Replace the confirmation with a measurement of the threshold on the hang rig or the mock-up: a known mass moved towards the wall until the back lugs lift, compared with 40.1 mm and the 1.291 share. Tip a tray once at a middle place on the mock-up to see the jam and time the recovery. (c) Add to R-32 the effect of cranking into a jam and the recovery time against K-07. |
| F9 | M9 | major | `docs/02-design/README.md` (not in the diff) | The design index still lists ADR-0031 as "proposed until the stiffness study". It says "tipping and the lug root are open, for the study of the top transfer's stiffness", has no row for `top-transfer-stiffness.md`, and quotes items of about 126 mm. | Add the study's row. Mark tipping and the lug root as decided by ADR-0034 (and the P ADR of F1). Set ADR-0031 to accepted. Update the item height to 123.45 mm, or cite the model. |
| F10 | M1, B3 | major | Side view and parts logs; ADR-0034 F2 option; study §5; R-31 | After this change every budget of the top transfer is at its limit: front drop 5.245 of 5.25 mm, lead-in 3.919 of 4, back lug flat 2.514 of 2.5, flat bar 0.106 of 0.11, rail stress 153 of 157 N/mm², rail sag 0.076 of 0.08, lip margin 0.264 against 0.25 (0.014 left, R-31). The standoff's new 0.11 mm share is used up by the bar's own bending. Its fixing (two M4 × 8 screws into the shaft plate) and the plate's give are left 0.004 mm. A screwed cantilever root of that length usually gives more than its bar bends. Any unmodelled give in the next slices therefore fails a check. The ADR states only "the lead-in is now nearly full". | State in the consequences that the side view has no reserve left, and list the gives still unbudgeted: the flat bar's root and the shaft plate, the lip hangers inside the 0.15 mm tab give, the tray-to-tray scatter. Either keep an explicit reserve, for example by sizing the plays at the floor rather than at the target, or require each next slice to budget its fixings inside the existing shares, with the standoff's root named. |
| F11 | B4 (pass with finding) | minor | risks.md S-90 ("cited from Claude's knowledge, not opened"); study §1 | **Acceptable for now, because the hang test measures the creep, but not good enough to freeze.** The value matches the reviewer's own knowledge of EN 1995-1-1:2004, table 3.2: plywood to EN 636 in service class 1, kdef 0.8. The reviewer could not verify it, since no open page found shows the kdef table. Points to settle: (a) the edition: EN 1995-1-1:2004 with A1:2008 and A2:2014, and whether the second-generation EN 1995-1-1 changes the table; (b) the service class: a base cabinet beside a dishwasher or sink may be argued as class 2, where EN 636-2 plywood has kdef 1.0 (EN 636-1 is not allowed there); (c) the board type the BOM must ask for (EN 636-2 birch); (d) creep of the screwed joints: EN 1995-1-1 §2.3.2.2 applies kdef to connections too, so one factor for the whole roll is consistent, but say so. | Open a secondary source that reproduces the table and cite its page and date, for example the University of Galway / Swedish Wood guide found in this review, or EN 12369-2:2025 clause 7 via a library. Or read the standard in a library and record the edition. State the service class and why it holds, and specify EN 636-2 in the BOM. Keep "not opened" until one of these is done. |
| F12 | M9, m2 | minor | Study §1 ("in-column gap is 30.5 mm"), §5 ("196.6 N per back lug"); mechanism.md ("gaps … grow to 30.4 mm", "30.4 mm between stacked trays at rest", "393 N on the rails, 266 N on the lip", "about 6.9 N·m per side") | Stale figures. The model now gives a tray-to-tray gap of 31.65 mm (the tray is 1.15 mm lower), a back lug load of 195.98 N, a rail load of 391.97 N, a lip load of 264.44 N and a tipping moment of 7.40 N·m. The 6.9 N·m was already stale before this change: 7.44 at HEAD. | Update these figures, or cite the model log instead of copying the numbers. |
| F13 | M6 | minor | ADR-0033 "Runner drop" bullet | The change to ADR-0033 is written into its decision bullet ("ADR-0034 later set it at 1.8 mm …"). ADR-0028 gets a dated note, as the project has done before. ADR-0033 should get the same, so that an accepted decision's text is not rewritten in place. | Revert the bullet and add a dated "Note (2026-12-27)" under ADR-0033's decision outcome, as in ADR-0028. |
| F14 | m1 (conventions), M2 | minor | ADR-0034 "More information" | The link to `../reviews/02-openscad-modeling-top-transfer-stiffness.md` does not resolve. The model changes behind this ADR (`parameters.scad`, `side-view-2d.scad`, `lug.scad`, `top-lug-rail.scad`) have no `openscad-modeling` review yet. | Run that review before freezing, or drop the link until it exists. |
| F15 | M5 (conventions) | minor | CHANGELOG.md | One very long "Added" bullet carries the acceptance of ADR-0031 and the changed parameters of ADR-0028 and ADR-0033, which are changes, not additions. | Keep the study and ADR-0034 under "Added". Put ADR-0031's acceptance and the new plays under "Changed", in short bullets. |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | fail | ADR-0034 holds the roll, the standoff share and the tipping at places 1 and 2 (F1). ADR-0031 (now accepted) is unchanged in scope. |
| B2 | pass with finding | Roll: R1 to R4 are real options, no straw man. Joint design and S3 are missing (F4). Standoff: F1 groups three real variants. Tipping: P0, P1 and P2 are real. |
| B3 | pass with findings | The drivers are cited and the figures hold. Not stated or not consistent: the target is above every estimate (F2), S5 against K-02 (F3), the conservative floor (F7), P0 against tray-support.md (F8), no reserve left (F10). |
| B4 | pass with finding | The outcome rests on the models, checked here, and on kdef. S-90 is from memory, flagged as such; the value is probably right (F11). |
| B5 | pass with finding | No contradiction with D-19, K-05, K-08 or K-09. K-02 is met only if S5 is not fitted or not counted (F3). |
| M1 | pass with findings | Honest about the item height, the bottom tipping angle, R-32's residual risk and the likely S5. Missing: K-02 with S5 (F3), no reserve (F10), the rework if the test fails late (F6). |
| M2 | pass with finding | The automated confirmations are true today (checked) and the breaking run fails. The manual confirmations are weak: the hang ladder (F5) and the P0 test (F8). |
| M3 | pass | ADR-0034: `accepted`, ISO date, `decision-makers: Claude on its own recommendation`, the delegation and the ADRs it changes named in the first lines; it reverses no maintainer decision (ADR-0028's maintainer choice was the fixed supports, not the play values). ADR-0031: `accepted`, its status note says why now. |
| M4 | pass | 0031 accepted and 0034 added in the index; the provisional list is unchanged. |
| M5 | pass with finding | Links K-02, K-08 with D-19, K-09, R-31, R-32, R-36, S-90, ADR-0028, ADR-0031 and ADR-0033. The context does not link K-05 or SC-14 for the tipping part (to move with F1). |
| M6 | pass with finding | ADR-0028 annotated with a dated note. ADR-0033 edited in its decision text (F13). Nothing superseded. |
| M7 | n/a | Not a material or bought-part ADR. S5 reuses H-03 stock. |
| M8 | pass | No function reopened; mechanism.md points to ADR-0034. |
| M9 | fail | The design README is not updated (F9). The study's rough figures show their inputs, apart from the S5 volume (F3) and the 0.74e6 floor, which is derived in prose only (F7). Stale figures (F12). No P-xx or H-xx invented: S5 stays an option without an ID. |
| m1 | fail | About 1,800 words (F1). |
| m2 | pass | 0034 is the next number; R-36 and S-90 are the next IDs; the S-83 to S-89 range header is corrected. |
| m3 | pass | Each option has pros and cons. |
| m4 | pass with finding | One link does not resolve yet (F14). |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | The study in `docs/02-design/`, the ADR in `docs/decisions/` |
| B3 | pass | Nothing generated in `git status` |
| B4a | n/a | No scenario changed |
| B4b | pass | P-01 to P-05, H-03 and SC-10 cited where used |
| B5 | pass | The decision has its ADR |
| B6 | pass | Nothing sensitive |
| M1 | pass | File names in kebab-case; ADR numbering |
| M2 | n/a | Not committed yet |
| M3 | pass | mm, N, N·mm, N·mm/rad, degrees, kg; snake_case parameters |
| M4 | n/a | No skill changed |
| M5 | pass with finding | Entry under Unreleased; split it into Added and Changed (F15) |
| M6 | pass | No out-of-scope feature |
| M7 | n/a | No third-party material |
| M8 | pass | No ID reused |
| M9 | n/a | No bought item added |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | No branches |
| m1 | pass with finding | One link does not resolve yet (F14) |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass | No trailing whitespace found in the new files |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **What the study does well.** Treating the whole tray, not the wall,
  checking the rest case with creep, and showing where the roll lands in
  each margin are a real improvement on tray-support.md §3. Replacing the
  corner test by a whole-tray hang test is right. The tipping density
  argument is neat and robust.
- **ADR-0031's acceptance** follows: what the study leaves open is the
  tray, not the lug. The lug and its fixing are unchanged under every rung
  of the ladder, S5 included. No objection.
- **S5's making work.** Three angles per tray means 18 more sawn and
  drilled steel parts. D-19 does not count the tools, but it is work for
  C-03 and Q-05, worth a line in the consequences.
- **For the maintainer:** the roll will most likely need either looser
  plays or a steel top frame. Whether the frame's corners count against
  K-02 (F3) may become your call.

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | Split: ADR-0034 keeps the roll (now "Fit the trays with a steel top frame and confirm their roll with a hang test", about 1100 words against 1800, the figures left to the study), and tipping at places 1 and 2 moves to the new ADR-0035. The standoff's larger share stays in ADR-0034 as a named paragraph of the decision outcome: it is a re-split of ADR-0028's tilt budget from the same study, a parameter rather than an architecture choice. |
| F2 | Accepted, and stronger than stated: the model review (S2) showed that the contents add to the roll, so the bare box is about 0.33e6 to 0.39e6. ADR-0034 no longer carries a value above the estimates: every tray gets the steel top frame, estimated at about 2.6e6, and the design value is 0.7e6, a quarter of it. R-36 is rewritten for the framed tray. The parameters comment is corrected. |
| F3 | The frame is no longer an angle in the corners (3.4 % of the volume with the back run, which would fail K-02). It is a flat bar 20 × 4 mm laid on the walls' top edges, the walls cut 4 mm lower; it takes 0.40 % of a tray's inner volume, which `side-strip-plan-2d.scad` now checks against the 0.59 % that K-02 leaves, with a breaking run. |
| F4 | ADR-0034 weighs stiffer joints (R5) and the couple into the floor (R6, S3), and the study's stiffener table lists both. |
| F5 | The hang test is rewritten: predictions from the load alone (S1 of the model review); the root moment from the weighed load; the lug's turn read by two gauges 20 mm apart close to the wall, so its own bending drops out; ±8 % with 0.01 mm gauges, or lever gauges of 0.002 mm; temperature and humidity logged; step 6 with predicted values; a creep rung defined by the 7-day ratio (at most 1.5, else twice the 7-day creep sets `plywood_creep`); a one-reading check of each further tray at assembly. |
| F6 | The hang test moves to a mock-up in Step 2, before the side strips' slice. |
| F7 | The side view's lead-in check now counts the front lug's rise before creep (0.087 mm at 0.7e6). The floor is now set by the framed tray's design value, not by the bare box. |
| F8 | ADR-0035 says that neither answer of tray-support.md holds, and why P0 is chosen anyway: the remark on loading rules was made for places a hand reaches. Its confirmation tips a tray by hand at place 2 and turns the handle slowly with a spring scale, and P2 replaces P0 if a part breaks under 20 N. R-32 and ADR-0035 say what a forced handle does. |
| F9 | `docs/02-design/README.md` lists the study, ADR-0031 as accepted, and the top frame and tipping decisions. |
| F10 | ADR-0034's consequences and the study's section 3 say that the margins sit at their limits until the hang test re-tunes them, with the figures, and name the flat bar's joint stiffness for the next slice. |
| F11 | S-90 now states the edition, the service class 2 value (1.0), the doubled kdef for joints, the service class assumption next to a dishwasher, and what would verify it. The hang-test tray is EN 636-2 board; the bill of materials gets it with the tray slice. |
| F12 | Figures refreshed with the 3.4 kg tray: 32.05 mm between stacked trays, 199.9 N on the flat bar, 400 and 268 N on the rails and the lip, 7.5 N·m tipping moment, the sliding forces sentence in mechanism.md. |
| F13 | ADR-0033's decision bullet is restored, and a dated note follows its introduction. |
| F14 | The model report now exists. |
| F15 | The CHANGELOG puts ADR-0031's acceptance and the plays under "Changed". |
