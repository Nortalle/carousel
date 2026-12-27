# Review: ADR-0039 (drive layout, part 1) and the drive layout study (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes:
  new `docs/decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md`;
  new `docs/02-design/drive-layout.md`; the notes added to ADR-0022,
  ADR-0030 and ADR-0036; the open point added to `docs/02-design/parts.md`;
  `docs/02-design/mechanism.md` (next steps), `docs/02-design/README.md`,
  `docs/decisions/README.md`, `docs/00-framing/risks.md` (R-37, S-97, the
  header), `CHANGELOG.md`. For checking: `cad/assemblies/drive-layout-2d.scad`,
  `cad/assemblies/drive-train-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`,
  `cad/parts/top-lug-rail.scad`, the diff of `cad/lib/parameters.scad` and
  `cad/lib/colours.scad`; ADR-0022, ADR-0026, ADR-0027, ADR-0029, ADR-0030,
  ADR-0031; the framing (`docs/00-framing/README.md`, `scope.md`,
  `glossary.md`, `risks.md`); `CLAUDE.md`; the `architecture-and-adr` and
  `project-conventions` skills.
- Verdict: **changes required**. The model work is careful. Almost every
  figure matches the models, and all 13 breaking runs fail as stated. What
  needs changing:
  - **Blocking:**
    - the record holds at least two independent decisions, how the sides
      are linked (S) and how the loops of a side are linked (L, T), plus
      the crank. It runs to about 1,600 words (F1);
    - the couplers have no check that they can pass torque. A sprocket set
      between two straight strands, pushing them 0.07 mm, has almost no
      wrap. Without a guard behind the strand, the tooth's separating
      force can lift the chain off. C1 carries the whole torque of a side
      (F2).
  - **Major:**
    - one plausible option is missing: one worm, with a bare shaft across
      behind the back trays. The reason given in F1 ("no sprocket") does
      not apply to sprockets that sit in the strips (F3);
    - two figures are wrong: 17.73 N should be 18.00 N, and the K-02 figure
      for T2 mixes two model outputs (F4);
    - the 8-tooth 05B link sprockets (F5):
      - they break the project's own rule of at least 9 teeth;
      - they are not sourced;
      - their bore is small against 10 mm shafts;
      - the link chain now sits in the holding path;
    - K-12 (cost) is not a driver (F6);
    - "attachments face inward" is labelled neutral, but it changes
      ADR-0027's brackets and the column sprockets (F7);
    - the 135 mm crank rests on part-2 stages and keeps a 2 % margin (F8);
    - framing and design text still says 125 mm and "wheel on a column
      sprocket shaft" (F9).

## Checks run

1. Rendered in `carousel-dev` with `openscad --hardwarnings -o build/review/<name>.echo`:
   - `drive-layout-2d.scad`: 30 CHECK lines and 6 INFO lines;
   - `drive-train-2d.scad`: 7 CHECK lines;
   - `side-strip-plan-2d.scad`: 10 CHECK lines.

   None of the three gave an `ERROR` or a `WARNING`.
