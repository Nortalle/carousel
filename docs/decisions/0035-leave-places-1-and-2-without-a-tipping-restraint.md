---
status: accepted
date: 2026-12-27
decision-makers: Claude on its own recommendation
---

# Leave places 1 and 2 without a tipping restraint

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it. It answers the question that [tray-support.md](../02-design/tray-support.md), section 2, left to the parts slice. The figures are in [top-transfer-stiffness.md](../02-design/top-transfer-stiffness.md), section 6.

## Context and problem statement

At rest a tray hangs on its four pins, held from below only. At the top places the lip stops a tipping tray, and at the bottom places the runner rail does. At places 1 and 2, the middle places of each column, nothing does. No hand reaches them, since they lie behind the fixed front, but a load can still tip a tray there. With the 3.4 kg tray ([ADR-0034](0034-fit-the-trays-with-a-steel-top-frame-and-confirm-their-roll-with-a-hang-test.md)), 10 kg tips it forwards if centred within 38.0 mm of the tray's front face. A load packed against the front wall over the tray's width and the item height does so only if it is denser than 4.04 kg per litre. Backwards it is somewhat easier, about 3.3 kg per litre (an estimate: the tray's own centre of gravity sits behind mid-depth).

Tray-support.md asked for one of two answers: show that a tipped tray stays clear of the moving parts until a restrained place, or extend a restraint over the columns. It also said that a loading rule is not a safeguard.

## Decision drivers

- No one is at risk at places 1 and 2: they lie behind the fixed front (D-14)
- K-02 and the gap between the columns (32 mm), where any restraint would go
- The consequence of a tipped tray: a jammed column and possibly a broken part
- Repairability: a broken tray part is replaced on its own

## Considered options

- **P0** No restraint; the user instructions and the density threshold
- **P1** Show that a tipped tray stays clear until a restrained place
- **P2** Vertical guides in the runner layer over the middle places

## Decision outcome

Chosen: **P0**. Neither answer of tray-support.md holds: a tipped tray does not stay clear (P1 fails), and P0 does not extend a restraint. P0 is chosen anyway, because tipping needs a load that a kitchen hardly holds, against a consequence to property only. Kitchen goods as stored weigh about 1 to 1.4 kg per litre; only metal or stone objects stood on edge against a wall come near. Tray-support.md's remark that a loading rule is not a safeguard was made for the places a hand reaches, where people are at risk. Here the rule only guards the unit, and [R-32](../00-framing/risks.md#register) keeps the residual risk.

### Consequences

- Good: no new parts, no coverage check, no work in the 32 mm gap between the columns.
- Bad: a tipped tray rides with its back against the tray above and jams at the column's next transfer or against the lip. If the handle is forced against the jam, the worm gear multiplies the handle force into a tray or a side frame: the worst column step already puts 9.1 N·m on the wheel at 17 N on the handle.
- Bad: the user instructions of Step 4 must say not to stand heavy metal or stone objects against a tray's front or back wall.

### Confirmation

On the mock-up of Step 2:

- tip a tray by hand at place 2 and turn the handle slowly with a spring scale on it;
- note where it jams, the force at the handle, and what gives first.

If a part breaks under the 20 N of K-03, or the jam cannot be undone from the front, P2 replaces P0.

## Pros and cons of the options

- **P1:** it would need no parts, but it fails: a tipped tray meets the tray above or below within the column.
- **P2:** fixed strips beside the side frames' front and back edges over the middle places would stop a tray at about 3°. That makes six strips, screwed to the guard sheet, a coverage check over the cycle, and work in the 32 mm gap between the columns. It stays the fallback.

## More information

- Reviews: [02-openscad-modeling-top-transfer-stiffness](../reviews/02-openscad-modeling-top-transfer-stiffness.md), [02-architecture-and-adr-0034](../reviews/02-architecture-and-adr-0034.md).
- Revisit if the mock-up's test breaks a part, or if use shows trays loaded that densely.
