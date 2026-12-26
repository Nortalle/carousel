<!--
SPDX-FileCopyrightText: 2026 Carousel contributors
SPDX-License-Identifier: CC-BY-SA-4.0
-->

# Review: two lugs per side and overhanging pins in the side view (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes to `cad/lib/kinematics.scad`,
  `cad/lib/parameters.scad`, `cad/assemblies/side-view-2d.scad`,
  `cad/assemblies/side-strip-plan-2d.scad` and `scripts/render-side-view.sh`;
  read against ADR-0025, ADR-0026, ADR-0027, `docs/02-design/mechanism.md`
  (section "Side-view model results"), `docs/01-scenarios/README.md`, source
  S-78 and the earlier report `02-openscad-modeling-08b-transfers.md`.
- Verdict: **approved with corrections**. Every file passes the gate, every
  claimed check runs and passes, and all but one of the documented breaking
  runs fail as they should. The overhanging-pin geometry is correct for a pin
  whose centre lies on the chain pitch line. The K2 attachments of S-78 put
  the bracket face 8.9 mm off that line, though, and with that offset the
  support error grows from 0.73 mm to about 3.4 to 4.9 mm, which is over the
  2.5 mm limit (T1). The two-lug view also shows that nothing carries a tray
  vertically during a transfer (T2). One new check holds by construction
  (T3), and one documented breaking run no longer breaks (T5).

## Checks run

1. Gate in the image `carousel-dev`:
   `openscad --hardwarnings -o build/review*.echo` for
   `cad/lib/parameters.scad`, `cad/lib/kinematics.scad`,
   `cad/assemblies/side-view-2d.scad` (about 80 s) and
   `cad/assemblies/side-strip-plan-2d.scad`. Exit 0, no `WARNING`, no
   `ERROR` in any log or `.echo` (grepped).
2. Renders: side view at `-D cycle=0 -D phase=0.25` and `-D phase=0.75`
   (`-D run_checks=false`, 1600 × 1200, `--projection=o`), and the plan view
   with its header command. I looked at all of them. I did not run
   `scripts/render-side-view.sh`: another process was using it, as the brief
   said.
3. Side-view log, 20 CHECK lines, all "ok". These are the new or changed
   ones: lug paths [102, 352] within [100, 354] and [208, 458] within
   [206, 460]; support-pin height error [−0.727, +0.727] within ±2.5; other
   pins vs lugs 6.27 ≥ 5; lugs vs transfer chains, sprockets and brackets
   5 ≥ 5; lugs on the side walls 18.5 ≥ 0; transfer loops in height
   [1.90, 1.60] and in depth [1.70, 20.70]. Plan view: 6 CHECK lines, all
   "ok".
4. Breaking runs on the side view (`-D`, ERROR lines in the `.echo`):
   - `pin_support_error_max=0.5` gives "ADR-0027: a pin supports its lug
     0.727354 mm off".
   - `gap=20` gives "K-05: the closing gap must be at least 25 mm".
   - `a2_lug_low=45` gives "F2: the bottom transfer loop goes 7.09806 mm
     below the usable bottom".
   - `front_wall_height=120` gives "SC-07: an item cannot be lifted …".
   - **`part_clearance=0` gives no ERROR**: every CHECK prints "ok", with
     limits of 0 (T5).
   - Extra runs: `a2_lug_rise=17` gives "F1: a lug passes 0.272646 mm from
     a pin". `dog_height=15` gives "F2: a lug passes 1 mm from a transfer
     chain, sprocket or bracket". `lug_length=60` makes the fork check fail.
     `pin_overhang_dir=-1` passes with the same ±0.727 mm and 7 mm to the
     other pins.
