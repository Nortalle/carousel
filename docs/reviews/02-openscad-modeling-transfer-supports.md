# Review: transfer supports in the side view and plan view (openscad-modeling)

- Date: 2026-12-26
- Reviewer: subagent, skill `openscad-modeling`
- Inputs: the uncommitted changes to `cad/lib/parameters.scad`,
  `cad/lib/kinematics.scad`, `cad/assemblies/side-view-2d.scad` and
  `cad/assemblies/side-strip-plan-2d.scad`. I read them against
  ADR-0028 (new), ADR-0023, ADR-0026, D-10 and K-05 (framing), and the
  changed sections of `docs/02-design/mechanism.md`.
- Verdict: **changes requested**. Both files pass the gate, every claimed
  check runs and passes, and the docs' figures match the log, with one
  exception (T7). The lug rails are sound. Nothing about them is hidden by
  an exclusion: putting a rail under the other lug is caught as a crossing
  (0 mm), as ADR-0028 says. But the new fixed parts bring 0 mm and 1 mm
  closing gaps against moving trays. That goes against D-10, and neither
  the K-05 checks nor the guarded-gap list cover it (T1). Three of the new
  checks hold by construction: the anti-tip guide can be put 2 mm inside
  every tray and the log still says "ok" (T2). The tilt figure is right,
  but the model does not apply the tilt anywhere else. Once it does, the
  tray-to-tray gap drops below 25 mm and the free front lug lands below the
  pin height budget (T3).

## Checks run

1. Gate in the image `carousel-dev`,
   `openscad --hardwarnings -o build/rv2.echo cad/assemblies/side-view-2d.scad`
   and the same for `side-strip-plan-2d.scad` (`build/rv2-plan.echo`).
   Both exit 0, with nothing on stderr and no `WARNING` or `ERROR` line.
   `parameters.scad` changed during the review (13:09). The only change was
   to comment dates (2026-12-27 to 2026-12-26), with no value touched, so
   the log still applies.
2. Side-view log: 28 CHECK lines, all "ok". The new ones are:
   - railed lug borne over 5.51 mm ≥ 5;
   - rails clear the other lugs by 5 ≥ 5;
   - tray on its floor rail or under its guide over 139.3 mm ≥ 50;
   - tray gap to the floor rail and to the guide [0, 1] ≥ [0, 1];
   - rails clear the brackets by 55.4 ≥ 5.

   INFO lines: tilt 1.023°, and the rails run over 125.4 to 328.6 mm and
   231.4 to 434.6 mm.

   Plan view: 6 CHECK lines, all "ok", with A2 at strip 73.8 mm and tray
   366.4 mm.
3. Renders: I looked at `build/side-view-2d/frame-012.png` (cycle 1,
   transfers) and `frame-072.png` (cycle 5, transfers), both rendered after
   the last `.scad` change, and at `build/side-strip-plan-2d.png`. The
   frames show the two lug rails, the floor rail and the guide in the rail
   colour, with a legend entry. Mid-stroke, the bottom tray sits on the
   floor rail and the top tray's back lug sits on its rail.
4. Breaking runs on the side view (`-D`, ERROR lines in the `.echo`):
   - `floor_rail_height=30` (from the header) gives "transfer supports: a
     tray enters the floor rail or the guide, or they leave the usable
     height (0, 1)". It fails only on the usable-height bound.
   - `floor_rail=[[support_span[0], place_bottom(0) - 10], [support_span[1] - support_span[0], 15]]`
     (floor rail 5 mm too high) gives the same assert with (−5, 1).
   - `rails=[…, [lugs[1], rail_rect(lugs[1], 0)]]` (a rail under the back
     lug at the bottom) gives "transfer rails: a lug passes 0 mm from a
     rail".
   - `rails=[…, [lugs[0], rail_rect(lugs[0], places_per_column - 1)]]`
     (a rail under the front lug at the top) gives the same message. This
     confirms the ADR's reason for rejecting four rails.
   - `rails=[[lugs[0], rail_rect(lugs[0], 0)], [lugs[1], rail_rect(lugs[1], 0)]]`
     gives "transfer rails: a lug is borne over only 0 mm".
   - **`hold_down_gap=-2` gives no ERROR.** The guide sits 2 mm inside
     every tray and the log prints `[0, -2] >= [0, -2] ok` (T2).
   - `part_clearance=7` stops earlier, at the F2 bottom transfer loop, so
     it proves nothing for the rails.
5. Scratch file (in the scratchpad, not in the repo): the bearing check
   for every cycle, 0 to 6. The check uses the pins of cycle 0 only
   (`all_pins(t, lg, 0)`). Over all cycles the minimum is 5.51 mm (5.75 mm
   in cycle 1), so the result holds, but only by chance of the pattern
   (T6). Derived values: tray height 138.7, vertical gap between trays
   26.4, lugs [56, 54] and [162, 77], `side_full_x` 78.7, floor rail
   [46, 514] × 15, guide [124.7, 514] at y 798 to 808.
