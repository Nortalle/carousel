---
status: accepted
date: 2026-12-27
decision-makers: maintainer
---

# Use 08B roller chain for the column and transfer loops

## Context and problem statement

The column loops of [ADR-0026](0026-step-the-columns-with-two-offset-loops-per-side.md) and the transfer loops of [ADR-0025](0025-transfer-trays-with-fork-dog-loops.md) carry pins and forks at fixed spacings: one place (about 165 mm) and one stroke (about 250 mm). [Q-09](../00-framing/scope.md#open-questions) asks for belt or chain. On 2026-12-27 the maintainer chose 08B chain for the columns, then for the transfers, and ruled out special orders: every part must be a stock catalogue item or made in the fablab. After review, the maintainer validated one-attachment brackets, the fork spacing on attachments and cutting the chain in the fablab (2026-12-27).

## Decision drivers

- Catalogue parts only, with a second supplier ([C-04](../00-framing/README.md#constraints), [R-22](../00-framing/risks.md#register))
- Repairable in place, part by part
- Width of the side strips
- Pitch fits the height budget (K-05 needs a place pitch of at least 164.75 mm)

## Considered options

- 08B roller chain (12.7 mm pitch)
- 06B roller chain (9.525 mm pitch)
- T5 or AT5 toothed belt, 10 mm, with cleats
- GT2 toothed belt with cleats

## Decision outcome

Chosen option: "08B roller chain", because it is repaired link by link with stock connecting links, its pitch gives a place within 0.35 mm of the height budget, and all its parts are catalogue items ([S-78](../00-framing/risks.md#sources) to [S-80](../00-framing/risks.md#sources)). The 8 mm per drive layer that a belt would save is given up for repairability.

- Column loops: one place is 13 links (165.1 mm); a loop of 7 pins has 91 links and turns on 13-tooth sprockets (53.07 mm pitch diameter).
- Transfer loops: one stroke is 20 links (254 mm, which widens the gap between the columns from 25 to 32 mm); a loop of 3 forks has 60 links on 10-tooth sprockets (41.10 mm).
- Chain with a bent K2 attachment on every outer link, plain steel (S-78), in 5 m units cut to length in the fablab (a made-to-length order would be a special order); attachments on every link, extended-pin or hollow-pin chains were set aside as special orders or not found in a European catalogue.
- Each pin sits on a fablab-made bracket bolted to one attachment only (its two holes), so the chain still bends at every joint. Because 13 is odd, a pin falls alternately over an attachment and one pitch beyond it: the bracket has two pin holes, so one design serves both; the overhanging pin leaves the pitch path by about 2.2 mm on a sprocket, which gives a lug at most 0.73 mm of height error (side-view model). The bracket puts the pin centre on the line of its link's joints: left on the K2 attachment face, 8.9 mm off that line, a pin would be 3 to 5 mm off its height at a sprocket tangent.
- Each dog of a fork sits on its own attachment, so the two dogs are 4 pitches (50.8 mm) apart and the lug is 36.8 mm long, keeping 2 mm of play on each side.
- A 91-link loop is odd, so it closes with a catalogue offset link (S-79); the 60-link transfer loops close with a connecting link (also made with a K2 attachment). Neither falls under a bracket.

### Consequences

- Good, because every part is a stock catalogue item or made in the fablab, and a worn link or bracket is replaced on its own
- Good, because the breaking load (17.8 kN, [S-74](../00-framing/risks.md#sources)) is far above the working load (about 75 N per chain: 294 N of worst imbalance on 4 chains, estimate), even with the 20 % loss of an offset link
- Bad, because the side strips need about 72 mm each with chain in every layer, against 48 to 56 mm with belts (plan-view model): the tray is narrower (about 370 mm)
- Bad, because a chain needs lubrication near food and is noisier than a belt: a dry or food-grade lubricant and the guards of [ADR-0023](0023-guard-the-drive-and-lock-the-handle-while-the-cabinet-is-open.md) limit it
- Bad, because with chain transfer loops the bottom transfer shafts sit inside the column loops and need brackets from the bottom rail (8 mm of the strip)
- Bad, because all three sources are one seller (Mädler): a second supplier is still to be confirmed for the bill of materials
- Neutral, because a 13-tooth sprocket has a chordal action of about 3 %: the trays jog by under 1 mm near the sprockets
- Neutral, because the 1.4 mm that the 13-link pitch adds comes off the trays (138.7 mm high instead of 139.75 mm)

### Confirmation

The side view draws the attachments and brackets round the sprockets and checks them over the whole cycle; the bill of materials lists every chain part with its catalogue number and a second supplier; the mock-up of a column pair is built from these parts.

## Pros and cons of the options

### 08B roller chain

- Good, because catalogue attachments, offset and connecting links, sprockets from 8 teeth; repairable link by link
- Bad, because the widest drive (20.9 mm at the connecting link) and lubrication

### 06B roller chain

- Good, because narrower (16.8 mm at the connecting link)
- Bad, because 17 links (161.9 mm) breaks K-05 and 18 links (171.5 mm) costs about 19 mm of tray height

### T5 or AT5 toothed belt, 10 mm, with cleats

- Good, because the narrowest (13 mm with flanges), clean and quiet; 33 teeth make 165 mm
- Bad, because the belt is replaced whole, and cleats are welded by the supplier or bolted through the belt, which weakens it

### GT2 toothed belt with cleats

- Good, because thin and common
- Bad, because no welded cleats found for it, and low tensile strength for bolted ones

## More information

Plan-view model: [side-strip-plan-2d.scad](../../cad/assemblies/side-strip-plan-2d.scad). ADR review: [02-architecture-and-adr-0027](../reviews/02-architecture-and-adr-0027.md).