5. Hand check of `pin_on` on the 13-tooth sprocket (r = 26.534 mm). The
   pin is at the bottom tangent, and its attachment's link lies fully on the
   arc, from 13.85° to 41.54°. The pin then sits at (28.71, −0.73) against a
   nominal (26.53, 0): 0.73 mm low and 2.2 mm off the strand, which matches
   the model. With the pin centre offset in-plane by h from the pitch line
   and rigid with the link, it sits at y = +3.41 mm (h = 8.9 mm towards the
   loop) or −4.86 mm (h = 8.9 mm away from it).
6. Figures in the docs against the log: 56 mm / 54 mm and 162 mm / 77 mm,
   loops 106 mm apart, full side wall at 78.7 mm ("about 79"), 0.73 mm,
   6.3 mm, 1.9 / 1.6 mm, 1.7 mm in depth, 5 mm. All match.

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| T1 | B4, M3, M1 | Major | `kinematics.scad` `pin_on`, `front_pins`, `back_pins`; `mechanism.md` "ADR-0027" bullet; ADR-0026 Confirmation | The overhanging-pin geometry is right **for a pin centre on the pitch line**. The attachment's link is the outer link next to the pin's own link, its centre is one pitch away, `a` and `b` are its two rollers, and the pin is rigid with it, one pitch back along the link. But ADR-0027 bolts each bracket to a K2 attachment whose face is 8.9 mm off the pitch line (S-78), and the model gives the pin no in-plane offset. A support pin sits exactly at the sprocket tangent, because `loop_bottom_y = support_y(0) − pin_radius` and the straight is `(places − 1) × pitch`. An offset h therefore adds about h·sin 27.7° to the height error. With h = ±8.9 mm the error is +3.4 or −4.9 mm (Checks run, item 5), over the 2.5 mm limit. So "at most 0.73 mm off" in mechanism.md and in the ADR-0026 Confirmation holds only if the bracket brings the pin centre back onto the pitch line, and nothing states that. This is O2 of the earlier review, which asked for `attachment_height` once the second lug was modelled. | Add `pin_offset` (estimate: the in-plane distance from the pitch line to the pin centre, signed towards or away from the loop, from S-78 h4 = 8.9 mm plus the bracket). Apply it in `pin_on` as `+ pin_offset × n`, where n is the link's normal, rerun, and report the error. If it fails, either make "pin centre on the pitch line" a bracket requirement in ADR-0027 and `parameters.scad`, or move the support point off the tangent (for example, a straight longer by at least 1.5 chain pitches keeps the attachment's link straight at both places). Then update the 0.73 mm figure in mechanism.md and ADR-0026. |
| T2 | M3, B4 (F2, SC-02) | Major (pre-existing, made visible) | `side-view-2d.scad` (no check); render at phase 0.75; ADR-0025 | In phase 2 both lugs of a moving tray leave their pins within a few millimetres. They then travel the 254 mm stroke between two vertical dogs, with their bottom faces 5 mm above the transfer chain (`dog_height = lug_thickness + part_clearance + chain_half_width`). The render at phase 0.75 shows the bottom and top trays mid-stroke with no pin under any lug. No model, ADR or design text says what carries the tray's weight during a transfer. The one-lug view had the same gap, but the two-lug view is now cited as confirming F2. | Name what carries the tray in a transfer: a ledge on the dog brackets under the lug, support rails at the transfer places, or another choice, recorded in an ADR if it is a new choice. Model it, and add a check that every moving tray has its support points (two per side) at every sample of phase 2. |
| T3 | B2, M3 | Minor | `side-view-2d.scad` "lugs clear the transfer chains, sprockets and shaft brackets"; `mechanism.md` "(5 mm, the running clearance)" | The check makes sense across the width: the plan-view stack puts the transfer layer and the bracket layer between the pins and the tray, so the lugs cross both. But in the side view it holds by construction. Each transfer loop is placed from the lug it drives (`bottom_transfer_c_for(lugs[0])`, `top_transfer_c_for(lugs[1])`) and `dog_height` contains `part_clearance`, so the driven lug's gap to its chain band is exactly `part_clearance` for every input (5 ≥ 5, or 0 ≥ 0 with `part_clearance=0`). The other lug is 23 mm farther away. No lug goes below the bottom band, so the brackets and sprocket discs never bind. Only overriding a derived value (`dog_height=15`) makes it fail. The doc presents the 5 mm as a result. | Keep the check as a regression guard, but say in its comment and in mechanism.md that the 5 mm is set by `dog_height`. Point the check at the parts that can really bind: the attachments and brackets of the dogs (T1, O2), and the top transfer shafts, which come from the carcass side through the lug width range (plan view: top shafts not blocked). |
| T4 | M3 | Minor | `side-view-2d.scad` `lug_pin` (`level`, `under`) | Own-loop pins within `pin_support_error_max + 1` of the lug bottom are either "under" (a positive error up to 2.5 mm is accepted) or dropped (`[2, 0]`). That hides one real case: a lug sliding sideways onto a landing pin whose top stands above the lug bottom, which is a step the lug must climb. With `pin_overhang_dir = 1` the landing pins are on the straights (0 mm), so nothing collides now. With −1 (the docs say "in either overhang direction"), my reading of the symmetric case puts the top-transfer landing pin about 0.73 mm high. With T1's offset the step would be several millimetres. The `+ 1` is also an unnamed literal. | At the start and end of each transfer, check that the landing pin's top is at most the lug bottom (or within a named lead-in allowance on the lug), and report the leaving and landing errors apart. Name the band tolerance. |
| T5 | B3, M5 | Minor | `side-view-2d.scad` header, "Breaking runs" | `-D 'part_clearance=0' (forks touch the lugs)` no longer fails. `part_clearance` sets both the geometry (`dog_height`) and the limits, so every clearance check prints "ok" against 0. | Replace it with a run that breaks, such as `-D 'a2_lug_rise=17'` (other pins vs lugs) or `-D 'lug_length=60'` (fork hold). |
| T6 | M6, M1 | Minor | `mechanism.md` F1, "Not yet checked: the second lug of A2 … (the side view shows one lug)"; `side-strip-plan-2d.scad` last INFO ("the side-view model shows one lug …"); ADR-0027 ("leaves the pitch path by about 3 mm … checked in the side view") | Stale text. The side view now has the second lug and checks it against the transfer parts. With the model's geometry, an overhanging pin on the arc sits 2.2 mm outside the pitch circle (link chord midpoint at 25.76 mm, pin at 28.72 mm, against r = 26.53 mm), not about 3 mm. At the support it is 0.73 mm off in height and 2.2 mm in depth. | Update the three texts, after T1. |
| T7 | M3 | Minor | `side-strip-plan-2d.scad` `panel()` lugs, `y = shaft_plate + column_w` | The lugs are drawn down to the face of the column-loop layer, over the `width_clearance` band, with no clearance across the width. The side-view comment relies on that layer to let each lug cross the other lug's loops (lug 0's path, 102 to 352 mm, crosses the strands of lug 1's front-column loop at 153 and 206 mm), and the "lugs reach" INFO already subtracts `width_clearance`. | Stop the lugs `width_clearance` short of the column layer, as the INFO assumes, and add a plan-view CHECK that the lug tip clears the column chains and sprockets. |
| T8 | M2 | Minor | `kinematics.scad` `pin_on` | Off a straight, the two kinds of pin are placed differently. A pin over its attachment is placed at `f(s)`, on the pitch path, while an overhanging pin is placed from its link's chord midpoint. At the tangent the difference is 0.4 mm across the strand, 0.77 mm on the arc. | Place both from their link: a pin over its attachment at the midpoint of `f(s − chain_pitch / 2)` and `f(s + chain_pitch / 2)`. |
| T9 | M5 | Minor | `side-view-2d.scad` header, lines 3 and 12 to 14 | The header still says "(F1-A)" for the column loops, and its list of estimates does not name the new ones (`pin_overhang_dir`, `pin_support_error_max`, `bracket_depth`, the A2 lug positions). | "(F1-A2)" and the full list of estimates. |

