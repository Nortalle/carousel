# Review: ADR-0047, ffmpeg and ImageMagick in the devcontainer (architecture-and-adr)

- Date: 2026-12-28
- Reviewer: subagent, skill `architecture-and-adr` (report format from `project-conventions`)
- Inputs: the uncommitted
  `docs/decisions/0047-add-ffmpeg-and-imagemagick-to-the-devcontainer-for-the-renders.md`,
  its row in `docs/decisions/README.md`, the last layer of
  `.devcontainer/Dockerfile` and the "ADR-0047" step of
  `.github/workflows/ci.yml` (`git diff`); read against `CLAUDE.md`,
  ADR-0018, ADR-0038, `docs/00-framing/README.md` (C-07, C-09, K-14, G-07),
  `docs/00-framing/scope.md` (IN-12, IN-14), `docs/00-framing/risks.md`
  (R-05, R-23) and `scripts/render-cabinet-3d.sh`, which uses the tools.
- Checks run, in the already built `carousel-dev` image (not rebuilt; the
  render script not run):
  - `ffmpeg -version`: `7.1.6-0+deb13u1`; `convert -version`:
    `ImageMagick 7.1.1-43 Q16`; `magick` is also on the path; Debian 13.7;
    packages `ffmpeg 7:7.1.6-0+deb13u1`, `imagemagick 8:7.1.1.43+dfsg1-1+deb13u15`,
    `fonts-dejavu-core 2.37-8`.
  - The CI command as the non-root user (uid 1000): passes.
  - The same command with two missing tools,
    `sh -c "nosuchtool -version | head -1 && nosuch2 -version | head -1"`:
    prints `not found` twice and **exits 0** (see F4).
  - `docker history`: the new layer is 238 MB; `docker image ls`: 1.89 GB.
    Both match the ADR.
  - What the script needs: `libx264` encoder present; ImageMagick font
    `DejaVu-Sans` resolved; ffmpeg's `drawtext`, `drawbox` and `overlay`
    filters present (see F1); Python `PIL` not installed.
  - Licences, from the image: ffmpeg built `--enable-gpl` (GPL-2.0-or-later),
    ImageMagick under the ImageMagick licence, DejaVu under the Bitstream Vera
    licence: all free, but none of this is in the ADR (F3).
  - No web check was needed for the version claims: they were measured in the
    image.
- Verdict: **changes required**. Three blocking findings, all quick to fix
  in the text: a well-known option with fewer tools is missing (F1), the
  outcome gives no reason tied to the drivers (F2), and the claims have no
  sources (F3). Also a major one in the Dockerfile and CI change: the CI
  check can never fail (F4).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B2 | blocking | ADR-0047:24-29 | A well-known option is missing: **ffmpeg alone**. Debian's ffmpeg has the `drawtext` (libfreetype), `drawbox`, `pad` and `overlay` filters (checked in the image), which can caption the frames, widen them and composite a legend image. The legend itself can come from OpenSCAD (a legend scene with `text()`) or from ffmpeg's `drawbox` and `drawtext`. This option meets the ADR's own driver "as few new tools as possible" better than V1. A second one is close: Pillow from Debian (`python3-pil`) plus ffmpeg, on top of the Python that ADR-0038 already installs. V3 only names imageio from PyPI, so Pillow is not really covered. Right now the choice of ImageMagick is not argued at all: the options differ along two axes (encoder: ffmpeg or none; captioning: ImageMagick, ffmpeg filters, Pillow or HTML), and only the first one is weighed. | Add **V5** "ffmpeg alone: captions with `drawtext`, legend by `overlay` of a PNG rendered by OpenSCAD", and optionally **V6** "ffmpeg with Pillow from Debian", each with its pros and cons. Then say why V1 wins, for example: ImageMagick draws the colour swatches and wrapped labels in one readable command, while the same with `drawtext`/`drawbox` gets long filter graphs, hard to escape in shell. Or switch to V5 if that does not hold. |
