---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Use a devcontainer as the reference development environment

## Context and problem statement

The maintainer requires all development to happen in a devcontainer ([constraint C-07](../00-framing/README.md#constraints)), so that the toolchain is the same on every machine and in CI ([C-09](../00-framing/README.md#constraints)). The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Same tools locally and in CI
- No setup on the host beyond Docker and VS Code
- Maintainer's brief

## Considered options

- Devcontainer defined in `.devcontainer/`
- Tools installed on each host
- Nix or another reproducible-environment tool

## Decision outcome

Chosen option: "Devcontainer defined in `.devcontainer/`", because the maintainer imposed it and CI can build the same Dockerfile.

### Consequences

- Good, because CI builds the same Dockerfile (job "Devcontainer image")
- Bad, because the graphical OpenSCAD preview needs extra work in a container ([R-10](../00-framing/risks.md))
- Bad, because devcontainer features and VS Code extensions are not part of the image CI builds

### Confirmation

The CI job "Devcontainer image" builds `.devcontainer/Dockerfile` on every push to `main` and every pull request.

## Pros and cons of the options

### Devcontainer

- Good, because reproducible and documented in the repository
- Bad, because Docker is required

### Host installs

- Good, because native GUI preview
- Bad, because versions drift between machines and CI

### Nix

- Good, because very reproducible
- Bad, because unfamiliar to most makers and not what the maintainer asked for

## More information

Development Containers specification: https://containers.dev/ (checked 2026-12-25).

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
