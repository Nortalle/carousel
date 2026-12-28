# Review: the drive's cost study, drive-cost.md (architecture-and-adr)

- Date: 2026-12-28
- Reviewer: subagent, skill `architecture-and-adr` (Step 2 design-document
  items; report format from `project-conventions`)
- Inputs, all uncommitted (`git diff`, `git status`):
  - `docs/02-design/drive-cost.md` (new);
  - R-46 and S-105 to S-108 in `docs/00-framing/risks.md`, and the changed
    source-range sentence at its head;
  - the drive-cost row in `docs/02-design/README.md`;
  - the changed sentence in `docs/02-design/transfer-line.md`, section 10.
- Read against: the research notes `build/cost/prices-chains.md`,
  `prices-gears.md` and `prices-misc.md`; `build/bom.md` (regenerated);
  `cad/lib/parameters.scad`; `cad/assemblies/drive-train-2d.scad`;
  `docs/02-design/transfer-line.md` (sections 3, 5, 7, 10); ADR-0027,
  ADR-0044; `docs/00-framing/README.md` (K-03, K-12, K-15, reference fablab),
  `scope.md` (D-08, Q-01, Q-04, Q-05), `risks.md` (R-28, R-30, R-40, R-43).
- Checks run:
  - `docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev scripts/bom.sh`:
    `build/bom.md written`. Every quantity of section 2 matches its row
    (H-30 12.3 m, H-31 8, H-32 4, H-33 20, H-34 2, H-35 8, H-36 3.2 m,
    H-37 6, H-38 2, H-39 2, H-40 2, H-41 8, H-42 15, H-43 2, H-44 2 pairs,
    H-45 4 pairs, H-46 2, H-47 2, H-48 14, H-49 50, H-50 4, H-51 4.5 m,
    H-52 1 set, H-53 2, H-54 5, H-18 24) except H-16 (F3). H-30 checked
    by hand: 8 × 91 + 4 × 60 = 968 links × 12.7 mm = 12.29 m.
  - L1's worm, in the model:
    `openscad -D worm_diameter=25 cad/assemblies/drive-train-2d.scad` (as
    designed): lead 4.574°, efficiency at start 0.303, column step 15.44 N
    ≤ 17 N, ok. With `-D worm_diameter=32` (Mädler 30130000, d 32): lead
    3.576°, still under the 4.95° friction angle, but
    `ERROR: Assertion '(column_force <= force_limit)' failed: "K-03: the worst
    column step needs 18.3775 N at the handle, over 17 N"` (F1). Echo files in
    `build/rv-cost/`.
  - Arithmetic: every line, every sub-total, both VAT figures, the ratios to
    K-12 and the L1 to L3 range recomputed in Python. All correct to the cent
    (H-30 is 306.885, shown 306.88). L1 = 1 944.68 − 789.10 = 1 155.58;
    L2 = 12.3 × 24.95 + 4 × 3.05 − (12.3 × 9.56 + 80 × 1.36) = 92.70;
    L1 to L3 = 3 034.21 − 1 155.58 − 92.70 − (200 to 400) = 1 386 to 1 586
    before VAT, 1 649 to 1 887 with VAT. Lead angles: atan(2/25) = 4.57°,
    atan(2/32) = 3.58°.
  - Every price of the tables against the research notes: all match,
    including the quantity breaks used (HPC 6+ −12 % on G1-20 and G1-27,
    Mädler 10+ on H-30, H-33 and 21402000, 5+ on H-31, H-35, H-37, 21402700).
  - Product pages re-opened on 2026-12-28 with WebFetch:
    - HPC PWG2.0-16-1, https://shop.hpceurope.com/an/produit.asp?prid=3600:
      288,73 € excl. VAT, bore 10, a = 28.5. Confirmed.
    - HPC PW2.0-1, prid=3613: 154,96 € excl. VAT, 35NCD6 28 HRC. Confirmed
      (bore not in the page text).
    - HPC G1, prid=195: G1-20 19,32 €, G1-24 20,00 €, G1-27 35,15 €, bore 8,
      boss 15, 6+ −12 %. Confirmed.
    - HPC H1, prid=3322: H1-10/RH 27,98 €, H1-20/RH 36,95 €, bore 6.
      Confirmed.
    - igus GFM-1012-06: dimensions 10 / 12 / 18 / 6 / 1 mm confirmed; the
      price is not in the served text (F5).
    - Dold 6000-2RS: 0,67 € in the page title, confirmed; breaks and VAT not
      in the served text. Dold C45 h6 bar list page: no price in the served
      text.
    - Misumi CZ (KTR ROTEX 14 hub): HTTP 403, not confirmed.
    - Not attempted: Mädler and Conrad (the research notes record HTTP 403
      for automated reads; they were read in the app's browser pane), Ganter
      (needs the delivery-country selector). Those prices rest on the
      research notes only.

Verdict: **approved with corrections**. No blocking finding. The study is
honest and its arithmetic is right; but its largest lever, L1, breaks a model
check for most of its saving (F1), and the recommended figure of section 5
rests on it.

## Findings

| ID | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | --- | --- | --- | --- | --- |
| F1 | B3, B5, M9 | major | drive-cost.md §4 L1 and §5 option 1; R-46 | L1's Mädler worm set (d 32, lead 3.58°) fails the model's K-03 margin: `drive-train-2d.scad` with `worm_diameter = 32` stops on `column_force <= force_limit`, 18.38 N against the 17 N of ADR-0030 (85 % of K-03), with the 160 mm crank already in. The model's wheel-rating check also passes only because it reads HPC's table (12.69 N·m for PWG2.0-16-1); the Mädler G-CuSn12 wheel's rating is not known, against a worst torque of 10.72 N·m. The worm sets are 708.68 of L1's 1 155.58. Without them L1 saves about 447, the drive and plates with L1 to L3 come to about 2 095 to 2 295 EUR before VAT (2 490 to 2 730 with VAT), and option 1's "about 2 000 EUR with VAT for the whole unit" becomes about 2 650 to 3 050. The document says K-03 "is checked again", so the gap is stated, but not that it already fails; the finding is major, not blocking, for that reason. | Split L1 into L1a, the worm sets (708.68; fails ADR-0030's margin at 18.4 N, keeps K-03's 20 N; needs the Mädler wheel's rating; would reopen ADR-0030's margin or ADR-0041), and L1b, the spurs and bevels (446.90). Give both ranges in §4 and §5, with and without L1a. Update R-46 and the CHANGELOG line to match. |
| F2 | B5 | major | drive-cost.md §2 note H-51, §6 point 4; BOM H-51 | The document says the top shafts' keyways "are milled in the fablab". transfer-line.md §3 says "The top shaft's keyway cannot be cut in the fablab", which is why open point 7 asks for a catalogue keyed shaft; the reference fablab has no milling machine (and no lathe). §6 then says the fablab "may not have" one, citing K-15, which is about the number of fablab processes, not the machines. | Keep transfer-line.md's position: price the keyed shaft as not found (search-only figures: Raptor about 81.50 for 1 m stainless, Accu unpriced), or price the hexagon-bar fallback (Metall-Nord SW 10, 10.33 EUR/m before VAT, S-107 lacks it) with hexagon-bored sleeves. Correct the BOM's H-51 use text the same way, and cite the reference fablab table, not K-15. |
| F3 | M9 | major | drive-cost.md §3, row H-16; S-108 | The study prices two panels of 533 × 682 mm, 0.727 m², 444.42 EUR. `build/bom.md` gives H-16 as 0.85 m²: "two panels cut to 533 x 682 mm and an offcut for the small parts" (P-15 to P-18 are cut from H-16). Two panels cut to size leave no offcut. At the same m² price, 0.85 m² is 519.60 EUR before VAT, 75 EUR more. | Price H-16 at its BOM quantity (or two panels plus a strip for P-15 to P-18), and carry the change into the totals, the ratios, R-46 and the CHANGELOG. |
| F4 | M9 | major | drive-cost.md §4, "What L1 costs the design" | The list of L1's design consequences misses parts and overstates one: (a) the Mädler bevels 36055600 and 36055700 have bore 5 H7, the 15-tooth one on a Ø13 hub; on the 8 mm front shaft (transfer-line.md §3) that leaves 2.5 mm, under `gear_web_min` = 3 mm; (b) they are 11SMn30 free-cutting steel, not hardened, where R-43 already puts the bevels at 109 of the 138 MPa of S-104; (c) their mounting distances differ from `bevel_mounting` (R-42, transfer-line.md open point 6); (d) the Mädler worm is 55 mm long against `worm_length` 40, its wheel 14 mm wide against `worm_wheel_width` 10, and its 8 mm bore must be opened to take the radial bearings the top shaft turns in (ADR-0044); (e) the 32 mm centre distance moves the wheel's seat on the shaft plate (ADR-0042). In the other direction, the spurs' bores are no worse than with HPC: the design already reams G1-20 (bore 8, boss 15) to 10 and G1-27 to 14; Mädler's 21402000 has the same Ø15 hub and 21402700 a Ø20 hub. | List (a) to (e) under L1 and drop "thin hubs, to check gear by gear" for the spurs, or limit it to the bevels. |
| F5 | M9 | minor | drive-cost.md §2, H-54 | igus GFM-1012-06 is 10 × 12 mm (confirmed on the page). The design wants 10 × 14 bushes for the four 27-tooth spurs (`spur_bore` = 14, transfer-line.md §3) and a 10 × 17 bush for the crank (transfer-line.md §7). The priced part does not fit any of the five places. | Price 4 × 10 × 14 (e.g. Mädler 6233.2-10-14-10, 1.88, S-107 gives it in the notes) and 1 × 10 × 17; correct the BOM's H-54 description. |
| F6 | M9 | minor | drive-cost.md §2, H-49; BOM H-49 | The bearings are priced as 6000, 608 and 625 (10, 8 and 5 mm). The drive has no 5 mm shaft: the back stub, drop and bottom shafts are 6 mm (transfer-line.md §3; `stub_bearing_length` names a 626). The radial bearings in the worm's bore (ADR-0044) are not among the three sizes. Small in cost, but the item is wrong. | Change the 5 mm bearings to 626 and add the worm's bore bearings, in H-49 and in the price line; keep "estimate". |
| F7 | M9 | minor | drive-cost.md §4, L2 | The first condition, "every pin to stand on an outer link: a 13-link pitch is odd, so this is checked against ADR-0027", is already answered by ADR-0027: the brackets sit alternately on an attachment and one pitch beyond it, two pin holes serving both. What L2 does need checking is not said: whether a K2 connecting link carries its attachment on the fixed plate or the clip plate (a bracket on a slip-fit plate), with the clips facing the carcass side (ADR-0039); and the 80 outer links to press out with a chain tool. The saving's inputs are not shown. | Replace the first condition by those two checks; show the saving as 12.3 × 24.95 + 4 × 3.05 − (12.3 × 9.56 + 80 × 1.36) = 92.70 (Mädler 105 000 00 at 9.56/m from 10 m, 105 003 21 at 1.36 from 50, S-105). |
| F8 | M9 | minor | drive-cost.md §4, L4 | "The trains' gears are 600 to 1 200 EUR of the gears." The trains' gears (H-41, H-42, H-44 to H-47) are 445.30 (C) to 871.70 (D); with the jaw hubs (H-48), 590.90 to 1 017.30. No reading gives 1 200. | Give 445 to 872, and say which items are counted. |
| F9 | M9 | minor | drive-cost.md §4 L3, §5 option 1 | L3's "200 to 400" and option 1's "perhaps 150 to 300 EUR" for slices 1 and 2 have no inputs. R-40 gives about 70 to 100 EUR for 5 mm steel, a saving of about 345 to 375 on 444; plywood and a trade quote are not estimated. Option 1's "about 2 000 EUR" also leaves out the drive's made parts and screws and the 40 to 80 EUR of shipping of §6. | Show L3's inputs (R-40's steel figure; plywood and quote marked unestimated), mark the slices 1 and 2 figure as an estimate with what it counts (sheets, screws, the trays' bought items), and add shipping and the unpriced parts to option 1's figure or name them beside it. |
| F10 | m2 | minor | risks.md R-46, R-40 | R-46's mitigation gives "about 1 400 to 1 700 EUR before VAT" for the levers; the study gives 1 390 to 1 590 before VAT (1 650 to 1 890 with). R-46 says the unit "passes 1 900 to 3 000 EUR before VAT"; the figures are 1 878.63 to 3 034.21. R-40 still says 200 to 400 EUR for the aluminium; it is now priced at 444 (520 at the BOM's area, F3). | Make R-46 quote the study's ranges after F1 and F3; in R-40, give the priced figure and point to R-46. |
| F11 | m1 (conventions), M5 | minor | drive-cost.md §5, §6 | `[D-08](../00-framing/README.md#decisions)`: the framing README has no Decisions section; D-08 is in `scope.md#decisions`. Q-01 is cited without a link. §6 cites K-15 for the fablab's machines (see F2). | Link `../00-framing/scope.md#decisions` and `scope.md#open-questions` for Q-01; cite `../00-framing/README.md#reference-fablab` and Q-05 for the machines. |
| F12 | m2 | minor | transfer-line.md §10 | The section still opens "They get `H-xx` IDs in the drive's parts slice", and the edited sentence then says "The items now have IDs H-30 to H-54". | Replace the opening sentence by the new one, and drop it from the paragraph below the table. |
| F13 | m3 | minor | drive-cost.md §1, variant C | Variant C is called "the cheapest catalogue part of the same kind", but cheaper catalogue parts exist in the research notes: HPC's ECO spurs (all 25 for about 75.54 against Mädler's 204.82; C45, pilot bore 8, face probably 15 mm) and Misumi's 13/26 helicals (a layout change). They were set aside, rightly, but the document does not say so. | Call variant C "standard catalogue parts with finished bores", and name the ECO and 13/26 parts as excluded, with why (pilot bores to finish, 15 mm face, layout). |
| F14 | M9 | minor | drive-cost.md §3, H-18 row | 8.67 EUR for 24 bearings is a marginal cost: the 54 6000-2RS of H-18 and H-49 together reach Dold's 50+ break (0.53), and all the saving is put on H-18. Bought alone, H-18 is 24 × 0.61 / 1.19 = 12.30. The totals are right; the line is not self-explaining. | Add a note: "bought with H-49's 30 bearings, at the 50+ break". |
| F15 | M9 | minor | drive-cost.md §1 and §6 | The method says each line comes from "one main supplier, so as to keep the order count low", but variant D uses seven shops (Mädler, HPC, Conrad, Misumi, Dold, Ganter, igus); §6 counts "about four orders" and leaves igus out. The VAT rule (19 % German VAT, a private buyer) assumes a buyer in Germany; the reference fablab and its country are open (Q-05), Mädler and Ganter charge delivery abroad, and outside the EU import VAT and handling apply instead. | List the seven shops and the order count that follows; state that the VAT and shipping assumptions hold for a buyer in Germany and cite Q-05. |
| F16 | M9 | minor | drive-cost.md §2 note H-37 | The note finds that the 9-tooth 05B sprocket's Ø15 hub leaves 2.5 mm round a 10 mm shaft: under `gear_web_min` = 3 mm, before any pin or keyway. That is a design problem found by the study, kept only as a price note. | Carry it to §6 and to the drive slice's open points: a 05B sprocket with a larger hub, or a pin-free fixing such as a clamp hub, checked against `gear_web_min`. |

