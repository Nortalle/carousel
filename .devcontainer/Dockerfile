# Development environment for Carousel. CI builds this same Dockerfile, so the
# tools installed here are identical locally and in CI. The devcontainer
# features and VS Code extensions are added on top, locally only.
# Base image pinned by tag and digest; Dependabot updates both.
FROM mcr.microsoft.com/devcontainers/base:2.2.7-trixie@sha256:41ff7ce12ec45f2704f27a6e091831186ad922ec8112e6339425bfefdf5a70f9

# OpenSCAD 2026.11-RC1 from the release AppImage, checked by its SHA-256 and
# extracted (ADR-0018). Dependabot does not track these two values: update them
# by hand when 2026.11 is final.
ARG OPENSCAD_URL=https://github.com/openscad/openscad/releases/download/openscad-2026.11-RC1/OpenSCAD-2026.11-RC1-x86_64.AppImage
ARG OPENSCAD_SHA256=da0af79fc39b76f6e754c91b9a361d2b91658ea5af4d938e23e060368ec929e3

# Libraries the AppImage expects from the system (found with ldd in the spike).
RUN apt-get update && apt-get install -y --no-install-recommends \
    libegl1 libgl1 libglx0 libopengl0 libx11-6 libx11-xcb1 libxcb1 libdrm2 \
    libgbm1 libwayland-client0 libfontconfig1 libfreetype6 libharfbuzz0b \
 && rm -rf /var/lib/apt/lists/*

RUN curl -fsSL -o /tmp/openscad.AppImage "$OPENSCAD_URL" \
 && echo "$OPENSCAD_SHA256  /tmp/openscad.AppImage" | sha256sum -c - \
 && chmod +x /tmp/openscad.AppImage \
 && cd /opt && /tmp/openscad.AppImage --appimage-extract >/dev/null \
 && mv squashfs-root openscad && chmod -R a+rX /opt/openscad \
 && rm /tmp/openscad.AppImage \
 && ln -s /opt/openscad/AppRun /usr/local/bin/openscad

# Python 3 with numpy and scipy from the base image's Debian release, for the
# study scripts in scripts/ (ADR-0038): their versions follow the pinned base
# image. A layer of its own, after OpenSCAD's, so that it rebuilds alone.
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-numpy python3-scipy \
 && rm -rf /var/lib/apt/lists/*

# ffmpeg, ImageMagick and the DejaVu fonts from the same Debian release, to
# caption the 3D model's frames and encode its video (ADR-0047,
# scripts/render-cabinet-3d.sh). A layer of its own, after Python's.
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg imagemagick fonts-dejavu-core \
 && rm -rf /var/lib/apt/lists/*
