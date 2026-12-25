---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Write scenarios in Gherkin

## Context and problem statement

The maintainer decided on 2026-12-25 to write the Step 1 scenarios in Gherkin ([C-10](../00-framing/README.md#constraints), [D-04](../00-framing/scope.md#decisions)). Some scenarios will be checked on the model, others by the manual protocol on a prototype.

## Decision drivers

- Readable by non-programmers
- Each scenario has a stable ID traced to tests
- Can be run automatically where a check is feasible

## Considered options

- Gherkin `.feature` files
- Plain Markdown use cases
- User stories only

## Decision outcome

Chosen option: "Gherkin `.feature` files", because the maintainer chose it, as in the previous project. How automated scenarios are run is decided in the test strategy.

### Consequences

- Good, because one format for automated and manual scenarios (tags `@automated` and `@manual`)
- Bad, because running Gherkin against an OpenSCAD model needs glue code

### Confirmation

From Step 1 on, scenarios live in `features/` (created then) with tags `@SC-xx` and `@automated` or `@manual` (project-conventions, item B4a).

## Pros and cons of the options

### Gherkin

- Good, because structured and executable
- Bad, because glue code for geometry checks

### Markdown use cases

- Good, because simple
- Bad, because not executable

### User stories only

- Good, because short
- Bad, because too vague for tests

## More information

Gherkin reference: https://cucumber.io/docs/gherkin/reference/ (checked 2026-12-25).
