---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# License the hardware design under CERN-OHL-S-2.0

## Context and problem statement

The maintainer decided on 2026-12-25 to license the hardware under CERN-OHL-S-2.0 ([C-02](../00-framing/README.md#constraints)). Anyone must be able to study, modify, make and distribute the design ([G-07](../00-framing/README.md#goals)).

## Decision drivers

- Made for hardware designs
- Strongly reciprocal: modified designs stay open
- Accepted by OSHWA certification and fits DIN SPEC 3105-1

## Considered options

- CERN-OHL-S-2.0
- CERN-OHL-W-2.0
- CERN-OHL-P-2.0
- CC BY-SA 4.0

## Decision outcome

Chosen option: "CERN-OHL-S-2.0", because the maintainer chose it: it is written for hardware, it keeps derived designs open, and OSHWA lists it as a recommended hardware licence.

### Consequences

- Good, because derived designs must share their sources
- Bad, because it is not compatible with the GPL, so scripts need their own licence ([R-19](../00-framing/risks.md#register))
- Bad, because it is written for hardware, so documentation (texts, photos) is better served by a documentation licence ([ADR-0015](0015-license-the-documentation-under-cc-by-sa-4-0.md))

### Confirmation

`LICENSE` holds the CERN-OHL-S-2.0 text; every OpenSCAD file is covered by it ([ADR-0017](0017-declare-licences-per-file-with-reuse.md)).

## Pros and cons of the options

### CERN-OHL-S-2.0

- Good, because reciprocal and hardware-specific
- Bad, because not GPL-compatible

### CERN-OHL-W-2.0

- Good, because allows combining with closed parts
- Bad, because weaker reciprocity than the maintainer wants

### CERN-OHL-P-2.0

- Good, because permissive
- Bad, because derived designs can be closed

### CC BY-SA 4.0

- Good, because well known
- Bad, because not written for hardware

## More information

CERN-OHL v2: https://cern-ohl.web.cern.ch/; OSHWA hardware licences: https://certification.oshwa.org/process/hardware.html; GPL incompatibility: https://lists.opensource.org/pipermail/license-review_lists.opensource.org/2020-November/004961.html (2020-11-19); DIN SPEC 3105-1, section 3.3, gives CERN OHL v2 as an example of a licence that complies with the OSHWA definition: https://gitlab.com/OSEGermany/OHS-3105. All checked 2026-12-25.
