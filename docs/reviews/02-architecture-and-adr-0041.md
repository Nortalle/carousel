# Review: ADR-0041, the 1:16 worm and the 150 mm crank (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: `docs/decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md`;
  `scripts/column-line-options.scad` and its use in
  `docs/02-design/column-line.md` (G2, section 3, section 4 row "K-03");
  the ADR-0041 notes in `docs/decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md`
  and `docs/decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md`;
  the index row in `docs/decisions/README.md`. Read for context:
  `cad/lib/parameters.scad`, `cad/assemblies/drive-train-2d.scad`,
  `cad/assemblies/drive-layout-2d.scad`, `docs/02-design/drive-layout.md` (F5),
  `docs/00-framing/{README,risks,scope}.md`, ADR-0022, ADR-0040 and its review.
- Verdict: approved with corrections

## How the figures were checked

All runs used `carousel-dev` with `openscad --hardwarnings` from the
repository root, writing echo files to `build/probe/`.

| Run | Result | ADR claim |
| --- | --- | --- |
| `drive-train-2d.scad`, defaults | 10.7164 N·m against 12.69; column step 16.4723 N; transfers 11.8955 N; 16.0494 turns a step; K-01 67.3481 s, margin 2.65 s (3.79 %); longer way 112.2 s; lead 4.574° against 4.951° | all match |
| `-D worm_ratio=15 -D crank_radius=135 -D worm_wheel_rating=11.30` | 19.5227 N (fails the 17 N check); with `force_margin=1`, K-01 64.34 s | 19.5 N, 64.3 s: match |
| `-D worm_ratio=15 -D crank_radius=155 -D worm_wheel_rating=11.30` | **17.0036 N, the K-03 margin check fails** | "17.0 N", "meets the margin exactly" (F3) |
| `-D worm_ratio=16 -D crank_radius=140` | 17.6489 N (fails) | 17.6 N: match |
| `-D worm_ratio=20 -D crank_radius=135`, rating and K-01 relaxed | 14.642 N; K-01 79.39 s | 14.6 N, 79 s: match |
| `-D backing_friction=0.15` (rollers sliding) | 12.52 N·m, within 12.69; **column step 19.25 N, the margin check fails** | "12.5 N·m", covered by the rating (F1) |
| `-D backing_friction=0.15 -D worm_ratio=15 -D worm_wheel_rating=11.30` | 12.52 N·m against 11.30: fails | the 15-tooth wheel does not cover it: match |
| `-D handle_speed=0.96` | K-01 69.85 s (threshold about 0.958 turn/s) | "slower than 0.96": match |
| The 12 breaking runs in the header of `drive-train-2d.scad` | each stops with ERROR | the confirmation's breaking runs exist |
| `drive-layout-2d.scad`, defaults | 30 checks pass; worm over the link chain 2.43 mm (1.43 mm with `-D worm_ratio=15`); wheel at (280, 773.2) | "clears the link chain by more", "2 mm larger": match |
| `scripts/column-line-options.scad` | S3 10.7164 / 16.4723 / 19.5227; S1 12.2566 / 18.8396 / 22.3285; D 11.4635 / 17.6207 / 20.8838; P 11.7492 / 19.2934 / 22.8663 | G2 table: match |
| `drive-train-2d.scad -D driven_coupler=0 -D 'loop_meshes=[[1,1],[3,5]]' -D coupler_link_teeth=9` | 12.2566 N·m, 18.8396 N | the script's S1 row, reproduced independently by the model |
| `-D worm_friction_start=0.19` / `0.235` | 17.12 N / 20.05 N | R-30's "about 0.19" and "about 0.23": match |

Arithmetic against `drive-layout.md` F5: K-16 axis 380 + 150 = 530 mm
(380 + 135 = 515); overhang 150 − 38 = 112 mm (135 − 38 = 97); hand speed
2π × 0.150 × 1 = 0.94 m/s; rest-angle shift 0.0494 turn = 17.8°; wheel margin
(12.69 − 10.72) / 12.69 = 15.5 % ("16 %"), (11.30 − 10.72) / 11.30 = 5.1 %
("5 %"). All consistent.

