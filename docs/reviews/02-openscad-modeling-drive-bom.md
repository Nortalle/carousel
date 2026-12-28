# Review: the drive's bought items in the bill of materials (openscad-modeling)

- Date: 2026-12-28
- Reviewer: subagent, skill `openscad-modeling`, report shape from
  `project-conventions`
- Inputs: the uncommitted change to `cad/assemblies/bill-of-materials.scad`
  on top of b4b005f (`git diff`): `include <../lib/transfer.scad>` in place of
  `kinematics.scad`, the drive's counts (lines 66 to 83) and rows H-30 to
  H-54 (lines 179 to 209).
  - Read against, only to check the quantities: `docs/02-design/transfer-line.md`
    (sections 3 and 10), `docs/02-design/column-line.md`,
    `docs/02-design/drive-layout.md`, `docs/02-design/drive-cost.md`,
    ADR-0027 and ADR-0039 to ADR-0046, `cad/lib/drive.scad`,
    `cad/lib/transfer.scad`, `cad/lib/parameters.scad`,
    `cad/lib/kinematics.scad`, `cad/assemblies/cabinet-3d.scad`, and
    sources S-78 to S-107 in `docs/00-framing/risks.md`.
- Verdict: **approved with corrections**: no blocking finding, five major,
  seven minor.

## How it was reviewed

Commands, from the repository root, in the `carousel-dev` image:

- `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev openscad --hardwarnings -o build/review/bom.echo cad/assemblies/bill-of-materials.scad`:
  exit 0, no WARNING, no ERROR line. Four CHECK lines are "ok": 72 rows,
  every bought item with an alternative; no glue; 3 screw sizes and 3 tool
  types; 2 fablab processes. One INFO line.
- The two breaking runs of the header, same command with `-D 'frame_screw=3'`
  and with `-D 'run_glue_probe=true'`. Each writes one ERROR line to the
  `.echo` file, for the reason the header gives: "K-08: 4 screw sizes" and
  "K-09: glue or adhesive in ["H-99"]". Both exit 0, as ADR-0019 expects.
- `docker run ... carousel-dev scripts/bom.sh`: "build/bom.md written". It
  holds 72 rows, H-30 to H-54 among them.
- The HEAD version of the file, its include paths adjusted, gated into
  `build/review/bom-head.echo`. Its BOM, CHECK and INFO lines were compared
  with the new log, without rows H-30 to H-54. The only difference is the
  row count, 47 against 72. Including `transfer.scad` changes no earlier row.
  It also adds no variable clash under `--hardwarnings`. The globals `r` and
  `p` of `drive.scad` are shadowed only inside the file's own `for (r = rows)`
  and `for (p = r[9])` loops.
- A probe, `build/review/probe.scad`, includes `transfer.scad` and prints each
  chain's run in links:
  - column loop 91 links;
  - transfer loop 60.00 links (`transfer_loop_length / chain_pitch`);
  - link chain, the wheel to C3, 92.56 links (centres 301.06 mm apart,
    pitch radii 31.91 and 11.70 mm);
  - cross chain 138.64 links (sprockets 517.8 mm apart);
  - handle chain 66.08 links (centres 19.9 mm across and 226.7 mm up);
  - the 05B total 3 118.7 mm, bought as 3.2 m.

The file draws no geometry, so there is no render to look at. Its output is
the log and `build/bom.md`.

## Quantities against the design

