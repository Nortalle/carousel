# Review: place pitch from the 08B chain, tray height and sprocket from teeth (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes to `cad/lib/parameters.scad` (chain pitch
  12.7 mm, 13 links per place, pitch = 165.1 mm, tray height from the usable
  height, sprocket teeth and pitch diameter, A2 lug rise 24 → 23 mm, two new
  asserts) and to `cad/assemblies/side-view-2d.scad` (INFO line); their
  effect on `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad` and
  `cad/assemblies/side-strip-plan-2d.scad`; read against ADR-0026 and
  `docs/02-design/mechanism.md`.
- Verdict: **approved with corrections**. No blocking finding: every file
  gates clean and every check passes. Three major findings (C1 the
  kinematics still treat the sprocket as a circle of the old wrap length, so
  each loop jumps 1.6 mm once per turn; C2 the side view still models
  option A; C3 the design document carries the old derived figures) to fix
  before the freeze.

## Checks run

All in the image `carousel-dev`:
`docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad --hardwarnings -o build/rev/<name>.echo <file>`,
then `grep ERROR` in the `.echo` and the console log.

1. Gate: `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
   `cad/assemblies/side-view-2d.scad`, `cad/assemblies/side-strip-plan-2d.scad`:
   exit 0, no `ERROR`, no warning in any of the four.
2. Read the CHECK and INFO logs. Side view: 15 CHECK lines, all "ok"; tray
   gaps 25 / 25 mm; lug range 53 to 77.7 mm; item height 99.7 mm (129.7 mm
   with the drive in the strips); K-16 floor 667.3 mm; reach 255 mm; SC-07
   margin 4 mm; flap 2.1 mm; INFO "pitch 165.1 = 13 links of 08B; sprocket
   13 teeth, pitch diameter 53.068". Plan view: 6 A2 CHECK lines, all "ok"
   (rise 23 ≥ 21; lugs [54, 77] within [53, 77.7]; loops 118 ≥ 70.07 apart;
   depth margins 13.9 / 39.9 mm); strips 55.9 / 63.8 mm, trays 402.2 /
   386.4 mm.
3. Recomputed by hand: tray height 684 − 2 × 25 − 3 × 165.1 = 138.7 mm (was
   139.75); gap between stacked trays 165.1 − 138.7 = 26.4 mm ≥ 25; top and
   bottom gaps exactly 25 mm; sprocket teeth (7 × 165.1 − 2 × 495.3) / 12.7
   = 13; pitch diameter 12.7 / sin(13.846°) = 53.07 mm. The K-05 assert
   `pitch − tray_height ≥ gap` is equivalent to `pitch ≥ (684 − 25) / 4 =
   164.75`, so 13 links is the smallest whole number of 08B links allowed.
4. Breaking runs (each gives the expected `ERROR`):
   `-D 'links_per_pitch=12'` and `-D 'chain_pitch=12'` → K-05 chain pitch
   assert; `-D 'links_per_pitch=13.5'` → whole-teeth assert;
   `-D 'a2_lug_rise=24'` → A2 range assert (78 > 77.7);
   `-D 'a2_lug_rise=15'` → A2 pin clearance assert;
   `-D 'lug_height=40'` → bottom transfer loop assert.
   `-D 'pins_per_loop=6'` gives 0 teeth: the whole-teeth assert passes and
   the render stops on an unrelated assert ("tray too shallow") through a
   NaN diameter (see C5). `-D 'pins_per_loop=8'` renders (26 teeth).
5. Probe file `build/rev/k.scad` (not committed) including `kinematics.scad`:
   modelled arc π × r = 83.36 mm against the real chain wrap of 6.5 links =
   82.55 mm; modelled perimeter 1157.32 mm against `loop_length` 1155.7 mm;
   jump of `front_loop_point` and `back_loop_point` at the wrap point
   1.62 mm; pin 4 sits 81.74 mm up the return strand instead of 82.55 mm.
6. Rendered PNGs: side view at cycle 0, phase 0.25, and the plan view
   (`build/rev/sv.png`, `build/rev/sp.png`); looked at both.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| C1 | M2, B4 | Major | `cad/lib/kinematics.scad` `front_loop_point`, `back_loop_point` (`a = PI * sprocket_radius`) with `cad/lib/parameters.scad` `sprocket_diameter` | The sprocket diameter is now the pitch diameter of a 13-tooth polygon (53.07 mm), but the loop functions still lay the chain on a circle of arc π × r per half turn. The two no longer agree: 2 × 495.3 + 2 × 83.36 = 1157.32 mm against `loop_length` = 1155.7 mm. The position wraps at `loop_length` before the last arc ends, so each pin jumps 1.62 mm at the rear top tangent (front loop) and front bottom tangent (back loop) once per turn, and pins on the return strand sit 0.8 mm off. The loaded strand is exact, so no CHECK changes today, but the lug-to-pin clearance and any future check near the sprockets sample a discontinuous path. Before the change the old formula (π × D = wrap length) kept them consistent. | In `kinematics.scad` use the chain wrap as the arc length: `a = (loop_length - 2 * loop_straight) / 2` and the angle `q = (s - L) / a * 180` (and likewise in the other arcs), so the pin path is continuous and its length equals the 91 links; or draw the arc at `sprocket_radius` but map chain distance to angle through `a`. Add a check that `norm(loop_point(loop_length - ε) - loop_point(0)) < 0.01`. |
| C2 | B4 | Major | `cad/assemblies/side-view-2d.scad`, `cad/lib/kinematics.scad` (`lug_x = tray_depth / 2`, one loop per side, legend "column loops (F1-A)") | ADR-0026 is now accepted (A2), but the side view still models option A: one loop per side and one lug at mid-depth, 65 mm high. Its column loop and lug checks therefore test the rejected layout. The header and the ADR's confirmation say the second lug comes next, so this is known and scheduled, not hidden. | Next model step (ADR-0026 confirmation): replace the single loop by the two A2 loops per column, lugs at `a2_lug_front_x` / `a2_lug_low` and `a2_lug_back_x` / `a2_lug_low + a2_lug_rise`, and rerun every collision check over the cycle. Until then, say in the header "models the rejected option A; A2 pending". |
| C3 | M1, M6 | Major | `docs/02-design/mechanism.md` lines 25, 32, 128, 163 to 172, 229, 234 | Derived values moved and the design document was only partly updated: item height 101 → 99.7 mm (and its formula), sprocket 52.5 mm with π × D → 53.1 mm pitch diameter, lug range 53 to 79 → 77.7 mm in the side-view results, K-16 floor 666 → 667.3 mm, plan-view table "101 / 131 mm" → 99.7 / 129.7 (A2 08B/belt +10 %), "Height left" formula. Same finding as R4 of the architecture review. | Update the figures and formulas from the logs above. |
| C4 | M3 | Major | `cad/lib/parameters.scad` A2 lugs; `side-strip-plan-2d.scad` A2 checks | The A2 layout passes with margins of 1 mm (lower lug), 0.7 mm (upper lug) and 2 mm (rise), all from estimates (dog height, transfer sprocket, chain half width, part clearance). The checks are correct but report no margin, so the fragility is not visible in the log. | Print the margins as INFO (low limit, high limit, rise slack, total slack 3.7 mm) next to the A2 CHECK lines, and name them in mechanism.md. |
| C5 | M3 | Minor | `cad/lib/parameters.scad` asserts | (a) No assert that `links_per_pitch` is a whole number: the teeth assert catches it only while `pins_per_loop` = 2 × 3 + 1. (b) No lower bound on `sprocket_teeth`: 0 teeth gives a NaN diameter and an unrelated failure. (c) No check that the loop has an even number of links (91 is odd: one offset link per loop, see R2 of the architecture review). | Add `assert(links_per_pitch == round(links_per_pitch))`, `assert(sprocket_teeth >= 9, ...)` (or the smallest stock 08B sprocket), and an INFO "loop of N links: offset link needed" when `pins_per_loop * links_per_pitch` is odd. |
| C6 | M5 | Minor | headers of `parameters.scad`, `side-view-2d.scad`, `side-strip-plan-2d.scad` | None cites ADR-0026, although the pitch, sprocket and A2 lugs now trace to it; `chain_pitch` cites S-74 but the parameters header does not list S-74. | Add ADR-0026 (and S-74) to the "Traces to" lines. |
| C7 | M4 | Minor | `side-view-2d.scad` legend and INFO | Legend "column loops (F1-A)" and INFO "vertical guides of F1-A not modelled yet": option A is rejected, so the guides will never be modelled. | Legend "column loops (one per side; A2 pending)"; drop the guides INFO or say "option A rejected (ADR-0026)". |
| C8 | M1 | Minor | `parameters.scad` `chain_half_width` | The comment cites "08B-1 inner plate height 11.81 mm (S-74)", but the S-74 row in risks.md records pin lengths only; the value is plausible for ISO 606 08B-1 but was not verified in this review (no web access). | Add the plate height to the S-74 row, or cite S-56 for it. |
| C9 | M1 | Minor | `parameters.scad` `tray_height` | The new formula gives the 1.4 mm the chain pitch leaves over to the three gaps between stacked trays (26.4 mm) rather than to the trays. This is a design choice, explained in the comment; mechanism.md does not mention that the inter-tray gap is now 26.4 mm. | Mention it in the working figures. |

## Checklist

| Item | Result | Notes |
| --- | --- | --- |
| B1 | pass | Four files, `--hardwarnings`, no warning, no `ERROR` |
| B2 | pass | All CHECK lines listed and "ok" (15 side view, 6 A2 in the plan view) |
| B3 | pass | Repeated six breaking runs, including the two new asserts |
| B4 | pass with finding | C1 (path inconsistent with the polygon sprocket), C2 (option A still modelled, scheduled) |
| B5 | pass | Chain pitch and links per pitch are parameters; no new literal in the models |
| M1 | pass with finding | C3, C8, C9 |
| M2 | fail | C1: the loop path is discontinuous by 1.62 mm once per turn |
| M3 | pass with finding | C4, C5 |
| M4 | pass with finding | C7; renders readable, legends present |
| M5 | pass with finding | C6 |
| M6 | fail | C3 |
| m1 | pass | Same colour scheme in both models |
| m2 | pass | `chain_pitch`, `links_per_pitch`, `sprocket_teeth` are all used |
| m3 | n/a | Render script not changed; the gate runs from an empty `build/rev/` |

## Producer's corrections (2026-12-26)

- C1: chain laid on the sprockets by the polygon length, no jump per turn.
- C2: the side view says it shows one loop and lug per side; the two-lug
  version comes next.
- C3: mechanism.md updated from the logs.
- C4: A2 margins printed as INFO and named in mechanism.md.
- C5: asserts for whole links and at least 9 teeth; the odd loop and its
  offset link are recorded in ADR-0027.
- C6, C7: ADR-0026 and ADR-0027 cited, S-74 in the parameters header,
  legend and INFO reworded.
- C8: plate height 11.81 mm added to S-74.
- C9: the tray height and the 26.4 mm gaps named in the working figures.
- Also since this review: the transfer loops became 08B chain (stroke 20
  links, 254 mm; 10-tooth sprockets), the dogs as short as the lug allows
  (19 mm), and the A2 bottom transfer shafts now need brackets (strip 72 mm).