## Earlier findings

| Earlier finding | Status |
| --- | --- |
| O1 (transfer loop wrap) | Fixed earlier; unchanged. |
| O2 (attachments and brackets not modelled) | Partly: the overhang along the chain is modelled, but the 8.9 mm attachment height and the bracket outlines are put off to part design (T1, T3). |
| O5 (odd column loop) | INFO present ("91 links: odd, closed with a catalogue offset link"). |
| "Second lug of A2 not modelled" (header, legend, INFO) | Fixed in the side view; stale in mechanism.md F1 and in the plan-view INFO (T6). |

## Checklist

| Item | Result | Notes |
| --- | --- | --- |
| B1 | pass | Four files, `--hardwarnings`, no warning, no `ERROR` |
| B2 | pass with finding | 20 side-view and 6 plan-view CHECK lines, all "ok"; T3 holds by construction |
| B3 | pass with finding | Four of the five header runs fail as documented, and three extra runs fail; `part_clearance=0` does not (T5) |
| B4 | pass with finding | Two lugs, four loops per side and the overhang match ADR-0026 and ADR-0027; the attachment height of S-78 is left out (T1); nothing carries the tray in a transfer (T2) |
| B5 | pass with finding | New dimensions are in `parameters.scad` (`lugs`, `bracket_depth`, `pin_support_error_max`); the `+ 1` band in `lug_pin` is a literal (T4) |
| M1 | pass with finding | New parameters cite ADR-0026 or ADR-0027 or are marked as estimates; the doc figures match the log (Checks run, item 6), apart from the ADR-0027 "3 mm" (T6) |
| M2 | pass with finding | Samples at most 1 mm apart and at 0, 0.5 and 1; pins followed over the 7 cycles of the pattern; T8 |
| M3 | pass with finding | T1, T2, T4, T7 |
| M4 | pass | The renders show the four loops per side, the two lugs per tray, the pins and the guards, with the legend updated ("column loops, two per column and side (F1-A2)"); readable at 1600 × 1200 |
| M5 | pass with finding | T5, T9 |
| M6 | pass with finding | Results reported in mechanism.md, ADR-0026 and ADR-0027; stale lines in T6 |
| m1 | pass | Same kind-of-part colours in both models |
| m2 | pass | `lug_height` and `lug_x` are still used, for option A in the plan view, and their comments say so; `bracket_depth` is used |
| m3 | n/a | Script not run (busy, per the brief); the change only adds `-D run_checks=false` to each frame, which is safe because the frames do not save the CHECK log |