| Row | Model | Design | Result |
| --- | --- | --- | --- |
| H-30 08B K2 chain | 12.3 m (8 × 91 + 4 × 60 links) | ADR-0027: 91-link column loops, 60-link transfer loops, K2 on every outer link | matches; no spare (F11) |
| H-31 offset links | 8 | ADR-0027: one per odd 91-link loop | matches |
| H-32 K2 connecting links | 4 | ADR-0027: one per 60-link transfer loop | matches |
| H-33 13-tooth plate wheels | 20 | 8 loops × 2 idlers, and C1 and C2 on each side; equals H-29's 20 stubs | matches |
| H-34 36-tooth plate wheels | 2 | ADR-0040: C3, one a side | matches |
| H-35 10-tooth sprockets | 8 | two per transfer loop | matches |
| H-36 05B chain | 3.2 m | two link chains, the cross chain, the handle chain | the runs match `drive.scad` and `cabinet-3d.scad`; closing them (F3) |
| H-37 9-tooth 05B sprockets | 6 | the wheels' shafts (2), the cross chain (2), the handle chain (2) | matches `cabinet-3d.scad` |
| H-38 25-tooth 05B plate wheels | 2 | ADR-0040: on C3's hub | matches |
| H-39, H-40 worm sets | 2 | ADR-0039, ADR-0041 (PWG2.0-16-1) | matches |
| H-41 27-tooth spurs | 8 | transfer-line.md §10: 8 | matches |
| H-42 20-tooth spurs | 15 | §10: 15 (A 3 + 4, B 4 + 4), from `inner_gears()` | matches |
| H-43 24-tooth locking gears | 2 | §10, ADR-0044 | matches |
| H-44 bevel pairs | 2 | §10 | matches |
| H-45 miter pairs | 4 | §10: two corners a side | matches |
| H-46, H-47 crossed helicals | 2 + 2 | §10 | matches |
| H-48 jaw hubs | 14 | §10: 8 for the sleeves and 6 for the jaws | matches |
| H-49 ball bearings | 50 (estimate) | §10: "ball bearings and bushes, about 50" | sizes and count (F2, F7) |
| H-50 thrust bearings | 4 | §10, ADR-0044 | matches |
| H-51 ground bar | 4.5 m (estimate) | §3: 10, 8, 6 mm; the top shaft a catalogue keyed shaft | process text (F1); one figure for three diameters (F8) |
| H-52 crank and plunger | 1 set | ADR-0045: GN 471.3-160 bored 17, GN 617 with a 5 mm pin and an M10 body | matches |
| H-53 push-pull cables | 2 | §10: 2 | length unmarked as an estimate (F10) |
| H-54 flanged bushes | 5 | 2 spurs a side and the crank | count matches; sizes do not (F4) |

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B4 | major | `cad/assemblies/bill-of-materials.scad:206` (H-51) | The row says "the top shafts' keyways milled in the fablab". Accepted ADR-0043 says "The top shaft is a catalogue keyed precision shaft, cut to length". transfer-line.md §3 says "The top shaft's keyway cannot be cut in the fablab", because the reference fablab has no lathe and K-15 lists router, laser and printer. drive-cost.md §6 already flags that the keyway needs a milling machine. So the deliverable states the gap, and the finding is lowered from blocking to major. The row still states as decided a process that the ADR rules out. | State the open point instead, for example "the top shafts' keyways: a catalogue keyed shaft, or a milling job outside the fablab (transfer-line.md open point 7, drive-cost.md §6)". Or name the fallback of open point 7: a hexagon bar and sleeves with hexagon bores. Changing the decision needs an ADR. |
| F2 | M1 | major | `bill-of-materials.scad:204` (H-49) | The row buys bearings "for 10, 8 and 5 mm shafts". S-107 and drive-cost.md price 30 × 6000, 12 × 608 and 8 × 625-2RS. No drive shaft is 5 mm. transfer-line.md §3 sets the back stub, the drop shaft and the bottom shaft at 6 mm, which need 6 mm bores (626 or 606), not 625. The 30/12/8 split also does not follow the shafts. There are about six 6 mm shafts, so about 12 bearings of 6 mm bore. The 8 mm bores are the front shafts, the bottom drive shafts and the inner idlers' 8 mm stubs (transfer-line.md §2, 14 bearings for 7 idlers). | Write "10, 8 and 6 mm" in H-49. Correct S-107 and drive-cost.md (625 to 626) and the split per bore. Better: give one row per bore, each with its count from the shafts that `transfer.scad` lists (F7). |
| F3 | B4, M3 | major | `bill-of-materials.scad:189` (H-36) | The row says the 05B chains are "closed by riveting" (drive-layout.md §5, `link_chain_width`) but lists nothing to close them with. (1) The usual way to close a riveted chain is a riveting link, an outer link whose pins are peened at assembly. That is one bought part per loop: 2 link chains, the cross chain and the handle chain, 4 in all. Re-peening a pushed-out pin is possible, but makers advise against it. (2) Neither way works without a chain riveting tool. That tool is used at assembly and again whenever a chain is replaced. So it counts towards K-08's tool types, and the K-08 check is already at 3 of 3 (F5). (3) The runs come to 92.56, 138.64 and 66.08 links. A loop closed without an offset link needs an even number of links. On fixed centres (link chain, cross chain), it needs a tensioner, which is still open (drive-layout.md §8, point 8; ADR-0039 counts a tensioner for the cross chain). | Add a row for 05B riveting links (4, with an alternative: a 05B connecting link where the 8.6 mm width allows it). Name the riveting tool in the row's tool field (F5). Record the even link counts and the tensioner as open points of the drive slice. The BOM length is unaffected for now: the even counts 2 × 94 + 140 + 68 = 396 links come to 3.17 m, within 3.2 m. |
| F4 | B4 | major | `bill-of-materials.scad:209` (H-54) | H-54 is one item, "10 mm bore", but the design needs two sizes. The top shaft's spurs idle on a 14 mm bush: transfer-line.md §3 says "the spurs' webs keep 5.25 mm round a 14 mm bush". The crank idles on a "10 × 17 bush" (transfer-line.md §7, ADR-0045), whose 17 mm outside fits the GN 471.3 hub's 17 mm bore. drive-cost.md prices igus GFM-1012-06, which is 12 mm outside and fits neither. | Split the row into H-54, a flanged bush 10 × 14 (4), and a new ID, a bush 10 × 17 for the crank (1). Both are new in this change, so no ID is reused. Correct the price line in drive-cost.md. |
| F5 | M3 | major | `bill-of-materials.scad:180` to `209` | Every new row leaves the screw-size, tool, process and making-tool fields empty (`"", "", [], []`). The K-08, K-15 and C-03 checks therefore do not see the drive. Yet these rows imply tools and threads for building and repairing: cutting the 08B chain in the fablab and riveting the 05B chains (a chain breaker or riveter), split pins or spring clips on H-31 and H-32, the GN 617 plunger's M10 thread (a fourth screw size for SC-21), the gears' and hubs' set screws, and the 2 mm spring pins (a pin punch). The header excludes the drive's screws, but not these tools. The check prints "3 <= 3 ... ok" for the whole BOM. Read alongside the drive's rows, that overstates it. | Fill the tool and making-tool fields for H-30 to H-32, H-36 and H-52. Let the K-08 check speak, and report the result to the maintainer if it fails (D-19, ADR-0031). At the least, say in the header and in the CHECK's label that the K-08 and C-03 counts do not yet cover the drive. |
| F6 | M3 | minor | `bill-of-materials.scad:179` to `209` | The design names bought items that have no row. The header does not exclude them (it excludes made parts and screws): the feather keys of the sliding sleeves (ADR-0044), the 2 mm spring pins that fix the gears and idlers (transfer-line.md §2 and §3), the 8 × 1 precision tube that sleeves the back stub's G1-27 (§3), the inner trains' UHMW-PE sag guides (ADR-0043), and the tensioners (F3). The UHMW-PE sheet is already H-10. | Add rows for the keys, the pins and the tube now. They can be estimated, and marked so. Otherwise add them to the header's list of items not yet counted. |
| F7 | M1 | minor | `bill-of-materials.scad:83` (`drive_bearings`) | The 50 is marked as an estimate, in the header, the parameter's comment and the row, as the task asks. It follows §10's "about 50", but §10 counts the bushes in that figure too. A rough count from the design gives more: two each for the front, top drive, back stub, drop, bottom and bottom drive shafts (24), the top shafts and the bearings in the worms' bores (about 8), the transfer loops' end axles (about 16), 7 inner idlers (14) and the handle shaft (2), about 64. This is the reviewer's estimate. The bearing row is cheap (26 EUR), so the cost conclusion stands. | Compute what is known from `transfer.scad` (shafts × 2, idlers from `inner_gears()` × 2), and leave only the brackets' extra bearings as an estimate. Or keep 50 and note in drive-cost.md that it may be low. |
| F8 | M1 | minor | `bill-of-materials.scad:206` (H-51) | 4.5 is a literal in the row, unlike `drive_bearings`, and one figure for three diameters cannot be ordered. Several lengths are already in `transfer.scad`: `drop_y`, `bottom_shaft_x()`, the top shaft from `handle_chain_x` or `worm_x[0]` to `cross_chain_x` (as `cabinet-3d.scad` draws it), and the back stub `[stub_x0, miter_x[0]]`. | Name it as a parameter with an estimate comment. Or compute one length per diameter from those spans and add a margin for the brackets, marked as an estimate. |
| F9 | B5 | minor | `bill-of-materials.scad:198`, `69`, `81`, `82`, `191` | Some counts and sizes are typed although the model has them: "24 teeth" in H-43 (`worm_lock_holes`), the `2 *` of `transfer_loops`, `sides * (2 * 2 + 3)`, `sides * 4`, `sides + 2 + 2`, "10 mm bore" in H-48 and H-54 (`2 * drive_shaft_radius`). None of them is a cabinet, material or fabrication dimension, so B5 passes. Typed counts can still drift from the ADRs without failing. | Use `worm_lock_holes` and `2 * drive_shaft_radius` in the text. Where cheap, add asserts that the counts match transfer-line.md §10 (15 inner gears, 14 jaw hubs, 8 spurs). Asserting that `transfer_loop_length / chain_pitch` is an even integer would also let the `round()` in `transfer_links` go. |
| F10 | M1 | minor | `bill-of-materials.scad:208` (H-53) | "About 600 mm" is a guess with no routing behind it: the cables' routing is open point 3 of transfer-line.md. It is not marked as an estimate the way H-49 and H-51 are, and the header lists only those two. drive-cost.md notes the priced cable has no end fittings, which the row's name requires. | Write "(an estimate until the selector's slice)". List H-53 among the estimates in the header. |
| F11 | M1 | minor | `bill-of-materials.scad:71` (H-30) | 12.3 m covers the 12 loops with 6 mm to spare: the exact length is 12 293.6 mm, which already counts the offset and connecting links as chain. Chain is sold by whole links, and the loops cannot be cut from the leftovers in any other order. ADR-0027 says the chain comes "in 5 m units", but S-78 and S-105 sell it by the metre. The row follows the sources. | Keep the formula. Consider rounding up to the next metre, or adding one place (13 links) a loop as spare. Note in ADR-0027 or drive-cost.md that the chain is sold by the metre. |
| F12 | M5 | minor | `bill-of-materials.scad:1` to `30` | The header is updated: H-08 to H-54, ADR-0027 and ADR-0039 to ADR-0046, K-12, the sources, the parts not yet in, and the estimates. Three gaps remain. (a) "S-78 to S-84" includes S-81, the superseded Ondrives wheel, which no row uses. (b) The bearing and bar estimates are listed, but H-53 is not (F10). (c) The header says the drive's rows carry no screw or tool data (F5). | Narrow the source list to those cited by rows (S-78 to S-80, S-82 to S-84). Add H-53 to the estimates. Add one sentence on F5. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 | pass | `--hardwarnings`, no WARNING, no ERROR line; `scripts/bom.sh` writes 72 rows. |
| B2 | pass | The four CHECK lines run and pass. The new rows pass the well-formed and alternative checks. |
| B3 | pass | Both breaking runs of the header were repeated. Each stops with an ERROR line for its stated reason. |
| B4 | pass, with F1, F3, F4 | No geometry. The counts match ADR-0027 and ADR-0039 to ADR-0046 and transfer-line.md §10. Three rows' text departs from the design (keyway process, bush sizes, chain closure). F1 is lowered to major because drive-cost.md states the gap. |
| B5 | pass | No cabinet, material or fabrication dimension is typed. Typed design counts are in F9. |
| M1 | pass, with F2, F7, F8, F10, F11 | H-49 and H-51 are marked as estimates. H-49's sizes are wrong for the 6 mm shafts. H-53's length is not marked as an estimate. |
| M2 | n/a | No motion in this file. |
| M3 | fail (F3, F5), minor gaps (F6) | The K-08 and C-03 checks do not cover the drive. Items to close the chains are missing. |
| M4 | n/a | No render. The log and `build/bom.md` are readable. |
| M5 | pass, with F12 | |
| Conventions: IDs | pass | H-30 to H-54 are new: none appears at HEAD. H-04 and H-07 stay withdrawn. No ID is reused. |
| Conventions: alternatives | pass | Every new bought row has an alternative (check passes, 72 rows). |
| Conventions: sources | pass | Every new row cites an S-xx in its source column. The prices are in drive-cost.md, as the header says. |

