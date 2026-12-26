# Review: 08B pitch, 08B transfer loops and derived dogs in the 2D models (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes to `cad/lib/parameters.scad`,
  `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad`,
  `cad/assemblies/side-strip-plan-2d.scad`; read against ADR-0025,
  ADR-0026, ADR-0027, `docs/02-design/mechanism.md`, sources S-74 and
  S-78 to S-80, and the earlier report `02-openscad-modeling-chain-pitch.md`
  (C1 to C9 and its "Producer's corrections").
- Verdict: **approved with corrections**. Every file passes the gate, every
  claimed check runs and passes, and the breaking runs fail as they should.
  The column-loop path is now continuous (C1 fixed), but the transfer loops
  still lay a 10-tooth polygon on a circle (O1). The models do not yet show
  the attachments and brackets that ADR-0027 relies on (O2), and `fork_half`
  is not tied to the attachment spacing (O3, see R1 and R2 of
  `02-architecture-and-adr-0027.md`). No blocking finding against the
  models themselves.

## Checks run

1. Gate in the image `carousel-dev`, output to `build/rev27/`:
   `openscad --hardwarnings -o build/rev27/<name>.echo` for
   `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
   `cad/assemblies/side-view-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`.
   Exit 0, no `WARNING`, no `ERROR` in any `.echo` (grepped).
2. Renders, the commands of the file headers:
   `side-view-2d.png` (`-D cycle=0 -D phase=0.75`, 1000 × 900) and
   `side-strip-plan-2d.png` (1200 × 900). Looked at both (see M4).
3. Log of the side view: 15 CHECK lines, all "ok": tray gap 26.4 ≥ 25;
   carcass gap 25; SC-01 order [2, 5, 4, 3, 0, 1]; column loops in height
   [53.5, 70.2] and depth [72.9, 91.9]; lug paths [155, 405] within
   [153, 407]; transfer loops in height [12.9, 13.6] and depth [55.2, 74.2];
   forks hold their lug, side gaps [0, 4], overlap 8 ≥ 6; dogs never overlap
   a lug (2.8e-14, within the tolerance) and clear the others by 52.1;
   K-16 667.3; K-19 255 ≤ 255; SC-07 150.7 ≤ 154.7; top forks behind the side
   wall 26.2; flap swing 2.1. INFO: stroke 254 = 20 links, gap between the
   columns 32, back gap 44, pitch 165.1 = 13 links, sprocket 13 teeth
   53.068 mm, transfer sprockets 10 teeth 41.098 mm, transfer loop 60 links,
   item height 99.7 / 129.7, lug range 52.1 to 78.6.
4. Log of the plan view: 6 A2 CHECK lines "ok" (loops 118 ≥ 70.1; rise 23 ≥ 21;
   lugs [54, 77] within [52.1, 78.6]; non-driven lug 15 ≥ 5; forks clear the
   second lug [118, 136] ≥ 47; A2 depth [13.9, 32.9]); INFO margins 1.90,
   1.60, 2; strips A 81.8 mm, A2 71.8 mm (all 08B), tray 350.4 / 370.4 mm,
   volume 0.729 / 0.773 with 99.7 mm items, 0.948 / 1.005 with 129.7 mm.
   These match ADR-0026, ADR-0027 and mechanism.md.
5. Breaking runs (grep `ERROR` in the `.echo`, both assemblies):
   `links_per_pitch=12` and `=12.5` → "K-05: the chain pitch leaves less than
   the closing gap between trays"; `transfer_links_per_stroke=19` → "K-05: the
   stroke leaves less than the closing gap between the columns";
   `transfer_sprocket_teeth=8` → "sprocket below 9 teeth"; `a2_lug_rise=20`
   → "A2: a lug passes the other loop's pins too closely" (plan view only, as
   expected). `transfer_links_per_stroke=21` passes (back gap 31.3 ≥ 25),
   which is right.
6. Hand checks: arc length of the column loop
   (1155.7 − 2 × 495.3) / 2 = 82.55 mm per half sprocket, mapped to 180°:
   continuous at both tangents. Transfer loop: 3 × 254 = 762 mm, and
   `transfer_straight` = (762 − π × 41.098) / 2 = 316.44 mm against
   (60 − 10) / 2 × 12.7 = 317.5 mm for a real 60-link chain on two 10-tooth
   sprockets (O1). Dog height 8 + 5 + 6 = 19 mm (`lug_thickness +
   part_clearance + chain_half_width`).
7. Read each "Producer's correction" of the earlier report against the code.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| O1 | M1, B4 | Major | `cad/lib/kinematics.scad` lines 83 and 92 to 97 (`transfer_straight`, `transfer_local`, `a = PI * r`) | C1 was fixed for the column loops only. The transfer sprocket is now a 10-tooth polygon (41.098 mm pitch diameter), but its arc is still π × r = 64.56 mm per half against 5 links = 63.5 mm. The loop stays closed because the straight is derived from the length, so the sprocket centres end up 1.06 mm closer (316.44 mm) than a 60-link chain needs (317.5 mm). Fork spacing on the strands is right; the shaft positions, the guard discs and `top_loop_front_x` are off by about 0.5 mm per end. That is small next to the 1.6 mm A2 margins, but it is the same inconsistency C1 rated Major. | Use the chain wrap as in the column loops: `transfer_wrap = transfer_sprocket_teeth * chain_pitch / 2`, `transfer_straight = (transfer_loop_length - 2 * transfer_wrap) / 2`, and map angle with `(s - S) / transfer_wrap * 180`. Add a continuity assert like the one proposed in C1. |
| O2 | M3, B4 | Major | `side-view-2d.scad`, `kinematics.scad` (pins and dogs drawn on the pitch line) | ADR-0027 puts every pin and fork on a fablab bracket bolted to bent K2 attachments (h4 = 8.9 mm from the pitch line, holes 4.5 mm, S-78). The models put pins and dog bases on the pitch line and give them no bracket, so (a) the bracket envelope round the 13- and 10-tooth sprockets (it sets the guard radius, today `transfer_radius + dog_height + part_clearance + guard_thickness`), (b) the off-path movement of a pin overhanging one pitch from its attachment (about 3 mm on a 13-tooth sprocket, estimate; see R1 of the architecture review), and (c) where the bracket places the pin relative to the strand are all unchecked. The lug-path margin (2 mm) and the A2 height margins (1.6 to 2 mm) are smaller than these effects. | When the second A2 lug is modelled, add `attachment_height = 8.9` (S-78) and a bracket outline per pin and per dog. Place the pin where the bracket design puts it, and check the bracket and pin envelopes against lugs, trays and guards over the whole cycle, round the sprockets included. Until then, add an INFO line saying the brackets are not modelled. |
| O3 | M1, B4 | Major | `cad/lib/parameters.scad` `fork_half`, `lug_length`, `fork_play`, `dog_length` | Each dog must sit on its own attachment, because a rigid fork over about 4 pitches cannot wrap a 10-tooth sprocket (architecture R1 and R2). The dog centres must then be a multiple of 2 × `chain_pitch` apart. Today `2 * fork_half` = 44 mm is not (25.4 or 50.8 mm). The model checks a fork that ADR-0027's parts cannot build. | Derive the fork from the chain: `dog_spacing = 4 * chain_pitch` (50.8 mm), then either `fork_play = (dog_spacing - dog_length - lug_length) / 2` (5.4 mm) or `lug_length = dog_spacing - dog_length - 2 * fork_play` (36.8 mm), the choice recorded in mechanism.md; assert that the dog spacing is a whole number of attachment spacings, and rerun the fork CHECK (side gaps, lost motion). |
| O4 | M1 | Minor | `parameters.scad` `transfer_sprocket_teeth` ("estimate: small stock 08B sprocket") | ADR-0027 now decides 10 teeth and S-80 sources them. | Comment: "ADR-0027: 10-tooth 08B-1 sprocket, 41.10 mm (S-80)". |
| O5 | M3 | Minor | `parameters.scad` asserts | The earlier C5(c) was answered in ADR-0027 only. The model does not say that the 91-link column loop needs an offset link, and it does not check that the transfer loop has an even number of links, which ADR-0027 relies on ("60-link transfer loops close with a stock connecting link"). | `echo("INFO", "column loop", pins_per_loop * links_per_pitch, "links: odd, one offset link (S-79)")` when odd; `assert((transfer_forks_per_loop * transfer_links_per_stroke) % 2 == 0, ...)` or an INFO in the same way. |
| O6 | M5 | Minor | `side-strip-plan-2d.scad` header ("Traces to: … ADR-0020, ADR-0023, ADR-0025 …") | The producer's note says C6 was done, but this header still omits ADR-0026 and ADR-0027 and the sources S-78 to S-80, which its A2 and 08B figures now rest on. | Add ADR-0026, ADR-0027 and S-78 to S-80 to the trace and sources lines. |
| O7 | M4 | Minor | `side-strip-plan-2d.scad` INFO "pins reach 10 mm beyond the drive … (06B and up, S-75 …) … on a belt, on welded cleats" | Text from before ADR-0027: the drive is 08B chain, and the pins sit on fablab brackets on K2 attachments. | "pins reach 10 mm beyond the chain, on brackets bolted to K2 attachments (S-78, ADR-0027)". |
| O8 | M4 | Minor | `side-strip-plan-2d.png` layer labels | At the header's render size the labels of the thin layers ("guards (slotted for lugs) 2", "vertical guides 6", "transfer shaft brackets") overlap and cannot be read; the rest of both renders is clear (the side view shows one 08B loop per side, the 10-tooth transfer loops, the 32 mm gap between columns and the legend "column loops (F1, one per side shown)"). | Set a minimum label spacing, or move the labels of layers under about 4 mm to a leader line. |
| O9 | M1 | Minor | `docs/02-design/mechanism.md` "Tray outer depth" row | Derived value moved: back gap 51 → 44 mm (log), not reported. | Same as R7 of the architecture review. |

## Earlier findings

| Earlier finding | Status |
| --- | --- |
| C1 (column loop path) | Fixed: arc = (loop_length − 2 × straight) / 2, continuous; not applied to the transfer loops (O1). No continuity assert added. |
| C2 (option A modelled) | Header, legend and INFO now say one loop and lug per side, A2 next. Accepted as scheduled. |
| C3 (stale figures) | Fixed, except the back gap (O9). |
| C4 (margins not printed) | Fixed: INFO line with 1.90, 1.60, 2 mm. |
| C5 (asserts) | (a) and (b) fixed and shown to fail; (c) only in the ADR (O5). |
| C6 (headers) | Fixed in `parameters.scad` and `side-view-2d.scad`; not in `side-strip-plan-2d.scad` (O6). |
| C7 (legend) | Fixed. |
| C8 (plate height source) | Fixed in S-74. |
| C9 (26.4 mm gap) | Fixed in mechanism.md. |

## Checklist

| Item | Result | Notes |
| --- | --- | --- |
| B1 | pass | Four files, `--hardwarnings`, no warning, no `ERROR` |
| B2 | pass | 15 side-view and 6 A2 CHECK lines, all "ok" |
| B3 | pass | Five breaking runs repeated, four new asserts shown to fail |
| B4 | pass with finding | O1, O2, O3: the transfer polygon, the brackets and the fork spacing of ADR-0027 are not yet in the geometry |
| B5 | pass | Pitch, stroke and sprockets derived from `chain_pitch` and link counts; no new literal in the assemblies |
| M1 | pass with finding | O1, O3, O4, O9; `dog_height` now derived and commented |
| M2 | pass | Positions are functions of the phase; the column path is continuous; the transfer path is continuous too (only its centre distance is off, O1) |
| M3 | pass with finding | O2, O5 |
| M4 | pass with finding | O7, O8 |
| M5 | pass with finding | O6 |
| M6 | pass with finding | O9 |
| m1 | pass | Same colour scheme in both renders |
| m2 | pass | `transfer_links_per_stroke`, `transfer_sprocket_teeth`, `chain_pitch`, `column_gap` are all used; `transfer_drive` = 0 is used by the plan view |
| m3 | n/a | Render script not changed; renders made in a fresh `build/rev27/` |

## Producer's corrections (2026-12-26)

- O1: transfer loops laid by the chain wrap (teeth x pitch / 2).
- O2: INFO line: attachments and brackets not modelled; next version.
- O3: fork_dog_spacing = 4 pitches; lug_length derived (36.8 mm); fork
  checks rerun, all ok.
- O4 to O7: transfer sprocket cites ADR-0027 and S-80; INFO for the odd
  column loop and assert for an even transfer loop; plan-view header cites
  ADR-0026, ADR-0027, S-78 to S-80; pin INFO reworded.
- O8: labels slightly smaller; leader lines left for the next render pass.
- O9: back gap 44 mm in mechanism.md.
