---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Guard the drive and lock the handle while the cabinet is open

## Context and problem statement

The column loops, the transfer loops and their sprockets run beside the trays (functions F1 and F2 of the [mechanism](../02-design/mechanism.md)). A chain or belt running onto a sprocket makes a nip that can catch a finger, and the 25 mm gaps of [K-05](../00-framing/README.md#success-criteria) do not make such a nip safe: ISO 13854 sets minimum gaps against crushing only ([S-27](../00-framing/risks.md#sources), [R-13](../00-framing/risks.md#register)). The user's hand is inside the cabinet whenever a tray is loaded or unloaded ([SC-07](../01-scenarios/README.md#scenarios), [SC-15](../01-scenarios/README.md#scenarios), [SC-39](../01-scenarios/README.md#scenarios)). On 2026-12-26 the maintainer decided that the chains and sprockets get fixed guards and that the handle is locked while someone reaches into the cabinet; how the cabinet is opened (function F5) was decided afterwards ([ADR-0024](0024-open-the-top-place-with-a-transparent-drop-down-flap.md)).

## Decision drivers

- No reachable nip, with the cabinet open or closed (K-05, R-13)
- Nothing moves while a hand can be inside
- Works with any way of opening the cabinet, as F5 is not decided
- Standard, repairable parts ([C-04](../00-framing/README.md#constraints)), removable for maintenance ([K-07](../00-framing/README.md#success-criteria))

## Considered options

- Fixed guards over every loop and sprocket, plus an interlock that locks the handle while the cabinet is open
- Interlock only
- Fixed guards only
- Gaps and reach distances only

## Decision outcome

Chosen option: "Fixed guards plus an interlock", because the interlock stops every motion while the user's hand is in the cabinet, whichever way it is opened, and the guards are the second barrier if the latch fails, during maintenance, or for a child reaching in. The interlock is a latch moved by the opening part: open, it enters a notch of the handle wheel; closed, it withdraws. It holds the handle shaft upstream of the selector clutch of [ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md); the transfers keep an efficient ratio ([ADR-0022](0022-hold-the-column-load-with-a-self-locking-worm-gear.md)), so a tray pushed by hand could drive them back: Step 2 makes the interlock of ADR-0021 also hold the transfers while the cabinet is open.

### Consequences

- Good, because nothing moves while the cabinet is open, and the guards still cover the nips if the latch fails or a guard part is off
- Good, because independent of the F5 choice: only the part that moves the latch changes
- Bad, because the guards take part of the 20 mm side strips (to check in the 2D model with F1 and F2)
- Bad, because the latch must lock only at a rest position of the selected motion, or the user cannot open the cabinet mid-step: to design with the interlock of [ADR-0021](0021-sequence-the-motions-with-a-selector-lever.md)
- Neutral, because the guards must come off with standard tools for repair (K-07)

### Confirmation

[SC-51](../01-scenarios/README.md#scenarios) on the prototype: with the cabinet open, the handle does not turn under 40 N (twice the 20 N of [K-03](../00-framing/README.md#success-criteria), estimate), and no tray or transfer moves when pushed by hand; [SC-39](../01-scenarios/README.md#scenarios) checks the gaps. No nip can be touched with the test probe of the guarding references chosen in Step 2 (to identify, with edition and date: ISO 13857 safety distances, ISO 14120 guards, ISO 14119 interlocks). The 2D model checks that the guards fit in the side strips.

## Pros and cons of the options

### Fixed guards plus an interlock

- Good, because covers both the closed and the open cabinet
- Bad, because guards and a latch to fit and design

### Interlock only

- Good, because nothing moves while a hand can be inside, with fewer parts
- Bad, because a failed or worn latch, a motion stopped mid-step before the latch engages, maintenance with a guard part off, or a child reaching in leave the nips exposed

### Fixed guards only

- Good, because no latch
- Bad, because a tray, a transfer dog or a loop can still move under a hand reaching into the cabinet

### Gaps and reach distances only

- Good, because no extra parts
- Bad, because sprocket nips stay in reach with the cabinet open

## More information

Options and figures in the [mechanism](../02-design/mechanism.md#f6-keeping-fingers-out).
