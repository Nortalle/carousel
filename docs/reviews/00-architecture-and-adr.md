# Review: Step 0 ADRs 0001 to 0017 and the decisions index (architecture-and-adr)

- Date: 2026-12-25
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: `docs/decisions/0001-*.md` to `docs/decisions/0017-*.md`,
  `docs/decisions/README.md`, `docs/decisions/adr-template.md`; as context
  `docs/00-framing/README.md`, `scope.md`, `risks.md`, `CLAUDE.md`,
  `.claude/skills/project-conventions/SKILL.md`; the files the confirmations
  name: `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
  `.github/workflows/ci.yml`, `.github/workflows/verify-lockfile.yml`,
  `.github/workflows/actions.lock`, `.github/dependabot.yml`, `LICENSE`,
  `README.md`, `CONTRIBUTING.md`, `CHANGELOG.md`, `.editorconfig`; every web
  source the ADRs cite, the MCR registry API, the Docker Hub API, the Open VSX
  and Marketplace APIs, PyPI, the SPDX licence list and `gh api` on the
  repositories cited
- Verdict: changes required

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B4, B3 | blocking | `0016-license-the-scripts-under-gpl-3-0-or-later.md:14,53` | The only con given for CERN-OHL-S-2.0 is false: "not OSI-approved for software, so it fails OSHWA's software rule". CERN-OHL-S-2.0 is OSI-approved (OSI page https://opensource.org/license/cern-ohl-s-2-0; SPDX licence list 3.29.0, 2026-09-16, `isOsiApproved: true`), so it meets the OSHWA rule ("all Open Source Initiative approved licenses are acceptable"). The first driver ("OSI-approved") therefore does not separate the three options, and the rejection of CERN-OHL-S rests on a wrong fact. | Replace the con with the real reasons, sourced: CERN's own author advises against a GPL-incompatible reciprocal licence for software (J. Serrano, OSI license-review, 2020-11-19, already cited as S-15), and OSHWA's recommended software list (Apache, GPL, LGPL, MIT, MPL) does not include it. Replace driver 1 by one that separates the options, for example "a licence written for and recommended for software". |
| F2  | B2 | blocking | `0001-record-decisions-as-madr-files.md:7,19-23` | The title decides both the place (repository) and the format (MADR). The options only vary the place; no alternative record format is weighed, although Michael Nygard's original ADR template (the best-known one, which adr-tools uses) and Y-statements are well-known current alternatives. | Add "Nygard-style ADR files in `docs/decisions/`" as an option with pros and cons (shorter; fewer sections for options and drivers), and say why MADR 4.0.0 wins (drivers already include "same method as the previous project"). |
| F3  | B2 | blocking | `0003-base-the-devcontainer-on-the-devcontainers-debian-image.md:7,19-23` | The title decides "Debian trixie", but the variants of the same image are not weighed. `mcr.microsoft.com/devcontainers/base` also publishes `2.2.7-bookworm` and `ubuntu-24.04` / `ubuntu-26.04` tags (MCR tags list, checked 2026-12-25); Ubuntu 24.04 is also the CI runner (`ci.yml:20`). | Add "the same image, Ubuntu 24.04 variant" (and optionally bookworm) as options, and tie the choice of trixie to the driver "close to the systems OpenSCAD packages and images target" (Debian trixie package 2021.01-8, `openscad/openscad:trixie` snapshots). |
| F4  | B4 | blocking | `0006-install-the-github-cli-with-a-devcontainer-feature.md:26,56` | The outcome rests on "Dependabot's `devcontainers` entry follows it", which is not sourced; the only source is the feature's folder. The claim is true, with a limit worth stating: GitHub's supported-ecosystems page says the updater keeps features "pinned to the latest major version" in `devcontainer.json`. | Cite https://docs.github.com/en/code-security/dependabot/ecosystems-supported-by-dependabot/supported-ecosystems-and-repositories (checked date) and link [ADR-0009](0009-use-dependabot-for-updates.md); say that Dependabot will only propose major bumps of `:1`. |
| F5  | M1 | major | `0011-publish-the-project-site-on-github-pages.md:29-32` | The only downside given (GLB conversion, R-11) is not a consequence of GitHub Pages: any static host needs it. The real limits of the chosen option are missing, although the site will host STL, 3MF, DXF and GLB downloads (IN-14, K-14): a published site may be no larger than 1 GB, a soft bandwidth limit of 100 GB per month, deployments time out after 10 minutes (GitHub Pages limits page), and the dependence on GitHub. | Replace or complement the bullet with these limits, sourced (https://docs.github.com/en/pages/getting-started-with-github-pages/github-pages-limits, checked date), and move the GLB step to "More information" as a note shared with every option. |
| F6  | M1 | major | `0017-declare-licences-per-file-with-reuse.md:10,28-32`; `0015-*.md:10`; `0016-*.md:10` | The three licences cover hardware, documentation and scripts, but REUSE requires every file to carry licence information. No ADR says which licence covers files that are none of these: workflows and `actions.lock`, `devcontainer.json`, `Dockerfile`, `.editorconfig`, `.gitignore`, issue templates, the future `site/` code (HTML, JavaScript for the 3D view), `CLAUDE.md` and the skills. This is a known gap of the chosen option. | State the rule in ADR-0017 (for example: configuration files under CC0-1.0, site code under GPL-3.0-or-later like scripts, `CLAUDE.md` and skills as documentation), or list it as an open consequence with the step that settles it. |
| F7  | M2 | major | `0017-declare-licences-per-file-with-reuse.md:36` | The confirmation says "until then the licence of each folder is stated in the README". `README.md`, "License", states nothing per folder; it says CERN-OHL-S-2.0 covers the whole repository until the framing chooses (consistent with project-conventions section 9 today, but not with the confirmation). | Say when the README is updated (in the commit that accepts ADR-0015 to ADR-0017), or, cheaper and automatic, add `REUSE.toml` and a `reuse lint` CI job when the ADRs are accepted instead of waiting for Step 3. |
| F8  | M5 | major | `0006-*.md:11`, `0009-use-dependabot-for-updates.md:11`, `0016-*.md:10` | ADR-0009's context links nothing; ADR-0016's context links nothing (no G-07, no `CLAUDE.md` "Documentation and scripts licences", no project-conventions section 9, no R-19); ADR-0006 links only ADR-0008, not the devcontainer-only rule (C-07) it serves. The producer guide also asks a tooling ADR that serves no product goal to say so; 0001, 0003, 0005, 0006, 0008 and 0009 do not. | Add the links: 0009 to C-09 and ADR-0008 (pinned versions), 0016 to G-07, `CLAUDE.md` and R-19, 0006 to C-07; add one sentence "This tooling decision serves no product goal; it serves C-07 / C-09" where it applies. |
| F9  | M2 | minor | `0010-model-the-design-in-openscad.md:37`, `0013-write-scenarios-in-gherkin.md:36` | The confirmations name `cad/` and `features/`, which do not exist yet, without saying when they will be true. Lowered from major: the contexts state that scenarios come in Step 1 and the version comes from the spike. | Add "from Step 1" (0013) and "from the spike / Step 4" (0010) to the confirmation sentences. |
| F10 | m3 | minor | `0008-lock-github-actions-with-gh-actions-lock.md:45-48` | The "SHA pins in workflows" option is weighed only by "unreadable": it omits that a version comment (`@<sha> # v7.0.1`) keeps it readable, that tools such as pinact or ratchet write the pins, and that this option avoids the manual lockfile refresh the chosen option needs on every Dependabot pull request (consequence line 32). The chosen option's real advantage (transitive actions, upstream verification) stays valid. | Complete the pros of the SHA-pin option (version comments, no extra lock step) and keep the outcome on the transitive-pinning driver. |
| F11 | m4 | minor | 0001:57, 0007:57, 0009:57, 0010:58, 0011:57, 0014:63, 0015:57 | Non-canonical or incomplete sources: `https://docs.github.com/actions` (302 to `/en/actions`), `https://docs.github.com/code-security/dependabot` (302 to an unrelated supply-chain page), `.../compatible-licenses/` on creativecommons.org (301 to `/compatible-licenses/`), `ospo.docs.cern.ch/recommendations/licensing` (302, trailing slash). MADR is cited without its version (4.0.0, 2024-09-17). ADR-0010 cites `src/openscad.cc` for export formats, but the format list is in `src/io/export.cc` at the same tag. ADR-0011's "free for public repositories" and ADR-0014's "fits DIN SPEC 3105-1" are unsourced (DIN SPEC 3105-1 section 3.2 does list CERN OHL v2 as a free licence; GitHub Pages is available in public repositories with GitHub Free). | Use the final URLs, add MADR 4.0.0, cite `src/io/export.cc`, and add the GitHub Pages and DIN SPEC 3105-1 sources (both already cited elsewhere in the framing). |
| F12 | m2 | minor | `docs/decisions/README.md:4-5` | The naming example `0001-record-decisions-with-madr.md` no longer matches the real ADR `0001-record-decisions-as-madr-files.md`. | Use the real file name as the example, or a neutral one. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Every ADR records one decision and its title states it. Borderline titles accepted: 0003 "pinned by digest" is how the "Reproducible" driver is met; 0012 "public" follows from G-07; 0005 "with the extension" is the means of applying EditorConfig. 0001 decides place and format, see F2. |
| B2 | fail | F2 (0001), F3 (0003). All other ADRs list at least two real options including the status quo or "no tool" where plausible, and the outcome names one of them: 0002 (devcontainer, host, Nix), 0004 (Leathong, Antyos, none), 0005, 0006, 0007, 0008, 0009 (Dependabot, Renovate, manual), 0010 (OpenSCAD, FreeCAD, CadQuery/build123d), 0011, 0012, 0013, 0014 (three CERN-OHL variants, CC BY-SA), 0015, 0016, 0017. |
| B3 | fail | F1 (0016: driver 1 does not separate the options, and the rejection of CERN-OHL-S rests on a false claim). Elsewhere the outcomes cite the drivers; unmet drivers are stated as consequences: 0004 "maintained" (no release since 2025-05-28), 0006 "updated with the other pieces" (pinned to major only), 0005 "checkable by a tool later" (no CI check yet). Maintainer decisions (0010 to 0014) still state what was weighed. |
| B4 | fail | F1 (0016), F4 (0006). Verified on 2026-12-25: MCR tag `2.2.7-trixie` is the newest trixie tag and its index digest is `sha256:41ff7ce1...a70f9`, as in the Dockerfile; Docker Hub `openscad/openscad:latest` last updated 2022-01-13, weekly `trixie.YYYY-MM-DD` tags exist; Leathong 2.0.1 of 2025-05-28 (Marketplace and Open VSX, GPL-3.0, last commit 2025-07-10, inline preview merged unreleased); Antyos 1.3.2 of 2025-01-30, more installs, commits on 2026-12-17; gh-actions-lock pins "every direct and transitive action", tag `verify/v0.5.1` exists; OpenSCAD 2021.01 is the latest stable, 2026.11-RC1 prerelease of 2026-12-15, no STEP or glTF exporter in `src/io/export.cc`; deploy-pages v5.0.1 of 2026-09-01; OSHWA lists CERN-OHL-S-2.0 for hardware, CC BY-SA for documentation and GPL for software; CC declares BY-SA 4.0 one-way compatible with GPLv3; CERN OSPO recommends CC-BY for documentation; DIN SPEC 3105-1 section 3.2 cites CC-BY-SA 4.0, GPLv3 and CERN OHL v2 as free licences; sca2d 0.4.0 is GPLv3; REUSE 3.3 of 2024-11-14 is the current spec, `reuse` 6.3.0 of 2026-10-30; the OKH repository is REUSE-compliant (api.reuse.software, `compliant`); Serrano's message supports the GPL incompatibility. |
| B5 | pass | No contradiction found with the framing constraints (C-01, C-02, C-07 to C-10, D-03 to D-05) or between ADRs. 0015 to 0017 are `proposed`, so project-conventions section 9 and the README ("CERN-OHL-S-2.0 covers the whole repository") still hold. |
| M1 | fail | F5 (0011), F6 (0017, with 0015 and 0016). Every other ADR states at least one honest downside, including 0002 (features and extensions not in the CI image), 0003 (adding OpenSCAD may need another base), 0006 (loose pin, not in CI), 0010 (old stable release, no STEP export), 0014 (GPL incompatibility). |
| M2 | fail | F7 (0017), F9 (0010, 0013, minor). Checked true today: 0002 and 0003 (CI job "Devcontainer image" builds `.devcontainer`; tag and digest in the Dockerfile; Dependabot `docker` entry), 0004 and 0006 (`devcontainer.json` lists the extension and the feature), 0007 (`ci.yml` on push to `main` and pull requests), 0008 (workflow "Verify actions lockfile"; CONTRIBUTING.md documents the refresh), 0009 (`dependabot.yml` lists the three ecosystems; the three Dependabot runs of 2026-12-25 16:58 UTC succeeded), 0012 (repository public, created 2026-12-25), 0014 (`LICENSE` is CERN-OHL-S v2). 0001 and 0005 rely on review items, which exist. 0011, 0015 and 0016 say when their check starts. |
| M3 | pass | All front matter has a valid status and the ISO date 2026-12-25. 0004 and 0015 to 0017 are `proposed` without `decision-makers`; the 13 accepted ADRs carry `decision-makers: maintainer` and give the date in their context. See the note below on the evidence of approval. |
| M4 | pass | The index lists all 17 ADRs with titles equal to their H1 and statuses equal to their front matter. Every item of the former provisional list has its ADR (0001 to 0011, 0013, 0014), and the list is now empty. |
| M5 | fail | F8 (0006, 0009, 0016). The other contexts link the framing, `CLAUDE.md` or project-conventions rules they serve. |
| M6 | n/a | No ADR is superseded, deprecated or rejected; nothing accepted existed before. |
| M7 | n/a | No ADR concerns a material or a bought part. |
| m1 | pass | Every ADR is 56 to 63 lines. |
| m2 | fail | F12 (index example). ADR file names are four digits plus kebab-case and match the titles. |
| m3 | fail | F10 (0008). Every option of every ADR has at least one pro and one con. |
| m4 | fail | F11. All 29 cited URLs answer; four redirect. |

