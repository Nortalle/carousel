---
status: accepted
date: 2026-12-25
decision-makers: maintainer
---

# Base the devcontainer on the Dev Containers Debian trixie image, pinned by digest

## Context and problem statement

The devcontainer ([ADR-0002](0002-use-a-devcontainer-as-the-reference-environment.md)) needs a base image. This tooling decision serves no product goal; it serves [C-07](../00-framing/README.md#constraints). OpenSCAD itself is not installed yet: the spike chooses its version ([D-03](../00-framing/scope.md#decisions), [Q-08](../00-framing/scope.md#open-questions)). The maintainer approved this choice with the repository skeleton proposal on 2026-12-25.

## Decision drivers

- Works with VS Code devcontainer features (non-root user, common tools)
- Reproducible: pinned, updated by Dependabot
- Close to the systems OpenSCAD packages and images target (Debian)

## Considered options

- `mcr.microsoft.com/devcontainers/base:2.2.7-trixie`, pinned by digest
- The same image's Debian bookworm variant (`2.2.7-bookworm`)
- The same image's Ubuntu variant (`ubuntu24.04`, the OS of the CI runners)
- `debian:trixie-slim` with tools added by hand
- `openscad/openscad` as base image

## Decision outcome

Chosen option: "`mcr.microsoft.com/devcontainers/base:2.2.7-trixie`, pinned by digest", because it is made for devcontainers, and Debian trixie is the current Debian release, the one whose package (2021.01-8) and whose `openscad/openscad` snapshot images (`trixie` tags) the spike will try; Dependabot can update tag and digest together.

### Consequences

- Good, because the image builds in CI and locally
- Bad, because it carries tools the project does not use
- Bad, because adding OpenSCAD later may mean another base or a second stage ([R-05](../00-framing/risks.md))

### Confirmation

`.devcontainer/Dockerfile` names the tag and digest; Dependabot's `docker` entry proposes updates; the CI job builds it.

## Pros and cons of the options

### Dev Containers base image

- Good, because ready for features and VS Code
- Bad, because larger

### Bookworm variant

- Good, because older and well tested
- Bad, because bookworm has been superseded by trixie and is supported only by Debian LTS until 2028-06-30, and its OpenSCAD package is older (2021.01-6)

### Ubuntu variant

- Good, because same OS as the CI runners
- Bad, because the OpenSCAD packages and images the spike will try are built on Debian

### debian:trixie-slim

- Good, because small
- Bad, because the non-root user and common tools must be added by hand

### openscad/openscad

- Good, because OpenSCAD is included
- Bad, because it decides the OpenSCAD version before the spike, and `latest` is still 2021.01 from 2022

## More information

Tags (including `2.2.7-bookworm` and `ubuntu24.04`) checked with the registry API on 2026-12-25: https://mcr.microsoft.com/v2/devcontainers/base/tags/list. Debian `openscad` versions: https://sources.debian.org/src/openscad/; bookworm support: https://www.debian.org/releases/bookworm/. Docker Hub `openscad/openscad`: https://hub.docker.com/r/openscad/openscad (checked 2026-12-25).

The maintainer confirmed this decision on 2026-12-25, after the Step 0 review.
