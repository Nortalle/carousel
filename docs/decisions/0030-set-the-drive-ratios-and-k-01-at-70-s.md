---
status: accepted
date: 2026-12-26
decision-makers: Claude on its own recommendation (the maintainer delegated design choices on 2026-12-26; open to challenge)
---

# Set the drive ratios (1:15 worm, 125 mm crank, 1:1.5 transfers) and K-01 at 70 s

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It changes one framing value that [D-13](../00-framing/scope.md#decisions) left to confirm: [K-01](../00-framing/README.md#success-criteria) becomes 70 s, not about 60 s.

> Note (2026-12-26): [ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md) changes the transfer stage from 1:1.5 to 1:2 (4 turns a stroke), so that the transfers keep their margin with the friction of the chosen rails and the 3 kg tray of parts slice 1: 12.5 N at the handle, and K-01 64.2 s against 70 s. The figures below are those of this decision.

## Context and problem statement

[D-13](../00-framing/scope.md#decisions) raised K-01 to about 60 s from a time budget of 43 to 59 s ([mechanism](../02-design/mechanism.md#time-budget)). That budget assumed a column step of 49 J, an 80 mm crank, a worm efficiency of 0.30 to 0.45 and about 1.5 handle turns per transfer. Since then Step 2 has set the parts that the budget depends on:

- The column loops run on 13-tooth sprockets and a step is 13 links ([ADR-0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)), so one turn of the column shaft is one step. With the worm wheel on that shaft and the handle on the worm shaft, the handle turns per step equal the worm ratio, which comes in catalogue steps.
- A transfer is 20 links on a 10-tooth sprocket, two turns of the transfer shaft ([ADR-0025](0025-transfer-trays-with-fork-dog-loops.md), ADR-0027).
- The top transfer carries the tray on a rail under its back lug and a lip over its tab ([ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)). The worst case has the load at the tray front and the tray moving backwards, in the reverse cycle. The friction at the lip, 58 mm above the rail, then adds to the tipping moment. Rail and lip press 364 and 246 N, and the forks push 91.5 N, against 51 N in the earlier estimate (load centred, no friction moment).

The earlier budget was written per efficiency range, not as a check. Several of its inputs are still estimates: the worm's starting friction, the sliding friction, where the load sits, the losses of each stage and the handle speed. The ratios must hold the 20 N of [K-03](../00-framing/README.md#success-criteria) in the worst case, with room for those estimates. What ratios, and what K-01 do they give?

## Decision drivers

- K-03: at most 20 N at the handle for both motions, in both directions, whatever the loads ([SC-04](../01-scenarios/README.md#scenarios), [SC-05](../01-scenarios/README.md#scenarios), [R-24](../00-framing/risks.md#register))
- Room for the estimates that no one has measured yet ([R-30](../00-framing/risks.md#register))
- Catalogue parts only: worm sets and 08B sprockets in standard ratios ([AS-05](../00-framing/scope.md#assumptions))
- A worm that the load cannot drive ([R-28](../00-framing/risks.md#register), [SC-06](../01-scenarios/README.md#scenarios))
- Each motion ends on a whole turn of its output shaft, where the selector interlock reads its end ([ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md))
- A K-01 that a prototype can meet

## Considered options

- 1:15 worm, 125 mm crank, 1:1.5 transfers, motions sized to 85 % of K-03; K-01 at 70 s
- 1:15 worm, 100 mm crank, 1:1.25 transfers (the first draft of this ADR); K-01 at 70 s
- 1:20 worm, 100 mm crank, 1:1.6 transfers; K-01 at about 85 s
- Keep the 80 mm crank: 1:25 worm, 1:2 transfers; K-01 at about 105 s
- Two ratios, one for light loads and one for heavy loads (F4-D of the mechanism)
- Any of these with K-01 kept at 60 s

## Decision outcome

Chosen option: "1:15 worm, 125 mm crank, 1:1.5 transfers, motions sized to 85 % of K-03; K-01 at 70 s". It is the fewest turns that keep both motions at 17 N or less with catalogue parts, so each motion keeps 15 % margin for the estimates. Each motion is sized to at most 85 % of K-03 at the estimated values (`force_margin`). K-01 is the model time rounded up to the next 10 s, with at least 10 % margin.

The new model `cad/assemblies/drive-train-2d.scad` gives:

- **Worm set:** HPC Europe PW2.0-1 worm and PWG2.0-15-1 wheel, module 2 ([S-82](../00-framing/risks.md#sources)). The worm's reference diameter of 25 mm gives a 4.57° lead angle.
  - **Efficiency:** the model computes it from that lead angle, as tan(lead) / tan(lead + friction angle). The running friction angle, 4.95°, follows from [S-72](../00-framing/risks.md#sources)'s guide value: 0.45 at a 4°6′ lead. That gives 0.48 running. The starting value, 0.30, follows from a flank friction of 0.18, an estimate.
  - **Self-locking:** the lead angle stays under the running friction angle, so the load cannot drive the worm.
  - **Torque:** the wheel carries at most 8.99 N·m, against the catalogue's 11.30 N·m.
- **Column step: 16.6 N at the handle, 15 turns.**
  - **The 8.99 N·m:** the imbalance of three loaded trays (294 N), plus 3 % chain losses on every tray loaded, at the 26.5 mm sprocket radius. Three stages lie between the wheel and the loops, 0.93 in all: the spur pair (0.97), the cross shaft (0.99) and the link to the offset loops (0.97).
  - **At the handle:** the worm starting under load (0.30), plus 0.95 for the handle shaft and the selector's dog clutch. Once running it needs 10.6 N.
- **Transfers: 14.1 N at the handle, 3 turns a stroke.** Both run at once, with the load at the tray front and the top tray moving backwards. That is 109.2 N at the forks and 2.24 N·m on the 10-tooth shafts, through a 1:1.5 chain stage at 0.85 (for example 10 teeth driving 15).
- **Farthest tray:** 3 cycles turning the shorter way, from the model's cycle (5 the longer way). At one turn a second that is 45 s of column steps, 9 s of transfers and 7.2 s for 6 lever actions: **61.2 s in all**, 8.8 s (12.6 %) within the 70 s of K-01. The longer way takes 102 s.

[K-01](../00-framing/README.md#success-criteria) becomes **at most 70 s**, replacing "about 60 s, to confirm" (D-13). [D-17](../00-framing/scope.md#decisions) records it.

### Consequences

- Good, because K-01 and K-03 are now checked on every render, together with the worm's lead angle and torque rating, against margins written in the parameters
- Good, because the column step holds K-03 up to a starting flank friction of about 0.23, and the transfers up to a sliding friction of about 0.2 ([R-30](../00-framing/risks.md#register))
- Good, because each motion ends on a whole turn of its output shaft: one turn of the column shaft per step, two of the transfer shaft per stroke
- Bad, because the margin against the load driving the worm is small: a lead angle of 4.57° against a running friction angle of 4.95°, the latter derived from one maker's guide value. The mock-up checks it ([R-28](../00-framing/risks.md#register), [SC-06](../01-scenarios/README.md#scenarios))
- Bad, because the worm set found is from HPC Europe's precision range, the only catalogue set found that is strong enough. The module 1.5 wheel with 15 teeth is rated 5.29 N·m ([S-81](../00-framing/risks.md#sources)), below the 8.99 N·m needed. The precision set is expensive: its list prices are 265.17 for the wheel and 150.45 for the worm (currency not stated in the extract), against a 300 EUR budget ([Q-04](../00-framing/scope.md#open-questions)). Step 2 looks for a commercial-grade module 2 set with a second supplier ([AS-05](../00-framing/scope.md#assumptions)). Any set fits the model through its worm diameter and torque rating
- Bad, because a 125 mm crank sweeps a 250 mm circle. The handle's place must fit within [K-16](../00-framing/README.md#success-criteria) (380 to 1200 mm above the floor), clear the flap when it hangs open ([ADR-0024](0024-open-the-top-place-with-a-transparent-drop-down-flap.md)) and work with the handle lock ([ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md)). At one turn a second, the hand moves at 0.79 m/s. A large radius also helps the closed-fist use of [K-17](../00-framing/README.md#success-criteria) ([R-26](../00-framing/risks.md#register))
- Bad, because the worst top transfer loads the back lug with up to 182 N and its joint with 6.9 N·m per side (side-view model), the figures for the lug design and for the stiffness requirements of ADR-0028
- Neutral, because the 1:1.5 transfer stage, the selector, the worm set and the crank are not yet placed in a model ([mechanism, next steps](../02-design/mechanism.md#next-steps))

### Confirmation

`drive-train-2d.scad` checks:

- the 3 cycles;
- the whole turns of the output shafts;
- the lead angle against the running friction angle, and the wheel torque against its rating;
- both handle forces against 85 % of K-03;
- the time against K-01.

Each check except the cycles has a run that must break it, listed in the file header. The mock-up measures:

- the handle force at the start of a loaded column step and of a transfer, with the load at the tray front, in both directions ([SC-04](../01-scenarios/README.md#scenarios), [SC-05](../01-scenarios/README.md#scenarios));
- that the worm holds ([SC-06](../01-scenarios/README.md#scenarios));
- the time of [SC-03](../01-scenarios/README.md#scenarios).

## Pros and cons of the options

### 1:15 worm, 125 mm crank, 1:1.5 transfers, 85 % of K-03; K-01 at 70 s

- Good, because 15 % force margin on both motions and 12.6 % time margin, with catalogue parts
- Bad, because a large sweep on the front, and a worm set to source more cheaply

### 1:15 worm, 100 mm crank, 1:1.25 transfers

- Good, because a smaller sweep and 59.7 s
- Bad, because with the efficiencies above the column step needs 20.8 N, over K-03. In the first draft, which took a flat 0.30 with no handle-side or cross-shaft losses, it needed 19.2 N. The transfers needed 21.1 N with the tray moving backwards (review [02-openscad-modeling-drive-train](../reviews/02-openscad-modeling-drive-train.md), D1)

### 1:20 worm, 100 mm crank, 1:1.6 transfers

- Good, because a smaller sweep and 15.6 N for the column step
- Bad, because 60 + 9.6 + 7.2 s, about 77 s, so K-01 at about 85 s; and the transfers need 1:1.55 at least

### Keep the 80 mm crank

- Good, because the sweep of the earlier estimate
- Bad, because the column step then needs 1:23 at least (1:25) and the transfers 1:1.94 at least (1:2): 75 + 12 + 7.2 s, about 94 s, so K-01 at about 105 s

### Two ratios

- Good, because few turns when the loads are light
- Bad, because a second selector, and the user must judge the load (mechanism, F4-D)

### K-01 kept at 60 s

- Bad, because the chosen drive needs 61.2 s, and the faster options give up the force margin

## More information

Reviews: [02-openscad-modeling-drive-train](../reviews/02-openscad-modeling-drive-train.md) and [02-architecture-and-adr-0030](../reviews/02-architecture-and-adr-0030.md), with the producer's corrections. Not yet modelled: the handle's height for K-16.

Amended by [ADR-0039](0039-drive-each-side-with-its-own-worm-linked-behind-the-trays.md) (2026-12-27): the layout replaces the spur pair and the cross shaft with one worm per side and a chain across behind the trays. With its stages and those proposed for the column line, the column step would need 18.18 N at 125 mm, so the crank becomes 135 mm, provisionally: 16.84 N for a column step, 13.22 N for the transfers, K-01 unchanged at 64.2 s.

Amended again by [ADR-0041](0041-use-a-1-16-worm-and-a-150-mm-crank.md) (2026-12-27): with the column line of [ADR-0040](0040-turn-the-column-loops-through-backed-couplers-driven-at-the-middle.md), backed couplers that bring the two columns' weights together, the worst column step needs 19.5 N with the 1:15 worm and the 135 mm crank. The worm becomes 1:16, the PWG2.0-16-1 wheel of the same set (rated 12.69 N·m), and the crank 150 mm, still provisional: 16.5 N for a column step, 11.9 N for the transfers, K-01 67.3 s (16.05 handle turns a column step). K-01 stays 70 s.