Source S-82: the catalogue PDF (HPC Europe, PW_PWG2, module 2), read with
`pdftotext` on 2026-12-27, lists `PWG2.0-16-1 16 28,50 32 36 38 10 25
0,114 - 0,040 12,69 280,32` (teeth, centre distance, ØD, ØDa, ØDe, ...,
torque in N·m at 100 rpm, price), and 11,30 N·m and 265,17 for PWG2.0-15-1.
The ADR's claim (16 teeth, single start, 28.5 mm, 12.69 N·m at 100 r/min)
holds. The same page gives PWG2.0-17-1 at 14.16 N·m and PWG2.0-20-1 at
19.29 N·m (F4).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1 | M1, B3 | major | ADR-0041 "Decision outcome" last line; "Pros and cons", 1:16 bullet ("the wheel's rating covers the guides' uncertainty, and the margin holds") | **Sliding rollers break the margin of the chosen option, and the ADR does not say so.** With μ_b 0.15 the wheel takes 12.52 N·m, within 12.69, as claimed. But the column step is then 19.25 N, past ADR-0030's 17 N and only 0.75 N under K-03 (model run above). The pros bullet reads as if the margin held across the guides' uncertainty. column-line.md section 3 does state it ("stay within the rating and K-03, but not the margin"), so the gap is known, but the decision record hides it. The rating argument still separates 1:16 from 1:15 with 155 mm (12.52 against 11.30 N·m), so the outcome stands. | In the outcome and the 1:16 pros, write: "the 16-tooth wheel's rating covers rollers sliding on the guides (12.5 against 12.69 N·m); the handle force then reaches 19.3 N, within K-03 but past the margin, so the guides must still let the rollers roll (R-38)". Add it as a Bad consequence. |
| F2 | M1 | major | ADR-0041 "Consequences", K-16 bullet; `drive-layout.md` F5 "The flap" | **The larger crank closes the band between K-16 and the flap, and the ADR misses it.** F5 lists three facts about the handle's place; the ADR carries two (K-16, overhang) and leaves out the flap, which opens from about 658 mm above the floor with a 120 mm plinth. A crank in front of the cabinet's face, at K-16's lowest axis, sweeps 380 to 2r + 380 mm. At 135 mm that is 380 to 650 mm, 8 mm under the flap. At 150 mm it is 380 to 680 mm, 22 mm into the flap's opening. A front crank wholly under the flap and within K-16 needs r ≤ (658 − 380) / 2 = 139 mm at a 120 mm plinth (it clears at 150 mm only with a plinth of 142 mm or more). The rest-angle shift of 18° a step means a crank locked while the flap is open (ADR-0023) stops at any angle, so it cannot be relied on to rest below the flap. | Add a Bad consequence: "a crank in front of the cabinet's face, at K-16's lowest axis, now reaches 680 mm, into the flap's opening from about 658 mm (650 mm at 135 mm cleared it); such a crank must fold, be removable or be locked out of the flap's sweep (ADR-0023, ADR-0024)". Add the flap to the driver on the handle's place, and to the facts the handle's study weighs. |
| F3 | B3, m3 | minor | ADR-0041 options table row "1:15, 155 mm" ("17.0 N"); its pros and cons ("it meets the margin exactly"); `column-line.md` section 4 row "K-03" | **1:15 with 155 mm fails the model's check.** The model gives 17.0036 N and stops with ERROR; 156 mm is the least crank at 1:15 (19.5227 × 135 / 17 = 155.03 mm). "Meets the margin exactly" is wrong by a hair. It does not change the outcome (it strengthens the rejection). Lowered from major: the outcome does not depend on it. | Write "1:15, 156 mm" (16.9 N, K-16 axis 536 mm, overhang 118 mm), or keep 155 mm and write "17.004 N, just over the margin: the model's check fails". Same in column-line.md section 4. |
| F4 | B2, m3 | minor | ADR-0041 options table, rows "1:20" and missing 1:17 | **The nearest catalogue ratios are not all shown.** (a) 1:17, on the same S-82 page (PWG2.0-17-1, 14.16 N·m), is the natural next step after 1:16. The ADR-0040 reviewer computed it: 16.34 N at 135 mm but K-01 70.36 s, which fails. It is missing from the options. (b) The 1:20 row says "wheel not checked", but S-82 gives PWG2.0-20-1 at 19.29 N·m. Lowered from blocking: 1:17 fails K-01, so it cannot change the outcome, and the 1:20 row stands for the larger ratios. | Add a row "1:17, 135 mm: 16.3 N, 10.72 against 14.16 N·m, K-01 70.4 s (fails)" and its pros/cons line. In the 1:20 row, write "10.72 against 19.29 N·m". |
| F5 | B3, m3 | minor | ADR-0041 options table; outcome "Crank: 150 mm, provisional" | **Why 150 mm and not the least crank is not argued.** At 1:16 the least crank that keeps the margin is 146 mm (16.4723 × 150 / 17 = 145.3 mm; 145 mm gives 17.04 N). 150 mm leaves 0.53 N (3 %) of headroom, and costs 4 mm more K-16 height and overhang than 146 mm. That may well be the right call (a round size, headroom for the next stage loss), but the record does not say it, and F2 makes every millimetre count. | Add one line: "146 mm is the least crank at 1:16; 150 mm keeps 0.5 N in hand for a further loss, at 4 mm more height and overhang". |
| F6 | M1 | minor | ADR-0041 Bad consequence "16.05 handle turns a step is not a whole number" | **The rest-angle shift is not caused by this decision.** It comes from ADR-0040's 9 to 25 link chain with the 36-tooth C3 (the wheel turns 13/36 × 25/9 = 1.003 times a step). With 1:15 the handle turns 15.05 times a step and shifts 16.7°; every option in the table shares it. Listed here, it reads as a cost of 1:16. The ADR-0040 record does not state it. | Reword: "As with any ratio, since the wheel turns 1.003 times a step (ADR-0040), the handle's turns a step are not whole: 16.05 here, ...". Add a note on ADR-0040 or keep it here with that attribution. |
| F7 | M2 | minor | `cad/lib/parameters.scad` `worm_wheel_rating`; ADR-0041 "The figures come from drive-train-2d.scad"; `scripts/column-line-options.scad` | **The rating is not tied to the ratio, so the options cannot be reproduced by changing the ratio alone.** `-D worm_ratio=15` keeps 12.69 N·m and passes the rating check wrongly; the 1:15 rows need `-D worm_wheel_rating=11.30` too, and the failing rows need the margin or K-01 relaxed to print. The confirmation says the model "checks the wheel's rating", which is true only while the two parameters are kept in step by hand. | In parameters.scad, take the rating from a table of S-82 (`[[15, 11.30], [16, 12.69], [17, 14.16], [18, 15.69], [19, 17.30], [20, 19.29]]`) by `worm_ratio`, with an assert that the ratio is in it. Give the `-D` runs that reproduce each row of the options table (in the ADR's More information or the script header). |
| F8 | M7 | minor | ADR-0041 "Decision drivers" (last bullet), Good consequence "same worm, same supplier" | **Second source not weighed.** The skill makes availability from several suppliers a driver for a bought part. The ADR keeps one supplier (HPC). Module-2, 16-tooth bronze wheels are sold elsewhere, for example Mädler 30130500 and BEP BWW20/16/1R (BEP catalogue, https://bepltd.com/cdn/shop/files/BRONZE-WORMWHEELS.pdf, read 2026-12-27), but at a 32 mm centre distance with their own worms, not 28.5 mm; a reseller's Mädler listing calls that set not self-locking. So a second source means a different worm set, a moved worm shaft and a new R-28 check, not a drop-in wheel. Lowered from major: the 15-tooth wheel has the same issue, so it does not separate the options. | Add one line under the drivers or consequences: "a second source (for example Mädler, BEP) sells 16-tooth module-2 wheels, but at 32 mm centre distance with its own worm: changing supplier changes the worm set, the shaft's place and the self-locking check (R-28)". Cite the sources with dates. |
| F9 | M1 | minor | ADR-0041 "Consequences" | **The cost is not stated.** S-82 lists PWG2.0-16-1 at 280.32 against 265.17 for PWG2.0-15-1 (currency not stated), so 15.15 more per wheel, two wheels. The ADR-0040 review named it. | Add to Bad: "each wheel costs 15.15 more at list price (two per unit)". |
| F10 | (project-conventions section 9, R-19; no checklist item) | minor | `scripts/column-line-options.scad` lines 14 to 25 | **The script restates library formulas in a file under another licence.** `torque()` is `column_need` / `column_give` / `column_wheel_torque` of `cad/lib/parameters.scad` (CERN-OHL-S-2.0) with the meshes and lever made arguments, and `eta` repeats `drive-train-2d.scad`. The script is under GPL-3.0-or-later (`REUSE.toml`, `scripts/**`). The conventions forbid copying code between licences (R-19), and two copies of one formula can drift. The results agree today (S3 and, through `-D` overrides, S1 match the model exactly). | Move the parameterised function into `parameters.scad` (for example `wheel_torque(lever, meshes)`, with `column_wheel_torque` calling it) and have the script call it, keeping only the P case in the script; or note in the script header that its formulas restate the library's and are kept in step by hand. |
| F11 | (ADR-0019; no checklist item) | minor | `scripts/column-line-options.scad` line 8 ("Run:") | The run line has no `--hardwarnings`, which ADR-0019 sets as the model gate. The script runs clean with it. | Write `openscad --hardwarnings -o build/column-line-options.echo scripts/column-line-options.scad`. |
| F12 | M6, B5 | minor | `docs/decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md` line 86; `docs/02-design/parts.md` line 147; `docs/00-framing/risks.md` R-38 | **A few records still give the old figures.** ADR-0022 (a maintainer decision) says "ADR-0030 sets the worm at 1:15" with no pointer to ADR-0041. parts.md says "the worm's column step is at 16.7 N against 17 N (ADR-0030)". R-38 gives 19.3 N for sliding rollers, where the model and column-line.md give 19.25 N (19.2 rounded). ADR-0030, ADR-0039, D-17, K-01, R-27, R-30, R-37 and the glossary are annotated. | Add "; [ADR-0041] later 1:16" to ADR-0022's line; date-note parts.md's figure (16.5 N with ADR-0041); write 19.2 N in R-38 or "about 19.3 N". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Two parameters, but one decision: the ratio and the crank are traded against one driver (the handle force, ∝ torque / (ratio × crank)), as the ADR-0040 review asked for. The title states it. |
| B2 | pass | Five real options plus "a smaller margin", the outcome names one. 1:17 missing but fails K-01 (F4). |
| B3 | pass | The outcome ties to the K-03 margin, the rating, K-01 and the handle's place. Gaps: F1 (sliding rollers past the margin), F3, F5. |
| B4 | pass | S-82 checked on the catalogue PDF: 16 teeth, 28.50 mm, 12.69 N·m at 100 rpm, 280.32. Lead 4.57° follows from the unchanged worm. |
| B5 | pass | No contradiction with K-01, K-03, K-16 or a non-superseded ADR. K-16 holds by placing the axis at 530 mm or more; the flap is a missing consequence (F2), not a contradiction. Stale pointers in F12. |
| M1 | fail | F1 and F2 (major); F6, F9 (minor). The other downsides (K-01 margin, K-16, overhang, hand speed) are honest and their arithmetic matches F5. |
| M2 | pass | Every check and breaking run named exists and behaves as stated (12 runs, each ERROR). The rating is not tied to the ratio (F7). The mock-up measurement is planned (SC-03, SC-05). |
| M3 | pass | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`; the first lines name the delegation (2026-12-26) and the two amended ADRs, both Claude's own. No maintainer decision reversed (ADR-0022's self-locking worm stands). |
| M4 | pass | Rows 0040 and 0041 are in the index with `accepted`. |
| M5 | pass | Context and drivers link K-01, K-03, K-16, R-27, R-28, R-38, S-82, ADR-0040, column-line.md. |
| M6 | pass | ADR-0030 and ADR-0039 keep their text and carry dated "Amended by ADR-0041" notes, as the project does for partial changes; ADR-0041 links back. F12 for the remaining stale records. |
| M7 | fail (minor) | Availability is in the drivers only as "catalogue parts from the set already chosen"; second source not weighed (F8). |
| M8 | n/a | mechanism.md is not part of this deliverable. |
| M9 | pass | column-line.md G2 shows the load model, the formula and the mesh counts; every G2 row is reproduced by the script and, for S3 and S1, by `drive-train-2d.scad`. Section 3's tables match model runs. The script's P case (T_f × tan(ρ − λ) / tan λ / ratio) is derived correctly. |
| m1 | pass | 933 words, about a page and a third, mostly the table and consequences. |
| m2 | pass | File name, number, IDs and units follow the conventions. |
| m3 | pass | Each option has a pros/cons line; F3, F4, F5 sharpen them. |
| m4 | pass | Links are relative and resolve; S-82 is dated. |

## Notes outside the checklist

- S-82 gives the 16-tooth wheel's outside diameter ØDe as 38 mm and its tip
  (throat) diameter ØDa as 36 mm. `wheel_tip_diameter` is 36 mm. The
  clearances round the wheel in `drive-layout-2d.scad` are 25.9 mm or more,
  so the 1 mm does not matter today, but the comment could say which
  diameter the model uses.
- The rating is a guide value at 100 rpm; the wheel turns at about
  3.7 rpm here, and in a step's start it holds a static load through a
  self-locked worm. The ADR rightly calls it a guide value; the mock-up's
  measurement plan could add a check of the wheel's flanks after a run of
  loaded steps.
- `column-line.md` section 3, thin-margins table: the spacer window "about
  0.23 to 2.2 mm" was checked: at 1:16 the worm clears the link chain by
  1.0006 mm at a 0.23 mm spacer (at 1:15 the check fails already at 1.23 mm).
  The 16-tooth wheel is what opens that window; the ADR's Good consequence
  could say so in those terms ("the spacer window widens from about 1.55 to
  about 0.23 mm at its lower end").

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | The outcome, the Good consequence and R-38 now say that sliding rollers stay within the 16-tooth wheel's rating but take the column step to 19.25 N, past the 17 N margin and within K-03. |
| F2 | A Bad consequence: a front crank with its axis at 530 mm reaches 680 mm, 22 mm into the flap's opening; 139 mm or less would clear it; the rest angle moves each step. The handle's place must put the crank beside the flap, fold it, or lock the flap while it turns. Also in drive-layout.md F5 and column-line.md section 3. Not decided here: it belongs to part 2. |
| F3 | 1:15 with 156 mm (16.9 N), the least crank at that ratio, in ADR-0041 and column-line.md section 4. |
| F4 | A 1:17 row (K-01 70.4 s) and its con; the 1:20 row gives the 19.29 N·m rating. |
| F5 | The outcome says the least crank at 1:16 is 146 mm and why 150 mm. |
| F6 | The consequence says the non-whole turns come from ADR-0040's link chain (15.05 turns with 1:15). |
| F7 | `worm_wheel_rating` now comes from a table of S-82 ratings keyed by `worm_ratio`; an unlisted wheel gets 0 and fails the rating check. The `worm_ratio=12` breaking run's comment says so. |
| F8, F9 | A Bad consequence gives the 15.15 extra per wheel and the second sources at a 32 mm centre distance, with their own worms and a new self-locking check. |
| F10 | `scripts/column-line-options.scad` is annotated CERN-OHL-S-2.0 in REUSE.toml, with a comment in the file. `reuse lint` passes. |
| F11 | `--hardwarnings` in the script's run line. |
| F12 | ADR-0022's later-note points to ADR-0041; parts.md adds the 16.5 N; R-38 gives 19.25 N. |
