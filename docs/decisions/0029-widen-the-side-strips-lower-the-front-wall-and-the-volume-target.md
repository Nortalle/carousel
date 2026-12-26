---
status: accepted
date: 2026-12-26
decision-makers: Claude on its own recommendation (the maintainer delegated design choices on 2026-12-26; open to challenge)
---

# Widen the side strips to 84 mm, lower the tray front wall to 15 mm and the usable-volume target to 24 %

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It reverses one maintainer decision: the 40 mm front wall of [D-15](../00-framing/scope.md#decisions).

## Context and problem statement

The framing sized the trays from the spike model T-19 ([spike](../00-framing/spike.md#results)): a side strip of 20 mm per side (T-19's "drive strip"), so trays 474 mm wide, 222.5 mm deep, and 30 mm per place kept for the column carriers, so items of about 101 mm. With the 25 mm gaps of [D-10](../00-framing/scope.md#decisions), that gives the 28 % of [K-02](../00-framing/README.md#success-criteria): 6 × 456 × 204.5 × 100.75 mm ≈ 28.1 % of the reference cabinet's inner volume (564 × 520 × 684 mm ≈ 0.201 m³).

Step 2 changed these figures. In option A2 the side strip holds the whole drive: two loops of 08B chain per side ([ADR-0026](0026-step-the-columns-with-two-offset-loops-per-side.md), [ADR-0027](0027-use-08b-roller-chain-for-the-column-and-transfer-loops.md)), the transfer loops ([ADR-0025](0025-transfer-trays-with-fork-dog-loops.md)), the pins, the top lug rail and the runner layer ([ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md)), and the guard: 83.8 mm per side in the plan-view model, a sum of estimated layers. The trays are 218 mm deep (D-15), the pitch is 13 links, and each tray gives up 4 mm to the tilt of a top transfer (ADR-0028). With the whole drive in the strips, the carriers need no height per place. At full height, though, items can no longer be lifted over the 40 mm front wall at the front top place ([SC-07](../01-scenarios/README.md#scenarios)): they need 176.7 mm, and only 154.7 mm is free under the top rail.

[Q-04](../00-framing/scope.md#open-questions) holds the framing's estimated values. What should the framing say for the strip, the tray, the items and K-02?

## Decision drivers

- Keep every closing gap at 25 mm ([D-10](../00-framing/scope.md#decisions), [K-05](../00-framing/README.md#success-criteria))
- Keep the 08B chain chosen for repairability (ADR-0027)
- Count only volume that the user can fill and empty at the front top place (SC-07)
- Keep K-02 a target that the model checks ([SC-11](../01-scenarios/README.md#scenarios))

## Considered options

- Amend the framing to the model: 84 mm strips, 346 mm trays, items of 126 mm, a 15 mm front wall, K-02 at 24 %
- The same with a front wall of 18 to 21.5 mm
- The same with the 40 mm front wall, items counted only up to the height that lifts over it
- Keep the framing figures (20 mm strips, K-02 at 28 %)
- Keep K-02 at 28 % by narrowing the gaps below 25 mm
- Toothed belts for the column and transfer loops

## Decision outcome

Chosen option: "Amend the framing to the model, with a 15 mm front wall", because it keeps D-10 and ADR-0027 and counts only usable volume. The framing figures become:

- side strip: 84 mm per side, replacing 20 mm. Part design may widen it up to 88 mm per side, the width at which K-02 still holds; beyond that, the strip needs a new decision;
- tray outer width: about 346 mm (564 − 2 × (84 + 25) mm);
- item height: about 126 mm (a tray height of 134.7 mm less the 9 mm floor), with no room per place for carriers;
- tray front wall: 15 mm from the tray bottom, 6 mm above its floor, replacing D-15's 40 mm; a full-height item lifts over it at the front top place with 3 mm to spare (151.7 mm needed, 154.7 mm free);
- K-02: at least 24 % of the reference cabinet's inner volume, replacing 28 %. The model gives 24.7 %, about 12 % less than the framing's 28.1 %: the width costs 28 % (456 to 328.4 mm inside), the depth 2 % (204.5 to 200 mm), and the items gain 25 % (about 101 to 125.7 mm). The base stays the framing's 0.201 m³ (usable inner depth 520 mm), the volume every earlier figure used; it does not follow the 537 mm usable depth that D-15's 3 mm front clearance gives, against which the unit stores 23.9 %.

### Consequences

- Good, because the framing matches the model again, and the plan-view model checks K-02 and the strip on every render
- Good, because the 25 mm gaps and the chain drive stay, and every item counted can come out at the front top place
- Bad, because the unit stores less than the framing promised: 24 % instead of 28 % of the cabinet
- Bad, because a 15 mm front wall holds items less well while the trays move, the more so in the 1.3 degree front-down tilt of a top transfer: a new risk and a manual scenario cover it; if the mock-up fails it, the wall can rise to 18 mm and keep the full item height, or a removable front bar can be added
- Bad, because the margins are thin: 0.7 point over K-02, 3 mm to lift an item out, 2.1 mm between the front lug and the sloping side wall
- Neutral, because Q-04's other values (load, handle force, sheets, cost) and K-01 stay open

### Confirmation

`side-strip-plan-2d.scad` checks the usable volume of A2 against K-02, on the tray of the wider of the needed and the framing strip, and that A2 fits the framing strip; `side-view-2d.scad` checks SC-07 with the 15 mm wall and full-height items. SC-11 quotes 24 %. The mock-up checks that items stay in moving trays.

## Pros and cons of the options

### Amend the framing to the model, with a 15 mm front wall

- Good, because D-10, ADR-0027 and SC-07 hold, with the figures from the model
- Bad, because K-02 loses 4 points and the front wall is low

### The same with a front wall of 18 to 21.5 mm

- Good, because the wall holds items better
- Bad, because above 18 mm the items must be lower (about 122 mm at 21.5 mm, K-02 at exactly 24 %), and 18 mm leaves no margin for SC-07; kept as the fallback if the mock-up fails the 15 mm wall

### The same with the 40 mm front wall

- Good, because D-15 stays as the maintainer set it
- Bad, because only items up to about 104 mm lift out at the front top place, so the usable volume is 20.4 %

### Keep the framing figures

- Good, because nothing in the framing changes
- Bad, because no drive found fits a 20 mm strip (plan-view model): the figures would not describe the unit

### Keep K-02 at 28 % by narrowing the gaps below 25 mm

- Bad, because D-10 rules it out: a closing gap under 25 mm can trap a finger ([K-05](../00-framing/README.md#success-criteria))

### Toothed belts for the column and transfer loops

- Good, because each drive layer is 8 mm narrower: strips of 68 mm, trays of 378 mm, 27.1 % in the plan-view model
- Bad, because it reverses ADR-0027, which chose chain for repairability (stock parts, links that a user can replace)
