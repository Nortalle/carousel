# Review: ADR-0031 (lugs and side frames, revised) and ADR-0033 (transfer rails), with their design and framing changes (architecture-and-adr)

- Date: 2026-12-26
- Reviewer: subagent, skill `architecture-and-adr` (with the
  `project-conventions` checklist where it applies)
- Inputs: the uncommitted changes:
  `docs/decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md`
  (revised, renamed from `0031-make-the-lugs-side-frames-and-transfer-rails-from-stock-steel-and-plywood.md`);
  new `docs/decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md`;
  the note in ADR-0028; `docs/decisions/README.md`; `docs/02-design/parts.md`;
  `docs/02-design/README.md`; the changed lines of `docs/02-design/mechanism.md`;
  `docs/00-framing/risks.md` (R-30, R-31, S-85, S-88); `CHANGELOG.md`.
  For checking: the previous review `docs/reviews/02-architecture-and-adr-0031.md`
  (F1 to F13); `cad/parts/{lug,frame-bracket,side-frame,top-lug-rail,runner-rail}.scad`,
  `cad/assemblies/{tray-side-3d,bill-of-materials,drive-train-2d,side-view-2d,side-strip-plan-2d}.scad`,
  the diffs of `cad/lib/parameters.scad` and `cad/assemblies/side-view-2d.scad`;
  the framing (`docs/00-framing/README.md`, `scope.md`, `risks.md`, glossary);
  ADR-0023, ADR-0026 to ADR-0030, ADR-0032; `docs/02-design/tray-support.md`;
  `CLAUDE.md`; the `architecture-and-adr` and `project-conventions` skills.
- Verdict: **changes required**. The revision does most of what the first
  review asked. The record is split, the tape is gone, three screw sizes
  are counted, C-03 and K-11 are stated openly, the fit play is in the
  side view, and every figure in both ADRs matches the models. Every
  breaking run stops as documented. One blocking gap remains, in ADR-0033:
  the plain alternative of putting the sliding pad on the lug, on a dry
  steel rail, is not weighed (F14). The producer's own correction plan
  named that option. Several majors also need work:
  - the K-03 margin depends on grease that nothing specifies or
    maintains (F15);
  - it depends on a 2 kg tray mass that the new parts already exceed (F16);
  - repair and wear-part access behind the guard is not shown (F17);
  - the runner rail has no height adjustment, with 0.023 mm left (F18);
  - a rail-bracket screw pierces the guard band (F19);
  - K-08's "tool types" is read as assembly tools only, without saying so
    (F20);
  - the cost and the sale form of the steel angle are still unsourced
    (F21).

## Checks run

1. Rendered with `build/probe/gate.sh` (OpenSCAD `--hardwarnings` in
   `carousel-dev`): `lug.scad` (8 checks), `frame-bracket.scad` (2),
   `side-frame.scad` (3), `top-lug-rail.scad` (3), `runner-rail.scad` (3),
   `tray-side-3d.scad` (1), `bill-of-materials.scad` (4),
   `drive-train-2d.scad` (7), `side-view-2d.scad` (31),
   `side-strip-plan-2d.scad` (9). No `ERROR` or `WARNING` in any log.
2. Figures of the ADRs against the logs. All of these match:
   - **Lug:** 96.4 mm long leg; rail case 40.2 N/mm² against 156.7; sag
     0.0454 mm (steel) against 0.05, and 0.0893 mm with the wall's give
     (open); out-of-plane bending 0.638 mm (open); wall 2.89, 4.64 and
     1.94 N/mm² against 5; loads 56.7 N and 186.2 N, fork push 50.8 N;
     short legs 0.605 % of the volume.
   - **Side frame:** 218 × 134.6 mm, 0.0241 m², 0.107 kg; plate 13.9 mm
     above the wall; window bearing 1.22 and 0.69 N/mm²; tab give 0.0638
     against 0.08 mm, root 0.0283 mm (open).
   - **Top lug rail:** 145.6 N/mm² (93 %), sag 0.0723 mm (90 %), span
     75.07 mm, standoff flat bar about 0.101 mm against 0.02 (open).
   - **Runner rail:** 468 × 23.95 mm, 0.27 N/mm² against 4; brackets at
     96, 280 and 464 mm, 9.75 mm from the shaft brackets.
   - **Side view:** both margins 0.2726 mm against 0.25, with the lip play
     and the runner drop now 1.05 mm and the tilt allowance 4.1 mm.
   - **Plan view:** A2 strip 83.3 mm. `-D side_frame_thickness=9` fails at
     85.8 mm, as the ADR says.
   - **Drive train:** transfers 15.84 N against 17 N; K-01 61.2 s.
   - **K-02:** 24.45 %.
   - **Bill of materials:** 16 rows; K-08 counts 3 sizes and 2 tool types;
     K-09 finds no adhesive; K-15 finds the router and the laser.
