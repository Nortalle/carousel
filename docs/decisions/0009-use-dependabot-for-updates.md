---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Use Dependabot to propose updates

## Context and problem statement

Pinned versions (actions, base image, devcontainer features) go stale and miss security fixes. This tooling decision serves no product goal; it serves [C-09](../00-framing/README.md#constraints), together with the pins of [ADR-0003](0003-base-the-devcontainer-on-the-devcontainers-debian-image.md) and [ADR-0008](0008-lock-github-actions-with-gh-actions-lock.md). The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Updates proposed as reviewable pull requests
- Covers actions, Docker and devcontainers
- Built into GitHub

## Considered options

- Dependabot version updates
- Renovate
- Manual updates

## Decision outcome

Chosen option: "Dependabot version updates", because it is built into GitHub and covers the three ecosystems the repository uses.

### Consequences

- Good, because weekly pull requests with changelogs
- Bad, because action updates need the lockfile refreshed by hand ([ADR-0008](0008-lock-github-actions-with-gh-actions-lock.md))

### Confirmation

`.github/dependabot.yml` lists the `github-actions`, `docker` and `devcontainers` ecosystems; its first runs succeeded on 2026-12-25.

## Pros and cons of the options

### Dependabot

- Good, because built in
- Bad, because less configurable

### Renovate

- Good, because very configurable
- Bad, because an extra app to install

### Manual

- Good, because full control
- Bad, because forgotten

## More information

Dependabot supported ecosystems: https://docs.github.com/en/code-security/reference/supply-chain-security/supported-ecosystems-and-repositories (checked 2026-12-25).

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
