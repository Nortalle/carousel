# Concept study

Part of the [framing](README.md). It compares the mechanisms that could meet
the [goals](README.md#goals) in the [reference cabinet](README.md#target-cabinet)
(inner plan 564 × 520 mm, usable height 684 mm, inner volume about 0.201 m³)
and prepares open question [Q-01](scope.md#open-questions). Every number below
is an estimate unless it cites a source.

## Candidates

### A1. Continuous horizontal carousel

![Concept A1, plan view](concept-a1-continuous-carousel.svg)

Trays sit on a loop lying flat on each level. A belt or chain drives them: on
one side they travel to the back, on the other they come to the front, and at
each end they follow the tray turn. Trays are attached to the loop and turn
with it, so their shape must pass the tray turn: rounded ends. This is the
maintainer's starting idea.

The loop must fit the 520 mm usable depth. With trays w mm across the
column, 10 mm gaps and a straight section of length L, the loop needs
2 (w + 5) + L ≤ 520 mm, so w ≤ 255 mm with no straight section at all.
In the reference cabinet A1 is therefore a short, almost round loop of
narrow trays, close to a turntable (own calculation).

### A2. Stepwise horizontal carousel

![Concept A2, plan view](concept-a2-stepwise-carousel.svg)

Rectangular trays fill a grid of two columns, with one place left empty. One
move of the handle shifts the trays by one place around the loop: they move
along the columns and across at the ends (cross moves), always keeping their
orientation, as in circulating parking systems. Trays can be plain
rectangles, but the mechanism moves in steps and needs guides for the cross
moves.

A continuous loop with rectangular trays that keep their orientation was
checked and rejected: the distance between the two columns (277 mm with
267 mm wide trays and 10 mm gaps) is the diameter of the tray turn, so a tray
entering the turn overlaps its neighbour unless the trays are spaced so far
apart that most of the plan stays empty. Method: trays modelled as rectangles
translating along a stadium-shaped loop in the reference plan, overlap tested
at 200 positions per step, for 4 to 12 trays and tray depths from 80 to
400 mm; no layout passed (own calculation, unpublished).

### B. Vertical paternoster

![Concept B, side view](concept-b-paternoster.svg)

Trays hang level from a loop in a vertical plane, going up at the back and
down at the front, as in an office paternoster. The user takes items from the
tray that stops at the front. No product of this kind for kitchen base
cabinets was found; the nearest are motorised closet carousels and industrial
paternosters ([S-30](risks.md#sources), [S-31](risks.md#sources)).

### C. Full-extension drawers

![Concept C, side view](concept-c-drawers.svg)

Three drawers on bought full-extension runners. This is what kitchen makers
sell: IKEA MAXIMERA drawers carry 25 kg, Nobilia drawers 30 kg, Blum
LEGRABOX 40 or 70 kg ([S-02](risks.md#sources), [S-03](risks.md#sources),
[S-25](risks.md#sources)).

### D. Pull-out with baskets

![Concept D, side view](concept-d-pull-out.svg)

A single frame on full-extension runners carries two or three baskets, as in
the pull-outs that kitchen makers rate at 30 to 55 kg
([S-03](risks.md#sources)).

### Other mechanisms considered

- **Corner carousels** (lazy susan, LeMans, Magic Corner) are made for corner
  cabinets, which are out of scope ([OUT-03](scope.md#out-of-scope)); their
  shelves are rated 15 to 25 kg ([S-03](risks.md#sources),
  [S-24](risks.md#sources)).
- **Rotating carcass** (Hettich FurnSpin): a whole carcass turns 180° to
  show its back. The M size (440 to 515 mm square) would fit the reference
  depth, but a 515 mm square needs a 728 mm swing diagonal, wider than the
  564 mm inner width, so it cannot turn inside an existing carcass; it is a
  bought unit rather than a fablab build ([G-08](README.md#goals)); and its
  maker warns of crushing edges ([S-26](risks.md#sources)). Rejected.
- **Up, across and down lift** (Schmid Peoplemover, Germany, three built
  from 2001): a cabin rises a tower, crosses a railway or a road and comes
  down the other side without stopping. It carries its own drive: two gears
  on one rigid shaft on its roof mesh with roller-bolt rails along both
  sides of the track, and the cabin hangs pivoted from that shaft. Rollers
  on arms above the cabin hold it upright all the way: they run in a rail
  along the crossing, and in the towers in a C-rail on a stabilising
  carriage. A counterweight balances it on the vertical runs, as in an
  ordinary lift, and a speed limiter trips a brake catch. Its design is not
  open source, but its patent, expired according to Google Patents,
  describes the mechanism in detail, with drawings. It solves a tray turn,
  which the chosen stepwise paternoster does not have; what may carry over
  is the pin-rack drive kept in step by one rigid shaft, and guides that
  stop a hung load from swinging ([S-32](risks.md#sources)). Not a
  candidate.

## Criteria

Taken from the goals and success criteria.

| Criterion              | Goal or criterion                                           | How it is estimated                                                       |
| ---------------------- | ----------------------------------------------------------- | ------------------------------------------------------------------------- |
| Usable volume          | [G-02](README.md#goals), [K-02](README.md#success-criteria) | Inner tray area × usable height per level, divided by 0.201 m³            |
| Access at the front    | [G-01](README.md#goals), [K-01](README.md#success-criteria) | Whether every item can reach the front opening without reaching in        |
| Clearance in front     | [G-01](README.md#goals)                                     | Free floor depth needed in front of the cabinet to use it                 |
| Handle effort          | [G-03](README.md#goals), [K-03](README.md#success-criteria) | Mass moved per operation × rolling or sliding friction                    |
| Safety                 | [G-03](README.md#goals), [K-05](README.md#success-criteria) | Places where moving parts close on each other or on the carcass           |
| Cleaning               | [G-03](README.md#goals), [K-06](README.md#success-criteria) | Whether trays lift out without tools (since [D-18](scope.md#decisions), whether a tray is cleaned in place with its mat taken out) |
| Repairability          | [G-05](README.md#goals), [K-07](README.md#success-criteria) | Number and kind of wear parts                                             |
| Fabrication difficulty | [G-04](README.md#goals)                                     | Number of made parts, tolerances needed, moving parts to adjust           |
| Cost                   | [G-04](README.md#goals), [K-12](README.md#success-criteria) | Main bought items                                                         |
| Fabrication interest   | [G-08](README.md#goals), [K-15](README.md#success-criteria) | Number of fablab processes the concept naturally uses                     |

## Usable volume estimates

Common assumptions: tray walls 9 mm thick (estimate); for A1, A2 and B, two
levels, each with about 280 mm of item height once the mechanism and tray
bottoms take about 60 mm per level (height factor 2 × 280 / 684 ≈ 0.82).

| Concept | Method                                                                                                                                                      | Result      |
| ------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------- |
| A1      | Three trays per level, outer 240 × 200 mm (so 2 × 245 + 30 = 520 mm of depth) with rounded ends taking about 30 % of the rectangle; inner area 3 × 222 × 182 × 0.7 ≈ 0.085 m² = 29 % of the plan; × 0.82 | 20–25 %, a judgement on the tray shape the spike must check; replaced by the spike |
| A2      | Three trays per level, outer 267 × 245 mm, inner 249 × 227 mm; 3 × 0.0565 = 0.170 m² = 58 % of the plan; × 0.82                                              | 45–50 %, replaced by the spike     |
| B       | Six trays, outer 544 × 200 mm, inner 526 × 182 mm, 110 mm of item height each (the rest of the height goes to the hangers and the swing at the tray turns): 6 × 0.526 × 0.182 × 0.110 = 0.063 m³ | about 31 %, replaced by the spike  |
| C       | Three drawers, inner about 514 × 500 mm (runners and drawer sides take 50 mm of width), 594 mm of total drawer height: 0.153 m³                             | about 76 %  |
| D       | Frame inner 518 × 500 mm, 594 mm of height, wire baskets using about 85 % of it: 0.131 m³                                                                  | about 65 %  |

The feasibility spike checked A1, A2 and B with collision models in the
reference cabinet ([spike report](spike.md#results), trials T-01 to T-03,
T-13 and T-14), and these results replace the paper estimates above for A1,
A2 and B:

- A1 reaches 24–29 % with 3 trays per level and 27–31 % with 2, and only as
  an almost round loop;
- A2 reaches 39 % with 25 mm gaps and 47 % with 10 mm gaps (2 × 2 grid);
- B as a continuous paternoster, with full-width trays turning from front to
  back, reaches 20–25 %, because the tray turns at the top and the bottom
  take most of the height; a taller cabinet holds more trays but stays
  under 34 % even at 1934 mm usable height (T-15); hanging the trays from
  side pivots instead of a hanger above raises it to 23–29 % (T-16); a
  rounded-rectangle loop with trays carried by two offset loops keeps them
  from tipping and takes them 230 mm deep, for 23.5–32.5 % (T-17); an
  inverted-U track with a sliding train does no better as a mechanism: its
  best top-row layout is two fixed bins (42 %), the back one out of reach,
  and with front access 21.7 % (T-18); stepwise columns moving in
  opposite directions with transfers at the top and the bottom, driven by
  one crank (B3), reach 45–51 % with 10 mm gaps if their column carriers
  need no room, 38–39 % with 30 mm a place as counted for B2, and 25–36 %
  with 25 mm gaps (T-19);
- B2, the same front-to-back layout moved in steps with one empty place (the
  A2 grid stood on its side), reaches 37 % with 25 mm gaps and 47.5 % with
  10 mm gaps, but each step lifts a loaded tray.

## Handle effort estimates

For A1, one level moves at a time: three trays at the 10 kg design load plus
about 1.5 kg of tray each, 34.5 kg × 9.81 m/s² × a rolling friction of 0.01
to 0.05 gives 3.4 to 17 N at the loop, before the losses in the tray turns
and the handle's lever. If one handle drove both levels at once the force
would double (6.8 to 34 N) and could exceed [K-03](README.md#success-criteria),
so each level gets its own handle or is coupled only when needed; the spike
measures the real value ([R-03](risks.md#register)).

## Comparison

| Criterion              | A1 continuous carousel                 | A2 stepwise carousel                          | B paternoster                         | C drawers                              | D pull-out                          |
| ---------------------- | -------------------------------------- | --------------------------------------------- | ------------------------------------- | -------------------------------------- | ----------------------------------- |
| Usable volume          | 24–31 % (spike)                        | 39–47 % (spike)                               | 20–33 % continuous, 25–51 % stepwise (spike) | about 76 %                             | about 65 %                          |
| Access at the front    | One tray at a time comes to the front | One tray at a time comes to the front          | One tray at a time, at one height     | Whole drawer pulled out, seen from above | Whole frame pulled out, seen from the side |
| Clearance in front     | None beyond the open front             | None beyond the open front                     | None beyond the open front            | About 500 mm to pull a drawer out       | About 500 mm                         |
| Handle effort          | 3.4–17 N per level, plus tray-turn losses | One or two trays per step: lower than A1    | Lifts trays: unbalanced loads can make it hard | One drawer on ball runners: low | Whole content on runners: low to medium |
| Safety                 | Shear between trays at the tray turns and against the carcass edges | Shear at each cross move | Trays close on each other at the front: high | Known, handled by the runners | Known                                 |
| Cleaning               | Trays lift out                         | Trays lift out                                 | Trays lift off their hangers           | Drawers lift out                         | Baskets lift out                     |
| Repairability          | Belt or chain, rollers, guides: bought wear parts | Guides and runners, more parts to adjust | Chain, sprockets, hanger pivots | Bought runners, replaced as a pair      | Bought runners                       |
| Fabrication difficulty | Medium to high: loop, tensioner, tray turn | High: cross moves and indexing             | High: balance, hangers                | Low                                      | Low                                   |
| Cost                   | Belt or chain, pulleys, rollers        | Runners, guides                                | Chain, sprockets                      | Three pairs of runners                   | One pair of heavy runners, baskets   |
| Fabrication interest   | High: CNC, 3D printing, mechanism      | High                                           | High                                  | Low                                      | Low                                   |

## Recommendation

Drawers (C) meet most criteria best and are the safe fallback. The carousels
offer what drawers cannot: items come to the front without any clearance in
front of the cabinet, and the project is a richer fabrication project
([G-08](README.md#goals)). On paper no carousel reaches the 50 % usable volume
of [K-02](README.md#success-criteria): A2 comes close; A1 is well below, because its loop must stay short to fit
the depth, but it is the maintainer's idea and moves continuously.

Open question [Q-01](scope.md#open-questions) is answered: the maintainer
chose the stepwise paternoster with counter-moving columns and top and
bottom transfers (B3, to confirm after T-19's review, [D-08](scope.md#decisions), [ADR-0020](../decisions/0020-use-counter-moving-columns-with-top-and-bottom-transfers.md));
the spike's results are in the [spike report](spike.md#results).
The spike tests these hypotheses before it is answered:

1. A1 or A2 trays pass every tray turn or cross move without collision or
   jamming at the design load, within the 520 mm usable depth (risk
   [R-01](risks.md#register)).
2. The best carousel layout reaches at least 50 % usable volume in the
   reference cabinet, or the maintainer accepts a lower value for the
   carousel's other benefits (risk [R-02](risks.md#register)).
3. Moving the loaded trays of one level needs at most 20 N at the handle
   (risk [R-03](risks.md#register)).

If the spike refutes them, the proposal is to choose drawers (C), keeping the
repairability and parametric goals. The choice is recorded in an ADR.
