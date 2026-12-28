# Step 2: Design

The design of the mechanism chosen in
[ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md),
traced to the [scenarios](../01-scenarios/README.md).

| Document | Content | Status |
| --- | --- | --- |
| [mechanism.md](mechanism.md) | Functions F1 to F6, their options, decisions and the side-view model results | Functions decided |
| [side-view-2d.scad](../../cad/assemblies/side-view-2d.scad) | 2D kinematic model, side view, with its checks | Done: two lugs per side, transfer supports |
| [side-strip-plan-2d.scad](../../cad/assemblies/side-strip-plan-2d.scad) | Plan view of the side strips: width layers of options A and A2 | Done; A2 chosen |
| [tray-support.md](tray-support.md) | Study: tray cleaning, tipping and the lug root, with options | Cleaning decided in ADR-0032 (D-18); tipping and the lug root settled by the stiffness study |
| [top-transfer-stiffness.md](top-transfer-stiffness.md) | Study: the tray's roll, the trays' top frame, the flat-bar standoff, tipping at places 1 and 2, the hang test; the grillage of the whole box | Decided in ADR-0034 and ADR-0035; section 9 with ADR-0036 and ADR-0037 |
| [parts.md](parts.md) | Parts (`P-xx`), bought items (`H-xx`), their models and the bill of materials | Slice 1: lugs and side frames (ADR-0031, accepted), transfer rails (ADR-0033, accepted), the mat; slice 2: the tray box and its top frame (ADR-0036, ADR-0037); slice 3: the shaft plate and the column line's mountings (ADR-0042) |
| [drive-train-2d.scad](../../cad/assemblies/drive-train-2d.scad) | Drive ratios, handle forces and the time budget, with their checks | Done |
| [drive-layout.md](drive-layout.md) | Study: where the drive fits in the side strips, with [drive-layout-2d.scad](../../cad/assemblies/drive-layout-2d.scad) | Worms and cross chain decided in ADR-0039; the column line in column-line.md; transfer line and handle for part 2 |
| [column-line.md](column-line.md) | Study: how each worm wheel turns its side's four column loops, with [drive-layout-2d.scad](../../cad/assemblies/drive-layout-2d.scad) and [drive-train-2d.scad](../../cad/assemblies/drive-train-2d.scad) | Backed couplers driven at the middle, decided in [ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) |
| [cabinet-3d.scad](../../cad/assemblies/cabinet-3d.scad) | The whole unit in 3D as designed so far, moving with the cycle; checks that it fits the cabinet (SC-26, reference cabinet); rendered by `scripts/render-cabinet-3d.sh` to a video, still views and a 3D viewer page | Done for the slices so far; SC-26 fails for the smallest and largest cabinets (below) |
| [transfer-line.md](transfer-line.md) | Study, drive layout part 2: the transfer line, the selector's clutches and the handle, with [transfer-line-2d.scad](../../cad/assemblies/transfer-line-2d.scad) | Decided in ADR-0043 to ADR-0046 |
| [drive-cost.md](drive-cost.md) | The drive's bought items (H-30 to H-57) priced from catalogues, against K-12; cost levers | Done; K-12 and Q-04 for the maintainer (R-46) |

## Cabinet range (SC-26, K-10)

The design does not yet adapt to the range of cabinets that SC-26 and K-10
ask for. The 3D model checks that the unit fits the reference cabinet. With
the smallest cabinet (`carcass_width=400`, `carcass_depth=460`,
`board_thickness=16`), `parameters.scad` stops on K-05's back gap. With the
largest (`carcass_width=900`, `carcass_depth=590`, `carcass_height=800`,
`board_thickness=19`), it stops on the pitch against the tray height. Found by
the review of the 3D model
([02-openscad-modeling-cabinet-3d](../reviews/02-openscad-modeling-cabinet-3d.md),
F4). To fix or defer by the maintainer's decision.

## Decided