## Notes outside the checklist

- Evidence of the maintainer's approval. ADRs 0001, 0003 and 0005 to 0009
  are `accepted` on the strength of one sentence, "The maintainer approved
  this choice with the repository skeleton proposal on 2026-12-25". Nothing
  else in the repository records that approval: `CLAUDE.md`, "Decided by the
  maintainer", lists only OpenSCAD, CERN-OHL-S-2.0, repairability, checks,
  GitHub Pages, the devcontainer with an extension, and Gherkin, and the former
  provisional list called these "choices made for the repository skeleton".
  The coordinator should get the maintainer to confirm these seven at the
  freeze, or set them to `proposed`.
- ADR-0014, line 33: GPL incompatibility explains why scripts need their own
  licence, not why documentation does (R-19 is about code). Suggest "so scripts
  need their own licence; documentation gets one better suited to text and
  photos".
- ADR-0016, line 26: running sca2d as a separate command does not require
  licence compatibility; only code that imports or embeds it does. The argument
  is weak, not wrong.
- ADR-0017: per-folder `LICENSE` files, common in open-hardware repositories,
  could be named as a variant of the "README table" option.
- ADR-0006 and ADR-0008: the `gh actions-lock` extension is not installed in
  the devcontainer and CONTRIBUTING.md does not give
  `gh extension install github/gh-actions-lock`; a contributor following
  CONTRIBUTING.md will not find the command.
- `CHANGELOG.md` says the project "adheres to Semantic Versioning", while the
  framing leaves the meaning of a version open (Q-07). This is for the framing
  or a later ADR, not these ADRs.
- `CHANGELOG.md` "Unreleased" does not yet mention the ADRs or the framing
  (project-conventions M5); add it in the freezing commit.
- Unlike the other docs, which wrap at about 80 characters, the ADRs use one
  line per paragraph. `.editorconfig` does not forbid it; this is only a matter
  of consistency.