6. Tilt by hand: the tray tips forward about its back lug (162 mm). The
   back corner is 56 mm behind the lug and the play is 1 mm, so
   atan(1/56) = 1.023°. A backward tip has a lever of 162 − 78.7 = 83.3 mm,
   which gives a smaller angle. The figure is right. The same tilt lowers
   the tray front by 162/56 = 2.9 mm and the front lug by
   106/56 = 1.9 mm (T3).
7. Docs against the log:
   - These match: 74 mm strip, 366 mm tray, −24 % / −1 % (0.764 / 0.994),
     108 mm lost (474 − 366.4), lugs 70 mm (69.9), 5.5 mm at the
     hand-over, 139 mm, about 1 degree, 8 mm layer.
   - This one does not: ADR-0028 says "at least 139 mm on the floor rail".
     The floor rail carries the whole 218 mm. The 139 mm is the guide
     band (T7).

## Findings

| ID | Item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| T1 | B4, M3 (K-05, D-10, ADR-0023) | Blocking | `kinematics.scad` `floor_rail`, `hold_down`; `side-view-2d.scad` K-05 checks and the "nips and their guards" INFO; ADR-0028 | D-10 says every closing gap is at least 25 mm, "not 10 mm out of reach". The skill allows a smaller gap only if it is guarded and the model lists it with its guard. The new fixed parts create closing gaps against moving trays: (a) a front-column tray descending to the bottom place closes to **0 mm** on the floor rail, which runs under both bottom places; (b) a back-column tray rising to the top place closes to **1 mm** under the guide; (c) at the guide's front end, the sloping side-wall edge of the top tray runs in under the guide as the tray slides forward to the front top place, the place a user reaches through the flap. That makes a closing wedge down to 1 mm. The K-05 checks (tray to tray, tray to carcass ≥ 25) leave the floor rail and the guide out, the guarded-gap INFO does not list them, and ADR-0028 does not mention K-05 or D-10. | Ask the maintainer. Either the supports count as fixed parts under K-05: then record each gap (floor rail, guide, guide front end), its guard or reason it is out of reach (fixed front, flap interlock of ADR-0023) in the model's guarded-gap list, and amend D-10 through an ADR or the `framing` skill, since D-10 rules out "out of reach". Or change the geometry, for example by ending the guide behind the front top place. In either case add the supports to the K-05 check and list each exception by name. |
| T2 | B2, B3, M3 | Major | `side-view-2d.scad` "no tray enters the floor rail or the anti-tip guide", "a transferring tray stays on its floor rail…" | Three new results hold by construction. (a) The guide is placed `hold_down_gap` above the top place and checked against `hold_down_gap`, so any value passes, even −2 (Checks run, item 4). (b) The floor rail's top is always `place_bottom(0)`, so the floor gap is 0 for any input. Only overriding the derived `floor_rail` or breaking the usable-height bound makes it fail. (c) Both supports span the whole swept depth, so the support lengths are always 218 and 139.3 mm, and the ≥ 50 limit can fail only by changing the limit. Also, `min_guide_gap` is filtered on overlap with the **floor rail**, not the guide. That is safe today, because the guide lies inside the floor rail's range, but it breaks silently if either one moves. | Assert the inputs: `hold_down_gap > 0`, and `hold_down_gap` below a named limit from T3. Check the guide gap against 0 (no overlap) and the play separately. Filter `min_guide_gap` on overlap with `hold_down`. Say in the comments that the support lengths are construction guards, and add a breaking run for the guide, such as `-D 'hold_down=[[…], […]]'` lowered by 2 mm. |
| T3 | M3, B4 (K-05, F2) | Major | `side-view-2d.scad` tilt INFO; `mechanism.md` and ADR-0028 "tilts up to about 1 degree" | The tilt figure (1.02°) is right, but nothing else in the model uses it. The centre of mass of a tray (about mid-depth, 109 mm) lies well in front of the back lug (162 mm), so the top tray always tilts the full play, not "up to". The front drops 2.9 mm and the free front lug 1.9 mm. (a) During the top transfer the tray passes over the place-2 trays, where the vertical gap is 26.4 mm. Tilted, it is about 23.5 mm, below K-05's 25 mm. (b) The front lug arrives at the front top pin 1.9 mm low. Add the 0.73 mm pin error the model accepts and the step reaches about 2.6 mm, more than `pin_support_error_max` (2.5). The lug must climb a round 4 mm-radius pin at a steep contact, which risks a jam, and no check or lead-in covers it. | Either cut the play (`hold_down_gap` of about 0.5 mm halves both figures) or apply the tilt in the checks: the tray outline rotated about the back lug for the K-05 tray gaps, and the front lug's landing step against the pin budget. State that the tray always leans on the guide. Add a lead-in on the front lug or the pin bracket to the Step 2 list. |
| T4 | M3, M4 (SC-07) | Minor | `side-strip-plan-2d.scad`; side-view INFO "floor rail and anti-tip guide lie inside the tray width" | The plan view places the lug rails (in the bracket layer) but not the floor rail or the guide. The guide must cover a 9 mm side wall within the tray's lateral play. Whether it does, and whether it stays clear of the item space (SC-07), is stated in an INFO line and not checked. The posts of the bottom lug rail share the bracket layer with the shaft brackets and are not drawn. | Add the floor rail and the guide to the plan view, at their width position against the tray wall, with the tray's lateral play, or name this as an open Step 2 item in mechanism.md. |
| T5 | M3 | Minor | `kinematics.scad` `rail_rect`, `floor_rail` | At the bottom the tray rests on three things at exactly the same nominal height: the pin or the lug rail under the front lug, and the floor rail under the bottom. With pin errors of ±0.73 mm and real tolerances, the floor rail and the lug rail fight, and the floor gap check (≥ 0) leaves no margin. | Choose which support carries. For example, set the floor rail a named allowance lower so it only catches, or the lug rail lower so the floor rail carries, and check that allowance. |
| T6 | M2 | Minor | `side-view-2d.scad` `lug_on_pin` | The bearing check takes the pins of cycle 0 only, but the overhang pattern changes with the cycle. It holds in every cycle (5.51 mm minimum, Checks run, item 5), but `lug_pin` loops over the cycles and this check does not. | Loop over `c = [0 : pins_per_loop − 1]` as `lug_pin` does. |
| T7 | M1, M6 | Minor | ADR-0028 Consequences ("at least 139 mm on the floor rail"); `mechanism.md` | At the bottom the tray stays on the floor rail over its whole 218 mm depth. The 139 mm is the guide band at the top, and the CHECK line prints the minimum of the two. | Write "its whole bottom (218 mm)" for the floor rail and "139 mm of full-height side wall under the guide" for the top. Print the two values apart in the CHECK line. |
| T8 | M5, m2 | Minor | `side-view-2d.scad` header; `side-strip-plan-2d.scad` header; `parameters.scad` | No file in `cad/` cites ADR-0028. The side-view header's "Estimates used" leaves out the new rail, guide and support estimates, and its breaking run `floor_rail_height=30` tests only the usable-height bound. In `parameters.scad`, the comment of `pin_level_band` was moved to the end of the `tray_support_min` line: one parameter has lost its description and the other has a stray one. ADR-0028 is dated 2026-12-27, after today, while the parameter comments were just changed to 2026-12-26. | Add ADR-0028 to both headers and the new estimates to the list. Add the rail-crossing run of Checks run, item 4 to the breaking runs. Put the `pin_level_band` comment back. Use one date throughout. |

