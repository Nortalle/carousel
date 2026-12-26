---
status: accepted
date: 2026-12-26
decision-makers: maintainer
---

# Install OpenSCAD 2026.11 from the release AppImage

## Context and problem statement

[ADR-0010](0010-model-the-design-in-openscad.md) chose OpenSCAD and left its version and installation to the spike ([D-03](../00-framing/scope.md#decisions), [Q-08](../00-framing/scope.md#open-questions)). The devcontainer is the reference environment ([ADR-0002](0002-use-a-devcontainer-as-the-reference-environment.md)) and CI builds its image ([ADR-0007](0007-use-github-actions-for-ci.md)). This tooling decision serves no product goal; it serves [C-07](../00-framing/README.md#constraints) and [C-09](../00-framing/README.md#constraints). The spike tried three candidates (trials T-06, T-07, T-08 and T-12 in the [spike report](../00-framing/spike.md#results)).

## Decision drivers

- The Manifold backend, for fast and robust rendering
- Exit codes and headless PNG rendering that CI can rely on
- The same binary in the devcontainer and in CI
- Inputs pinned so the toolchain can be rebuilt ([R-05](../00-framing/risks.md#register))
- A tagged release, even a pre-release, rather than a weekly snapshot, per the spike's decision rule

## Considered options

- Release 2026.11-RC1 AppImage, checksum verified, extracted into the devcontainer image
- Snapshot image `openscad/openscad:trixie.2026-12-21`, pinned by digest
- Debian trixie package `openscad` 2021.01
- RC1 built from its source tarball
- Snapshot AppImage or the `openscad-nightly` packages listed on openscad.org

## Decision outcome

Chosen option: "Release 2026.11-RC1 AppImage", because it passed trials T-06 to T-08 (render with Manifold in 0.43 s, watertight STL, exact DXF, exit code 1 on a warning, PNG without a display), it is a tagged pre-release (GitHub marks it `prerelease`), it installs in the devcontainer that CI already builds, and it is pinned by its SHA-256 on GitHub releases rather than by an image digest on Docker Hub whose retention is unconfirmed. Like the Debian route, it fails the "pinned inputs only" criterion of T-12, because its system libraries come from Debian unpinned; T-11 (preview) was inconclusive with its GUI. When 2026.11 is released, the URL and checksum move to the final release.

### Consequences

- Good, because the devcontainer and CI run the same OpenSCAD binary
- Good, because PNG renders need no `xvfb-run`
- Bad, because the AppImage needs 13 system libraries from Debian that are not version-pinned ([R-23](../00-framing/risks.md#register))
- Bad, because Dependabot ([ADR-0009](0009-use-dependabot-for-updates.md)) does not track the AppImage URL and checksum: the maintainer watches the OpenSCAD releases and updates them by hand, first when 2026.11 is final
- Bad, because the image grows to about 2.1 GB
- Bad, because a release candidate may change before the final release ([R-04](../00-framing/risks.md#register))

### Confirmation

When accepted, `.devcontainer/Dockerfile` installs the AppImage as in `spike/toolchain` (`route-appimage/Dockerfile`, tag `spike-toolchain-final`), in its own `build(devcontainer): ...` commit; the CI job "Devcontainer image" then checks, as the non-root user (uid 1000), that `openscad --version` prints 2026.11. The test strategy (Step 3) adds the render, export and warning checks.

## Pros and cons of the options

### Release 2026.11-RC1 AppImage

- Good, because tagged release, pinned by checksum, passes T-06 to T-08
- Bad, because unpinned system libraries and `chmod -R a+rX` needed for the non-root user

### Snapshot image

- Good, because passes T-06 to T-08 and needs no extra libraries
- Bad, because a weekly snapshot, and using it in the devcontainer means changing the base image of [ADR-0003](0003-base-the-devcontainer-on-the-devcontainers-debian-image.md)

### Debian package 2021.01

- Good, because one `apt-get install`
- Bad, because no Manifold backend (fails T-06) and no PNG without a display

### RC1 from source

- Good, because no system-library mismatch
- Bad, because a long build with many dependencies in every image build

### Snapshot AppImage or nightly packages

- Good, because newest fixes
- Bad, because they change weekly and are not releases

## More information

Release: https://github.com/openscad/openscad/releases/tag/openscad-2026.11-RC1 (2026-12-15), AppImage SHA-256 da0af79fc39b76f6e754c91b9a361d2b91658ea5af4d938e23e060368ec929e3, checked 2026-12-25; download page listing snapshots and nightly packages: https://openscad.org/downloads.html. Evidence: [t06-t08-rc1.txt](../00-framing/spike/t06-t08-rc1.txt), [t12-install.txt](../00-framing/spike/t12-install.txt).
