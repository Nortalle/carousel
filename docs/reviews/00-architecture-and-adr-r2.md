# Review: Step 0 ADRs 0001 to 0017 and the decisions index, re-review (architecture-and-adr)

- Date: 2026-12-25
- Reviewer: subagent, skill `architecture-and-adr`
- Inputs: `docs/decisions/0001-*.md` to `docs/decisions/0017-*.md`,
  `docs/decisions/README.md`, `docs/decisions/adr-template.md`, the first
  report `docs/reviews/00-architecture-and-adr.md`; as context
  `docs/00-framing/README.md`, `scope.md`, `risks.md`, `CLAUDE.md`,
  `.claude/skills/project-conventions/SKILL.md`; the files the confirmations
  name: `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
  `.github/workflows/ci.yml`, `.github/workflows/verify-lockfile.yml`,
  `.github/dependabot.yml`, `README.md`, `CONTRIBUTING.md`, `CHANGELOG.md`,
  `CODE_OF_CONDUCT.md`, the `.github/` templates; every web source the ADRs
  cite (HTTP status of all 37 URLs), the MCR registry API, the Docker Hub tag
  API, sources.debian.org and the Debian madison API, the GitHub Docs pages on
  Dependabot ecosystems and Pages limits, the OSHWA licence pages, the DIN SPEC
  3105-1 source text on GitLab, the REUSE FAQ and API, and `gh api` on
  `adr/madr`, `openscad/openscad`, `actions/deploy-pages`,
  `github/gh-actions-lock` and `Nortalle/carousel`
- Verdict: approved with corrections

## Status of the first review's findings

| ID  | Status | Evidence |
| --- | ------ | -------- |
| F1  | resolved | ADR-0016 driver 1 is now "On OSHWA's recommended software licences" (OSHWA lists Apache, GPL, LGPL, MIT, Mozilla; checked), which separates CERN-OHL-S from the other two. The CERN-OHL-S con now gives the author's advice (S-15) and the OSHWA list, and states that it is OSI-approved. The OSI URL answers 200. |
| F2  | resolved | ADR-0001 weighs "Nygard's original ADR template" with pros and cons, and the outcome says why MADR wins (drivers, options, pros and cons required by the skill). MADR 4.0.0 of 2024-09-17 confirmed with `gh api`. |
| F3  | resolved, with a new error | ADR-0003 adds the bookworm and Ubuntu variants (tags `2.2.7-bookworm` and `ubuntu24.04` exist in MCR) and ties trixie to the "Debian" driver. The bookworm con added for this contains a false claim, see N1. |
| F4  | resolved | ADR-0006 cites the GitHub Docs ecosystems page (200, canonical; the older `dependabot/ecosystems-supported-by-dependabot/...` path now redirects to it) and links ADR-0009; the page says the updater keeps features "pinned to the latest major version", as the outcome now states. |
| F5  | resolved | ADR-0011 states the 1 GB site limit, the 100 GB per month soft bandwidth limit and the 10 minute deployment timeout, all confirmed on the Pages limits page; the GLB note moved to "More information" as shared by every option. |
| F6  | resolved | ADR-0017 adds the rule for files under none of the three licences (configuration `CC0-1.0`, site code GPL, Markdown and skills CC BY-SA); ADR-0015 confirmation names `CLAUDE.md` and the skills. Two small gaps of the rule remain, see N3. |
| F7  | resolved | ADR-0017 confirmation now says the README, `REUSE.toml` and `LICENSES/` are updated when 0015 to 0017 are accepted, and that until then `LICENSE` covers the whole repository, which is what `README.md` says. |
| F8  | resolved | ADR-0009 links C-09, ADR-0003 and ADR-0008; ADR-0016 links `CLAUDE.md`, G-07 and R-19; ADR-0006 links C-07. 0001, 0003, 0005, 0006, 0008 and 0009 now say they serve no product goal and name the constraint. ADR-0008 now links C-09 twice in one sentence (note below). |
| F9  | resolved | ADR-0010: "From the spike on, every model file in `cad/` ..."; ADR-0013: "From Step 1 on, scenarios live in `features/` (created then)". |
| F10 | resolved | ADR-0008's SHA-pin option now lists version comments, Dependabot updating the pins directly and pinact or ratchet; the outcome stays on transitive pinning. |
| F11 | resolved | `https://docs.github.com/en/actions`, the Dependabot page, `creativecommons.org/compatible-licenses/` and `ospo.docs.cern.ch/recommendations/licensing/` all answer 200 without redirect; MADR 4.0.0 cited; ADR-0010 cites `src/io/export.cc` at `openscad-2026.11-RC1` (formats checked: STL, 3MF, OFF, OBJ, WRL, DXF, SVG, PDF, PNG, no STEP or glTF); GitHub Pages "available in public repositories with GitHub Free" sourced in 0011; DIN SPEC 3105-1 section 3.3 does give "CERN OHL v2" as an example of an OSHWA-compliant licence (0014). |
| F12 | resolved | `docs/decisions/README.md` uses `0001-record-decisions-as-madr-files.md` as the example. |