## Checklist

| Item | Result |
| --- | --- |
| B1 | Pass: both files, no warning, no ERROR |
| B2 | Pass, with T2: the checks run and pass, but three hold by construction |
| B3 | Pass: the header run and the rail-crossing runs fail as they should; `hold_down_gap` cannot fail (T2) |
| B4 | **Fail**: T1 (D-10 closing gaps) |
| B5 | Pass: the new dimensions are in `parameters.scad`; the 0.01 tolerances and the 1 mm top band are geometric constants |
| M1 | T7, T8 (comment moved) |
| M2 | T6; otherwise sampled at 0.5 mm of travel over both phases |
| M3 | T1, T2, T3, T4, T5 |
| M4 | Pass: supports drawn with a legend entry in the side view; T4 for the plan view |
| M5 | T8 |
| M6 | T3, T7 |
| m1 | Pass: one rail colour, in the legend |
| m2 | T8 (comment) |
| m3 | n/a (`scripts/render-side-view.sh` not run, as the brief said) |

## Producer's corrections

The maintainer let Claude decide on its own recommendations; the layout changed (ADR-0028 rewritten).

| Finding | Action |
| --- | --- |
| T1 | The floor rail and the anti-tip guide left the open tray zone: a runner along the tray bottom edge on a runner rail, and a tab along the side wall top under a lip, all in a new runner layer of the guarded side strip. Their closing gaps (runner landing, tab rising) are behind the strip guards, like a lug on its pin (ADR-0023); no fixed part stays in the tray zone. |
| T2 | The guide play is now checked against the worst pin height error found by the model (margin 0.27 mm ≥ 0.25 mm; breaking run `hold_down_gap=0.5`); the gap filters use each support's own overlap; the support-length checks are kept and their comment says they guard the layout. |
| T3 | The tilt is applied: front drop 2.9 mm checked against a 3 mm tilt allowance taken from the tray height, tray gap with the tilt 26.5 mm ≥ 25 mm (breaking run `tilt_allowance=1`); the front lug arriving 2.6 mm low is checked against a 3 mm lug lead-in. |
| T4 | Moot: the guide is no longer over the tray side wall; the runner layer is in the plan-view stack. |
| T5 | The runner rail sits 0.5 mm below the resting height, so the pins carry at rest; the bottom lug rail is dropped (the runner carries the whole tray). |
| T6 | The bearing check now runs over all seven pin cycles. |
| T7 | Wording fixed in ADR-0028 and mechanism.md. |
| T8 | ADR-0028 cited in the side-view header, the new estimates listed, the `pin_level_band` comment restored, dates corrected to 2026-12-26. |