## Producer's corrections

| Finding | Action |
| --- | --- |
| T1 | New parameter `pin_offset` (0) with the bracket requirement "pin centre on the line of its link's joints"; breaking run `-D pin_offset=8.9` fails (3.3 mm). Stated in ADR-0027 and mechanism.md. |
| T2 | Not decided by the producer: recorded as an open point in mechanism.md, in the ADR-0026 Confirmation and as an `OPEN` INFO line in the side view; put to the maintainer. |
| T3 | Comment in the model and wording in mechanism.md: the 5 mm is the running clearance by construction; the check guards a change of the derived values. |
| T4 | Own-loop pins at the lug's level within the running clearance beside it now count as support pins (a high landing pin fails); the band is the named parameter `pin_level_band`. Pins of the other column at that level, far away, are left to the clearance check. |
| T5 | `part_clearance=0` removed from the header; `pin_offset=8.9` and `a2_lug_rise=17` added (both fail). |
| T6 | All three stale texts updated (mechanism.md F1, plan-view INFO, ADR-0027 now 2.2 mm and 0.73 mm). |
| T7 | Lugs drawn in the plan view from the column-loop layer plus the width clearance. |
| T8 | Every pin is now placed from its attachment link's centre, over it or one pitch beyond; the other-pin clearance becomes 5.4 mm (was 6.3 mm), the support error stays 0.73 mm. |
| T9 | Header updated: F1-A2 and the new estimates. |
