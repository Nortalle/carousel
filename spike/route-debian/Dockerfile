# T-12 route 2: devcontainer base + Debian trixie package openscad (2021.01).
FROM mcr.microsoft.com/devcontainers/base:2.2.7-trixie@sha256:41ff7ce12ec45f2704f27a6e091831186ad922ec8112e6339425bfefdf5a70f9
RUN apt-get update && apt-get install -y --no-install-recommends openscad xvfb xauth \
 && rm -rf /var/lib/apt/lists/*
