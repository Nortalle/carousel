---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Use GitHub Actions for continuous integration

## Context and problem statement

Static checks and automated tests run wherever feasible ([C-09](../00-framing/README.md#constraints)); the repository is on GitHub ([ADR-0012](0012-host-the-repository-on-github.md)) and the site on GitHub Pages ([ADR-0011](0011-publish-the-project-site-on-github-pages.md)). The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Integrated with the repository and with Pages deployment
- Free for public repositories
- Can build and run the devcontainer image

## Considered options

- GitHub Actions
- GitLab CI with a mirror
- No CI, checks run by hand

## Decision outcome

Chosen option: "GitHub Actions", because it sits with the repository and deploys to GitHub Pages directly.

### Consequences

- Good, because one platform for code, CI and site
- Bad, because the project depends on GitHub's service

### Confirmation

`.github/workflows/ci.yml` runs on every push to `main` and every pull request.

## Pros and cons of the options

### GitHub Actions

- Good, because built in
- Bad, because tied to GitHub

### GitLab CI

- Good, because open-core
- Bad, because a mirror to maintain

### By hand

- Good, because nothing to set up
- Bad, because contradicts C-09

## More information

GitHub Actions documentation: https://docs.github.com/en/actions (checked 2026-12-25).

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
