# Drive cost: the drive's bought items, priced

The drive's bought items as designed, each with an `H-xx` ID, a quantity
computed by the model and a catalogue price, against the cost target
[K-12](../00-framing/README.md#success-criteria) (300 EUR for one unit). It
answers the cost question that [transfer-line.md](transfer-line.md),
section 10, and [R-40](../00-framing/risks.md#register) left open, as an input
to [Q-04](../00-framing/scope.md#open-questions). It decides nothing: whether
K-12 or the concept changes is the maintainer's decision.

Traces to: H-30 to H-57, H-16, H-18; K-12, K-03; Q-04, Q-05; R-40, R-46;
ADR-0027, ADR-0030, ADR-0039 to ADR-0046; S-105 to S-108.

## 1. Method

- **Items and quantities.** They come from
  [`bill-of-materials.scad`](../../cad/assemblies/bill-of-materials.scad),
  rows H-30 to H-57, which compute them from the parameters:
  - the chain lengths from the loops' links and the 05B chains' runs;
  - the sprockets from the loops and couplers;
  - the inner gears from the trains' meshes;
  - the jaw hubs from the selector.

  The drive's ball bearings (H-49), bar (H-51), cables (H-53) and top shafts'
  length (H-55) are estimates until the brackets are designed.
- **Prices.** They are catalogue prices before VAT, read on the shops'
  product pages on 2026-12-28 ([S-105](../00-framing/risks.md#sources) to
  [S-108](../00-framing/risks.md#sources)). The quantity breaks are applied.
  Each line comes from one supplier, Mädler where it lists the part.
- **VAT.** The totals add 19 % German VAT, for the price a private buyer
  in Germany pays. A buyer elsewhere pays their own VAT and perhaps import
  costs; the reference fablab's country is still open
  ([Q-05](../00-framing/scope.md#open-questions)). K-12 does not say
  whether its 300 EUR include VAT; this study compares the price with VAT.
- **Not counted:**
  - shipping, and Mädler's 10 EUR fee under 50 EUR net;
  - the drive's made parts (brackets, worm housings, the pins and their
    brackets, the dogs, the pawl, the lever);
  - its screws and small bought items (feather keys, spring pins, the back
    stub's tube sleeve, the chains' tensioners);
  - the parts of slices 1 and 2.
- **Three variants for the gears:**
  - **D (as designed):** the parts the models are drawn for: HPC precision
    worm sets, HPC G1 gears with an 8 mm face, and HPC DB1 bevels.
  - **B:** D with catalogue spurs and bevels from Mädler (lever L1b), the
    HPC worm sets kept.
  - **C:** B with Mädler's worm sets too (lever L1a). The model's K-03
    check fails with that worm (section 4).

  HPC's economy spurs (pilot bores to finish) and Misumi's 13/26-tooth
  helicals are cheaper still. They are set aside because they need
  machining in the fablab and a new layout.

## 2. Priced items

Prices are in EUR before VAT. A line with one price is the same in every
variant.

| ID | Item | Qty | D: source, unit price | D line | B and C: source, unit price | B / C line |
| --- | --- | --- | --- | --- | --- | --- |
| H-30 | Roller chain 08B-1, K2 attachment on every outer link | 12.5 m | Mädler 105 000 21, 24.95/m | 311.88 | same | 311.88 |
| H-31 | Offset link 08B-1 | 8 | Mädler 105 004 00, 1.58 | 12.64 | same | 12.64 |
| H-32 | Connecting link 08B-1 with K2 | 4 | Mädler 105 003 21, 3.05 | 12.20 | same | 12.20 |
| H-33 | Plate wheel 08B-1, 13 teeth | 20 | Mädler 105 213 00, 2.72 | 54.40 | same | 54.40 |
| H-34 | Plate wheel 08B-1, 36 teeth | 2 | Mädler 105 236 00, 8.61 | 17.22 | same | 17.22 |
| H-35 | Sprocket 08B-1, 10 teeth, hub | 8 | Mädler 105 110 00, 3.95 | 31.60 | same | 31.60 |
| H-36 | Roller chain 05B-1 | 3.2 m | Mädler 100 800 00, 13.30/m | 42.56 | same | 42.56 |
| H-37 | Sprocket 05B-1, 9 teeth, hub | 6 | Mädler 100 809 00, 2.79 | 16.74 | same | 16.74 |
| H-38 | Plate wheel 05B-1, 25 teeth | 2 | Mädler 100 925 00, 4.15 | 8.30 | same | 8.30 |
| H-56 | Connecting link 05B-1 | 4 (a pack of 5) | Mädler 100 803 00, 1.08 | 5.40 | same | 5.40 |
| H-39 | Worm, module 2, single start | 2 | HPC PW2.0-1, 154.96 | 309.92 | B: as D; C: Mädler 30130000, 45.64 | 309.92 / 91.28 |
| H-40 | Worm wheel, module 2, 16 teeth | 2 | HPC PWG2.0-16-1, 288.73 | 577.46 | B: as D; C: Mädler 30130500, 43.71 | 577.46 / 87.42 |
| H-41 | Spur gear, module 1, 27 teeth | 8 | HPC G1-27, 30.93 | 247.44 | Mädler 21402700, 9.44 | 75.52 |
| H-42 | Spur gear, module 1, 20 teeth | 15 | HPC G1-20, 17.00 | 255.00 | Mädler 21402000, 7.32 | 109.80 |
| H-43 | Spur gear, module 1, 24 teeth | 2 | HPC G1-24, 20.00 | 40.00 | Mädler 21402400, 9.75 | 19.50 |
| H-44 | Bevel pair, module 1, 15/30 | 2 pairs | HPC DB1-15 and DB1-30, 82.30 a pair (2020 catalogue; "on request" today) | 164.60 | Mädler 36055600 and 36055700, 27.66 a pair | 55.32 |
| H-45 | Miter pair, module 1, 16/16 | 4 pairs | Conrad Reely 237271, 18.70 | 74.80 | same | 74.80 |
| H-46 | Crossed helical, 45° RH, 10 teeth | 2 | HPC H1-10/RH, 27.98 | 55.96 | same | 55.96 |
| H-47 | Crossed helical, 45° RH, 20 teeth | 2 | HPC H1-20/RH, 36.95 | 73.90 | same | 73.90 |
| H-48 | Jaw-coupling hub, size 14, bore 10, keyway | 14 | Misumi KTR ROTEX 14, 10.40 | 145.60 | same | 145.60 |
| H-49 | Ball bearings 2RS, 10, 8 and 6 mm bores (estimate) | 50 | Dold, generic (30 + 12 + 8) | 25.97 | same | 25.97 |
| H-50 | Thrust ball bearing 51100 | 4 | Mädler 51100-MAE, 1.81 | 7.24 | same | 7.24 |
| H-51 | Ground bar C45 h6, 10, 8 and 6 mm (estimate) | 4.5 m | Dold, cut to length | 39.50 | same | 39.50 |
| H-52 | Crank GN 471.3-160-B17 and plunger GN 617-5-AK | 1 set | Ganter, 35.01 + 6.74 | 41.75 | same | 41.75 |
| H-53 | Push-pull cable (estimate) | 2 | Conrad Reely 221971, 3.32 | 6.64 | same | 6.64 |
| H-54 | Plain bush 10 × 14 | 4 | igus iglidur G, 2.56 (size to confirm) | 10.24 | same | 10.24 |
| H-55 | Keyed precision shaft 10 mm, about 600 mm | 2 | none found; 81.50, a stainless keyed shaft seen in a search result (placeholder) | 163.00 | same | 163.00 |
| H-57 | Plain bush 10 × 17 | 1 | igus iglidur G, 2.56 (size to confirm) | 2.56 | same | 2.56 |

Notes on the lines:

- **H-30:** the attachment chain is 61 % of the chains' cost. The only other
  K2-type attachment chain found costs two to three times as much, and its
  attachment is not confirmed as DIN K2 (S-105). The 12.5 m include 0.2 m
  for cutting the loops.
- **H-37:** Mädler does not publish the largest bore of the 9-tooth
  sprocket. Its 15 mm hub leaves 2.5 mm of wall round a 10 mm shaft, under
  the model's `gear_web_min` of 3 mm (open point below).
- **H-44:** HPC's standard DB1 bevels are now "on request". The figure is
  the 2020 catalogue price, stale.
- **H-49:** priced as 30 × 6000, 12 × 608 and 8 × 625. The drive's small
  shafts are 6 mm, so the 625 stand in for 626 of the same price class.
- **H-54, H-57:** the igus price is for the 10 × 12 size. The design asks
  for 10 × 14 under the spurs and 10 × 17 under the crank.
- **H-55:** the top shafts carry the selector's sleeves on a feather key.
  The fablab cannot cut the keyway (ADR-0043). No 10 mm keyed shaft with a
  catalogue price was found (S-107). The fallback is a hexagon bar with
  hexagon-bored sleeves (transfer-line.md, open point 7).
- **H-53:** the Reely cable is a light model cable without end fittings.
  The only industrial cable found costs about 77 EUR and is oversized.

## 3. Totals

| | D (as designed) | B (L1b) | C (L1a and L1b) |
| --- | --- | --- | --- |
| Chains and sprockets (H-30 to H-38, H-56) | 512.94 | 512.94 | 512.94 |
| Gears and hubs (H-39 to H-48) | 1 944.68 | 1 497.78 | 789.10 |
| Bearings, bar, shafts, handle, cables, bushes (H-49 to H-55, H-57) | 296.90 | 296.90 | 296.90 |
| **The drive, before VAT** | **2 754.52** | **2 307.62** | **1 598.94** |
| The drive, with 19 % VAT | 3 277.88 | 2 746.07 | 1 902.74 |
| Shaft plates' aluminium (H-16, 0.85 m² at 611.30/m², S-108) | 519.60 | 519.60 | 519.60 |
| Column line's 24 bearings (H-18, generic, bought alone, S-107) | 12.30 | 12.30 | 12.30 |
| **Drive and plates, before VAT** | **3 286.42** | **2 839.52** | **2 130.84** |
| Drive and plates, with 19 % VAT | 3 910.84 | 3 379.03 | 2 535.70 |

H-16 is priced at its bill-of-materials quantity: the two panels and the
offcut for the blocks, discs and bridges (P-15 to P-18).

Against K-12:

- the drive and plates alone cost 8.5 to 13 times the target of 300 EUR,
  before the parts of slices 1 and 2, the drive's made parts and shipping;
- the 08B attachment chain alone (312 EUR) and the plates' aluminium alone
  (520 EUR) each exceed it;
- in variants D and B, the two HPC worm sets alone (887 EUR) are three
  times K-12.

## 4. Cost levers

Estimates, before VAT:

| Lever | Saving | What it costs the design |
| --- | --- | --- |
| **L1a** Mädler worm sets (30130000 and 30130500) | 708.68 | **Fails K-03 as modelled.** See below. |
| **L1b** Mädler spurs and bevels | 446.90 | See below. |
| **L2** Plain 08B chain with a K2 connecting link only where a pin or a dog stands | about 92 | See below. |
| **L3** The shaft plates from a trade quote, or from another material | about 150 to 450 | A trade quote changes nothing, but its price is unknown (perhaps 150 off, an estimate). A 5 mm steel plate (70 to 100 EUR, R-40) or plywood saves about 420 to 450, and reopens [ADR-0042](../decisions/0042-carry-the-column-line-on-a-routed-aluminium-shaft-plate.md): its seats, threads and track. |
| **L4** A simpler transfer line: fewer gears, or chains in place of the trains | not estimated | Reopens [ADR-0043](../decisions/0043-drive-the-transfer-loops-at-their-back-end-sprockets-through-gear-trains.md). The transfer line's gears (H-41, H-42, H-44 to H-47) cost about 445 to 870. |

**L1a**, the Mädler worm set:

- Its worm's reference diameter is 32 mm instead of 25. Its lead angle is
  3.6° instead of 4.6°, so it is less efficient.
- Run with `-D worm_diameter=32`, `drive-train-2d.scad` stops on "K-03:
  the worst column step needs 18.4 N at the handle, over 17 N". The 17 N
  are ADR-0030's margin under K-03's 20 N, with the 160 mm crank already
  counted. Keeping L1a means a smaller margin or a longer crank, which is
  an ADR of its own ([R-28](../00-framing/risks.md#register),
  [R-30](../00-framing/risks.md#register)).
- The Mädler wheel's torque rating is not published. The model's rating
  check reads HPC's table, against a worst torque of 10.7 N·m.
- Its centre distance is 32 mm instead of 28.5, which moves the wheel's
  seat on the shaft plate.
- The worm is 55 mm long instead of 40, and the wheel 14 mm wide instead of
  10. The worm's 8 mm bore is opened for its bearings.
- The worm is free-cutting steel, not hardened.

**L1b**, the Mädler spurs and bevels:

- The spurs' face is 10 mm instead of 8, so the width stacks are checked
  again. Their 6 and 8 mm bores are no worse than HPC's.
- The 15-tooth bevel has a 5 mm bore on a 13 mm hub. Opened to the 8 mm
  front shaft, it keeps 2.5 mm of wall, under `gear_web_min`.
- The bevels are free-cutting steel. R-43 already puts the bevels at 109 of
  138 MPa.
- The bevels' mounting distances differ from the modelled ones
  ([R-42](../00-framing/risks.md#register)).

**L2**, attachments only where used. A column loop uses 7 of its 45
attachments, and a transfer loop 6 of its 30. Of the about 480 attachments
bought, the design uses 80. The saving compares two purchases:

| | Price before VAT |
| --- | --- |
| H-30 and H-32 as listed | 324.08 |
| 12.5 m of plain chain (Mädler 105 000 00, 9.56/m) | 119.50 |
| 80 K2 connecting links (105 003 21, 1.36 from 50) | 108.80 |
| 4 plain connecting links (0.95) | 3.80 |
| **Plain chain and links, total** | **232.10** |

[ADR-0027](../decisions/0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)
already puts each pin's bracket on one outer link's attachment. What
remains to check:

- which plate of a K2 connecting link carries the attachment, against the
  side the pins and dogs face;
- that pressing out 80 outer links needs a chain tool (K-08);
- that the loops carry 80 more spring clips.

**With the levers.** With L1b, L2 and L3, variant B comes to about 2 300
to 2 600 EUR before VAT for the drive and plates: about 2 730 to 3 090
with VAT. With L1a as well, if its K-03 margin is accepted, it is about
1 590 to 1 890 before VAT, or 1 890 to 2 250 with VAT. That is still six to
ten times K-12. The cost lies in the concept itself, not in a part that
can be swapped: twelve chain loops with attachments, about forty gears,
two worm sets and two large plates.

## 5. What the maintainer decides (Q-04, K-12)

The whole unit, with the levers, adds to the drive and plates the parts of
slices 1 and 2: about 200 to 300 EUR, Claude's estimate from their kinds
(plywood, steel bar, screws, UHMW-PE, silicone), not priced. It also adds
the drive's made parts and shipping, not counted. That gives about
2 600 to 3 400 EUR with VAT in variant B, and 2 100 to 2 600 in variant C.

1. **Raise K-12** to what the concept costs with the levers: about 3 000
   EUR with VAT for the whole unit, or about 2 500 if L1a's smaller K-03
   margin is accepted. The design continues, and the levers become design
   changes in the drive's slice.
2. **Keep K-12 at 300 EUR** and reopen the concept
   ([D-08](../00-framing/scope.md#decisions),
   [Q-01](../00-framing/scope.md#open-questions)). The framing's other
   concepts (drawers, a horizontal carousel) would be studied again for
   their cost.
3. **Set K-12 after a cost-down study:** L1 to L4 studied in detail before
   the drive's made parts are designed.

Claude recommends option 1, if about 3 000 EUR is acceptable for this
object. The maintainer confirmed the concept after drawers and the other
mechanisms were ruled out (D-08), and the levers left after L1 to L3 are
small. If that sum is not acceptable, option 2 should come before any more
part design, since the drive's parts would then be thrown away.

## 6. Open points

- **Shipping.** Variant D orders from seven shops (Mädler, HPC, Conrad,
  Misumi, Dold, Ganter, igus), perhaps 60 to 120 EUR, not counted.
- **Not yet counted.** The drive's made parts, screws and small bought
  items, with the brackets slice.
- **Prices move.** They are those of 2026-12-28. The HPC shop is already
  about 3 % over its 2025 catalogue.
- **The top shafts (H-55).** A catalogue keyed shaft with a price is still
  to find, or the hexagon fallback is taken.
- **The 05B chains (H-56).** Riveting keeps a chain's width in its track.
  Spring clips need no riveter, which K-08 would count.
- **Thin hubs.** The 9-tooth 05B sprocket (H-37) on a 10 mm shaft, and
  L1b's 15-tooth bevel on 8 mm, keep 2.5 mm under `gear_web_min`. The
  bores are settled with the brackets.
- **The push-pull cables** are model grade. A sturdier choice belongs to
  the selector's slice.
- **The 13-tooth plate wheels** bored to 26 mm keep a 9.3 mm ring under
  the tooth roots (S-105). The boring is done in the fablab.
