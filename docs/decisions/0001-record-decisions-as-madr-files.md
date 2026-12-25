---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Record decisions as MADR files in the repository

## Context and problem statement

Every tool or material choice must be recorded and open to challenge ([CLAUDE.md](../../CLAUDE.md), "Conventions"). The project needs a place and a format for these records before the first choices are made. This tooling decision serves no product goal; it serves the process rules of `CLAUDE.md`. The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Decisions live next to the design they explain, versioned with it
- A plain-text format that any contributor can read and diff
- The same method as the maintainer's previous project

## Considered options

- MADR 4.0.0 files in `docs/decisions/`
- Files in `docs/decisions/` following Michael Nygard's original ADR template (context, decision, status, consequences)
- Decisions recorded only in issues or pull requests
- A wiki page

## Decision outcome

Chosen option: "MADR 4.0.0 files in `docs/decisions/`", because they are versioned with the design, readable as plain Markdown, the format the maintainer already uses, and, unlike Nygard's template, they have sections for decision drivers, considered options and their pros and cons, which the `architecture-and-adr` skill requires.

### Consequences

- Good, because a later reader finds the reasons next to the files
- Bad, because each decision costs a short document to write

### Confirmation

The reviewer checklists of the [project-conventions](../../.claude/skills/project-conventions/SKILL.md) (B5) and `architecture-and-adr` skills check that every choice has an ADR.

## Pros and cons of the options

### MADR files

- Good, because versioned and reviewable in pull requests
- Bad, because a template to follow

### Nygard template

- Good, because shorter and widely known
- Bad, because no drivers, options or pros and cons, so a later reader cannot see what was weighed

### Issues or pull requests

- Good, because no extra file
- Bad, because hard to find later and tied to GitHub

### Wiki

- Good, because easy to edit
- Bad, because not versioned with the design and outside the review loop

## More information

MADR 4.0.0 (2024-09-17): https://adr.github.io/madr/ and https://github.com/adr/madr/releases; Nygard, "Documenting Architecture Decisions" (2011): https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions. Checked 2026-12-25.

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