2. Figures of the ADR and the study against the logs. All of these match:
   - **Couplers:** C1 and C2 push each strand 0.068 mm (pitch diameter
     53.07 against a gap of 52.93). C3 pushes 0.877 mm (149.75 against
     148.0). They sit at y 650, 470 and 650, within 248.7 to 695.6, and
     15.9 mm from the sprockets.
   - **Worm and wheel:** the worm is 24.2 mm over the loops and 44.7 mm
     over the highest lug. The wheel sits at (126.5, 775), 19.2 mm clear.
   - **Link chain:** 6.41 mm clear in the corridor; it pulls 875.2 N,
     under the limit of 1100 N.
   - **Transfer line:** Mb at (126.5, 185.5) and Mt at (433.5, 774.8),
     each 9.5 mm from its end sprockets. The bottom shaft is at y 162.95,
     15.95 mm and 8.5 mm clear. The top shaft is 8.0 mm over the pins.
   - **Chain planes:** the back link is 11.6 mm clear, the cross chains
     30.7 mm behind the trays and 4.7 mm in front of the back allowance.
     The handle chain is 5.7 and 8.6 mm clear.
   - **Width:** worm 74 to 103, wheel 83.5 to 93.5, C1 86.3 to 93.5, link
     chain 94.5 to 103.1, shaft plate from 102.3. The tracks are 1.8, 1.7
     and 1.25 mm deep. The worm is 4.6 mm from the transfer layer
     (74 − 69.4).
   - **Crank:** sweeps 385 to 655 mm, 97.2 mm beyond the cabinet's side.
   - **Drive train:** column step 16.666 N, transfers 13.217 N, wheel
     9.148 N·m against 11.3, K-01 64.2 s.
   - **K-02:** 24.14 % (the K-02 CHECK line, 0.241434).
3. Hand checks:
   - **Stage efficiencies:** 0.97 × 0.98^2.5 = 0.9215 for the columns
     (0.92) and 0.95 × 0.97 × 0.85 × 0.97 = 0.760 for the transfers.
   - **Link pull:** 9148 N·mm / 10.45 mm = 875 N; 4.4 kN / 875 N = 5.0;
     3.5 kN / 875 N = 4.0.
   - **Timing:** 13 × 12.7 / 15 = 11.0 mm of column travel per worm turn,
     so one tooth on an 8-tooth sprocket is 1.38 mm.
   - **Turns:** C1 has 13 teeth, the same as the column sprockets
     (`sprocket_teeth` = 13). The drive-train model's assumption that the
     wheel turns with the sprocket therefore still holds through the 1:1
     link chain.
   - **Crank overhang:** 135 − 37.8 = 97.2 mm.