| F2  | B3 | blocking | ADR-0047:31-35, 52 | The Decision outcome says "Chosen: **V1**" and then describes the installation. It gives no reason tied to the drivers. Driver 4, "as few new tools as possible", is not met as well as by V5 (F1), and that gap is not stated. The V2 rejection says "the maintainer asked for a video", but the context (line 15) says, correctly, "a 3D view or a video", and the 3D viewer already gives the 3D view. So the need for a video rests on the driver "a video file that can be played anywhere and shared", not on the request. | Add one sentence to the outcome: "because it is the only option that renders, captions and encodes in the devcontainer (driver 1) to a shareable MP4 (driver 2), from packages pinned with the base image (driver 3), all free (driver 4), at the cost of one more tool than V5 (see Consequences)". Add that cost as a Bad consequence. In V2, replace "the maintainer asked for a video" with "the maintainer asked for a 3D view or a video; the viewer gives the first, and only a video file can be sent and played on a phone". |
| F3  | B4 | blocking | ADR-0047:35, 42, 56-59 | No claim the outcome depends on has a source: the versions (ffmpeg 7.1, ImageMagick 7.1), that the packages come from trixie, and the licences behind the driver "free licences". More information lists only repository files. The claims are true (checked in the image, see Checks run), so this is a missing source, not a wrong claim. | In More information, add the Debian package pages with version and date: `https://packages.debian.org/trixie/ffmpeg` (7:7.1.6-0+deb13u1), `https://packages.debian.org/trixie/imagemagick` (8:7.1.1.43+dfsg1-1+deb13u15), `https://packages.debian.org/trixie/fonts-dejavu-core` (2.37-8), each "checked 2026-12-28". Add the licences: ffmpeg GPL-2.0-or-later as Debian builds it, ImageMagick licence, Bitstream Vera licence. Use the exact versions on line 42 (7.1.6 and 7.1.1-43). |
| F4  | M2 | major | `.github/workflows/ci.yml:30`; ADR-0047:47 | The CI step `sh -c "ffmpeg -version \| head -1 && convert -version \| head -1"` can never fail. A pipeline's status is that of its last command (`head`), so a missing `ffmpeg` or `convert` still exits 0 (reproduced with two made-up command names: `not found`, exit 0). The confirmation is not true in the repository today. The step also leaves out what the script really needs: the `libx264` encoder, the `DejaVu-Sans` font, and `magick`, which the script prefers when it is there (and which Debian's ImageMagick 7 provides). | Replace the step with checks that do fail, for example: `docker run --rm --user 1000:1000 carousel-dev sh -c 'set -e; ffmpeg -hide_banner -version > /dev/null; magick -version > /dev/null; ffmpeg -hide_banner -encoders \| grep -q libx264; magick -list font \| grep -q "Font: DejaVu-Sans$"; ffmpeg -version \| head -1; magick -version \| head -1'`. Each check is on its own line or ends in `grep -q`, so its status counts (dash in trixie also accepts `set -o pipefail`). Then rewrite ADR-0047:47 to name these checks. |
| F5  | M1 | major | ADR-0047:37-43 | Some known gaps are missing from the consequences. (a) "the whole render ... runs in one image, locally and in CI" overstates: CI only checks that the tools are there, it does not render, so the animation that IN-12, IN-14 and K-14 ask for in CI is not delivered yet. (b) Three more Debian packages, with their libraries, are not version-pinned, which widens R-23 beyond OpenSCAD's 13 libraries. (c) The script calls `convert` when `magick` is missing, and `convert` is the legacy IM6 name in ImageMagick 7. | Reword the first Good consequence to "can run in one image, locally and in CI; CI checks the tools today and will render the video when the site is built (Step 4)". Add a Bad consequence: "more Debian packages that are not version-pinned, the same exposure as R-23 (rebuilt on every push)". Optionally, drop the `convert` fallback from the script and the ADR, since `magick` is in the image. |
| F6  | M5 | major | ADR-0047:11-15 | The context links `CLAUDE.md` and the review, but not the framing items the decision serves: C-07 (development in the devcontainer), C-09 (automatic checks), K-14, IN-12 and IN-14 (animation on the site, rendered in CI), G-07, and R-23 (unpinned Debian packages). ADR-0018 links C-07 and C-09 for the same kind of tooling decision. | Add to the context: "This tooling decision serves no product goal directly; it serves [C-07] and [C-09], and prepares [K-14] / [IN-14] (an animation on the site) and [IN-12] (images and animation rendered in CI)", with links to `../00-framing/README.md#constraints`, `#success-criteria` (or the anchor the framing uses) and `../00-framing/scope.md`. Cite R-23 in the consequence of F5 (b). |
| F7  | m3 | minor | ADR-0047:50-54 | The chosen option V1 has no entry in "Pros and cons of the options". | Add "**V1:** one image for everything, Debian packages pinned with the base image, ImageMagick draws swatches and text in one command. But about 240 MB more, two tools where V5 would need one, and ImageMagick's history of security fixes." |
| F8  | m4 | minor | ADR-0047:43 | "ImageMagick has a history of security fixes" has no source, and the outcome does not depend on it. | Link the Debian security tracker page `https://security-tracker.debian.org/tracker/source-package/imagemagick` (checked 2026-12-28), or drop the claim and keep only "it reads only the project's own PNG files". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | One decision: the tools that caption and encode the renders in the devcontainer. The title names two tools, but they serve one need. F1 asks for the captioning tool to be argued among the options, not split into a second ADR. |
| B2 | fail | F1: ffmpeg alone (and Pillow from Debian) is missing. |
| B3 | fail | F2: no reason tied to the drivers; the gap on "as few new tools as possible" is not stated; the V2 rejection overstates the request. |
| B4 | fail | F3: no source for the versions, the Debian packages or the licences. The claims themselves check out in the image. |
| B5 | pass | Fits C-07, ADR-0002, ADR-0003 (base image unchanged) and ADR-0038 (same pattern: Debian packages, own layer). Not in conflict with R-23, but it widens it (F5). |
| M1 | fail | F5: there are downsides (size, ImageMagick security), but CI not rendering, the unpinned packages and the `convert` fallback are missing. |
| M2 | fail | F4: the CI step always passes. The second confirmation (the script writes the MP4 in the devcontainer) was not run, as instructed. At review time `build/cabinet-3d/` had frames, `captions.txt` and a `log.txt` but no MP4, so a run was in progress or unfinished. |
| M3 | pass | `accepted`, ISO date, `decision-makers: Claude on its own recommendation`; the first line names the delegation of 2026-12-26; no maintainer decision is reversed. |
| M4 | pass | Row 0047 is in the index with `accepted`; the provisional list is empty. |
| M5 | fail | F6: no framing items linked. |
| M6 | pass | No accepted ADR rewritten; ADR-0018 and ADR-0038 are unchanged; nothing is superseded. |
| M7 | n/a | A software tool, not a material or a bought part. |
| M8 | n/a | No design document under review. |
| M9 | n/a | No design document under review. |
| m1 | pass | About 60 lines, one page. |
| m2 | pass | Number 0047 is the next free one; the kebab-case file name states the decision; the commit scopes are not under review yet. |
| m3 | fail | F7: V1 has no pros and cons. |
| m4 | fail | F8: an unsourced side claim; there are no external links at all. |