3. Breaking runs. All 33 listed in the headers stop with the expected
   assertion: frame-bracket 4, lug 10, runner-rail 5, side-frame 4,
   top-lug-rail 4, bill-of-materials 2, tray-side-3d 1, and the drive-train
   runs `uhmw_friction=0.2` (17.07 N) and `slide_friction=0.2` (18.17 N).
4. Claims of ADR-0033 on friction:
   - `uhmw_friction=0.19` passes and 0.2 fails, so "reach 17 N when the
     UHMW-PE friction is 0.2" holds.
   - `-D uhmw_friction=0.25 -D transfer_ratio=1.8` passes with 16.95 N and
     K-01 63 s; 0.26 fails.
   - Greased-steel margin: `slide_friction=0.17` passes and 0.18 fails
     (17.24 N).
5. Sensitivity to the tray mass (F16):
   - `tray_mass=2.9`: transfers 16.64 N; the top lug rail 152.9 N/mm²
     (98 %) and 0.076 mm (95 %); lug sag 0.0477 mm (95 %).
   - `tray_mass=2.9 -D uhmw_friction=0.19` fails (17.28 N); 0.185 passes.
6. Model reading:
   - `runner-rail.scad`, `rail_bracket()`: the upright leg's hole is
     horizontal, through the 3 mm leg into the 8 mm rail (F19).
   - `parameters.scad`: `tray_mass = 2` is not derived from any part model
     (F16); stale comments (F24).
7. Sources (2026-12-26):
   - **S-83, BM Steel (opened):** the angle is sold as 6 m lengths at
     £138.52, 8.99 kg/m, grade S275JR. The page does not support "sold by
     the metre". ArcelorMittal was not retried (HTTP 429 in the previous
     review).
   - **S-84, Kerschgens (opened):** square bars to EN 10277 / EN 10278,
     3 or 6 m; no sizes listed, so 6 mm is not confirmed. The RS PRO page
     returned HTTP 503 again.
   - **S-88:**
     - PAR Group (opened): PE1000 sheet in 1 to 120 mm, 8 mm listed as
       manufactured. This contradicts S-88's own "8 mm not confirmed".
     - Plastock (opened): no thicknesses listed.
   - **S-85:** not reopened (withdrawn).
   - **S-87 (outside this deliverable):**
     - ElastaPro (opened): rolls and sheets, 0.5 to 9.5 mm, EU 1935/2004
       stated.
     - Polymax home page (opened): it states neither the 1 mm, the
       1.2 m nor the EU or FDA claims. A deep link is needed.
   - **Friction:** a web search found datasheet values for UHMW-PE against
     polished steel (static about 0.15 to 0.20, ASTM D1894), but none
     against wood.
8. Links: every relative link and anchor in the twelve changed Markdown
   files resolves. No document links to the old ADR-0031 file name any
   more, except the old review's history. `S-88` links to
   `risks.md#sources`, which resolves, but S-88 is not in that table (F22).

## Status of the previous findings

