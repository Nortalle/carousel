---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Host the repository on GitHub, public

## Context and problem statement

The maintainer decided on 2026-12-25 that the repository is public on GitHub, as `Nortalle/carousel` ([D-05](../00-framing/scope.md#decisions)). Open hardware needs its sources public ([G-07](../00-framing/README.md#goals)).

## Decision drivers

- Public from the start
- Works with GitHub Actions and Pages
- Where the maintainer's other projects live

## Considered options

- GitHub, public
- Codeberg
- GitLab

## Decision outcome

Chosen option: "GitHub, public", because the maintainer chose it and it hosts the CI and the site ([ADR-0007](0007-use-github-actions-for-ci.md), [ADR-0011](0011-publish-the-project-site-on-github-pages.md)).

### Consequences

- Good, because one platform for everything
- Bad, because depends on a commercial service; a mirror stays possible

### Confirmation

The repository https://github.com/Nortalle/carousel is public since 2026-12-25.

## Pros and cons of the options

### GitHub

- Good, because large community and built-in CI and Pages
- Bad, because proprietary platform

### Codeberg

- Good, because non-profit and free software
- Bad, because Actions and Pages work differently

### GitLab

- Good, because open-core with CI
- Bad, because not where the maintainer works

## More information

Repository: https://github.com/Nortalle/carousel (checked 2026-12-25).
