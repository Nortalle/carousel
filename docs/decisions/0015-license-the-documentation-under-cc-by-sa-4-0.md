---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# License the documentation under CC BY-SA 4.0

## Context and problem statement

The documentation (Markdown, photos, sketches, instructions) is not hardware design source; the maintainer left its licence to the framing. It must allow anyone to reuse it ([G-07](../00-framing/README.md#goals)), and releases must state their licences ([K-13](../00-framing/README.md#success-criteria)).

## Decision drivers

- Compatible with the reciprocal spirit of CERN-OHL-S-2.0
- On the OSHWA recommended documentation licences
- Listed as a free licence by DIN SPEC 3105-1

## Considered options

- CC BY-SA 4.0
- CC BY 4.0
- CERN-OHL-S-2.0 for everything

## Decision outcome

Chosen option: "CC BY-SA 4.0". CC BY 4.0 meets the OSHWA and DIN SPEC drivers as well; reciprocity is what separates them, and CC BY-SA 4.0 was chosen because it keeps derived documentation open like the hardware, OSHWA recommends it for documentation, and DIN SPEC 3105-1 cites it as a free licence.

### Consequences

- Good, because documentation reused elsewhere stays open
- Good, because CC BY-SA 4.0 material can go into GPLv3 works (one-way compatibility)
- Bad, because more restrictive than CC BY 4.0, which the CERN OSPO recommends for documentation

### Confirmation

Documentation files, including `CLAUDE.md` and the project skills, carry `CC-BY-SA-4.0` in their REUSE licence declaration ([ADR-0017](0017-declare-licences-per-file-with-reuse.md)); `reuse lint` checks it once the test strategy adds it to CI.

## Pros and cons of the options

### CC BY-SA 4.0

- Good, because reciprocal
- Bad, because some reusers prefer CC BY

### CC BY 4.0

- Good, because simplest to reuse, CERN OSPO default
- Bad, because derived documentation can be closed

### CERN-OHL-S-2.0

- Good, because one licence
- Bad, because written for hardware, awkward for texts and photos

## More information

OSHWA documentation licences: https://certification.oshwa.org/process/documentation.html; CC compatibility: https://creativecommons.org/compatible-licenses/; CERN OSPO: https://ospo.docs.cern.ch/recommendations/licensing/; DIN SPEC 3105-1 source text: https://gitlab.com/OSEGermany/OHS-3105. All checked 2026-12-25.
