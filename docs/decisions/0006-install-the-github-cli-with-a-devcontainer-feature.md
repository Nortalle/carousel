---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Install the GitHub CLI with a devcontainer feature

## Context and problem statement

Working on the repository needs `gh` inside the devcontainer, for example to run `gh actions-lock` ([ADR-0008](0008-lock-github-actions-with-gh-actions-lock.md)). This tooling decision serves no product goal; it serves [C-07](../00-framing/README.md#constraints). The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Little configuration
- Updated with the other devcontainer pieces

## Considered options

- Feature `ghcr.io/devcontainers/features/github-cli:1`
- Install `gh` in the Dockerfile from GitHub's apt repository
- Use `gh` from the host only

## Decision outcome

Chosen option: "Feature `ghcr.io/devcontainers/features/github-cli:1`", because it is one line and Dependabot's `devcontainers` updater follows it ([ADR-0009](0009-use-dependabot-for-updates.md)); that updater keeps features pinned to their latest major version, so it only proposes a move from `:1` to `:2`.

### Consequences

- Good, because no Dockerfile change
- Bad, because the feature is pinned to its major version only, with no `devcontainer-lock.json`, and CI does not install it

### Confirmation

`.devcontainer/devcontainer.json` lists the feature. Pinning it more tightly is left to a later ADR if a feature update ever breaks the environment.

## Pros and cons of the options

### Devcontainer feature

- Good, because one line
- Bad, because loosely pinned

### Dockerfile install

- Good, because pinned and also in the CI image
- Bad, because more lines to maintain

### Host only

- Good, because nothing to install
- Bad, because breaks the devcontainer-only rule

## More information

Feature: https://github.com/devcontainers/features/tree/main/src/github-cli; Dependabot devcontainers updater: https://docs.github.com/en/code-security/reference/supply-chain-security/supported-ecosystems-and-repositories. Both checked 2026-12-25.

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
