# Architecture decision records

Decisions are recorded with [MADR](https://adr.github.io/madr/), one file per
decision, named `NNNN-short-title.md` (for example
`0001-record-decisions-as-madr-files.md`). Start from
[`adr-template.md`](adr-template.md).

Status values: `proposed`, `accepted`, `rejected`, `deprecated`,
`superseded by NNNN`.

## Index

| ADR | Title | Status |
| --- | ----- | ------ |
| [0001](0001-record-decisions-as-madr-files.md) | Record decisions as MADR files in the repository | accepted |
| [0002](0002-use-a-devcontainer-as-the-reference-environment.md) | Use a devcontainer as the reference development environment | accepted |
| [0003](0003-base-the-devcontainer-on-the-devcontainers-debian-image.md) | Base the devcontainer on the Dev Containers Debian trixie image, pinned by digest | accepted |
| [0004](0004-use-the-openscad-language-support-extension.md) | Use the OpenSCAD Language Support extension in VS Code | proposed |
| [0005](0005-use-editorconfig-as-the-formatting-reference.md) | Use EditorConfig as the formatting reference | accepted |
| [0006](0006-install-the-github-cli-with-a-devcontainer-feature.md) | Install the GitHub CLI with a devcontainer feature | accepted |
| [0007](0007-use-github-actions-for-ci.md) | Use GitHub Actions for continuous integration | accepted |
| [0008](0008-lock-github-actions-with-gh-actions-lock.md) | Lock GitHub Actions with gh actions-lock | accepted |
| [0009](0009-use-dependabot-for-updates.md) | Use Dependabot to propose updates | accepted |
| [0010](0010-model-the-design-in-openscad.md) | Model the design in OpenSCAD | accepted |
| [0011](0011-publish-the-project-site-on-github-pages.md) | Publish the project site on GitHub Pages | accepted |
| [0012](0012-host-the-repository-on-github.md) | Host the repository on GitHub, public | accepted |
| [0013](0013-write-scenarios-in-gherkin.md) | Write scenarios in Gherkin | accepted |
| [0014](0014-license-the-hardware-design-under-cern-ohl-s-2-0.md) | License the hardware design under CERN-OHL-S-2.0 | accepted |
| [0015](0015-license-the-documentation-under-cc-by-sa-4-0.md) | License the documentation under CC BY-SA 4.0 | accepted |
| [0016](0016-license-the-scripts-under-gpl-3-0-or-later.md) | License the scripts under GPL-3.0-or-later | accepted |
| [0017](0017-declare-licences-per-file-with-reuse.md) | Declare licences per file with the REUSE specification | accepted |
| [0018](0018-install-openscad-2026-11-from-the-release-appimage.md) | Install OpenSCAD 2026.11 from the release AppImage | accepted |
| [0019](0019-gate-models-on-openscad-warnings-without-sca2d.md) | Gate models on OpenSCAD warnings, without sca2d | accepted |
| [0020](0020-use-counter-moving-columns-with-top-and-bottom-transfers.md) | Use a stepwise paternoster with counter-moving columns and top and bottom transfers | accepted |
| [0021](0021-sequence-the-motions-with-a-selector-lever.md) | Sequence the motions with a selector lever | accepted |
| [0022](0022-hold-the-column-load-with-a-self-locking-worm-gear.md) | Hold the column load with a self-locking worm gear | accepted |
| [0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md) | Guard the drive and lock the handle while the cabinet is open | accepted |
| [0024](0024-open-the-top-place-with-a-transparent-drop-down-flap.md) | Open the top place with a transparent drop-down flap | accepted |
| [0025](0025-transfer-trays-with-fork-dog-loops.md) | Transfer trays with fork-dog loops | accepted |
| [0026](0026-step-the-columns-with-two-offset-loops-per-side.md) | Step the columns with two offset loops per side | accepted |
| [0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md) | Use 08B roller chain for the column and transfer loops | accepted |
| [0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md) | Carry transferring trays on rails and a lip in the side strips | accepted |
| [0029](0029-widen-the-side-strips-lower-the-front-wall-and-the-volume-target.md) | Widen the side strips to 84 mm, lower the tray front wall to 15 mm and the usable-volume target to 24 % | accepted |
| [0030](0030-set-the-drive-ratios-and-k-01-at-70-s.md) | Set the drive ratios (1:15 worm, 125 mm crank, 1:1.5 transfers) and K-01 at 70 s | accepted |
| [0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md) | Make the lugs and side frames from stock steel angle and plywood | accepted |
| [0032](0032-clean-the-trays-with-a-removable-food-contact-mat-the-tray-staying-in-the-unit.md) | Clean the trays with a removable food-contact mat, the tray staying in the unit | accepted |
| [0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) | Make the transfer rails from greased steel bar and UHMW-PE sheet | accepted |
| [0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md) | Fit the trays with a steel top frame and confirm their roll with a hang test | accepted |
| [0035](0035-leave-places-1-and-2-without-a-tipping-restraint.md) | Leave places 1 and 2 without a tipping restraint | accepted |
| [0036](0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md) | Join the tray box with wood screws into the plywood edges | accepted |
| [0037](0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md) | Join the top frame's corners with plates and preloaded screws | accepted |
| [0038](0038-run-the-study-scripts-in-python-with-numpy-and-scipy-from-the-devcontainer.md) | Run the study scripts in Python with numpy and scipy from the devcontainer | accepted |
| [0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) | Drive each side with its own worm, the sides linked behind the trays | accepted |
| [0040](0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md) | Turn the column loops through backed couplers driven at the middle | accepted |
| [0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md) | Use a 1:16 worm and a 150 mm crank | accepted |
| [0042](0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md) | Carry the column line on a routed aluminium shaft plate | accepted |
| [0043](0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md) | Drive the transfer loops at their back end sprockets through gear trains | accepted |
| [0044](0044-select-the-motion-with-two-clutches-a-side-and-pin-the-idle-parts.md) | Select the motion with two clutches a side and pin the idle parts | accepted |
| [0045](0045-put-the-handle-low-on-side-a-with-a-160-mm-indexed-crank.md) | Put the handle low on side A, with a 160 mm indexed crank | accepted |
| [0046](0046-open-the-flap-only-in-columns-and-lock-the-handle-with-a-notched-disc.md) | Open the flap only in "columns" and lock the handle with a notched disc | accepted |
| [0047](0047-add-ffmpeg-and-imagemagick-to-the-devcontainer-for-the-renders.md) | Add ffmpeg and ImageMagick to the devcontainer for the renders | accepted |

## Provisional choices

None. Every choice made before Step 0 now has an ADR.
