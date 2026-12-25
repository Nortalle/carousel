---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# License the scripts under GPL-3.0-or-later

## Context and problem statement

Tooling scripts (checks, bill of materials generation, conversions) and the site's code will appear from Step 3; they are software, not hardware design. The maintainer left their licence to the framing ([CLAUDE.md](../../CLAUDE.md), "Proposed, to confirm"). Anyone must be able to reuse them ([G-07](../00-framing/README.md#goals)), and they must not be mixed with hardware sources by mistake ([R-19](../00-framing/risks.md#register)).

## Decision drivers

- On OSHWA's recommended software licences
- Reciprocal, like the rest of the project
- Written for software, so its terms fit scripts and site code

## Considered options

- GPL-3.0-or-later
- MIT
- CERN-OHL-S-2.0

## Decision outcome

Chosen option: "GPL-3.0-or-later", because it is on OSHWA's recommended software list, keeps derived scripts open like the hardware, is written for software, and lets scripts reuse code from GPL tools such as sca2d (GPLv3).

### Consequences

- Good, because consistent reciprocity across the project
- Bad, because GPL code cannot be mixed into a CERN-OHL-S file: scripts stay separate files ([R-19](../00-framing/risks.md))
- Bad, because some reusers avoid copyleft scripts

### Confirmation

Script files carry `GPL-3.0-or-later` in their REUSE declaration ([ADR-0017](0017-declare-licences-per-file-with-reuse.md)).

## Pros and cons of the options

### GPL-3.0-or-later

- Good, because reciprocal and OSI-approved
- Bad, because copyleft limits reuse in closed tools

### MIT

- Good, because maximally reusable
- Bad, because derived scripts can be closed

### CERN-OHL-S-2.0

- Good, because one licence
- Bad, because its author advises against a GPL-incompatible reciprocal licence for software, and it is not on OSHWA's recommended software list (it is OSI-approved, so OSHWA would accept it)

## More information

OSHWA software licences: https://certification.oshwa.org/process/software.html; OSI page for CERN-OHL-S-2.0: https://opensource.org/license/cern-ohl-s-2.0; J. Serrano on software and GPL incompatibility: https://lists.opensource.org/pipermail/license-review_lists.opensource.org/2020-November/004961.html (2020-11-19); sca2d licence (GPLv3): https://pypi.org/project/sca2d/. All checked 2026-12-25.