- Trays: 218 mm deep with a 3 mm front clearance, low front wall of 15 mm ([D-15](../00-framing/scope.md#decisions), [D-16](../00-framing/scope.md#decisions)); side strips of 84 mm, trays about 346 mm wide, items about 126 mm, K-02 at 24 % ([ADR-0029](../decisions/0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md))
- F1 column step: two offset loops per side, the tray held at two lugs, 08B chain ([ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md); [ADR-0026](../decisions/0026-step-the-columns-with-two-offset-loops-per-side.md))
- F2 transfers: loops with forks of two dogs, fallback a swinging arm ([ADR-0025](../decisions/0025-transfer-trays-with-fork-dog-loops.md)); trays carried on rails and a lip in the side strips during a transfer ([ADR-0028](../decisions/0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md))
- F3 sequencing: selector lever ([ADR-0021](../decisions/0021-sequence-the-motions-with-a-selector-lever.md))
- F4 holding: self-locking worm gear ([ADR-0022](../decisions/0022-hold-the-column-load-with-a-self-locking-worm-gear.md)); drive ratios (1:15 worm, now 1:16 by [ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md); 125 mm crank, 135 mm by [ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md), 150 mm by ADR-0041, now 160 mm by [ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md); transfers 1:1.5, now 1:2 by [ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md)) and K-01 at 70 s ([ADR-0030](../decisions/0030-set-the-drive-ratios-and-k-01-at-70-s.md), [D-17](../00-framing/scope.md#decisions)); forces and time checked in `drive-train-2d.scad`
- F5 front: fixed, with a transparent drop-down flap at the top place ([ADR-0024](../decisions/0024-open-the-top-place-with-a-transparent-drop-down-flap.md)); reach of R-25 settled by [D-15](../00-framing/scope.md#decisions)
- Tray box: 9 mm plywood butt-jointed with 3.5 mm wood screws ([ADR-0036](../decisions/0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md)); the top frame's back corners joined by plates under the bars ([ADR-0037](../decisions/0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md)); the grillage in Python ([ADR-0038](../decisions/0038-run-the-study-scripts-in-python-with-numpy-and-scipy-from-the-devcontainer.md))
- Trays: a steel top frame of flat bar 20 × 4 mm, their roll budgeted at 0.7e6 N·mm/rad per lug root and measured by a hang test on the mock-up of Step 2 ([ADR-0034](../decisions/0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md)); no tipping restraint at places 1 and 2 ([ADR-0035](../decisions/0035-leave-places-1-and-2-without-a-tipping-restraint.md))
- Drive layout: one self-locking worm per side, the sides linked by a chain behind the back trays ([ADR-0039](../decisions/0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md)); three couplers between the loops, each strand held by a backing guide, the wheel driving the middle one C3 through a link chain ([ADR-0040](../decisions/0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md)); a 1:16 worm ([ADR-0041](../decisions/0041-use-a-1-16-worm-and-a-150-mm-crank.md)); the column line carried on a routed aluminium shaft plate ([ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md))
- F6 guarding: fixed guards and a handle lock while the cabinet is open ([ADR-0023](../decisions/0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md))
- Transfer line: each loop driven at its back end sprocket through a gear train inside it; a bevel pair at the top, a drop shaft with miters and a crossed helical pair to the bottom; side B's top train one idler longer ([ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md))
- Selector: two dog clutches on each top shaft on one shift rod, pins locking the parts not coupled, the spurs' single holes reading a stroke's end ([ADR-0044](../decisions/0044-select-the-motion-with-two-clutches-a-side-and-pin-the-idle-parts.md))
- Handle: low on side A, a 160 mm folding crank on an indexing hub that releases the flap's catch when parked ([ADR-0045](../decisions/0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md)); the flap opening only in "columns", and a spring pawl into a 24-notch disc ([ADR-0046](../decisions/0046-open-the-flap-only-in-columns-and-lock-the-handle-with-a-notched-disc.md))

## Open choices

None for the functions; the transfer, selector and handle slices carry the open points of [transfer-line.md](transfer-line.md) §9 (brackets, the lever's place and force, the pawl and the flap's catch, tensioners, timing). The framing figures that the side strips change
(strip, tray width, item height, K-02) are set by [D-16](../00-framing/scope.md#decisions), K-01 by
[D-17](../00-framing/scope.md#decisions); still open: the other values of [Q-04](../00-framing/scope.md#open-questions).

Each tray stays in the unit and only its mat comes out to clean it ([D-18](../00-framing/scope.md#decisions), [ADR-0032](../decisions/0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md)); tipping and the lug root are settled by the study of the top transfer's stiffness ([top-transfer-stiffness.md](top-transfer-stiffness.md)). Parts (`P-xx`) and bought items (`H-xx`) come slice by slice in
[parts.md](parts.md): slice 1 has its lugs and side frames in
[ADR-0031](../decisions/0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md) (accepted) and its transfer rails in
[ADR-0033](../decisions/0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) (accepted); slice 3 has the shaft plate in
[ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md).
