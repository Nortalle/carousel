---
status: accepted
date: 2026-12-26
decision-makers: maintainer (fixed supports), Claude on its own recommendation (their layout, after review)
---

# Carry transferring trays on rails and a lip in the side strips

## Context and problem statement

During a transfer ([ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md), [ADR-0025](0025-transfer-trays-with-fork-dog-loops.md)) both lugs of a tray ([ADR-0026](0026-step-the-columns-with-two-offset-loops-per-side.md)) leave their pins and travel the 254 mm stroke between the two dogs of their forks. The forks push and pull the tray; nothing carries its weight (review [02-openscad-modeling-two-lug-side-view](../reviews/02-openscad-modeling-two-lug-side-view.md), T2). What holds a tray up and level over the stroke, at the bottom and at the top?

On 2026-12-26 the maintainer chose fixed supports ("Oui, les rails", then "Oui, ces appuis" for a first layout with a floor rail and an anti-tip guide inside the tray zone). The reviews of that layout ([02-openscad-modeling-transfer-supports](../reviews/02-openscad-modeling-transfer-supports.md), [02-architecture-and-adr-0028](../reviews/02-architecture-and-adr-0028.md)) found closing gaps of 0 and 1 mm against moving trays in the open tray zone, which [D-10](../00-framing/scope.md#decisions) and [K-05](../00-framing/README.md#success-criteria) forbid, a jam risk at the guide and an unchecked tilt. The maintainer then let Claude decide on its own recommendations; this record holds the corrected layout.

## Decision drivers

- No fixed part that a column tray or its lugs crosses while the columns step
- Every closing gap at least 25 mm or behind a guard ([D-10](../00-framing/scope.md#decisions), [K-05](../00-framing/README.md#success-criteria), [ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md))
- No jam when a tray rises against a fixed part ([R-01](../00-framing/risks.md#register))
- The tray stays near level, and the sliding force stays within the handle force ([K-03](../00-framing/README.md#success-criteria), [R-03](../00-framing/risks.md#register))
- No moving part added; stock or fablab-made parts only ([ADR-0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md))
- Width of the side strips, which the tray width pays for

## Considered options

- Supports in the side strips: a runner rail (bottom), a lug rail and a lip (top)
- Supports in the tray zone: a lug rail plus a floor rail (bottom) or an anti-tip guide (top)
- A fixed rail under each lug at both transfer places
- A ledge at the bottom of each fork (a cradle)

## Decision outcome

> Note (2026-12-26): [ADR-0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md) (proposed) would make the side frame one 6.5 mm plywood plate held on the lugs by a groove and a frame bracket, in place of a runner, stems and a tab; the runner layer becomes 9.5 mm, not 10 mm. [ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) (accepted) makes the top lug rail a bare greased steel bar, without a UHMW-PE strip, and the runner rail an 8 mm UHMW-PE strip standing in a 12 mm plywood base on the carcass bottom, not on posts. The functions and the supports are unchanged; the lip stays UHMW-PE from sheet. To keep the 0.25 mm margins with the frame's fit play, the lugs' sag at rest and the strip's growth, the lip play is now 1.05 mm instead of 1 mm, the runner rail 1.2 mm under the runner, and the tilt allowance 4.1 mm instead of 4 mm: the tray tips about 1.4 degrees, the front 4.06 mm down, and the item height loses 0.1 mm.
>
> Note (2026-12-27): [ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) (accepted) fits the trays with a steel top frame and counts their roll in the plays: the runner drop is 2.0 mm, the lip play 1.26 mm, the support sag 0.22 mm and the tilt allowance 5.65 mm (items of 123.05 mm, a tilt of about 1.7°), to re-tune from a hang test.

Chosen option: "Supports in the side strips", because it is the only option whose fixed parts no column tray crosses and whose closing gaps all lie behind the strip guards. Each tray side carries a side frame in a runner layer of the strip, outboard of the guard sheet: a runner along the tray bottom and a tab along the full-height top of the side wall, joined to the lugs by stems, so that only the lugs pass the guard slots. At the bottom, the runner runs on a runner rail under the whole bottom place, where no tray ever goes. At the top, the back lug runs on a rail that stops 5 mm short of that lug's vertical path in each column, and the tab runs 1 mm under a lip over the whole top place, where no tray ever goes. Rails and lip carry UHMW-PE strips (stock sheet) to slide on.

### Consequences

- Good, because nothing added moves, no column tray crosses a support, and the closing gaps (a runner landing on its rail, a tab rising under the lip) are inside the guarded strip, like a lug landing on its pin
- Good, because at the bottom the tray runs on its whole runner and cannot tip
- Bad, because at the top the tray bears on one lug per side and tips forward until its tab meets the lip: about 1.3 degrees with the lip play and the give of the supports, the front 3.9 mm down; the tray height gives up 4 mm for it (items of 126 mm instead of 130 mm) and the lugs need a 4 mm lead-in chamfer
- Bad, because the supports must be stiff: the model allows 0.15 mm of sag on the back lug's support path and 0.15 mm of give at the tab and the lip under the worst top transfer loads, 364 N on the rails and 246 N on the lip since [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md) (stiffness requirements decided by Claude on its own recommendation, after review [02-openscad-modeling-transfer-supports-r3](../reviews/02-openscad-modeling-transfer-supports-r3.md); to meet in part design and to measure on the mock-up); the back-lug joint also takes the tray's tipping moment, about 3.1 N·m per side with the load centred, 6.9 N·m in the worst case (ADR-0030)
- Bad, because the lip play leaves only 0.27 mm over the worst pin height error (0.73 mm): chain wear or a step overshoot could close it, to measure on the mock-up
- Bad, because the side strip grows to about 84 mm (the top lug rail shares the shaft-bracket layer, the runner layer adds 10 mm): the tray becomes about 346 mm wide, and the usable volume, with items of 126 mm, falls to 24.7 % of the cabinet against the framing's 28.1 % ([Q-04](../00-framing/scope.md#open-questions), answered for these figures by [ADR-0029](0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md))
- Bad, because at the top the two top lug rails carry 1.95 times the tray weight (about 115 N per side, on one lug alone) and the lip 0.95 times: about 51 N of sliding force for 12 kg at friction 0.15, against 18 N at the bottom (estimates, load centred); with the load at the tray front and the tray moving backwards, 3.09 and 2.09 times, 182 N per lug and 92 N, the figures [ADR-0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md) checks against K-03
- Neutral, because the top lug rail stands on two standoffs from the shaft plate, where no lug, pin, chain or dog passes in the side view: a post under its back end, between the top sprocket of the front lug's back loop and the back lug's path, and a 4 mm flat bar under its front part, between the front lug crossing below and the dogs above (checked in the model); the runner rail stands on posts and the lip hangs from the top rail; the guard islands inside the lug loops need standoffs too (Step 2 part design)

### Confirmation

The side-view model checks over every transfer: the back lug of the top tray rests on a pin or its rail over at least 5 mm (5.5 mm found, all seven pin cycles), and bears whenever the front lug is off its pin; the standoffs of the top lug rail clear every moving part and chain by 5 mm; the runner and the tab keep at least 50 mm on their rail or under their lip; over the whole cycle no runner, tab or lug enters a support and no lug comes within 5 mm of the top lug rail; the lip play and the runner rail drop each exceed the worst pin error by at least 0.25 mm; the tilted top tray, with the support give, keeps 25 mm to the tray below sitting high on its pins; a lug arrives at its pin within its lead-in. The plan view adds the runner layer to the strip. The mock-up of a column pair measures the sliding force, the hand-over from pin to rail and the lip play.

## Pros and cons of the options

### Supports in the side strips: a runner rail (bottom), a lug rail and a lip (top)

- Good, because no crossing, nothing moving, closing gaps guarded
- Bad, because one more width layer, a small tilt at the top, and a tight lip play

### Supports in the tray zone: a lug rail plus a floor rail (bottom) or an anti-tip guide (top)

- Good, because no extra width layer
- Bad, because a tray landing on the floor rail or rising under the guide closes a gap of 0 or 1 mm in the open tray zone ([D-10](../00-framing/scope.md#decisions)), and the guide play there would jam a tray lifted by a pin error

### A fixed rail under each lug at both transfer places

- Good, because two bearing points per side at both places
- Bad, because a column tray's lug crosses two of the four rails: at the bottom the front lug of a rising back-column tray passes through the rail of the back lug, and at the top the back lug of a descending front-column tray passes through the rail of the front lug (side-view model)

### A ledge at the bottom of each fork (a cradle)

- Good, because the bottom loop's chain carries the tray
- Bad, because the top loop's forks hang over the lug and cannot carry it from below, so the top needs another support anyway; and the lug could not enter its fork from below at the top

Rollers on the lugs instead of sliding strips were set aside: a roller wide enough to bear on a rail would not fit the 36.8 mm lug between the dogs of its fork, and it adds bearings to wear.