## Notes outside the checklist

- The Dockerfile layer itself is sound: `--no-install-recommends`, the apt
  lists removed, a layer of its own after Python's, and a comment that cites
  ADR-0047 and the script. Measured cost: 238 MB, as the ADR says.
- `fonts-dejavu-core` may already be pulled in through `libfontconfig1`
  (fontconfig-config depends on it). Listing it explicitly is still right,
  because the script names the font. No change needed.
- The script's fallback message when the tools are missing ("ADR-0047 puts
  both in the devcontainer") and its `return 1` are a good guard.
- The "Revisit when the project site is built" line is useful. It could also
  say that the site will want the video rendered in CI, which is the F5 (a)
  gap.

## Producer's corrections

| ID | Done |
| --- | --- |
| F1 | V5 (ffmpeg alone) and V6 (ffmpeg and Pillow from Debian) added and argued. V1 is kept for the script's readability: V5's legend would be a filtergraph of about 60 filters with escaped labels. The cost, one tool more than V5, is a Bad consequence. V6 is named as the alternative to revisit if the image's size matters. |
| F2 | The outcome gives its reasons against the drivers (a driver on readability added). V2 reworded: the request was "a 3D view or a video". |
| F3 | Debian package links with exact versions, checked 2026-12-28 with `dpkg-query` in the image; licences from each package's copyright file; exact versions in the outcome. |
| F4 | The CI step replaced by the proposed one (`set -e`, `grep -q`; `magick`, libx264, DejaVu-Sans). Run as uid 1000: exit 0; a made-up tool under `set -e` exits 127. The confirmation is rewritten to name the checks. |
| F5 | (a) The first Good consequence says CI checks the tools and renders later. (b) A Bad consequence cites R-23. (c) The script now calls `magick` only. |
| F6 | The context links C-07, C-09, K-14, IN-12, IN-14 and G-07. |
| F7 | V1's pros and cons added. |
| F8 | The Debian security tracker linked. |
| Open | The MP4 is written in the devcontainer by the full run that followed this review. |
