# Review: repository skeleton and project-conventions skill, re-review (project-conventions)

- Date: 2026-12-25
- Reviewer: subagent, skill `project-conventions`
- Inputs: `.claude/skills/project-conventions/SKILL.md`, `CLAUDE.md`,
  `README.md`, `CHANGELOG.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`,
  `LICENSE`, `.editorconfig`, `.gitattributes`, `.gitignore`,
  `.devcontainer/Dockerfile`, `.devcontainer/devcontainer.json`,
  `.github/CODEOWNERS`, `.github/dependabot.yml`,
  `.github/ISSUE_TEMPLATE/{bug_report,config,feature_request}.yml`,
  `.github/PULL_REQUEST_TEMPLATE.md`, `.github/workflows/{ci,verify-lockfile}.yml`,
  `.github/workflows/actions.lock`, `docs/README.md`,
  `docs/{00-framing,01-scenarios,02-design,03-testing}/README.md`,
  `docs/decisions/{README,adr-template}.md`, `docs/reviews/README.md`,
  `docs/reviews/repo-project-conventions.md` (first review)
- Verdict: approved with corrections

Checks run (read-only): `docker build .devcontainer` succeeds (image removed
afterwards); `gh actions-lock --no-fix` reports "All 2 workflows valid"; every
relative Markdown link resolves; no CRLF, no missing final newline, no trailing
whitespace outside Markdown; the only non-ASCII text outside `LICENSE` is the
French trigger phrases (`SKILL.md:13-14`) and two arrows (`SKILL.md:122,137`).

Findings prefixed `S-` concern the skill, `K-` the skeleton. New findings
continue the numbering of the first review.

## Status of the first review's findings

| ID  | Status | Evidence |
| --- | ------ | -------- |
| K-1 | resolved | `docs/decisions/README.md:31-37` now lists OpenSCAD, GitHub Pages, the `github-cli` devcontainer feature and the `EditorConfig.EditorConfig` extension. No other pre-Step 0 tool choice is missing. |
| S-1 | resolved | Section 1 (`SKILL.md:30-32`) and B1 (`SKILL.md:194-196`) carry the exception for the French trigger phrases. Not propagated to `CLAUDE.md` and `CONTRIBUTING.md`: see K-2. |
| S-2 | resolved | Section 7 (`SKILL.md:130-136`) states that maintainer decisions get an `accepted` ADR and that every pre-Step 0 choice is listed as provisional; B5 (`SKILL.md:205-207`) matches. `CLAUDE.md:56-57` still says only "skeleton choices": see K-3. |
| S-3 | resolved | M2 now checks imperative, lowercase, no final period and the freezing commit; M8 (IDs never reused), M9 (bill of materials alternatives), M10 (traceability matrix) and m3 (photo size) were added. A few remaining producer rules still lack an item: see S-7. |
| S-4 | resolved | `SKILL.md:55-56`: "The folders of the tree above from `features/` down are created at their first use". |
| S-5 | resolved | `SKILL.md:83` and `docs/reviews/README.md:4` use `00` to `05`. |
| S-6 | resolved | `SKILL.md:74-76`: report and measurements committed on `main` in their own commit; nothing else from the spike branch reaches `main`. |

Notes outside the checklist of the first review:

