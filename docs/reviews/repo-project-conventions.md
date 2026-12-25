# Review: repository skeleton and project-conventions skill (project-conventions)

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
  `docs/decisions/{README,adr-template}.md`, `docs/reviews/README.md`
- Verdict: changes required

Checks run (read-only): `docker build .devcontainer` (succeeds);
`gh actions-lock --no-fix` ("All 2 workflows valid"); the tags and commit SHAs,
`repo_id` and `owner_id` in `actions.lock` match the GitHub API; every relative
Markdown link resolves; no CRLF, no missing final newline, no trailing
whitespace outside Markdown; the only non-ASCII text outside `LICENSE` is the
French trigger phrases and two arrows in `SKILL.md`.

Findings prefixed `S-` concern the skill, `K-` the skeleton.

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| K-1 | B5 | blocking | `docs/decisions/README.md:18-34` | Section 7 requires an ADR, or a provisional listing, for any tool choice (modelling, build, test, CI, site). Two maintainer choices recorded in `CLAUDE.md:78-86` are missing from the provisional list: OpenSCAD (modelling tool) and GitHub Pages (site tool). Gherkin and the licence, also maintainer choices, are listed, so the list is inconsistent. Two tool choices made in the skeleton itself are also missing: the devcontainer feature `ghcr.io/devcontainers/features/github-cli` and the VS Code extension `EditorConfig.EditorConfig` (`.devcontainer/devcontainer.json:7,11`). | Add to "Provisional choices": "Parametric modelling with OpenSCAD (maintainer's decision; version and installation chosen by the spike)", "Project site on GitHub Pages (maintainer's decision)", "GitHub CLI devcontainer feature" and "EditorConfig, with the `EditorConfig.EditorConfig` VS Code extension". |
| S-1 | M4 (consistency) | major | `SKILL.md` section 1, section 10, checklist B1 | B1 says all committed text is English, with no French. Section 10 requires French trigger phrases in every skill description. A strict reviewer must therefore fail B1 on every skill, including this one (`SKILL.md:13-15`). The skill contradicts itself, and B1 cannot be answered yes/no for skills. | In section 1 and in B1, add: "except the French trigger phrases required in skill descriptions (section 10)". |
| S-2 | M4 (consistency) | minor | `SKILL.md` section 7; `CLAUDE.md:76-86,114-116` | It is unclear whether choices under "Decided by the maintainer" need an ADR. `CLAUDE.md` says "Every tool or material choice is a proposal recorded in an ADR", but section 7 does not say whether maintainer decisions are exempt. Also, "Choices made before Step 0 (the repository skeleton)" can be read as "every choice made before Step 0" or as "choices the skeleton implements". B5 says "skeleton choices only". This ambiguity caused K-1. | State explicitly: "Maintainer decisions also get an ADR (status `accepted`, driver: maintainer's decision). Every choice made before Step 0, whether by the maintainer or in the skeleton, is listed as provisional until its ADR exists." Align the wording of B5. |
| S-3 | M4 (checklist) | minor | `SKILL.md` checklist vs sections 3, 5, 6, 8 | Several producer rules have no checklist item, so a reviewer cannot report on them: commit subject imperative, lowercase and without a final period (M2 checks only the format and the length); a step frozen by committing the deliverable together with its report; IDs never reused or renumbered; at least one alternative per bought item in the bill of materials; the traceability matrix updated; photos at most 1600 px. | Extend M2 with "imperative, lowercase, no final period". Extend B4b, or add an item, for "IDs never reused; the bill of materials gives an alternative for each `H-xx`; the matrix is updated". Add a minor item for photo size. Add a major item: "the freezing commit contains the deliverable and its report". |
| S-4 | M4 (clarity) | minor | `SKILL.md` section 2, "Folders after `docs/` in the tree above" | Taken literally, the sentence includes `docs/decisions/` and `docs/reviews/`, which come after `docs/<step>/` in the tree yet already exist, and are meant to. | Write "Folders from `features/` down in the tree above are created at their first use". |
| S-5 | M4 (completeness) | minor | `SKILL.md` section 3, reviewer reports | `<NN>` runs from `00` to `04`, but `CLAUDE.md:72` defines Step 5 (retrospective), which updates docs and skills and may be reviewed. Nothing says how its report is named. | Use `00` to `05`, or state that the retrospective has no review. |
| S-6 | M4 (clarity) | minor | `SKILL.md` section 3, feasibility spikes | The spike branch is "never merged into `main`", yet its results go to `docs/00-framing/spike.md`. The skill does not say how those results reach `main`. | Add: "the report and the raw measurements are committed on `main` in their own commit; models from the spike branch are not carried over." |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All text is English. The French trigger phrases in `SKILL.md` are required by section 10; see S-1. |
| B2 | pass | Top-level folders: `.claude/`, `.devcontainer/`, `.github/`, `docs/`, all in the layout. Planned folders are not created early. |
| B3 | pass | No generated file. `build/` is in `.gitignore:2`. |
| B4a | n/a | No scenarios yet. |
| B4b | pass | No artifact covers a scenario or a part yet. The PR and bug templates ask for IDs. |
| B5 | fail | K-1. |
| B6 | pass | No secret or credential. The only identity is the public GitHub handle in `CODEOWNERS`. `.env*` and `.claude/settings.local.json` are ignored. |
| M1 | pass | All names are kebab-case or standard community or GitHub files (`CODEOWNERS`, `ISSUE_TEMPLATE/`, `PULL_REQUEST_TEMPLATE.md`). The report name follows `repo-<skill>.md`. |
| M2 | n/a | No commits yet. |
| M3 | pass | No models. The cabinet inputs in `docs/00-framing/README.md` are given in millimetres. |
| M4 | pass | The skill's folder name equals `name`. The description gives what and when, with English and French triggers. The body has a producer guide and a numbered checklist grouped by severity. The model-skill clause is stated. Findings S-1 to S-6 concern content, not form. |
| M5 | pass | `CHANGELOG.md` "Unreleased" lists the skeleton, `CLAUDE.md`, the skill and this report. |
| M6 | n/a | No framing yet. |
| M7 | pass | No third-party material is committed besides the verbatim licence text. The Contributor Covenant is linked, not copied. |
| m1 | pass | Every relative link resolves. |
| m2 | pass | Each placeholder README says what its folder will contain. |
| m3 | pass | UTF-8, LF and a final newline everywhere. No trailing whitespace outside Markdown. |

