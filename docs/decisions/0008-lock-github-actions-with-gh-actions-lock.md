---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Lock GitHub Actions with gh actions-lock

## Context and problem statement

Workflows use third-party actions by tag; a moved tag could run other code. This tooling decision serves no product goal; it serves [C-09](../00-framing/README.md#constraints): the project wants reproducible, reviewable CI. The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Every action pinned to an immutable commit
- Changes visible in pull request diffs
- Little manual work

## Considered options

- `gh actions-lock` lockfile with its verification workflow
- Pin each action by commit SHA in the workflow files
- Tags only

## Decision outcome

Chosen option: "`gh actions-lock` lockfile with its verification workflow", because it pins direct and transitive actions and keeps the workflow files readable.

### Consequences

- Good, because `.github/workflows/actions.lock` records each commit
- Bad, because a Dependabot update of an action needs `gh actions-lock` run on its branch (documented in CONTRIBUTING.md)

### Confirmation

The workflow "Verify actions lockfile" fails if the lockfile and the workflows disagree.

## Pros and cons of the options

### gh actions-lock

- Good, because covers transitive actions
- Bad, because one more tool

### SHA pins in workflows

- Good, because no lockfile to refresh by hand: Dependabot updates SHA pins directly, and a version comment keeps them readable; tools such as pinact or ratchet write the pins
- Bad, because actions used inside other actions (transitive) stay unpinned

### Tags only

- Good, because simplest
- Bad, because a moved tag changes what runs

## More information

gh-actions-lock: https://github.com/github/gh-actions-lock (verify/v0.5.1, checked 2026-12-25).

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
