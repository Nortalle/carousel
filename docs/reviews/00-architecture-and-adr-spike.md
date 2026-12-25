# Review: ADR-0018, ADR-0019 and the ADR index after the spike (architecture-and-adr)

- Date: 2026-12-25
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: `docs/decisions/0018-install-openscad-2026-11-from-the-release-appimage.md`,
  `docs/decisions/0019-gate-models-on-openscad-warnings-without-sca2d.md`,
  `docs/decisions/README.md`; checked against `docs/00-framing/spike.md`,
  `docs/00-framing/spike/` (t06-t08-rc1, t06-t08-snapshot, t06-t08-debian,
  t09-sca2d, t12-install), `docs/00-framing/README.md`, `scope.md`,
  `risks.md`, `CLAUDE.md`, ADR-0002, 0003, 0004, 0007, 0009, 0010,
  `.devcontainer/Dockerfile`, `.github/workflows/ci.yml`, the tag
  `spike-toolchain-final` (`spike/route-appimage/Dockerfile`,
  `spike/test_model.scad`, `spike/planted.scad`, `spike/run_image.sh`, read
  with `gh api`), and the web sources below
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B3 | major (lowered from blocking: the gap is stated in the consequences) | 0018:28 | The outcome says the AppImage "passed every toolchain trial". It passed T-06 to T-08 only. T-12 is "Refuted as stated" for this route too (Debian libraries not pinned, `t12-install.txt` line 7), and T-11 is inconclusive with the RC1 GUI (black 3D view). The driver "Inputs pinned so the toolchain can be rebuilt" is not met; R-23 in the consequences states this, but the outcome sentence says the opposite. | Write "it passed T-06 to T-08 (...)" and add "it fails the pinning criterion of T-12 like the Debian route, because of 13 unpinned system libraries (consequence below)". |
| F2  | B2 | major (lowered from blocking: the missing options are ruled out by the stated drivers and would not change the outcome) | 0018:20-24 | Well-known current install routes are not listed. openscad.org/downloads lists, for snapshots, an AppImage, `openscad-nightly` apt packages for Debian 13 from openSUSE Build Service, a snap and a Flathub beta. It also lists a source tarball, and the RC1 release has one (`openscad-2026.11-RC1.src.tar.gz`). Building from source is the only other way to get the tagged RC1 binary on Linux. Flathub stable still ships 2021.01. | Add "Build 2026.11-RC1 from the release source tarball" (con: long build, many build dependencies, also unpinned). Add "Snapshot AppImage or `openscad-nightly` apt packages" (con: snapshots, against the tagged-release driver; the apt route resolves the libraries but keeps no old versions). One line each is enough. |
| F3  | M1 | major | 0018:30-36 | A known cost is missing: Dependabot (ADR-0009) does not track the AppImage URL and checksum in the Dockerfile. ADR-0003 relies on Dependabot updates ("Reproducible: pinned, updated by Dependabot"). Nothing triggers the move from RC1 to the final 2026.11, and later updates are not triggered either: the outcome's "When 2026.11 is released" has no owner or check. | Add "Bad, because OpenSCAD updates are manual: Dependabot does not see the AppImage `ARG`s", and say who watches the release (for example a watched GitHub release, or the R-04 review). |
| F4  | M2 | minor | 0018:40 | The confirmation checks `openscad --version` in the CI job "Devcontainer image". That job builds as root, so a regression of `chmod -R a+rX` (the non-root failure found in T-12) would not be caught. | Run the version check as the devcontainer user, for example `docker run --rm -u 1000 carousel-dev openscad --version`. |
| F5  | m4 | minor | 0018:18, 0018:28 | (a) GitHub marks `openscad-2026.11-RC1` as a pre-release (`"prerelease": true`, published 2026-12-15T02:30Z). The ADR calls it "a tagged release" without saying so. (b) "rather than by a Docker Hub tag" is inaccurate: option (a) is pinned by digest. The unconfirmed retention concerns the image, digest or not. Neither affects the decision. | (a) Write "a tagged pre-release (release candidate)". (b) Write "rather than by a Docker Hub image digest whose retention is unconfirmed". |
| F6  | m4 | minor | 0018:34 | "risk R-23" has no link, unlike the other risk references. | Link `../00-framing/risks.md#register`. |
| F7  | M5 | minor | 0019:10, 0019:26 | ADR-0019 depends on the OpenSCAD of ADR-0018 ("in the chosen OpenSCAD") but does not link it. T-07 also passed on 2021.01 and on the snapshot, so the dependency is weak, but a reader needs to know which ADR fixes the version. | Link ADR-0018 in the context and in "More information". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | 0018: version and route are coupled: the only Linux binary of the RC1 release is the AppImage (assets checked with `gh api`). 0019: one decision, what gates the models. |
| B2 | fail (0018), pass (0019) | F2. 0019: no other OpenSCAD linter is current; "no gate" is excluded by C-09. |
| B3 | fail (0018), pass (0019) | F1. 0019: each driver is backed by T-07 and T-09. |
| B4 | pass | Release URL, date and SHA-256 `da0af79f…29e3` match the GitHub asset digest. sca2d 0.4.0 was uploaded on 2026-06-02 (PyPI JSON). Spike figures match the evidence: 0.43 s, watertight, 249.000 × 227.000 mm, exit 1/0, 35.6 %, 13 libraries, 2.13 GB, 18 info messages with 7 I3001, a 19-line test model. |
| B5 | pass | Keeps the ADR-0003 base, uses the same Dockerfile as ADR-0002 and ADR-0007, and is the "new ADR" that ADR-0010 announces. It matches D-03, Q-08, C-07 and C-09. The Dependabot gap with ADR-0003 and ADR-0009 is a missing consequence (F3), not a contradiction. |
| M1 | fail (0018), pass (0019) | F3. |
| M2 | pass | 0018 says when (on acceptance, in a `build(devcontainer)` commit). The CI job "Devcontainer image" exists, and `route-appimage/Dockerfile` exists at `spike-toolchain-final`. 0019 defers to Step 3. See F4. |
| M3 | pass | Both are `proposed`, dated 2026-12-25, with no maintainer decision claimed. |
| M4 | pass | The index lists 0001 to 0019 with matching statuses. The provisional list is empty. |
| M5 | pass | See F7 (minor). |
| M6 | n/a | Nothing superseded. |
| M7 | n/a | Not a material or bought part. |
| m1 | pass | Each is under one page. |
| m2 | pass | Numbering and kebab-case file names match the titles. |
| m3 | pass | |
| m4 | fail | F5, F6. |

