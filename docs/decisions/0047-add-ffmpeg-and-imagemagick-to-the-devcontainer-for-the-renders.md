---
status: accepted
date: 2026-12-28
decision-makers: Claude on its own recommendation
---

# Add ffmpeg and ImageMagick to the devcontainer for the renders

Decided by Claude on its own recommendation, under the maintainer's delegation of 2026-12-26. The maintainer may challenge it.

It adds tools to the toolchain of [ADR-0018](0018-install-openscad-2026-11-from-the-release-appimage.md) and [ADR-0038](0038-run-the-study-scripts-in-python-with-numpy-and-scipy-from-the-devcontainer.md). CLAUDE.md asks for all development inside the devcontainer, and every tool choice in an ADR.

## Context and problem statement

The maintainer asked for "a 3D view or a video" that explains the unit as designed so far. `cad/assemblies/cabinet-3d.scad` draws the whole unit. `scripts/render-cabinet-3d.sh` renders its frames and still views with OpenSCAD, and a 3D viewer page with Python. Captioning the frames, setting a legend beside them and encoding a video need tools that the devcontainer did not have. The first version ran that step on the maintainer's host, outside the devcontainer, which its review flagged ([02-openscad-modeling-cabinet-3d](../reviews/02-openscad-modeling-cabinet-3d.md), notes).

This tooling decision serves no product goal directly. It serves [C-07](../00-framing/README.md#constraints) (development in the devcontainer) and [C-09](../00-framing/README.md#constraints) (automatic checks). It also prepares [K-14](../00-framing/README.md#success-criteria) and [IN-14](../00-framing/scope.md) (an animation and a 3D view on the project site), and [IN-12](../00-framing/scope.md) (images and animation rendered in CI), for the project's open publication ([G-07](../00-framing/README.md#goals)).

## Decision drivers

- C-07: everything runs inside the devcontainer, identical locally and in CI
- A video file that can be played anywhere and shared, beside the 3D viewer
- Versions pinned with the rest of the image
- Free licences, and as few new tools as possible
- A render script that a contributor can read and change

## Considered options

- **V1** ffmpeg, ImageMagick and the DejaVu fonts from the Debian release of the devcontainer's base image
- **V2** No video: an HTML frame player, as `scripts/render-side-view.sh` writes, with the captions and legend in HTML
- **V3** Encode in Python with imageio and its own ffmpeg binary, from PyPI
- **V4** Keep the step on the host
- **V5** ffmpeg alone from Debian: captions and legend with its `drawtext`, `drawbox`, `pad` and `overlay` filters
- **V6** ffmpeg and Pillow (`python3-pil`) from Debian: the legend and captions drawn by a Python script

## Decision outcome

Chosen: **V1**, because it is the only option that does all of the following:

- renders, captions and encodes in the devcontainer (C-07);
- produces a shareable MP4;
- uses packages pinned with the base image, all with free licences;
- keeps captioning and the legend in short, readable commands of the shell script: one ImageMagick command a frame.

It costs one more tool than V5 (see Consequences).

The devcontainer's Dockerfile installs `ffmpeg`, `imagemagick` and `fonts-dejavu-core` from Debian trixie, in a layer of their own after Python's. Their versions follow the base image, which is pinned by its digest and updated by Dependabot. The versions today are:

| Package | Version | Licence |
| --- | --- | --- |
| ffmpeg | 7.1.6 | GPL-2.0-or-later as Debian builds it, with libx264 |
| ImageMagick | 7.1.1-43 | ImageMagick licence |
| DejaVu fonts | 2.37 | Bitstream Vera licence |

The script calls ImageMagick 7 as `magick`.

### Consequences

- Good: the whole render, from the checks to the video, can run in one image, locally and in CI. CI checks the tools today. It will render the video when the site is built (Step 4), so IN-12's "animation rendered in CI" is not delivered yet.
- Good: an MP4 plays on a phone and can go on the project site.
- Good: the frames, still views and 3D viewer need no new tool; only the captions and the video do.
- Bad: the image grows by about 240 MB (ffmpeg 7.1 and ImageMagick 7.1 with their libraries, measured on the first build), to 1.9 GB.
- Bad: two new tools where V5 would need one.
- Bad: more Debian packages that are not version-pinned. This is the same exposure as [R-23](../00-framing/risks.md) for OpenSCAD's libraries: a Debian update could break a render, and CI rebuilds the image on every push.
- Bad: ImageMagick has a long list of security fixes ([Debian security tracker](https://security-tracker.debian.org/tracker/source-package/imagemagick), checked 2026-12-28). Here it reads only the project's own PNG files.

### Confirmation

- The CI step of the devcontainer job checks four things, each failing on its own: `ffmpeg` and `magick` run, ffmpeg has the `libx264` encoder, and ImageMagick finds the `DejaVu-Sans` font.
- `scripts/render-cabinet-3d.sh` writes `build/cabinet-3d/cabinet-3d.mp4` in the devcontainer.

## Pros and cons of the options

- **V1:**
  - For: one image for everything, Debian packages pinned with the base image, and ImageMagick draws swatches and text in one command.
  - Against: about 240 MB more, and two tools where V5 would need one.
- **V2:**
  - For: no new tool, and a small output.
  - Against: the maintainer asked for a 3D view or a video. The viewer gives the first, and only a video file can be sent and played on a phone.
- **V3:**
  - For: pinned by pip.
  - Against: it adds a package manager, downloads a binary at build time, and still needs a font and a drawing library.
- **V4:**
  - For: nothing to install.
  - Against: it breaks C-07, and CI cannot render the video.
- **V5:**
  - For: one tool, and a smaller image.
  - Against: the legend's 25 rows, some with six swatches, become a filtergraph of about 60 `drawbox` and `drawtext` filters, with ffmpeg's escaping of colons and quotes in every label. The script would be much harder to read and change.
- **V6:**
  - For: Python is already in the image (ADR-0038), and Pillow is a small package.
  - Against: one more script to write and keep beside the shell script for what ImageMagick does on the command line. It is the closest alternative, if the image's size matters more later.

## More information

- [cabinet-3d.scad](../../cad/assemblies/cabinet-3d.scad), [render-cabinet-3d.sh](../../scripts/render-cabinet-3d.sh).
- Debian packages, checked 2026-12-28 in the built image with `dpkg-query`:
  - [ffmpeg 7:7.1.6-0+deb13u1](https://packages.debian.org/trixie/ffmpeg);
  - [imagemagick 8:7.1.1.43+dfsg1-1+deb13u15](https://packages.debian.org/trixie/imagemagick);
  - [fonts-dejavu-core 2.37-8](https://packages.debian.org/trixie/fonts-dejavu-core).

  The licences come from each package's `/usr/share/doc/<package>/copyright`.
- Review: [02-architecture-and-adr-0047](../reviews/02-architecture-and-adr-0047.md).
- Revisit when the project site is built (Step 4): the site may want a smaller format (WebM) or the 3D viewer alone. Revisit V6 if the image's size becomes a problem.
