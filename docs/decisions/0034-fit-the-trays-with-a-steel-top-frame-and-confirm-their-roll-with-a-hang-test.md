---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Fit the trays with a steel top frame and confirm their roll with a hang test

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It closes the open point of [ADR-0031](0031-make-the-lugs-and-side-frames-from-stock-steel-angle-and-plywood.md): the lug stays screwed to the plywood tray wall, and the tray gets a top frame. It changes the plays of [ADR-0028](0028-carry-transferring-trays-on-rails-and-a-lip-in-the-side-strips.md) and [ADR-0033](0033-make-the-transfer-rails-from-greased-steel-bar-and-uhmw-pe-sheet.md). The figures are in [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md). Tipping at places 1 and 2 is decided apart, in [ADR-0035](0035-leave-places-1-and-2-without-a-tipping-restraint.md).

## Context and problem statement

A tray hangs from four steel lugs, each reaching 84.4 mm from the tray wall's inner face to its pin. A lug's root moment turns it about the tray's depth axis, the **roll**: the 9 mm plywood side wall bends out of its plane, the floor bends across the tray, the contents sag the floor further, and the screwed joints give. At rest the front lug carries 5078 N·mm, held for months, so the plywood creeps (kdef 0.8, [S-90](../00-framing/risks.md#sources)). Through the 43 mm between the side frame's groove and the pin, the roll lowers the resting side frame onto the runner rail, lifts its tab towards the lip, and lowers the tray front at the top transfer.

A plane frame of the tray's cross-section puts the bare box at about **0.36e6 N·mm/rad** at the front lug, joints taken as rigid. The hand estimates span 0.33e6 to 0.39e6. The side strips cannot take that: below about 0.7e6 the plays grow past the lug's lead-in and the tilt allowance past K-05.

## Decision drivers

- K-02, at least 24 % usable volume; the model gives 24.14 %, so a stiffener may take at most 0.59 % of a tray's inner volume
- K-05, the gaps, and the lug lead-in: neither has room to grow
- Catalogue parts or fablab parts only, few screw sizes, no glue (K-08)
- A value measured on a real tray before the side strips are cut

## Considered options

- **R1** Keep the bare box with a design value of 1.0e6, above every estimate (the first draft of this ADR)
- **R2** Fit a steel top frame (S5), design value 0.7e6, confirmed by a hang test
- **R3** Re-tune the plays for the bare box at about 0.35e6
- **R4** Thicker boards, 12 mm walls and floor (S4), or a steel tube frame at mid height (S1)
- **R5** Stiffer joints between floor and walls (routed housings, more screws)
- **R6** Carry the lug's couple into the floor (S3 of tray-support.md)

## Decision outcome

Chosen: **R2**. Each tray gets a top frame of steel flat bar 20 × 4 mm, laid on the side and back walls' top edges, the walls cut 4 mm lower so the tray keeps its height. It is screwed down into the walls, and its corners are joined with preloaded M4 screws. The side walls then span between the floor and a frame held by the back wall, and the floor no longer carries the roll. The plane frame model gives about 2.6e6 with the frame. The side view carries a design value of **0.7e6 N·mm/rad**, a quarter of that, to leave room for the joints' give. The plays are set for it: runner drop 2.0 mm, lip play 1.26 mm, tilt allowance 5.65 mm, support sag 0.22 mm. A hang test of one framed tray, on a mock-up in Step 2, measures the value. The plays are then re-tuned to it before the side strips are cut.

The support sag rises from 0.15 to 0.22 mm so that the flat-bar standoff under the top lug rail gets 0.11 mm (it sags 0.108 mm). It is a re-split of ADR-0028's tilt budget and follows from the same study.

### Consequences

- Good: the roll stands on a frame estimated at about 4 times the design value, not on a plywood box below it.
- Good: the frame takes 0.40 % of a tray's inner volume, against the 0.59 % that K-02 leaves. An angle in the top inner corners would take 3.4 %.
- Good: the lug, side frame and rails of parts slice 1 do not change.
- Bad: each tray gains 0.5 kg (tray mass 3.4 kg), three cut steel parts and their screws; every force check now runs with 13.4 kg per tray.
- Bad: items lose 1.55 mm (123.05 mm), and K-02 falls from 24.4 % to 24.14 %.
- Bad: the margins sit at their limits until the hang test re-tunes them: the tilt 5.640 of 5.65 mm, the lead-in 3.945 of 4 mm, the top lug rail's bending 156.3 of 156.7 N/mm², the flat bar 0.108 of 0.11 mm. The flat bar's joint to the shaft plate needs about 1.8e8 N·mm/rad to stay within its share.
- Bad: the frame overhangs the inner volume by 11 mm over its top 4 mm: an item of full height cannot stand tight against a side wall.

### Confirmation

- The side view checks the runner margin, the lip margin, the tilt and the lead-in with the roll; breaking runs at 0.65e6 and at a creep factor of 1.0 fail.
- `side-strip-plan-2d.scad` checks the frame against what K-02 leaves.
- The hang test of [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 7, on a mock-up in Step 2: at or above 0.7e6, re-tune the plays to the measured value; below it, enlarge the frame (20 × 5 bar, corner gussets) and measure again. Each further tray gets a one-reading check at assembly.

## Pros and cons of the options

- **R1:** no new parts, but it rests on a value above every estimate. The study shows that the bare box most likely ends below the 0.7e6 floor, so the first hang test would fail.
- **R3:** no new parts, but at 0.35e6 the tilted top tray leaves 23.9 mm to the tray below (K-05 asks 25) even with a 9 mm tilt allowance, and the lead-in is exceeded.
- **R4:** S4 costs 3 mm of height and 6 mm of width, and K-02 falls under 24 %. S1 takes about 3.1 % of the volume.
- **R5:** it removes the joints' give, but the floor and the contents' sag alone already hold the bare box under 0.5e6.
- **R6:** the floor is the soft member, so the couple would bend it all the more.

## More information

- Reviews: [02-openscad-modeling-top-transfer-stiffness](../reviews/02-openscad-modeling-top-transfer-stiffness.md), [02-architecture-and-adr-0034](../reviews/02-architecture-and-adr-0034.md).
- Risk: [R-36](../00-framing/risks.md#register).
- Revisit if the hang test falls under 0.7e6 with the enlarged frame, or if the tray slice changes the walls or the floor.
- Note of 2026-12-27, parts slice 2: the side bars cannot reach the front lug, since the side wall slopes down in front of `side_full_x`; they run from there to the back. A grillage of the whole box, which adds the back wall and the screwed joints' slip, puts the bare box at about 0.67e6 to 0.75e6 and the framed tray at 1.46e6 to 1.61e6, its corners rigid; with corners as free as the box's joints, the frame adds nothing. The decision, the design value and the hang test stand: the bare box only reaches the design value, before its joints' creep, so the frame is still needed. [ADR-0036](0036-join-the-tray-box-with-wood-screws-into-the-plywood-edges.md) sets the box's joints. [ADR-0037](0037-join-the-top-frames-corners-with-plates-and-preloaded-screws.md) sets the corner plates and adds a corner test. Below 0.7e6, the decision ladder now looks first at the corners and the box's screws ([top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), sections 7 and 9).