## Notes outside the checklist

- ADR-0004 (proposed) still claims that the bundled language server gives
  "simple diagnostics". T-10 refutes this. Correct ADR-0004 before it is
  accepted (it is proposed, so it can be edited in place).
- `risks.md` marks R-09 "Closed" and R-05 "mitigated" on the strength of
  ADR-0018 and ADR-0019, which are still `proposed`. Consider "proposed
  closure" until they are accepted.
- R-23's mitigation reads "Rebuild the devcontainer image in CI on every
  change (already done)". The CI job runs only on push and pull request, so a
  Debian update between changes goes unnoticed. A scheduled weekly run of the
  job would catch it.
- The release publishes an `.asc` signature next to the AppImage. Verifying
  it in the Dockerfile, on top of the checksum, would protect against a
  replaced asset.
- For the Step 3 gate, `--check-parameters=true` and
  `--check-parameter-ranges=true` (listed in the OpenSCAD command-line help)
  turn parameter misuse into warnings that `--hardwarnings` then fails on.
  This partly covers the downside of ADR-0019.

Sources checked on 2026-12-25:
<https://api.github.com/repos/openscad/openscad/releases/tags/openscad-2026.11-RC1>,
<https://pypi.org/pypi/sca2d/json>, <https://openscad.org/downloads.html>,
<https://flathub.org/apps/org.openscad.OpenSCAD>,
<https://en.wikibooks.org/wiki/OpenSCAD_User_Manual/Using_OpenSCAD_in_a_command_line_environment>.