## Notes outside the checklist

- **Is CI identical to the devcontainer?** `README.md:24`, `CONTRIBUTING.md:36-37`
  and the `Dockerfile` comment say that CI builds the same image, so the
  toolchain is identical. In fact CI builds only the `Dockerfile`
  (`ci.yml:24`); it does not apply the devcontainer feature (`github-cli`) or
  the extensions. The feature is also pinned only to its major version
  (`github-cli:1`), with no `devcontainer-lock.json`, while the base image is
  pinned by digest. This is harmless today. Once tools are installed, either
  install them in the `Dockerfile` only, or build CI with the devcontainer CLI
  and commit `.devcontainer/devcontainer-lock.json`.
- **Dependabot and `actions.lock`.** A Dependabot pull request that bumps
  `actions/checkout` in a workflow will not update `actions.lock`, so
  `verify-lockfile.yml` will fail on it. Document the manual step: run
  `gh actions-lock` on the Dependabot branch. Alternatively, check whether the
  lockfile tooling supports Dependabot.
- **`.gitattributes`.** The file marks `png`, `jpg`, `stl` and `3mf` as
  binary. Consider adding `jpeg`, `gif`, `pdf` and `webp`, which scanned
  sketches or datasheets may use.
- **SemVer.** `CHANGELOG.md:6` declares Semantic Versioning, but no document
  says what a version or release of a hardware design means. Either decide it
  in the framing or drop the sentence until then.
- **Cabinet inputs.** The typical inner dimensions in
  `docs/00-framing/README.md` are plausible and openly marked "to confirm".
  This review does not check them further.