4. Probe runs:
   - **The 125 mm crank:** `drive-train-2d.scad -D crank_radius=125` stops
     with "K-03: the worst column step needs **17.9993 N**". The ADR, the
     study and the ADR-0030 note say 17.73 N (F4).
   - **T2:** `side-strip-plan-2d.scad -D shaft_plate=9.75 -D strip_framing=90`
     (3.75 mm more per strip). The strip becomes 87.05 mm. The INFO line
     gives 0.236944 and the K-02 CHECK fails at **0.232601**. The baseline
     24.14 % is the CHECK value; the 23.69 % quoted is the INFO value (F4).
     Without `strip_framing=90`, the "fits the framing's side strip (84 mm)"
     check would also fail; this is not mentioned.
   - **Top lug rail:** `top-lug-rail.scad -D shaft_plate=9.75` still passes
     the standoff check (0.108 against 0.11 mm). A thicker plate does not
     model a new layer. By hand, a standoff 3.75 mm longer (58.8 to
     62.55 mm, sag growing as L³) gives about 0.13 mm, which fails. The
     claim is plausible, but no run shows it (F4).
   - **Link sprockets:** `drive-layout-2d.scad -D link_sprocket_teeth=9`
     fails only on "a link chain sprocket leaves 4.2 mm to the carcass"
     (the worm shaft's sprocket against the top). The corridor (5.17 mm)
     and the pull (782 N) pass. With 10 teeth, the corridor fails (F5).
5. Breaking runs: all 13 in the header of `drive-layout-2d.scad` stop with
   the stated `ERROR`.
6. Links: every relative link and anchor in the changed Markdown files
   resolves, except `../reviews/02-openscad-modeling-drive-layout.md`.
   That report does not exist yet (F13). This report creates the other
   missing target.
7. Sources checked on the web (2026-12-27):
   - **iwis 05B-1 page** (S-97), opened: pitch 8 mm, inner plate height
     h2 max 7.1 mm, minimum tensile strength 4.4 kN (ISO/DIN), average
     6 kN. This confirms the figures that S-97 marks as "not opened".
   - **8-tooth 05B-1 sprockets** are sold, for example Beltingonline
     "8MM8" and Ondrives SCS8-8: pitch diameter 20.9 mm, 6 mm pilot bore,
     13 mm hub, C45. Neither the ADR nor S-97 cites a sprocket source (F5).
   - **37-tooth 08B-1 plate wheels** are catalogue items, for example
     Bearing Revolution "08B-1 37 P/W" (pitch diameter 149.76 mm) and
     Mecaline D08B1037. So "no exact catalogue size" means no size that
     matches the gap, not one that cannot be bought. No source is cited
     (F5).
8. Stale text found by `grep` (F9):
   - **`scope.md`:** D-17 ("a 125 mm crank").
   - **Framing `README.md`:** K-01 ("a 125 mm crank").
   - **`glossary.md`:** "Handle" ("A crank of 125 mm radius on the worm
     shaft").
   - **`mechanism.md`, line 28:** 125 mm.
   - **`mechanism.md`, lines 110 to 120:** "a 125 mm crank, on the shaft
     of a 1:15 … worm … whose wheel sits on a column sprocket shaft", with
     "three stages at 0.93" and 9.04 N·m.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B1; m1 | blocking | ADR-0039 title, "Considered options", "Decision outcome" | The options vary along three axes: S (link the sides), L (link the loops of a side) and T (bring the torque to C1). The crank adds a fourth. S and L are independent: each S works with each L. The title, "Drive each side with … and couple the loops with …", is the "X, and Y" form that the skill names. The previous review of ADR-0036 split a record of the same shape for the same reason. The parts carry different risks. S3 is mostly cost and alignment. L1 is the untested mechanism of F2. The maintainer may want to accept the one and challenge the other. The record runs to about 1,600 words, against the one-page norm. | Split. (a) "Hold each side with its own worm and link the sides with chains behind the back trays": S options, the second worm set (F6), the cross chains. (b) "Couple the four column loops of a side with sprockets between facing strands": L and T options, the couplers, the link chain, the inward attachments (F7). Put the crank change (F8) in a dated note to ADR-0030, or in (b) with the stage efficiencies. Leave the figures in the study. |
| F2 | B3, B4; M1 | blocking | ADR-0039 L1 and outcome ("The couplers turn the loops through the strands they already have"); study F2; R-37; Confirmation | A coupler meshes a straight strand from the side. C1 and C2 push the strands 0.07 mm, and C3 pushes them 0.88 mm, so the wrap is close to zero. A loaded tooth then pushes its roller out of the tooth gap, away from the sprocket, along the flank normal. Only the strand's tension resists, through the strand's tiny deflection. Reviewer's estimate: the strand's restoring force is of the order T·δ·(1/a + 1/b) ≈ 300 N × 4 mm × (1/150 + 1/300) ≈ 12 N. The separating force is a sizeable fraction of the tooth force, about 100 N or more at C1. C1 carries the whole column torque of a side (strand force about 9148 / 26.5 ≈ 345 N). Under load, the coupler can therefore jump teeth. The standard answer is a guide or roller behind the strand, opposite the coupler, inside the loop. That is exactly where F7 now sends the pin attachments. Neither the model nor the study checks this or cites a source for it. R-37 and the confirmation mention a jump only at C3, where the push is largest, not at C1, where the load is largest. The couplers also sit in the holding path of ADR-0022: a jump lets one side run down. | State the separating force and what holds the strand against the tooth. Then add a backing guide (UHMW-PE strip or idler) behind each strand at each coupler, with its room checked in `drive-layout-2d.scad` against the inward attachments (F7). Or deflect the strands round the coupler with idlers to give real wrap. Add C1 and C2 under full torque, in both directions, to the confirmation and to R-37. Have the `mechanical-review` skill (planned) look at the couplers before the mock-up. Until one of these is done, say in the outcome that L1 depends on that check. |
| F3 | B2 | major | ADR-0039 context ("19 mm beyond K-05 takes no sprocket"), S2; study F1 and §5 | **The missing option.** The study's own F1 says the 44 mm back gap "takes a bare shaft". So the obvious variant of the status quo (ADR-0030: one worm, one shaft across) is one worm with a bare shaft across behind the back trays. Its sprockets, and possibly the wheel, would sit in the strips. This keeps one worm set and drops the column cross chain and its sprockets. **Why "no sprocket" does not apply.** Sprockets on such a shaft sit in the strips, whose back region is free over 39 mm (x 519 to 558, study §2 table). The 19 mm limit of the gap does not apply to them. **The real limit.** The shaft surface must keep 25 mm from the trays, so its axis is at x ≥ 544. An 8-tooth 05B sprocket (14.05 mm over the chain) then reaches 558.05, the back allowance itself, with no clearance. A wheel (34 mm) does not fit. On these estimates the option fails by about 5 mm of clearance. `back_allowance` = 20 mm and the part clearance are both estimates, so the margin is small. **S2 as written.** It combines two worms, a cross shaft and two bevel pairs. Its rejection reason, aligning bevel pairs across the carcass, does not apply to the one-worm variant, where a shaft in two self-aligning bearings takes the carcass's misalignment. | Add the option, for example "S4: one worm; a bare shaft across behind the back trays, in self-aligning bearings, with a link sprocket in each strip". Give its figures: the sprocket at 558 against the 558 limit; what it saves (one worm set, one cross chain, four sprockets); what it costs (link chains reaching from the back corner to C2, probably through a jackshaft in the top band). Reject it on those figures, or keep it as the fallback if the back allowance proves smaller than 20 mm. Reword F1's title ("no shaft can cross the width") to match its text. |
| F4 | B3; M9 | major | ADR-0039 outcome ("At 125 mm the column step would need 17.73 N"); study §4 table; ADR-0030 note; ADR-0039 T2 and context ("from 24.14 % to 23.69 %"); study F3 "Rejected" | (a) **17.73 N is wrong.** `drive-train-2d.scad -D crank_radius=125` gives 18.00 N, which is 16.666 × 135/125. The conclusion stands, since both values are over 17 N. (b) **T2 mixes two model outputs.** 24.14 % is the K-02 CHECK value; 23.69 % is the INFO line of the side-strip plan with a 3.75 mm wider strip. On the CHECK basis, T2 gives 23.26 %. (c) T2 also breaks ADR-0029's 84 mm strip (87.05 mm), which is not said. (d) No run reproduces "breaks the top lug rail's standoff check". A thicker shaft plate does not break it; a longer standoff would (about 0.13 mm against 0.11 mm by L³). | Write 18.00 N in the ADR, the study table and the ADR-0030 note. Write "from 24.14 % to 23.26 %" (or compare the two INFO values, 24.25 % and 23.69 %). Add "and a strip of 87.05 mm against ADR-0029's 84 mm". Say how the standoff figure was obtained, or give the hand calculation. |
| F5 | B4; M7; M1 | major | ADR-0039 outcome ("05B link chain with 8-tooth sprockets ([S-97])", "One hub each"); `parameters.scad:530` and `:562`; S-97; R-37 | (a) **The project's own rule.** `parameters.scad` asserts `sprocket_teeth >= 9 && transfer_sprocket_teeth >= 9`, "sprocket below 9 teeth". The link sprockets use 8 teeth and no reason is given. With 9 teeth, the probe fails only by 0.8 mm at the carcass top (4.2 against 5 mm). The worm has 24 mm to spare below it. An 8-tooth chain also has about 7.6 % chordal speed variation and wears faster. (b) **No source for the sprockets.** S-97 covers the chain only. Catalogue 8-tooth 05B sprockets exist (Beltingonline 8MM8, Ondrives SCS8-8): 6 mm pilot bore, 13 mm hub. A 13 mm hub cannot take the study's 10 mm shafts (`drive_shaft_radius` = 5) with a key. Yet it must pass 9.15 N·m, and at C1 and at the wheel it shares "one hub" with another sprocket. (c) **The holding path.** The link chain now sits between the self-locking worm and the loops. If it breaks or jumps, that side runs down and the tray racks on the other side. The consequences mention only the cross chain ("even if a cross chain broke"). (d) **A second chain size.** 05B is a new bought-part family beside ADR-0027's 08B: a second spare, possibly a second chain tool. The record does not say why 08B or 06B do not fit. By the model, an 8-tooth 08B needs about 22.5 mm from its axis against the corridor's 15.5 mm. (e) The 37-tooth 08B coupler is a catalogue size, but no source is cited. | Use 9 teeth and lower the worm by 1 mm, or say why 8 teeth are needed and relax the rule for this chain with a reason. Add sources for the 05B sprocket (size, bore, hub) and the 37-tooth 08B plate wheel. Say how 9.15 N·m passes through a small hub and the "one hub" joints (bored-out plate wheels on a flanged hub, pinned or keyed). Add the link chain's failure to the consequences and to R-37. Add one line on why the link chain is 05B, not 08B or 06B (the corridor), with the repairability cost. In S-97, record that the iwis page was opened on 2026-12-27 and confirms 4.4 kN and 7.1 mm. |
| F6 | B3; M1 (K-12) | major | ADR-0039 "Decision drivers"; Bad consequence "a cost to set against Q-04" | The main cost of S3 is money: a second worm set, two cross chains, three couplers, two link chains and their sprockets, tensioners and bearings. Yet [K-12](../00-framing/README.md#success-criteria) (at most 300 EUR) is not a driver, and no figure is given. Q-04 is the question whether 300 EUR is right; K-12 is the criterion. S1, S3 and the missing option of F3 differ mainly in cost and parts count. | Add K-12 to the drivers. Give a rough cost (an estimate, with one catalogue price for the worm set and the chains) of S3 against one worm. Link K-12, not only Q-04, in the consequence. |
| F7 | M1; B5 | major | ADR-0039 Neutral consequence ("the support pins' attachments must face the inside of each loop"); study F2 and the width table | (a) **ADR-0027's brackets.** ADR-0027 puts each pin on a bracket bolted to one K2 attachment, whose face lies 8.9 mm off the pitch line. Facing inward puts that face, and the bracket, inside every loop, on every outer link, round the column sprockets. At about 26.5 − 8.9 − 1.5 ≈ 16 to 18 mm from the sprocket's axis, the flanges meet a hub of normal size. So the column sprockets need a hub on the far side, or a plate wheel. (b) **The side view.** The lug and pin fits depend on which side the bracket sits. The side view does not draw the brackets yet. (c) **The width table.** It leaves out the K2 flanges, which reach beyond the side plates into the z band of the link chain and its sprocket (94.5 to 103.1). Facing inward is what keeps them apart, and no check shows it. (d) It also takes the room a backing guide would need (F2). This is a cost and a risk, not a neutral fact. | Make it a Bad consequence. Name ADR-0027 (a dated note there) and the column sprockets' hub. Add a width check for the flanges beside C1, or state the assumption in the model's header. Add it to R-37. Have the pin-bracket slice check (a) and (b) in `side-view-2d.scad`. |
| F8 | B3; M1 | major | ADR-0039 outcome ("Crank: 135 mm") and "The transfer line, the handle chain and the selector's two clutches … are proposals"; study §4 and F5 | (a) **The crank rests on undecided stages.** The handle chain and cross chain efficiencies (0.97 each) and the clutch belong to part 2. (b) **The margin is small.** 16.67 N against 17 N, 0.33 N or 2 %. One more chain stage gives 16.666 / 0.97 = 17.18 N, over 17 N. That stage is exactly what the second answer to the crank's overhang adds ("the handle moved to the cabinet's middle, with a chain inside the front"). (c) **That answer clashes with F1.** It runs a chain across the width at the front, where the study's own F1 forbids moving parts in the 25 mm gap of K-05. (d) **The hand speed.** K-01 keeps one turn a second with a larger crank, so the hand moves at 0.85 m/s against ADR-0030's 0.79. That is not said. | Say in the outcome that the 135 mm crank holds only for the part-2 handle path as proposed (one handle chain), and that an extra stage needs a larger crank, a lower ratio or less margin. Or leave the crank's radius to part 2 with the handle's place. Strike or qualify the "handle in the middle" answer against K-05. Add the hand speed. |
| F9 | M6; B5; M3 | major | `docs/00-framing/scope.md` D-17; `docs/00-framing/README.md` K-01; `docs/00-framing/glossary.md` "Handle"; `docs/02-design/mechanism.md` lines 28 and 110 to 120; ADR-0039 first lines | (a) **Stale records.** D-17 is the framing record of ADR-0030's ratios. It was annotated when ADR-0033 changed the transfers, but not for the 135 mm crank. K-01, the glossary and the time budget in mechanism.md still describe a 125 mm crank, a wheel on a column sprocket shaft, three stages at 0.93 and 9.04 N·m. (b) **A maintainer decision.** ADR-0022 is one (`decision-makers: maintainer`). ADR-0039 keeps its principle but changes its "one part" (Good consequence, outcome) to two worm sets. Its first lines do not say that a maintainer decision is amended. | Add dated notes to D-17, K-01 and the glossary entry, as was done for ADR-0033, and a dated pointer under mechanism.md's time budget. In ADR-0039's first lines, write "ADR-0022 (a maintainer decision): …" and say that its principle stands and its "one part" becomes two. Tell the maintainer. |
| F10 | M1 | minor | ADR-0039 Bad consequence (timing); study §6 item 5 | "One tooth … about 1.4 mm of column travel, within the 2 mm fork play" leaves out three things. (a) `fork_play` already budgets the lug against the dogs for the other errors: chain stretch, the interlock's end position, the lug-fit margins of 1.6 to 1.9 mm. (b) Timing to the nearest tooth leaves up to ±0.7 mm, and the two sides' link chains and cross chain add their own slack. (c) A height difference between the sides tilts the tray across its width. | Give a small tolerance stack: what is left of the fork play after the other errors, then the timing error and the slack. Or point to the model review that will do it. |
| F11 | M1 | minor | ADR-0039 consequences | (a) **A broken cross chain.** The far side then stays locked by its worm while the handle still drives the near side, so cranking on racks the trays. Neither this nor how a user notices it is stated. (b) **The bottom cross chain.** The part-2 transfer cross chain runs across the bottom behind the back trays, where crumbs and fallen items gather. | Add (a) with its detection, for example a visible mark or the force rising. Note (b) as an open point of part 2. |
| F12 | Lifecycle (decided vs proposal) | minor | ADR-0039 outcome ("Cross chains: 05B chains … carry the worm shafts' rotation"), Bad ("two cross chains per unit"); `mechanism.md` next step 2 ("Part 2: the worm set (… or the HPC set of S-82)") | (a) **The cross chains.** Only one cross chain, the worm shafts', is part of the decision; the second is the part-2 transfer chain. The plural blurs which is which. (b) **The worm set.** The ADR fixes it as the S-82 set, while mechanism.md lists choosing it among the part-2 work. | Say "one cross chain (a second, for the transfers, is proposed in F4)". Make mechanism.md's step 2 agree with the ADR, or have the ADR say that the set is ADR-0030's until part 2 confirms a second supplier. |
| F13 | m1; working loop | minor | ADR-0039 "More information" | The link to `../reviews/02-openscad-modeling-drive-layout.md` does not resolve: the model `drive-layout-2d.scad` has no `openscad-modeling` review yet. CLAUDE.md asks for one before the step is frozen. | Run that review (the reviewer renders the model) before the commit, or drop the link until it exists. |
| F14 | project-conventions M2 (commits) | minor | ADR-0036 note, `parts.md` open point, the CHANGELOG entry | The note on joints held by their shape answers a separate question of the maintainer and has nothing to do with the drive. Its content is consistent: the hinged figure of 0.95e6 matches ADR-0036 and study §9, and it is marked "not studied". It is bundled into the ADR-0039 change and its CHANGELOG line. | Commit it on its own (`docs(decisions): note shape-held joints for a later tray box`), with its own CHANGELOG line. |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | fail | Two independent decisions, S and L/T, plus the crank (F1) |
| B2 | pass with finding | S1, S2 and S3, L1 to L3 and T1 to T3 are real options. The one-worm, bare-cross-shaft variant is missing, and S2's rejection does not apply to it (F3). |
| B3 | fail | The couplers' engagement is not shown to carry the torque (F2). The crank rests on undecided stages with a 2 % margin (F8). K-12 is not weighed (F6). Two figures are wrong, without changing the outcome (F4). |
| B4 | fail | No source for the coupler's engagement (F2) or for the 05B sprockets, their bore and the 37-tooth plate wheel (F5). S-97 is now confirmed by the reviewer for the chain itself. |
| B5 | pass with findings | No contradiction with K-02, K-03, K-05 or K-16 (checked in the models). The project's ≥ 9-teeth rule is broken (F5). Changes to ADR-0027's brackets are not named (F7). D-17 is stale (F9). |
| M1 | pass with findings | Honest on the worm sets, the parts count, C3's push, the tight clearances, the link chain's factor and the overhang. Missing: the link chain in the holding path (F5), the attachments as a cost (F7), the cross chain's failure (F11), the cost (F6). |
| M2 | pass | 30 checks and 13 breaking runs, verified. `drive-train-2d.scad` checks K-03, K-01, self-locking and the rating. The mock-up is named, but C1 and C2 under load are missing from it (F2). |
| M3 | pass with finding | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`, delegation of 2026-12-26 named. ADR-0022 is not named as a maintainer decision (F9). |
| M4 | pass | 0039 is listed as accepted; the provisional list is unchanged |
| M5 | pass | Links K-05, D-10, K-02, ADR-0026, ADR-0029, ADR-0031; the drivers link K-01, K-03, K-16, C-03, C-04, SC-06 |
| M6 | pass with finding | ADR-0022 and ADR-0030 carry dated "Amended by" notes, nothing is rewritten. D-17, K-01, the glossary and mechanism.md's time budget are not annotated (F9). |
| M7 | pass with finding | Availability is a driver (catalogue parts). Repairability of a second chain size is not weighed (F5). |
| M8 | pass | mechanism.md's next step 2 points to the study; no function is reopened |
| M9 | pass with findings | The study gives the inputs and formulas, marks the estimates and names the model. Figures in F4; the worm set's status in F12. The design README lists the study and ADR-0039. No P-xx or H-xx is invented. |
| m1 | fail | About 1,600 words (F1) |
| m2 | pass | 0039 is the next number; R-37 and S-97 are new; `colour_drive` and the new parameters are snake_case |
| m3 | pass | Each option has its pros and cons |
| m4 | pass with finding | Links resolve except the model review (F13) |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | New files in `docs/decisions/`, `docs/02-design/`, `cad/assemblies/` |
| B3 | pass | Nothing generated in `git status`; renders go to `build/` |
| B4a | n/a | No scenario changed |
| B4b | pass | The model cites K-xx, R-xx, SC-xx through the ADRs it traces to; no part yet |
| B5 | pass | The choice has its ADR |
| B6 | pass | Nothing sensitive |
| M1 | pass | Names follow the rules |
| M2 | n/a | Not committed yet; see F14 |
| M3 | pass | Millimetres, newtons, snake_case; no repeated literal found in the diff |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG "Added" entry present |
| M6 | pass | No out-of-scope feature |
| M7 | n/a | No third-party material |
| M8 | pass | R-37 and S-97 are new IDs |
| M9 | n/a | No new H-xx yet |
| M10 | n/a | No traceability matrix yet |
| M11 | n/a | No branches |
| m1 | pass with finding | F13 |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass | No trailing whitespace seen; final newlines present |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **What the work does well.** Placing the drive in a model before the
  shaft plate is cut was the right order: it found that ADR-0030's layout
  had no room, before any part depended on it. The map of free regions
  (study §2) is a useful tool for the later slices. The width stack
  beside C1 is worked to a tenth of a millimetre, and every margin is
  shown, not hidden. All 13 breaking runs fire.
- **The worm shaft** runs about 520 mm along the depth (from the handle
  chain at x 28 to the cross chain at x 549). Its bearings and its
  deflection under the wheel's mesh force are for the shaft plate's
  slice. The study could name it among the open points.
- **For the maintainer:** the riskiest part of this layout is not the
  second worm. It is the couplers (F2). They are new to the project and
  untested, and they now sit in the path that holds the load. A
  one-coupler bench test, an 08B strand under tension and a sprocket
  pushed against it under torque, would settle it cheaply before the
  mock-up of a column pair.

## Producer's corrections

The ADR file was renamed `0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md`; this report's links were updated to the new name, nothing else in it.

| ID | Done |
| --- | --- |
| F1 | ADR-0039 now decides only how the two sides are driven and linked (S1 to S4). The couplers and the link chain (L, T) are a proposal in the study, with open points for a coupler study; the crank is a provisional consequence, noted in ADR-0030. |
| F2 | Accepted as the reason for F1: the study (F2, items 1 to 4) says the couplers cannot yet be shown to carry torque without a guide or idlers, and R-37 and section 6 put this first in a coupler study before the shaft plate's slice. |
| F3 | S4 added and weighed. Its sprocket, on a shaft 25 mm behind the trays, reaches x 559.3 with 9 teeth (558.05 with 8), past the back allowance at 558; it comes back if the allowance shrinks. |
| F4 | 125 mm now 18.18 N (with three couplers, F6 of the model review) in the ADR, the study and the ADR-0030 note. 23.69 % is what the model's K-02 assert prints for a strip 3.75 mm wider (`-D shaft_plate=9.75`), confirmed by the model review; kept, now said to come from that assert. T2's breach of D-16's 84 mm is stated. The standoff claim is removed. |
| F5 | Link sprockets now 9 teeth, the project's rule; the worm shaft moves to y 801.7 so the sprocket clears the top. S-97 updated with the iwis page you opened. Bore and key, C1's cantilever, the holding path and the second chain size are open points of the coupler study (study F3). |
| F6 | K-12 added as a driver; the second worm set and the chain are stated as not yet costed, for part 2's bill of materials. |
| F7 | "Face inward" removed. The study states both orientations' costs (hubless plate wheels, the link chain at 15.3 mm against attachments at 17.6 mm, the column sprockets' hubs), for the pin-bracket slice. |
| F8 | The crank is provisional, with its 1 % margin, the one-more-stage caveat and the 0.85 m/s hand speed stated; the handle's place is left to part 2. |
| F9 | D-17, K-01, the glossary and `mechanism.md` (table and time budget) updated. ADR-0039 says ADR-0022 was decided by the maintainer and that its choice of a self-locking worm stands. |
| F10 | The timing is now an open point with its tolerance stack to do (1/9 of a worm turn, about 1.2 mm, against 2 mm fork play). |
| F11 | A broken cross chain is a Bad consequence; the bottom cross chain is gone with the transfer line (part 2). |
| F12 | One cross chain, decided. The worm set's type is ADR-0030's; `mechanism.md` keeps only the choice of supplier for part 2. |
| F13 | The model review is in, with its corrections. |
| F14 | The joinery note goes into its own commit. |