| Note | Status |
| ---- | ------ |
| CI identical to the devcontainer | Partly addressed. The `Dockerfile` comment (`Dockerfile:1-3`) now says features and extensions are added locally only, and `README.md:24` and `CONTRIBUTING.md:36-37` only claim that CI builds the same Dockerfile, which is accurate. The `github-cli:1` feature is still pinned to its major version only, with no `devcontainer-lock.json`; still harmless while no tool is installed through features. |
| Dependabot and `actions.lock` | Addressed: `CONTRIBUTING.md:65-70` documents running `gh actions-lock` on a Dependabot branch. |
| `.gitattributes` | Addressed: `jpeg`, `gif`, `webp`, `pdf` added (`.gitattributes:7-10`). |
| SemVer | Addressed: recorded as an open question in `docs/00-framing/README.md:17-20`. |
| Cabinet inputs | Unchanged, updated with the maintainer's answers (drawer-type front, no plinth or trap) and still marked "to confirm"; not checked further. |

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| K-2 | n/a (consistency with B1, S-1) | minor | `CLAUDE.md:19-20`; `CONTRIBUTING.md:15-16` | Both state that everything in the repository is English, without the exception for the French trigger phrases that the skill now makes. `CONTRIBUTING.md:11` says the skill wins, but `CLAUDE.md:3-4` presents its own rules as non-negotiable, so the two top-level documents contradict the skill. | Add to both: "except the French trigger phrases in skill descriptions (see the project-conventions skill)". |
| K-3 | n/a (consistency with B5, S-2) | minor | `CLAUDE.md:54-57` | Step 0 lists "first ADRs (licences of documentation and scripts, skeleton choices)". Section 7 of the skill and `docs/decisions/README.md:20-21` say that maintainer decisions made before Step 0 also get their ADR during Step 0 (OpenSCAD, GitHub Pages, Gherkin, the licence). A framing producer reading only `CLAUDE.md` would leave them out. | Replace "skeleton choices" with "every choice listed as provisional in `docs/decisions/README.md`". |
| S-7 | M4 (checklist) | minor | `SKILL.md` sections 3, 4, 11 vs checklist | Some producer rules still have no checklist item: mass in kilograms and force in newtons (M3 checks only lengths and angles); a part module named after its file (`drive_pulley()`, section 4; M3 checks only `snake_case`); branch names `spike/<topic>` and `slice/<slice>`, the spike branch never merged and slices merged `--ff-only` (M1 covers only files and folders); a reviewer report that follows the "Reviewer report format" (section 11). | Extend M3 with "mass in kilograms, force in newtons; a part's module is named after its file". Extend M1 with "branch names `spike/<topic>`, `slice/<slice>`". Add a major item: "Spike work stays on its branch and only the report and measurements reach `main`; slices are merged `--ff-only`" (n/a before Step 0 ends), and a minor item: "Reviewer reports follow the report format". |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All text is English except the allowed French trigger phrases. See K-2 for the wording in `CLAUDE.md` and `CONTRIBUTING.md`. |
| B2 | pass | Top-level folders: `.claude/`, `.devcontainer/`, `.github/`, `docs/`. Planned folders are not created early. |
| B3 | pass | No generated file; `build/` ignored (`.gitignore:2`). |
| B4a | n/a | No scenarios yet. |
| B4b | n/a | No artifact covers a scenario or a part yet. Templates ask for IDs. |
| B5 | pass | Every pre-Step 0 choice found (MADR, devcontainer and base image, OpenSCAD extension, GitHub Actions and `gh actions-lock`, Dependabot, OpenSCAD, GitHub Pages, `github-cli` feature, EditorConfig, Gherkin, licence) is listed as provisional. See K-3. |
| B6 | pass | No secret or credential; only the public GitHub handle in `CODEOWNERS`. `.env*` and `.claude/settings.local.json` are ignored. |
| M1 | pass | Names are kebab-case or standard community and GitHub files. This report follows `repo-<skill>-r2.md`. |
| M2 | n/a | No commits yet. |
| M3 | pass | No models. Cabinet inputs in millimetres (`docs/00-framing/README.md:10-13`). |
| M4 | pass | Folder name equals `name`; description gives what, when and English and French triggers; producer guide and numbered checklist grouped by severity; model-skill clause stated (section 10). See S-7 for coverage. |
| M5 | pass | `CHANGELOG.md` "Unreleased" lists the skeleton, `CLAUDE.md`, the skill and its report. |
| M6 | n/a | No framing yet. |
| M7 | pass | Only the verbatim licence text; the Contributor Covenant is linked, not copied. |
| M8 | n/a | No IDs yet. |
| M9 | n/a | No bill of materials yet. |
| M10 | n/a | No traceability matrix yet. |
| m1 | pass | Every relative link resolves. |
| m2 | pass | Each placeholder README says what its folder will contain. |
| m3 | n/a | No photos. |
| m4 | pass | UTF-8, LF, final newline everywhere; no trailing whitespace outside Markdown. |

## Notes outside the checklist

- `SKILL.md:56` is 87 characters long, unlike the rest of the file, which wraps
  at 80; a leftover of the S-4 edit. No rule covers line length; rewrap for
  consistency.
- `CHANGELOG.md:16-17` mentions the skill's "first reviewer report". Once this
  re-review is committed, "its reviewer reports" would be accurate.
- The devcontainer feature pin (`github-cli:1`, no `devcontainer-lock.json`)
  remains open from the first review; the Dependabot `devcontainers` entry
  (`dependabot.yml:11-14`) will only keep a lockfile current once one exists.
  Decide it with the devcontainer ADR in Step 0.
