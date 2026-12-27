# Review: ADR-0042, the routed aluminium shaft plate, and parts slice 3 (architecture-and-adr)

- Date: 2026-12-27
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: `docs/decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md`;
  the section "Slice 3: the shaft plate and the column line's mountings" of
  `docs/02-design/parts.md`; the amendment note at the end of
  `docs/decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md`;
  the note at the start of section 5 of `docs/02-design/column-line.md`;
  R-37, R-39 and S-99 in `docs/00-framing/risks.md`; the index row in
  `docs/decisions/README.md`; the CHANGELOG entry. Read for context:
  `cad/parts/shaft-plate.scad`, `cad/lib/drive.scad`, `cad/lib/parameters.scad`
  (diff), `cad/assemblies/bill-of-materials.scad` (diff),
  `docs/00-framing/README.md`, `docs/02-design/column-line.md` (G4, sections 3
  and 5), ADR-0031, ADR-0040, ADR-0041, `features/` (SC-28, SC-42), the
  review of ADR-0041.
- Verdict: changes required

## How the figures were checked

All runs used `carousel-dev` with `openscad --hardwarnings` from the
repository root, writing to `build/review-adr/`. Two scratch files under
`build/review-adr/` include `shaft-plate.scad` and echo its internal values
(C3's floor share, the z stack, the sprocket radii).

| Run | Result | Document claim |
| --- | --- | --- |
| `shaft-plate.scad`, defaults | no ERROR or WARNING; 31 CHECK lines pass; plate 533 × 682 mm, 5.80 kg, face at z 102.3 | ADR, parts.md, CHANGELOG ("31 checks"): match |
| loads | top idler 833.8 N, bottom idler 111.8 N, C1/C2 550.4 N, C3 1525.5 N | ADR context table: match |
| figures table of parts.md | 3.1 mm floor; 1.75 d; 14 mm bite; 81.5 N/mm²; 3792 / 5202 N; 1251 / 1960 N; 1144 / 1960 N; 825.5 / 1000 N; 2841 / 3815 N; 15 / 15.534 mm; 12.81 mm; 2 mm; 57.1 / 76.7 N/mm²; 3123 / 3468 N; sleeves 5 mm; shoulders 12 and 30 mm, shims 2.4 and 1.1 mm | all match, except the shim limit (F13) |
| the 13 breaking runs in the model's header | each stops with ERROR, with the message its comment names | "13 breaking runs": match |
| C3's support, from the model's own formula | floor 944.3 N of 1525.5 N: the bridge takes **38 %** | ADR: "about 45 %" (F10) |
| z stack | shoulder seats at z 96.3 (disc, blocks) and 105.2 (C3, on the track's floor); plate back face 108.3; bearing centre 89.9; coupler and idler teeth z 86.3 to 93.5 | used in F1, F2 |
| clamp screws against the sprockets | sprocket pitch radius 26.53 mm, tip about 30.3 mm; clamp screws 30 mm from the stub (± 4 or ± 6 mm of travel); an ISO 4762 M8 head (13 mm, 8 mm high) on its 1.6 mm washer spans z 86.7 to 94.7 | not checked by the model (F1) |
| `drive-layout-2d.scad` with `backing_depth = 30` | 30 checks pass; guide 12.81 mm clear of the other strand | consistent |
| `scripts/bom.sh` | `build/bom.md` written; 46 rows; K-08 check: M8, M4, wood 3.5; tool types hand drill, hex key, screwdriver; P-14 to P-20 and H-16 to H-28 quantities match parts.md (H-17 20, H-18 24, H-23 24, H-24 22, H-25 24, H-08 48, H-16 1.3 m²) | match |

Sources checked on the web, 2026-12-27:

- Ganter ISO 7379 datasheet (edition 4/2026),
  https://reiman.pt/pub/media/technical_data/GANTER/datasheets/ISO%207379.pdf,
  read with `pdftotext`: row `ISO 7379-10-M8-16: 10, M8, 16, 16, 13, 7, 5`
  (d1, d2, l1, head d3, thread l2, head height l3, A/F). Ganter stocks
  d1 = 10 from 16 to 100 mm.
- fasten.it ISO 7379 table, https://fasten.it/en/norms/norm/iso_7379: for
  d1 = 10, head 16 mm, head height k 7 mm, b max 13.25 mm, socket 5 mm.
- RS Pro M8 × 12 mm shoulder bolt, ISO 7379, 12.9, RS 124-7267,
  https://int.rsdelivers.com/product/rs-pro/rs-pro-m8x-12-mm-shoulder-bolt/1247267
  (from search results): shoulder 10 mm, shoulder length 12 mm, overall length
  32 mm, which is 7 + 12 + 13. So the 12 mm length is a catalogue part, and
  the thread is 13 mm long.
- The 6000's and 608's static ratings (1.96 and 1.37 kN) agree with the
  reviewer's knowledge of the SKF catalogue; not opened.

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1 | B3, M2 | blocking | ADR "Decision outcome", Stubs; parts.md "Made parts" P-15, P-16; `shaft-plate.scad` (no check) | **The blocks' clamp screws stand inside the sprockets.** Each coupler and tension block has its two M8 clamp screws 30 and 48 or 50 mm from its stub, along the block. With the travel, the nearer screw is 24 to 36 mm from the sprocket's centre. An ISO 4762 M8 head is 13 mm across, so its inner edge comes 17.5 to 29.5 mm from the centre: inside the 13-tooth plate wheel, whose tips reach about 30.3 mm and its roots about 22 mm. Across the width, the head and its washer span z 86.7 to 94.7, and the teeth z 86.3 to 93.5. The sprocket's face stands only 2.4 mm (the seat's shims) off the block. So every bottom idler and C1 and C2 would hit their own block's clamp screws. The model checks the blocks against the guides, the strands and each other, but never the screws' heads against the sprocket that turns over them. | Move the clamp screws out of the sprocket's disc: at least tip radius + head radius + travel + clearance from the stub (30.3 + 6.5 + 6 + 2, about 45 mm, for the tension blocks), lengthening the blocks; or turn the blocks so that their screws lie outside the loop's sprocket. Add a check in the model of every clamp screw's head and washer against each sprocket's tip circle within the shared z range, and a breaking run. |
| F2 | B3, M2, B4 | blocking | ADR "Decision outcome" (Stubs, C3); parts.md "Assembly of a side" steps 1, 5; `shaft-plate.scad` (`stub_head`, no thread length) | **The shoulder screws' 13 mm thread is not modelled, and it does not fit.** An ISO 7379 10 × M8 has a 13 mm thread past its shoulder (Ganter, fasten.it, RS 124-7267: 32 mm overall = head 7 + shoulder 12 + thread 13). (a) Top idlers: disc 6 + plate 6 = 12 mm, so the screw's end stands 1 mm proud of the plate's back face, into the carcass side, and the plate cannot lie flat. (b) Blocks: the stub is threaded into its 6 mm block, then runs 7 mm on, through the plate and 1 mm into the carcass. The plate has no hole or slot under the blocks' stubs (`m8_holes` holds C3, the discs and the clamp holes only), so the blocks cannot sit on the plate at all; a slot as long as each block's travel would be needed. (c) C3 seats on the track's 3.1 mm floor: its thread runs about 9.9 mm into the carcass side, which needs a blind hole drilled into the customer's cabinet. It also has only 3.1 mm of thread in the plate, preloaded against the bridge through its head, which the model does not check. | Add the thread length (13 mm) as a parameter and check every stub's end against the plate's back face. Cut a slot through the plate under each block's stub, as long as its travel, and check it against the reliefs, the track and the wood screws. For C3, either seat it so its thread ends within the plate, or state and model the hole in the carcass side (and add it to the instructions and SC-25). Check C3's thread in the floor under its preload. Fix `stub_head` to [16, 7]. |
| F3 | B3, M1 | major | ADR "Consequences", first Good; R-39 ("1 mm allowed"); ADR drivers ("so the couplers stay in phase") | **The phase tolerance the ADR rests on is not the one column-line.md gives, and C3 is left without an adjustment.** The ADR says a hand-drilled plate would not hold the couplers "to the 1 mm that column-line.md allows". column-line.md G4 checks the misfit within ±0.2 mm, and moving a coupler by δ changes the misfit by 2δ: about ±0.1 mm on the coupler's height. With the blocks, C1 and C2 are re-phased by sliding, so their holes need no accuracy; only C3 (and the guides) depend on hole positions. C3 has no adjustment, and the R-39 fallback ("the phase set by the blocks' slots") cannot phase C3. Also, option A drills its holes by hand too, from spot marks, so the gap between A and a template is smaller than the ADR implies. | Replace "1 mm" with the figure column-line.md supports (±0.2 mm misfit, about ±0.1 mm on C3's height), in the ADR and R-39. Say that C1 and C2 are phased by the blocks and that only C3's hole and the guides rely on the router. Say how C3 is phased if its hole is off (for example a slotted C3 bridge and stub, or a bench check of the spot mark before drilling), and that the template fallback does not cover C3. |
| F4 | B2 | major | ADR "Considered options"; H-16 | **The alloy is not weighed.** EN AW-5083 O/H111 (Rp0.2 at least 125 N/mm², S-99) is soft; in that temper it is known as gummy on a router. EN AW-6082-T6 is the other common plate and bar alloy, routes more cleanly and has about twice the proof strength (about 250 N/mm², reviewer's knowledge, to check against EN 485-2). It would roughly double every thread capacity in the figures table, where the margins are thin (bridge screws 3.12 of 3.47 kN, top idlers 3.79 of 5.20 kN, clamp screws 2.84 of 3.82 kN). Lowered from blocking: it is a sub-choice of option A and would not change A against B to E. | Add the alloy as a weighed sub-choice (5083 O/H111, 6082-T6, perhaps 5754 as the BOM alternative already names), with strength, routing and price; choose one and give the reason. |
| F5 | M1, M2 | major | ADR "Consequences", "Confirmation" ("the threads in the plate"); parts.md figures table | **The threads in soft aluminium are a central weakness, and it is only partly stated or checked.** Every M8 thread is limited by the 6 mm plate: 6 mm for the stubs (0.75 d), 4.4 mm for the clamp screws (0.55 d), 4 mm for the bridge (0.5 d), 3.1 mm for C3 (F2), against the usual guidance of about 1.5 to 2 d in aluminium. The guides' M4 × 20 screws have 4 mm (1 d) in the plate and are not checked; the "guides" checks are geometric only. A stub's shoulder bears on the aluminium disc or block over an annulus of about 23 mm² (10 mm shoulder, 8.4 mm bore): 2.5 kN of preload gives about 108 N/mm², near 5083-O's proof strength, before tipping; the shoulder would embed and lose its preload, and the stub would work loose. The coupler blocks' friction also rests on preloaded threads re-tightened at every re-phasing. ADR-0031 rejected aluminium partly because "M8 threads in aluminium wear with repairs"; ADR-0042 does not answer that. | State the thread engagements and the shoulder's surface pressure as Bad consequences. Add checks for the guides' M4 threads, C3's thread and the shoulders' surface pressure (or put a steel washer under each shoulder). Link ADR-0031's argument and say why it no longer applies, or what mitigates it (alloy, F4; helical inserts from the start). |
| F6 | B1 | major | ADR title and first lines; ADR-0040 amendment note | **Three further decisions are made without options.** The ADR amends ADR-0040 on the bearing size (6000 on 10 × M8 instead of 608), on the coupler mounting (a block alone sliding past fixed long guides, instead of ADR-0040's bracket carrying the coupler and its guides together) and on the guide's shape. None has its options weighed in ADR-0042; the reason for the 6000 (a 608 needs an 8 × M6 shoulder screw, a fourth screw size under K-08) appears only in ADR-0040's note. Lowered from blocking: the ADR states the amendments openly at its top, and the bearing change follows from K-08. | Add a short "Mountings" part to the options, with the alternatives and the reason for each choice: 608 on 8 × M6 against 6000 on 10 × M8 (K-08); a bracket carrying coupler and guides against a sliding block with fixed 38.1 mm guides; a 10 mm strip against a lip on a pad. Or record them in a separate ADR. |
| F7 | B3, M1 | major | ADR "Decision drivers", "Consequences" (last Bad), option B | **Cost is not weighed.** K-12 caps a unit's materials and bought parts at 300 EUR. The BOM buys 1.3 m² of 6 mm aluminium, about 21 kg (1.3 × 6 × 2.66), plus 24 bearings and 22 shoulder screws in 12.9. That is likely a large share of K-12, and option B's "cheaper" is not quantified. | Add K-12 to the drivers; give an estimate of the plate's cost (sheet or cut-to-size panels of 2 × 533 × 682 mm, about 0.73 m²) against option B's; state the share of K-12 as a Bad consequence. |
| F8 | M1, B5 | major | ADR Good consequence "a bearing comes out with its stub, a hex key"; parts.md "Repair", "A bearing" | **The bearing repair does not hold with the trays in place, and it needs a further tool.** A top idler carries 834 N, both strands of a loaded loop, and C1, C2 and C3 hold the columns' weight through the meshes. Taking a stub out "from the tray side" while the trays hang on it frees or drops that loop (SC-06, R-37). Slackening the bottom tension block does not unload a top idler or a coupler. Also, "press the bearing out and the new one in" needs a press or a vice and drift, a repair tool that K-08 counts ("assembly and repair tools"), while the BOM's three tool types are already used. So "K-08 holds" and the 15 minutes of K-07 are not shown. | Say in the repair how the loop is unloaded or locked before a loaded stub comes out (for example a lock pin through the loops, or the trays brought to a rest position), or that a top idler or coupler bearing needs the trays out. Say how the bearing is changed without a press (a slip fit with a retaining ring, or the sprocket and its bearing replaced as one bought or pre-assembled spare), or count the press against K-08. |
| F9 | B4, m4 | major | ADR "More information" (no source); S-99 | **The decision's catalogue facts are not sourced in the ADR, and S-99 has errors.** The ADR cites no source for the alloy, the shoulder screws or the bearings; S-99 says "not opened". Checked: the ISO 7379 10 × M8 head is 16 × 7 mm, not 16 × 10; the thread length (13 mm), which F2 hinges on, is missing; Ganter stocks d1 = 10 from 16 mm, but RS 124-7267 is a 12 mm length, so H-17 is a catalogue part; ISO 898-1 gives 12.9 a nominal yield of 1080 N/mm² and a least of 1100, so "least yield 1080" is slightly off (conservative). Lowered from blocking: F2 carries the part that matters. | Cite S-99 in the ADR's More information. In S-99, give the head as 16 × 7, the thread length 13 mm, and the sources read (Ganter datasheet 4/2026, RS 124-7267, a bearing maker's catalogue page for the 6000, EN 485-2 for the alloy), with dates. |
| F10 | m3 | minor | ADR "Decision outcome", C3 ("The bridge takes about 45 % of C3's load") | The model's own formula gives the floor 944 N of 1525 N, so the bridge takes 38 %. | Write "about 40 %" or "38 %". |
| F11 | M6, B5 | minor | `risks.md` R-37 mitigation ("locate the guides by dowels"), R-38 mitigation ("each coupler and its guides on one bracket in a slot"); ADR-0040 line 119; column-line.md section 5 points 1 and 2 | **Stale mitigations.** ADR-0042 locates each pad in a 0.6 mm pocket, not by dowels, and slides the coupler alone past fixed guides. R-37, R-38 and ADR-0040's mitigation list still give the old scheme; column-line.md keeps the old points 1 and 2 under the new note ("608 bearings", "slotted bracket, located by dowels"). | Update R-37 and R-38; add "dowels replaced by a pocket" to ADR-0040's amendment note; mark the superseded sub-points of column-line.md section 5 inline. |
| F12 | B5 | minor | ADR Bad consequence (fallback); R-39; parts.md open points | **The fallback breaks the delegation's constraint.** "The track milled elsewhere" (by another workshop) is a special order, which the delegation excludes. Only "a raised link chain" stays within it. | Say so: the in-constraint fallback is a template-drilled plate with the link chain raised off it; milling elsewhere would need the maintainer's agreement. |
| F13 | m3 | minor | parts.md figures table, last row; BOM H-22 | The table gives "at most 1.5 mm of shims under a head" for all stubs; the model allows 1 mm for the idlers and blocks, 1.5 mm for C3. The BOM sells H-22 as "0.1 to 1 mm" shims, while the seat needs 2.4 mm and `parameters.scad` says "0.1 to 2 mm". | Write "1 mm (1.5 mm for C3)"; align H-22's range with the parameter. |
| F14 | M9 | minor | `docs/02-design/README.md` | The design index's parts.md row still lists slices 1 and 2; neither slice 3 nor ADR-0042 is listed. | Add slice 3 and ADR-0042 to the index. |
| F15 | m3 | minor | parts.md P-14 process; `shaft-plate.scad` comment at `seat_block` | P-14's process does not name countersinking the 20 wood-screw holes in the aluminium. The model's comment says the blocks "stand in 1 mm pockets", but `block_pocket` is 0. The 6000's 26 mm outside diameter must be bored into each idler and coupler sprocket, which a catalogue plate wheel does not have and the reference fablab has no lathe for. | Add the countersinks; fix the comment; list the 26 mm bore as an open point for the drive's slice (finished-bore sprockets or another way), since ADR-0042 sets it. |
| F16 | m3 | minor | ADR Good "K-11 holds" (implied by the router check) and last Bad | K-11 also asks the sheet parts to nest on at most 2 stock sheets. The ADR checks only the router's area; the aluminium is one more stock sheet. | Say how the aluminium counts against K-11's sheet limit, or that the limit is for plywood only. |
| F17 | m1 | minor | ADR | 1412 words, about two pages. | Move the per-part detail to parts.md and keep the ADR to the choice, its drivers and its consequences. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | fail (lowered to major) | The title states the plate's choice; the ADR also makes three amendments to ADR-0040 without options (F6). |
| B2 | fail (lowered to major) | Five real options, including "no plate"; the outcome names A. The alloy is not weighed (F4). A plate cut by an outside laser or waterjet service is excluded by the delegation's "no special order"; the ADR could say so in one line. |
| B3 | fail | The mountings do not fit as described (F1, F2); the phase argument rests on a wrong tolerance (F3); cost not weighed (F7). |
| B4 | fail (lowered to major) | No source cited in the ADR; S-99 not opened and partly wrong (F9). |
| B5 | pass, with notes | No contradiction with a framing constraint or a non-superseded ADR as written; the fallback (F12), the K-08 repair tool (F8) and stale mitigations (F11) need wording. |
| M1 | fail | The thin coupler-block margin, the router risk, the wood screws' bite and the new stock are stated honestly. Missing: thread engagement and shoulder pressure (F5), cost (F7), the repair under load (F8), C3's phase (F3). |
| M2 | fail | The 31 checks and 13 breaking runs are true. The confirmation claims "the threads in the plate" and "the guides" are checked; the guides' and C3's threads, the shoulders' pressure, the clamp screws against the sprockets and the stubs' thread length are not (F1, F2, F5). |
| M3 | pass | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`; the first lines name the delegation of 2026-12-26 and the amended ADR-0040, Claude's own; no maintainer decision reversed. |
| M4 | pass | Row 0042 in the index, `accepted`. |
| M5 | pass | Context and drivers link K-02, K-07, K-08, K-09, K-11, K-15, C-03, ADR-0040, column-line.md, R-37, R-39, S-91. K-12 missing (F7). |
| M6 | pass | ADR-0040 keeps its text and carries a dated "Amended by ADR-0042" note; ADR-0042 links back. Stale mitigations in F11. |
| M7 | pass, with note | Repairability (K-07) and catalogue stock are drivers; availability from several suppliers is shown only in the BOM's alternatives (5754, any maker's 6000, any ISO 7379). |
| M8 | n/a | mechanism.md not in this deliverable. |
| M9 | fail (minor) | Rough figures show their inputs in the model and are marked as estimates; the design index is not updated (F14). |
| m1 | fail | About two pages (F17). |
| m2 | pass | File name, number 0042, P-14 to P-20, H-16 to H-28, R-39 and S-99 are unique, consecutive and cited; units in mm, N, kg. |
| m3 | pass, with notes | Each option has its pros and cons; F10, F13, F15, F16 are small fixes. |
| m4 | fail | No source in the ADR (F9). All relative links and anchors resolve (`#success-criteria`, `#constraints`, `#register`, `#sources`, the ADR and design files). |

## Notes outside the checklist

- The maintainer asked whether the whole will be stable or "a bit wobbly".
  On this slice, the stiffness of the stubs themselves is not a concern (the
  top idler's stub works at 82 of 720 N/mm², with a 6.4 mm lever). What
  could make it wobbly is how they are held: preload in short threads of soft
  aluminium, shoulders bearing on that aluminium, and coupler blocks held by
  friction (F2, F4, F5). A stiffer alloy and steel washers under the
  shoulders would remove most of that doubt.
- The ADR's first Good consequence and option B's con suggest that only a
  router places holes accurately; a router's spot marks drilled by hand on a
  drill press typically land within a few tenths of a millimetre, so the
  real gain of the router here is the track, the slots and the pockets, which
  is the stronger argument and could lead.
- The CHANGELOG entry is accurate against the model and the BOM (31 checks,
  13 breaking runs, part and item IDs, `backing_depth` 30 mm).

## Producer's corrections

| ID | Correction |
| --- | --- |
| F1 | Clamp screws moved to 48 and 52 mm from the stub and beyond, with a head-to-tip check and a breaking run. |
| F2 | The idler, C1 and C2 stubs are now DIN 7984 low-head M8 screws on sleeves, picked from catalogue lengths, none through the plate (a 1 mm relief under each block stub); C3's ISO 7379 thread sawn to 5 mm in a full-plate core, its preload checked; `c3_head` is [16, 7]. |
| F3 | The phase argument is withdrawn: C1 and C2 are phased by their blocks, and C3 needs no re-phasing (column-line.md G4). The accuracy that counts is C3's guides' pockets (0.06 mm margin on the press-in), now a driver, a Bad consequence, and in R-38 and R-39. |
| F4 | EN AW-6082-T6 chosen against EN AW-5083 as a weighed sub-choice; parameters, model, BOM and S-99 follow. |
| F5 | A Bad consequence on the threads, answering ADR-0031; checks added on the guides' M4 screws and the shims' pressure on their seat (33 N/mm²; the shoulder's 108 N/mm² is gone with the shoulder screws). |
| F6 | A "Mountings" table in ADR-0042 weighs the stub, the bearing, the tension and phase holding and the guides; ADR-0040's amendment note lists every point that no longer holds. |
| F7 | K-12 is a driver; a Bad consequence and R-40 give an estimate (200 to 400 EUR of aluminium against 300 EUR, steel about 70 to 100 EUR), with S-100's search results; a quote comes first. |
| F8 | The repair is reworded: the spare is a sprocket with its bearing pressed in at the fablab, so no press in the kitchen; a top idler's or coupler's loop must be unloaded first, an open point (R-37). |
| F9 | S-99 corrected (head 16 × 7, thread 13 mm, 12.9 at 1100, the three pages you read, dated) and cited in ADR-0042. |
| F10 | 38 %. |
| F11 | R-37, R-38, ADR-0040's note and column-line.md §5 updated; §5's old points replaced and renumbered. |
| F12 | The milled track is called a special order; the fallbacks within the delegation are the template and the raised link chain. |
| F13 | Shims are now 10 × 14 in a computed stack; parts.md and the BOM agree. |
| F14 | `docs/02-design/README.md` lists slice 3 and ADR-0042. |
| F15 | The countersinking is in P-14's process; the stale comment is gone; the 26 mm bore (0.5 mm offset) is an open point for the drive's slice. |
| F16 | Stated as a Bad consequence and an open point for the maintainer: K-11 as written counts the panels as a third sheet. |
| F17 | Not met: the record grew to about 1650 words with the corrections above (the mountings, cost, threads and repair). The per-part figures and procedures stay in parts.md. |