Notes of the first report: CONTRIBUTING.md now gives
`gh extension install github/gh-actions-lock`; `CHANGELOG.md` no longer claims
Semantic Versioning (it points to Q-07) and its "Unreleased" section lists the
framing and the ADRs; ADR-0014 now says why documentation gets its own licence;
ADR-0016's sca2d argument is now about reusing code, which is correct. Not
changed, and still worth a word to the maintainer: the evidence of approval of
0001 to 0003 and 0005 to 0009 (see notes); the per-folder `LICENSE` variant in
0017 and line wrapping (optional).

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| N1  | B4 | major | `0003-base-the-devcontainer-on-the-devcontainers-debian-image.md:51` | The bookworm con says "the `openscad/openscad` bookworm snapshots lag behind". Docker Hub shows the opposite: weekly `bookworm.YYYY-MM-DD` tags are published alongside the `trixie` ones, and the newest snapshot is `bookworm.2026-12-23` (`bookworm` tag updated 2026-12-23), two days after `trixie.2026-12-21` (tag API, checked 2026-12-25). The second half of the con is true (bookworm 2021.01-6, trixie 2021.01-8, sources.debian.org and madison). Lowered from blocking: the outcome rests on trixie being the current Debian release, which is true, so the false claim does not change the decision. | Replace "the `openscad/openscad` bookworm snapshots lag behind" with a true con, for example "bookworm is oldstable, supported only by Debian LTS until 2028-06-30 (https://www.debian.org/releases/bookworm/)", and keep the package version. |
| N2  | M2 | minor | `0002-use-a-devcontainer-as-the-reference-environment.md:37` | The confirmation says the CI job builds the Dockerfile "on every push and pull request"; `ci.yml:3-6` runs on push to `main` and on pull requests only. ADR-0007 says it correctly. Minor: the check exists, only its scope is overstated. | Write "on every push to `main` and every pull request". |
| N3  | m4 | minor | `0017-declare-licences-per-file-with-reuse.md:28` | The rule introduces a fourth licence, `CC0-1.0`, for configuration files, without a reason or source; the REUSE FAQ supports exactly this choice for files that may not be copyrightable (it offers either the project's regular licence or CC0-1.0), and OSHWA's documentation list includes CC0-1.0. The rule also classifies `.github/PULL_REQUEST_TEMPLATE.md` twice: "pull request templates" are CC0, "every Markdown document" is CC BY-SA. | Add the reason ("configuration is likely uncopyrightable; CC0-1.0 as the REUSE FAQ suggests") with https://reuse.software/faq/ and a checked date, and write "every other Markdown document". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | Every ADR records one decision and its title states it. 0001's title still names place and format, but both axes are now weighed (F2). 0017's CC0 rule for leftover files completes the REUSE decision rather than forming a separate one, since REUSE requires every file to be licensed; see N3 for its reason. |
| B2 | pass | 0001 (MADR, Nygard, issues, wiki), 0003 (trixie, bookworm, Ubuntu, `debian:trixie-slim`, `openscad/openscad`) now complete. All other ADRs unchanged and still list two or more real options including the status quo where plausible; each outcome names one of them. |
| B3 | pass | 0016's drivers now separate the options and the outcome cites them. Unmet drivers are still stated as consequences (0004, 0005, 0006). |
| B4 | fail | N1 (lowered to major, the decision does not depend on it). Rechecked 2026-12-25: MCR `2.2.7-trixie` digest `sha256:41ff7ce1...a70f9` equals the Dockerfile's; Debian trixie 2021.01-8, bookworm 2021.01-6; Dependabot keeps features on their latest major; Pages limits 1 GB, 100 GB per month, 10 minutes; OSHWA lists CERN-OHL-S-2.0 (hardware), CC0, CC BY and CC BY-SA (documentation), Apache, GPL, LGPL, MIT, Mozilla (software), and accepts every OSI-approved licence; DIN SPEC 3105-1 sections 3.2 and 3.3 as cited; OpenSCAD 2021.01 latest stable, 2026.11-RC1 prerelease of 2026-12-15; deploy-pages v5.0.1 of 2026-09-01; gh-actions-lock tag `verify/v0.5.1`; OKH repository REUSE `compliant`; MADR 4.0.0 of 2024-09-17. |
| B5 | pass | No contradiction with C-01, C-02, C-07 to C-10, D-03 to D-05, Q-06 (CC0, CC BY-SA and GPL are all on OSHWA's lists) or between ADRs. 0015 to 0017 are `proposed`, so project-conventions section 9 and the README still hold. |
| M1 | pass | 0011 and 0017 now state the known gaps (F5, F6); every ADR has at least one honest downside. |
| M2 | fail | N2 (minor). Checked true today: 0003 (tag and digest, Dependabot `docker` entry, CI job), 0004 and 0006 (`devcontainer.json`), 0005 (review item m4), 0007 (`ci.yml` triggers), 0008 ("Verify actions lockfile" workflow), 0009 (three ecosystems in `dependabot.yml`), 0012 (repository public, created 2026-12-25T16:58Z), 0014 (`LICENSE`). 0010, 0011, 0013, 0015 to 0017 say when their check starts. |
| M3 | pass | Valid statuses and ISO dates; 0004 and 0015 to 0017 `proposed`; the 13 accepted ADRs carry `decision-makers: maintainer` and a dated sentence in their context. See the note on evidence. |
| M4 | pass | The index lists all 17 ADRs with titles equal to their H1 and statuses equal to their front matter; the provisional list is empty and every former item has its ADR. |
| M5 | pass | F8 resolved; every context links the constraint, goal, risk, `CLAUDE.md` or project-conventions rule it serves. All relative links resolve. |
| M6 | n/a | Nothing superseded, deprecated or rejected. |
| M7 | n/a | No material or bought part. |
| m1 | pass | 56 to 70 lines each (0003 is the longest at 70, still about a page). |
| m2 | pass | F12 resolved; file names are four digits plus kebab-case. |
| m3 | pass | F10 resolved; every option has pros and cons. |
| m4 | fail | N3. All 37 cited URLs answer 200 without redirect (the Debian madison page refuses scripted clients with 403; its data was checked through the madison API and sources.debian.org). |

## Notes outside the checklist

- Evidence of the maintainer's approval (carried over from the first report).
  ADRs 0001 to 0003 and 0005 to 0009 are `accepted` on the sentence "The
  maintainer approved this choice with the repository skeleton proposal on
  2026-12-25"; `CLAUDE.md`, "Decided by the maintainer", still does not list
  these choices. The coordinator should have the maintainer confirm them
  explicitly at the freeze, or set them to `proposed`.
- ADR-0008, line 11, links C-09 twice in one sentence ("it serves C-09: the
  project wants reproducible, reviewable CI (C-09)"); drop the second link.
- ADR-0015: drivers 2 and 3 (OSHWA list, DIN SPEC 3105-1) are met equally by
  CC BY 4.0, which both sources also list; only driver 1 (reciprocity) separates
  the two. The outcome is still justified, but saying so would make the choice
  easier to challenge. The DIN SPEC source could also give its section (3.2).
- ADR-0003 cites `https://qa.debian.org/madison.php?package=openscad`, which
  blocks scripted access; `https://sources.debian.org/src/openscad/` gives the
  same versions and may be a steadier source.