| ID | Status | Note |
| --- | --- | --- |
| F1 | partly resolved | K-06, IN-06, SC-16 and SC-49 are settled by D-18 and ADR-0032 (accepted): the tray stays in the unit, and a repairer removes it with tools. The second half of F1 is still open: how a repairer reaches the lugs, the frame and the rails behind the guard, with which tools, and in what time against K-07 (F17). |
| F2 | resolved (sizes); new issue (tools) | M4, M8 and 4 mm wood screws; the BOM asserts K-08. Its tool count leaves out every fabrication tool (F20). |
| F3 | resolved; new gap | The tape is withdrawn and the BOM asserts K-09; ADR-0028's strip on the bar is now an option. The pad-on-the-lug option is missing (F14). |
| F4 | resolved; size remains | Split into ADR-0031 and ADR-0033. Both are still over a page (F26). |
| F5 | resolved | C-03 is named as widened in ADR-0031 and parts.md; ADR-0027 is linked. ADR-0033 does not repeat it (F25). |
| F6 | resolved | K-11 is stated to fail with four thicknesses; the tray board is cited as T-19's spike value; Q-04 is the way out. |
| F7 | resolved; cost unstated | The side view counts the fit play. The lip play and the runner drop were raised to 1.05 mm and the tilt allowance to 4.1 mm; ADR-0031 does not say so (F24). |
| F8 | mostly resolved | The ADR-0028 note now covers the plate, the 9.5 mm layer, the bare rail and the standing runner rail. It omits 1 → 1.05 mm (F24). |
| F9 | not resolved | S-83 still says "sold by the metre"; 6 mm bar still not confirmed (F21). |
| F10 | resolved | The aluminium and printed-lug figures now say they scale the steel's 0.027 mm by the moduli; the rail-on-posts figure shows its inputs. |
| F11 | resolved | "within the frame's 0.08 mm share … the other 0.07 mm". |
| F12 | resolved | P-04 on the router, P-05 on the laser; the BOM asserts K-15. |
| F13 | resolved | R-31: "Step 2, mock-up", source "ADR-0031, own judgement". |

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F14 | B2 | blocking | ADR-0033 "Considered options", top lug rail | The well-known alternative of putting the slider on the moving part is missing: a UHMW-PE (or PTFE-filled) pad set into the lug's underside at the rail contact, sliding on the bare, dry steel bar. The producer's correction plan in the previous review named exactly this option ("a UHMW-PE pad in a groove under the lug on a bare steel top lug rail"). That plan also said "the PTFE and tape options recorded"; PTFE appears nowhere. The pad keeps the rail at 6 mm and needs no grease, which removes F15. It moves the wear to 24 small parts that change with a lug. It costs lug section under the rail contact and affects the resting height and the lead-in. The ADR also does not weigh the 1 mm of strip that its own context allows (rail at most 7 mm, bar 6 mm), for example a thin strip or a snap-on UHMW-PE cap profile from a conveyor catalogue. It compares only a 2 mm strip. | Add "UHMW-PE or PTFE pad in the lug's underside, dry steel rail" with its figures: lug stress with the pad's groove (`lug.scad -D`), pad bearing, the effect on the resting height and the lead-in in the side view, and dry UHMW-PE-on-steel friction from a datasheet. Add the 1 mm strip or cap. Then choose, tied to the drivers. |
| F15 | B3, M1, M5; m4 | major | ADR-0033 "Sliding face", consequences; H-11; parts.md "regreased with the chains" | Driver 2 (friction for K-03) is met only while the rail stays greased. The model fails K-03 from `slide_friction=0.18` (17.24 N); dry steel on steel is far above that. Nothing defines the maintenance the ADR relies on: (a) ADR-0027 leaves the chain lubricant open ("a dry or food-grade lubricant"), so "the grease the chains use" and "the chains' service interval" refer to nothing decided; (b) no interval, scenario or manual-protocol step covers regreasing; (c) the rail is behind the guard, and access is not stated; (d) in a kitchen, grease gathers crumbs and dust, which raise friction; (e) H-11's BOM alternative, food-grade chain oil, does not hold a film on a sliding rail like grease; (f) "NSF H1" cites no source. The ADR states that a dry rail fails K-03, so this is not blocking. But the gap behind it (no lubricant decision, no interval, no access) is not stated. | Either take the dry option of F14, or: decide the lubricant (it also settles ADR-0027's open point), give an interval and how the rail is reached, add the regreasing to the manual protocol and to K-07's repair list, cite a supplier page for NSF H1 grease, and drop chain oil as H-11's alternative. |
| F16 | B3, M9 | major | `parameters.scad` `tray_mass = 2`; ADR-0033 "Friction" and bad consequences ("10 % of margin"); ADR-0031 strength and sag; R-30 | The ADRs' margins rest on a 2 kg tray, an estimate from before any part was drawn. With slice 1 the tray is heavier. Estimate: 9 mm birch plywood, 680 kg/m³, floor 346 × 218 mm, sides about 0.8 × 218 × 134.7 mm, back 346 × 134.7 mm, front 346 × 15 mm, about 1.07 kg; four lugs 4 × 36.8 × (96.4 + 50 − 8) × 8 mm of steel at 7850 kg/m³, about 1.28 kg; two frames 0.21 kg; four brackets 0.07 kg; screws and mat about 0.25 kg. That is about 2.9 kg. With `tray_mass=2.9`: transfers 16.64 N; the UHMW-PE friction margin drops from about 0.2 to about 0.187 (4 %, not 10 %); the top lug rail goes to 98 % of its allowed stress and 95 % of its sag share; the lug's steel goes to 95 % of its share. Also, the runner and the tab that slide on UHMW-PE are laser-cut plywood edges (charred, cross-ply end grain). Datasheets give UHMW-PE against polished steel 0.15 to 0.20 static, so 0.18 on such an edge is not conservative. | Derive the tray mass in the model from the part masses (tray boards, lugs, frames, brackets, screws, mat) and assert `tray_mass` against it, or set it from that sum. Re-run every check. Restate the margins in ADR-0033, ADR-0031 and R-30. Say in R-30 that the sliding faces are laser-cut edges, and add a sanded or sealed edge, or a UHMW-PE runner strip on the frame, as a fallback. |
| F17 | M1, M5 (B5 lowered: D-18 allows tools and K-07's failure is not shown) | major | ADR-0031 "Repair"; parts.md "To take a tray out for a repair"; ADR-0033 "it is the wear part"; K-07 | The repair steps cannot be done as written in the unit. (a) The side frame sits between the guard (2 mm clear of it) and the rail, transfer and pin layers. It cannot slide off the lugs' free ends without crossing the chains and pins, nor towards the tray without crossing the guard. tray-support.md §1 says the tray, lugs and frames "form one block around the fixed guard". (b) The M8 heads face the 25 mm gap and the guard. A 5 mm L-key's short leg (about 25 to 28 mm, DIN 911, the reviewer's estimate, not checked) does not fit square to the wall in that gap. (c) The guard sheet's removal, its fixings and its tools are not mentioned. (d) K-07 lists the runner among the wear parts (15 minutes, unit in the cabinet). ADR-0033 calls the runner rail the wear part, but it sits under the bottom place, behind the guard, with screws on its outboard side. Neither ADR cites K-07 or estimates the time. The plywood runner edge of P-05 wears too, and replacing a frame needs a whole tray taken apart. This is the open half of the previous F1. | In parts.md, write the real sequence: which guard comes off and how, the tool for the M8 heads (a hex bit on a short holder, or screws from inside the tray), where the frame goes, and estimated times for the runner rail and a side frame against K-07. Cite K-07 in both ADRs' drivers. If K-07 cannot be met, state it as a consequence for the maintainer. |
| F18 | M1, B3 | major | ADR-0033 "Runner rail"; R-31; `runner-rail.scad` | The runner rail now stands on the carcass bottom with no height adjustment. The side view leaves 0.023 mm of the runner margin for every part height. R-31 lists the lip, the top lug rail and its standoffs, not the runner rail. The rail's own height errors exceed 0.023 mm: (a) the router cut of the 24 mm height; (b) the flatness of the carcass bottom over 468 mm; (c) the height difference between the carcass bottom and the bottom shaft brackets; (d) UHMW-PE's thermal expansion, about 1.5 to 2 × 10⁻⁴ per K (typical datasheet value, an estimate), so 24 mm × 2 × 10⁻⁴ × 10 K is about 0.05 mm. Along its 468 mm, the strip also grows about 0.9 mm per 10 K between three brackets screwed tight, which can bow it. | Add the runner rail's height to R-31, with a way to set it (shims under the rail, or slotted bracket holes and a feeler gauge, as for the lip). Give the brackets slotted holes along the rail for expansion. Or raise `runner_rail_drop` and count its cost in the tilt and K-02. State it in ADR-0033's consequences. |
| F19 | M2, B3 | major | `runner-rail.scad` `rail_bracket()`; P-06; H-08 (4 × 16) | The upright leg's screw goes across the width, through the bracket's 3 mm leg into the 8 mm UHMW-PE strip. A 16 mm screw leaves 13 mm in the rail, so its tip stands 5 mm beyond the rail's guard-side face: through the 2 mm clear band and into the guard. No check covers it, so "every check passes" misses a clash. A wood screw across an 8 mm strip also holds poorly. | Use a screw of at most 10 mm for the rail leg (a second length of the same size, so K-08 is unchanged), or fix the rail from below through the foot. Add a check on the screw tip against the rail's far face. |
| F20 | B5 (lowered: the metalwork tools are listed openly as widening C-03), B3 | major | `bill-of-materials.scad` K-08 check ("screw sizes and tool types for building and repairing"); ADR-0031 good consequence "two tool types … within K-08"; parts.md | K-08: "Building and repairing need at most 3 tool types". The check counts only the hex key and the screwdriver. The BOM's own rows name a metal saw, a file, a drill press, M4 and M8 taps and a countersink for P-01 to P-03 and P-06, plus the laser and the router. Building therefore needs at least six tool types. Reading K-08 as "assembly tools, not fabrication tools" is plausible. parts.md says "for assembly and repair", but the check's label and ADR-0031 say "building", and the reading is the maintainer's to confirm. | Label the check "assembly and repair". In ADR-0031, state the reading of K-08 and flag it for the maintainer, or propose a framing change (K-08 or a D-xx). Otherwise count the fabrication tools and report that K-08 fails. |
| F21 | B4 (lowered: the item exists, its form of sale is at fault), M1; K-12 | major | risks.md S-83, S-84; ADR-0031 "steel angle sold in lengths"; BOM H-01 "1 m" | S-83 still says "sold by the metre". The page sells 6 m lengths at £138.52 (8.99 kg/m, S275JR). Bought there, the 0.93 m the lugs need costs about half of K-12's 300 EUR, unless a seller of cut lengths is found. ADR-0031 has no cost driver, so K-12 is not weighed for a choice that may take half the budget. S-84 still does not confirm 6 mm square bar (Kerschgens lists no sizes; RS PRO returned HTTP 503). Grade: the BOM asks for S235JR; S-83's seller supplies S275JR (stronger, fine as an alternative). | Cite a seller of cut lengths of L 100 × 50 × 8, or price the 6 m length against K-12 and add K-12 to ADR-0031's drivers. Cite a page that lists 6 mm bright square bar. Correct S-83's wording. |
| F22 | m2, m4; M7 | minor | risks.md line 50 (S-88); ADR-0033 bad consequence on S-88; BOM H-10 alternative | (a) S-88 is a row of the risk register, between R-33 and R-34, not of the Sources table. Links to `#sources` find no S-88 there. (b) It says "8 mm not confirmed … pages not opened". The PAR Group page, opened by the reviewer, lists 8 mm PE1000 as manufactured, so ADR-0033's consequence "S-88 does not confirm 8 mm" is out of date. (c) H-10's alternative, PE300 with more friction, would fail the K-03 margin, since 0.2 already fails. Availability is not among ADR-0033's drivers. | Move S-88 to the Sources table, dated, with PAR confirming 8 mm. Update the consequence. Give an alternative that keeps the friction (another PE1000 seller, or 10 mm sheet if the layer allows), or state that PE300 needs the 1:1.8 fallback. Add availability to the drivers. |
| F23 | M9, m3 | minor | ADR-0033 "Top lug rail: steel bar with a UHMW-PE strip on top"; "Runner rail: a rail on posts" | (a) "with I scaling as the fourth power, … about 0.37 mm": the bar stays 6 mm wide in the rail layer, so I scales with the cube of the height. (6/4)³ = 3.4 gives about 0.24 mm, still three times the share, so the conclusion holds. (b) The rail on posts is computed "laid flat" (24 wide × 10 high, I = 2000 mm⁴, 0.83 mm, which checks). On edge (10 wide × 24 high, I = 11 520 mm⁴) it would sag about 0.14 mm. Its real drawbacks are the posts and the part count, not the sag. | Correct (a). For (b), compute the rail on edge, or give the real reason it was rejected. |
| F24 | M6, m2 | minor | ADR-0028 note; ADR-0031 consequence on R-31; mechanism.md table ("4 mm kept for the tilt", "Item height … 126 mm (125.7)"); `parameters.scad` comments | (a) To keep 0.273 mm, the lip play and the runner drop went from 1 to 1.05 mm and the tilt allowance from 4 to 4.1 mm. ADR-0028 still says "the tab runs 1 mm under a lip", and neither the note nor ADR-0031 states the change or its 0.1 mm of item height. (b) The model gives an item height of 124.6 mm (mat and tilt), but mechanism.md still says 125.7 mm and 4 mm. (c) `parameters.scad` still says "small angle brackets (H-07)" and `runner_rail_brackets = 3; // H-07`, but H-07 is withdrawn and replaced by P-06. `mat_thickness … (H-10, S-87)` should cite H-12. The `uhmw_friction` comment says "near 0.19" where ADR-0033 says 0.2 (0.19 passes, 0.2 fails). | Add "lip play and runner drop 1.05 mm, tilt allowance 4.1 mm" to the ADR-0028 note and ADR-0031's R-31 consequence. Update the mechanism.md rows. Fix the three comments. |
| F25 | M5, B5 (consistency) | minor | ADR-0033 front matter and context | ADR-0033 is `accepted`, but it rests on ADR-0031, which is `proposed`: the steel lug underside, the 186 N at 52.5 mm and the runner layer of the plate. ADR-0031 says the lug's fitting may change after the stiffness study. ADR-0033 also needs metalwork (P-03 sawn, drilled and tapped; P-06 sawn and countersunk), but it names neither C-03, nor Q-05, nor K-07. | Say in ADR-0033 that it depends on ADR-0031's lug, and that the rail checks are re-run if that changes. Name C-03 as widened (or point at ADR-0031's consequence) and K-07 for the wear part. |
| F26 | m1 | minor | ADR-0031 (about 2,300 words), ADR-0033 (about 1,600 words) | Both are over the one-page norm. ADR-0031 still repeats per-part strength and sag figures that parts.md and the models already hold. | Move the strength and sag bullets to parts.md (a per-part table) and cite them from the ADRs. |
| F27 | M9 | minor | ADR-0033 "Fixing"; `top-lug-rail.scad` thread check (5 ≥ 4) | Blind M4 holes "tapped 5 mm deep" from below in a 6 mm bar. A 3.3 mm tap drill's point and a tap's lead need about 6.5 mm of drill depth for 5 mm of full thread (estimate). That breaks through the sliding face, or leaves about 3.5 mm of thread. The check uses the nominal depth. | Specify 4 mm of full thread (1 × d is enough in steel) with a bottoming tap and a 5 mm drill stop. Check the screw lengths (M4 × 8 and × 16) against what the bar has under its sliding face. |

## Checklist results

### architecture-and-adr

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | ADR-0031: lug, side frame and joint, coupled by the A2 stack and the tab give, as the previous review asked. ADR-0033: two rails with the same question (stock and sliding face). Both titles state the decision. |
| B2 | fail | ADR-0033: the pad on the lug and the 1 mm strip are missing (F14); the rail on posts is weakly compared (F23). ADR-0031's option sets are real, and the aluminium plate is now weighed fairly. |
| B3 | pass with findings | Strength, stiffness and room are shown by the models. The friction driver is met only with grease that nothing defines (F15), and on a 2 kg tray (F16). K-08 holds only under an unstated reading (F20). Clashes and adjustment are missing (F18, F19). |
| B4 | pass with finding | The outcome rests mainly on the models, checked here. S-83 does not support "by the metre" and S-84 does not show 6 mm (F21). S-88 does support 8 mm, though it says it does not (F22). The friction values are estimates (R-30). |
| B5 | pass with findings | No contradiction left unstated with K-06 (D-18), K-09 or K-11. K-08 is read narrowly (F20); K-07 is not addressed (F17). ADR-0033 is accepted while it rests on proposed ADR-0031 (F25). |
| M1 | fail | Stated: C-03, K-11, Q-05, the open stiffness items, the margins, the grease (in part). Not stated: repair access and K-07 (F17), runner rail adjustment (F18), the K-12 cost (F21), the item height cost of 1.05 mm (F24). |
| M2 | pass with finding | All 33 breaking runs stop as documented. The open items print as INFO, as both ADRs say. The rail-bracket screw clash is not checked (F19). |
| M3 | pass | ADR-0031: `proposed`, ISO date, `decision-makers: Claude on its own recommendation`, a status note on why it stays proposed (the skill would have a delegated choice written `accepted`; holding it for a study is a stated, reasonable exception). ADR-0033: `accepted`, delegation stated in its first lines, the ADR-0028 details it changes named. |
| M4 | pass | Both rows with their statuses; the old title is replaced; the provisional list is empty. |
| M5 | pass with findings | ADR-0031 links C-03, K-08, K-09, K-11, K-15, AS-02, AS-04, D-18, Q-04, Q-05, ADR-0023, ADR-0026 to ADR-0030, ADR-0033. Both miss K-07 (F17) and K-12 (F21); ADR-0033 misses C-03 (F25). |
| M6 | pass with finding | ADR-0028 annotated, not rewritten; ADR-0033 links back. The note omits the 1.05 mm (F24). |
| M7 | pass with finding | ADR-0031: catalogue stock, alternatives, K-08 and K-09 as drivers. ADR-0033: repairability ("wear parts replaceable on their own") is a driver; availability is not (F22). |
| M8 | pass | No function reopened; mechanism.md points to parts.md, ADR-0031 and ADR-0033. |
| M9 | pass with findings | P-06 and H-10 to H-12 come after their functions are decided. The design README lists parts.md with both ADRs. Option figures (F23), tray mass (F16), thread depth (F27), stale mechanism rows (F24). |
| m1 | fail | Both over a page (F26). |
| m2 | pass with finding | 0033 is the next free number; P-06, H-10 to H-12 and S-88 follow on; H-04 and H-07 kept and marked withdrawn. S-88 is in the wrong table (F22). |
| m3 | pass with finding | Each option has its pros and cons. The rail on posts is weighed laid flat (F23). |
| m4 | pass with finding | Links resolve. S-83 wording, S-88 placement, no source for NSF H1 (F15, F21, F22). |

### project-conventions (where it applies)

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | All English |
| B2 | pass | Files in `docs/decisions/`, `docs/02-design/`, `cad/lib/`, `scripts/` |
| B3 | pass | Nothing generated in `git status`; `build/` ignored |
| B4a | n/a | No scenario changed |
| B4b | pass | Part models cite their P-xx and H-xx; parts.md and the BOM cite them (two stale H-07 comments and one wrong H-10, F24) |
| B5 | pass | Materials and bought-part families recorded in ADR-0031 and ADR-0033 |
| B6 | pass | Nothing sensitive |
| M1 | pass | The ADR renamed before acceptance with its number kept; every link updated |
| M2 | n/a | Not committed yet |
| M3 | pass | mm, N, N/mm², kg; snake_case; screw sizes and materials are named parameters |
| M4 | n/a | No skill changed |
| M5 | pass | CHANGELOG entry under Unreleased |
| M6 | pass | No out-of-scope feature; tray removal now matches D-18 |
| M7 | n/a | No third-party material |
| M8 | pass | H-04 and H-07 kept as withdrawn; no ID reused |
| M9 | pass with finding | Every H-xx has an alternative; H-10's would fail the K-03 margin and H-11's is not equivalent (F15, F22) |
| M10 | n/a | No traceability matrix yet (Step 3) |
| M11 | n/a | No spike or slice branch |
| m1 | pass | All relative links resolve |
| m2 | n/a | No placeholder README |
| m3 | n/a | No photos |
| m4 | pass | No trailing whitespace in the two ADRs |
| m5 | n/a | Applies to this report |

## Notes outside the checklist

- **Catalogue profiles for the runner rail.** UHMW-PE wear strips and
  guide profiles for conveyors are sold in lengths by several suppliers.
  They are a catalogue alternative to routing a strip from sheet, and may
  carry their own fixing grooves. The difference is small, so this is not
  a finding.
- **Grease migration.** H-11 is also applied to the lugs' undersides. The
  long leg passes through the tray wall slot, so grease can creep along it
  towards the slot and the tray. This is one more argument for F14.
- **The lug's wall boss** passes its check at exactly 6 mm against 6 mm.
  Any filing of the slot takes it under. A tolerance, or a fit trial in the
  confirmation, would help.
- **S-87:** this belongs to ADR-0032 and is outside this deliverable. The
  Polymax home page does not show the claims cited; a product page is
  needed. ElastaPro does state EU 1935/2004.
- **For the maintainer:** the figures are sound and the split is clean.
  Two choices deserve your look:
  - ADR-0033 relies on a greased steel rail behind the guard where a pad
    on the lug would run dry (F14, F15);
  - the margins already shrink with the real tray mass (F16).

## Producer's corrections

| ID | Correction |
| --- | --- |
| F14 | ADR-0033 now weighs "a dry steel bar with UHMW-PE pads in the lugs" with its figures (two 10 mm buttons per lug bear 2.5 N/mm² with the load factor, one would bear 4.9; the lug's section at the holes stays under 50 N/mm²; the rail drops 0.5 mm and the standoff keeps 3.5 mm), and "a 6 mm bar under a 1 mm strip or cap". The greased bar stays chosen: a pad groove needs milling steel, which neither the fablab nor the hand metalwork offers; pressed buttons hold by a press fit that UHMW-PE loses as it creeps, and a loose one falls into the chains; each button's pressing depth is a height error that cannot be set at a support with 0.27 mm of margin. The pads are recorded as the fallback if the grease proves a nuisance. PTFE was not weighed apart: it would be a pad material with the same fixing problem. |
| F15 | The grease is defined: registered NSF H1, checked in NSF's White Book (new source S-89), on the rail's top face only (not the lugs, against the migration noted), at assembly and each yearly service after wiping, or when the transfer stiffens. The guard slice must give access with K-08's tools within K-07. The chain lubricant stays ADR-0027's open point, decoupled from H-11; H-11's alternative is another NSF H1 grease. |
| F16 | The tray mass is 3 kg in `parameters.scad`, with its breakdown (boards 1.07 kg, lugs 1.28 kg, frames, brackets, screws, mat). Every check was run again. To give the transfers back a real margin, the transfer stage becomes 1:2 (ADR-0033, a change to ADR-0030): 12.5 N against 17 N, holding 0.25 on UHMW-PE or 0.27 on the greased steel, at 3 s of K-01 (64.2 s). The top lug rail is at 98 % of its stress and 95 % of its sag share, stated in ADR-0033. R-30 names the laser-cut edges and the fallbacks (sanded edges, pads). A derived and asserted tray mass is left for the tray slice, which draws the boards. |
| F17 | parts.md has a "Cleaning, service and repair" section: the runner rail is drawn out forwards along its groove (the groove now runs out at the front, with a stop screw), about 10 minutes with the side strip's front cover off; lugs, frames and brackets are not wear parts, their heads are out of reach in the unit (the 5 mm key does not fit the gap), and the tray comes out at the top place with the next slices' parts that block it. A worn side frame misses K-07: new risk R-35. K-07 is cited in both ADRs. |
| F18 | The runner rail stands in a groove with 2 mm of end play at each end for its growth along its length (0.94 mm over 10 K); its height growth (0.034 mm) and the lugs' rest sag (0.10 mm) are counted in the side view's runner margin, and the runner drop rises to 1.2 mm, giving 0.29 mm against 0.25. The base can be shimmed with a feeler gauge at assembly; R-31 lists the runner rail and its base. |
| F19 | The brackets and their crosswise screws are gone: the base's screws go down through the groove's floor, 13 mm into the 18 mm carcass bottom, checked in `runner-rail.scad`. |
| F20 | The BOM check is labelled "assembly and repair"; it reads the tool from each screw row and lists the making tools apart. ADR-0031 states the reading as Claude's, asks the maintainer to confirm it, and says that K-08 fails otherwise. |
| F21 | S-83 now gives BM Steel's per-metre price (£23.30 a metre for 3 to 5 m) and The Metal Store's 1.5 m lengths cut free of charge; ADR-0031 adds K-12 to its drivers and estimates the steel of slice 1 at 50 EUR. S-84 adds Lemvigh-Müller's 6 mm square bright bar, S235JRC+C. Both from search extracts, stated in the sources. |
| F22 | S-88 moved to the Sources table, with PAR's 8 mm stated; the H-10 alternative is PE1000 from another seller of S-88 (PE300 dropped); availability is among ADR-0033's drivers. |
| F23 | The 2 mm strip option scales with the cube (about 0.26 mm with the 3 kg tray); the rail on posts gives both sags and its real drawbacks (posts, fixings and one more height error). |
| F24 | The ADR-0028 note and ADR-0031 state the 1.05 mm lip play, the 1.2 mm runner drop, the 4.1 mm tilt allowance and the 0.1 mm of item height; mechanism.md and the parameter comments are updated. |
| F25 | ADR-0033 says it rests on ADR-0031's lug and is run again if the lug changes, names C-03 and K-07 in its context and drivers. |
| F26 | Partly done: ADR-0031's per-part strength and sag figures moved to a table in parts.md. Both records grew with the options and consequences that F14 to F21 asked for, and stay over a page. |
| F27 | The top lug rail's holes have 4 mm of thread, drilled 4.5 mm deep with a 3.3 mm drill, leaving 1.5 mm under the sliding face (checked); H-09 is M4 × 8 through the 4 mm flat bar. |