## Checklist results

The deliverable is a Step 2 design document, not an ADR. The ADR items are
answered for what they mean here, or n/a.

| Item | Result (pass, fail, n/a) | Note |
| --- | --- | --- |
| B1 one decision per ADR | n/a | No ADR. The document "decides nothing" and leaves K-12 to the maintainer: pass on that point. |
| B2 at least two real options | pass | Two price variants, four levers, three options for the maintainer. F13 on variant C's name. |
| B3 justification meets the drivers | fail | The recommendation of option 1 rests on L1, whose worm half fails ADR-0030's margin (F1). |
| B4 claims cite current, dated sources | pass | S-105 to S-108 dated 2026-12-28 and say what was read on pages and what in search results. HPC figures confirmed on the shop today; Mädler, Conrad, Misumi, Ganter not re-opened (403 or not attempted). The DB1 price is flagged as 2020 and stale. |
| B5 no contradiction with framing or ADRs | fail | The keyway text contradicts transfer-line.md and ADR-0044's catalogue keyed shaft (F2); L1 contradicts ADR-0030's margin without saying so (F1). |
| M1 honest downsides | pass | Each lever has what it costs the design; L1's list is incomplete (F4). |
| M2 confirmation | n/a | No ADR. |
| M3 front matter | n/a | No ADR. |
| M4 index | n/a | No ADR; the design README row is present and right. |
| M5 links to framing | pass with F11 | K-12, Q-04, R-40, K-03, R-28, R-30 linked; D-08's link broken, Q-01 unlinked, K-15 misused. |
| M6 no accepted decision rewritten | pass | Nothing rewritten; R-40 left as it was (F10 asks to update it). |
| M7 repairability and availability | pass | Single-supplier lines, stock notes (Conrad's 5 pairs, HPC "on request"), the BOM's alternatives; model-grade cables flagged. |
| M8 functions trace and open functions | n/a | No function of `mechanism.md` added or changed. |
| M9 rough figures, estimates, IDs, design README | fail | Prices and quantities show their inputs and IDs H-30 to H-54 are those of the BOM; but H-16's quantity (F3), H-49 and H-54's sizes (F5, F6), and the L2, L3, L4 and option 1 figures (F7 to F9) do not hold or show no inputs. The design README lists the document, its state and R-46. |
| m1 about one page | n/a | Not an ADR; the document is about four pages, proportionate. |
| m2 names and numbers | pass with F10, F12 | IDs, units, EUR stated; R-46 and transfer-line §10 inconsistent. |
| m3 pros and cons per option | pass | Options 1 to 3 each say what follows. |
| m4 other claims sourced, links canonical | pass | The notes' claims trace to S-105 to S-108; URLs are the shops' article pages. |

## Notes outside the checklist

- The study does stay a study: §5 names three options for the maintainer,
  marks Claude's recommendation as such, and says what would make option 2
  come first. R-46's mitigation says "The maintainer decides K-12 (Q-04)".
  Good.
- H-30's line is 306.885, shown 306.88; rounding half up gives 306.89. No
  total changes beyond a cent.
- H-33 note: boring 13-tooth plate wheels to 26 mm for a 6000 bearing's outer
  ring (a press fit) "in the fablab" assumes a lathe or a boring head, which
  the reference fablab lacks (transfer-line.md §3: "no lathe"). Beltingonline
  offers the 26 mm rebore as a shop option (prices-chains.md note 5). This
  predates the study (ADR-0042), but the cost study is the place to price the
  shop's rebore.
- The HPC worm PW2.0-1 is quenched and tempered 35NCD6 at 28 HRC, not surface
  hardened; "Its worm is not hardened" for Mädler reads as if HPC's were.
  Worth one word: "not heat-treated".
- The research notes record that the app's browser pane had its Ganter
  delivery country switched to Germany; that setting persists in the pane's
  profile. Not a repository matter, but the maintainer may want to know.

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | Confirmed by the producer: `-D worm_diameter=32` stops `drive-train-2d.scad` on K-03 at 18.4 N. L1 is split into L1a (worm sets, 708.68, fails K-03 as modelled; the unpublished wheel rating noted) and L1b (spurs and bevels, 446.90). The variants are now D, B (L1b) and C (L1a and L1b). Section 4's ranges, section 5's options (about 3 000 EUR with VAT, or 2 500 with L1a's smaller margin), R-46 and the CHANGELOG line are updated. |
| F2 | The keyway text now follows ADR-0043: the keyed top shafts are H-55, priced with a placeholder (a search-result price), with the hexagon fallback. The K-15 citation is removed. |
| F3 | H-16 is priced at its bill-of-materials quantity, 0.85 m², 519.60. |
| F4 | L1a and L1b list the consequences found: the bevel's 2.5 mm wall, free-cutting steel against R-43, the mounting distances (R-42), the worm's length, the wheel's width, the bore, the wheel's seat, and the spurs' bores being no worse. |
| F5 | H-54 and H-57 split by size; the igus price is marked "size to confirm". |
| F6 | 626 in place of 625 noted; the worms' bore bearings included in H-49's estimate. |
| F7 | L2 cites ADR-0027 for the brackets, names the remaining checks (the attachment's plate, pressing out 80 outer links, the clips) and shows the saving's inputs. |
| F8 | L4 now gives 445 to 870 for H-41, H-42 and H-44 to H-47. |
| F9 | L3 gives its inputs (a trade quote unknown, about 150 off as an estimate; steel 70 to 100 EUR from R-40). Slices 1 and 2 are named as Claude's estimate from their kinds. Section 5 says shipping and the made parts are left out. |
| F10 | R-46's figures now match the study. R-40 cites the 520 EUR price. |
| F11 | D-08 links to `scope.md#decisions`; Q-01 is linked. |
| F12 | transfer-line.md section 10's opening sentence updated. |
| F13 | Section 1 says why HPC's economy spurs and Misumi's helicals are set aside. |
| F14 | H-18 priced bought alone, 12.30. |
| F15 | "One supplier per line" reworded; shipping counts seven shops; VAT assumes a buyer in Germany, Q-05 cited. |
| F16 | The thin hubs (H-37, and L1b's bevel) are an open point. |

The BOM review's corrections came in at the same time: H-30 is 12.5 m, and H-55 to H-57 are new. They raise the drive by about 173 EUR before VAT; every total is recomputed.
