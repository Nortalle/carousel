# T-12 route 1: devcontainer base + OpenSCAD 2026.11-RC1 AppImage, extracted.
FROM mcr.microsoft.com/devcontainers/base:2.2.7-trixie@sha256:41ff7ce12ec45f2704f27a6e091831186ad922ec8112e6339425bfefdf5a70f9
ARG OPENSCAD_URL=https://github.com/openscad/openscad/releases/download/openscad-2026.11-RC1/OpenSCAD-2026.11-RC1-x86_64.AppImage
ARG OPENSCAD_SHA256=da0af79fc39b76f6e754c91b9a361d2b91658ea5af4d938e23e060368ec929e3
# Libraries the AppImage expects from the system (found with ldd).
RUN apt-get update && apt-get install -y --no-install-recommends \
    libegl1 libgl1 libglx0 libopengl0 libx11-6 libx11-xcb1 libxcb1 libdrm2 \
    libgbm1 libwayland-client0 libfontconfig1 libfreetype6 libharfbuzz0b \
 && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /tmp/openscad.AppImage "$OPENSCAD_URL" \
 && echo "$OPENSCAD_SHA256  /tmp/openscad.AppImage" | sha256sum -c - \
 && chmod +x /tmp/openscad.AppImage \
 && cd /opt && /tmp/openscad.AppImage --appimage-extract >/dev/null \
 && mv squashfs-root openscad && chmod -R a+rX /opt/openscad && rm /tmp/openscad.AppImage \
 && ln -s /opt/openscad/AppRun /usr/local/bin/openscad