## Notes outside the checklist

- `function sum` (line 80) repeats `sum_widths` of `parameters.scad`. Using
  `sum_widths` would avoid a second helper.
- H-49's use column says "the drive's shafts and idlers". "Idlers" could be
  read as the column idlers, whose bearings are H-18. "The transfer line's
  shafts and its inner idlers" would remove the doubt.
- The type number in H-31 ("type 12") is not in S-79. The design needs only
  "offset link 08B-1".

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | H-51 no longer says the keyways are milled in the fablab. New row H-55: the keyed 10 mm top shafts as ADR-0043 asks, with the hexagon bar as the alternative and "no catalogue price found" as the source. |
| F2 | H-49 now covers 10, 8 and 6 mm shafts and the worms' bores. drive-cost.md says the 625 priced stand in for 626. |
| F3 | New row H-56 (4 connecting links, or riveting links), and H-36 says each chain is a whole even number of links. Riveting against spring clips, and the riveter's place in K-08, are left open in the row, the INFO line and drive-cost.md section 6. |
| F4 | H-54 is now the spurs' 10 × `spur_bore` bushes (4). New row H-57 is the crank's 10 × 17 bush (1). Both are marked "size to confirm". |
| F5 | Header and a new INFO line: the drive's rows carry no screw or tool yet, so the K-08 check does not see the drive. Its tools are listed for the brackets slice. |
| F6 | The header lists the small bought items not yet in the bill: feather keys, spring pins, the tube sleeve and the tensioners. |
| F7 | Kept at 50, still marked as an estimate. |
| F8 | H-51's stock field splits the 4.5 m by diameter. The figure stays an estimate until the brackets slice. |
| F9 | The 24-tooth gear now comes from `worm_lock_holes`. New asserts check that a transfer loop has an even number of links and that the counts match section 10: 15 inner gears, 14 jaw hubs, 8 spurs. |
| F10 | H-53 is marked as an estimate. |
| F11 | New `chain_cut_allowance` of 200 mm (estimate). H-30 is now 12.5 m. |
| F12 | S-81 removed from the traces. H-53 added to the estimates. |

Gate re-run: no WARNING or ERROR, 4 CHECK lines ok over 75 rows. Both breaking runs still stop on their ERROR.
