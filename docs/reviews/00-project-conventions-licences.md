# Review: licence acceptance, REUSE.toml and LICENSES/ (project-conventions, architecture-and-adr)

- Date: 2026-12-25
- Reviewer: subagent, skills `project-conventions` and `architecture-and-adr`
  (lifecycle rules)
- Inputs: uncommitted change on `main` (`git diff`): `REUSE.toml`,
  `LICENSES/CC0-1.0.txt`, `LICENSES/CC-BY-4.0.txt`, `LICENSES/CC-BY-SA-4.0.txt`,
  `README.md`, `CLAUDE.md`, `CHANGELOG.md`, `docs/decisions/README.md`,
  `.claude/skills/project-conventions/SKILL.md` (section 9), ADRs 0001 to 0003
  and 0005 to 0009 (confirmation line), ADRs 0014 to 0017; also read
  `CODE_OF_CONDUCT.md` and `.editorconfig`. REUSE specification 3.3
  (https://reuse.software/spec-3.3/, checked 2026-12-25). `reuse lint` and
  `reuse spdx` run with `fsfe/reuse:6.3.0`, on the repository and on a scratch
  copy of `REUSE.toml` with test files added.
- Verdict: changes required

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | B5 (conventions), M7 | blocking | `REUSE.toml:34-38`, `README.md:56`, `LICENSES/CC-BY-4.0.txt` | `CODE_OF_CONDUCT.md` is declared `CC-BY-4.0` on the premise that it "is the Contributor Covenant 2.1". It is not: the file is a 13-line text written for this project that adopts the Covenant by link and copies none of its text. It is therefore project documentation, which ADR-0015 and the ADR-0017 rule ("every other Markdown document") put under `CC-BY-SA-4.0`. The change thus licenses a project file under a licence that no ADR chose and that section 9 of the skill does not list, which section 7 says needs an ADR. The README states the same wrong premise. | Delete the `CODE_OF_CONDUCT.md` annotation, the README bullet "The code of conduct is the Contributor Covenant 2.1 (CC-BY-4.0)" and `LICENSES/CC-BY-4.0.txt` (once no file uses it, `reuse lint` would report it as unused). If the full Covenant text is ever copied in, record it then as third-party material. |
| F2  | M2 (ADR), B5 (conventions) | major | `REUSE.toml:22-26` | Because the last matching annotation wins (spec 3.3: "exclusively the last matching table in the file is used"), the GPL annotation placed after `**/*.md` makes every Markdown file under `site/`, `tests/` and `scripts/` GPL-3.0-or-later. Checked with `reuse spdx`: `site/index.md`, `tests/README.md` and `scripts/README.md` come out `GPL-3.0-or-later`. Site images (`site/assets/hero.png`) also become GPL. ADR-0017 makes only *site code* a script and says "every other Markdown document" is `CC-BY-SA-4.0`; GitHub Pages sources are mostly Markdown pages. No committed file is affected yet. | Move the `**/*.md` entry after the GPL entry (and keep `.github/**` last, so the PR template stays CC0, as ADR-0017 wants), or restrict the GPL paths to code (for example `site/**/*.js`, `site/**/*.css`, `site/**/*.html`). Decide how non-code site assets (images) are licensed, as documentation. |
| F3  | M2 (ADR), B5 (conventions) | major | `REUSE.toml:10-14` | The first annotation, `path = "**"`, puts CERN-OHL-S-2.0 on every file that no later entry matches, not only on the hardware design. Checked with `reuse spdx`: `features/turn.feature` (Gherkin scenarios), `pyproject.toml` and `.vscode/settings.json` come out `CERN-OHL-S-2.0`. ADR-0014 (every OpenSCAD file), the README ("OpenSCAD sources and the files made from them") and skill section 9 ("`cad/` and what is made from it") all restrict CERN-OHL-S-2.0 to the design. The catch-all also defeats the skill rule "a new folder or file kind that fits no annotation gets one there": every file fits `**`, so `reuse lint` cannot report a missing mapping. It will fail only with "missing licence CERN-OHL-S-2.0", which suggests the wrong fix (downloading the CERN text). | Replace `"**"` with `"cad/**"` (keep it first, so `cad/**/*.md` stays CC BY-SA). Add the features to an annotation by a decision: scenarios are documentation, so `features/**` with `CC-BY-SA-4.0`, unless an ADR says otherwise. After that, `reuse lint` reports every unmapped file. |
| F4  | B5 (conventions), M7 | major | `REUSE.toml:12,18,24,30,36` | Every annotation uses `precedence = "aggregate"`. With this setting, the table's licence and copyright are added to whatever a file declares itself. Skill section 9 says third-party material records its licence "in its own header or in `REUSE.toml`". Checked with `reuse spdx`: a `docs/fonts/font.ttf` with a `.license` file declaring `OFL-1.1` comes out as `CC-BY-SA-4.0` and `OFL-1.1`, with "2026 Carousel contributors" added to its copyright. That is a false licence claim on third-party work. | Use the default precedence `closest` (drop the `precedence` lines), so a file's own header or `.license` file replaces the `REUSE.toml` entry. |
| F5  | M2 (ADR), m1-level consistency | minor | `README.md:55`, `SKILL.md:162`, `REUSE.toml:16-20` | README and skill say "configuration files and templates" are CC0-1.0. ADR-0017 names only issue and pull request templates, and `REUSE.toml` gives `docs/decisions/adr-template.md` `CC-BY-SA-4.0`, which contradicts that wording. In the same way, configuration inside `.claude/` (for example a future `.claude/settings.json`) comes out CC BY-SA, not CC0. The rule in ADR-0017 is given by examples, so this does not contradict the ADR. | Write "configuration files and issue and pull request templates" in the README and skill. Optionally add `.claude/settings*.json` to the CC0 entry. |
| F6  | B5 (ADR) | minor | `README.md:53`, `CLAUDE.md:81`, `SKILL.md:161`, `REUSE.toml:23` | README, CLAUDE.md, the skill and `REUSE.toml` put "tests" under GPL-3.0-or-later. ADR-0016 and ADR-0017 name scripts and site code only; ADR-0016's context counts "checks" as tooling scripts, so the extension is defensible. However, automated checks in this project are likely to be OpenSCAD files that `use`/`include` the `cad/` sources. A GPL OpenSCAD test that loads CERN-OHL-S-2.0 code is the mix that risk R-19 warns about. Lowered from major: no test exists yet, and the choice falls to the test strategy (Step 3). | Leave the tests line as it is for now. In Step 3, decide in the test-strategy ADR whether OpenSCAD tests are CERN-OHL-S-2.0 (like the design) and only non-OpenSCAD test code is GPL, then update `REUSE.toml`. |

## Checklist results

### project-conventions

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1 | pass | All new and changed text is English. |
| B2 | pass | `REUSE.toml` and `LICENSES/` sit at the root, where the REUSE specification requires them. They are standard community files, not an invented folder. |
| B3 | pass | No generated file. |
| B4a | n/a | No scenario. |
| B4b | n/a | No model, test or part. |
| B5 | fail | F1: a licence choice (CC-BY-4.0 for project text) that no ADR made and that contradicts ADR-0015/0017. F2 to F4: `REUSE.toml` departs from the accepted rule for files that will come. |
| B6 | pass | No secret or personal data. |
| M1 | pass | Names follow the conventions. See the note on this report's name. |
| M2 | n/a | Uncommitted, so no commit to check. |
| M3 | n/a | No dimensions. |
| M4 | pass | Section 9 change keeps the skill structure. |
| M5 | pass | `CHANGELOG.md` records the accepted licences and `REUSE.toml`/`LICENSES/`. |
| M6 | pass | Nothing out of scope. |
| M7 | fail | F1 (code of conduct wrongly treated as third-party), F4 (third-party headers would be merged with the project licence). |
| M8 to M10 | n/a | No IDs, bill of materials or matrix. |
| M11 | n/a | No branches. |
| m1 | pass | New links in README (`REUSE.toml`, `LICENSES/`, ADRs 0014 to 0017, `LICENSE`) resolve. |
| m2 | n/a | No placeholder. |
| m3 | n/a | No photo. |
| m4 | pass | `REUSE.toml` and the licence texts: LF, final newline, no trailing whitespace. |
| m5 | pass | This report. |

### architecture-and-adr (lifecycle and the items the change touches)

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B5 | pass | The ADRs do not contradict each other or the framing. The contradictions found (F1 to F3) are between `REUSE.toml`/README and the ADRs, not inside the ADRs. F6 is a gap in the ADRs, minor. |
| M2 | fail | ADR-0017's confirmation holds: `REUSE.toml` and `LICENSES/` are added, the README is updated, and `reuse lint` passes. However, the file does not implement the ADR's rule exactly (F2, F3, F5). ADR-0014's confirmation ("every OpenSCAD file is covered by it") holds, and `REUSE.toml` covers more than that (F3). ADR-0015 and ADR-0016 hold for today's files. |
| M3 | pass | 0015 to 0017: `proposed` → `accepted`, `date` is the date of the status change, and `decision-makers: maintainer` was added, as producer guide section 1 requires. The 0001 to 0003 and 0005 to 0009 front matter is unchanged. |
| M4 | pass | Index statuses equal the front matter (0004 `proposed`, every other ADR `accepted`). The provisional list is empty. |
| M6 | pass | No accepted decision was rewritten. The 0015 to 0017 bodies are unchanged; 0001 to 0003 and 0005 to 0009 only gain a dated confirmation sentence under "More information", which records evidence and leaves the decision as it was. |

### REUSE checks

- `docker run --rm -u $(id -u):$(id -g) -v "$PWD":/data fsfe/reuse:6.3.0 lint`
  from the repository root: exit 0, "compliant with version 3.3 of the REUSE
  Specification"; 63/63 files with copyright and licence information; licences
  used: CC-BY-4.0, CC-BY-SA-4.0, CC0-1.0; no missing or unused licence.
- `reuse spdx` on today's files: every Markdown file and SVG under `docs/`,
  the root documents and the skills are `CC-BY-SA-4.0`; `.github/**`
  (PR template included), `.devcontainer/**`, `.editorconfig`,
  `.gitattributes`, `.gitignore` are `CC0-1.0`; `CODE_OF_CONDUCT.md` is
  `CC-BY-4.0` (F1). No file is CERN-OHL-S-2.0 yet, so its text is correctly
  absent from `LICENSES/`. The first `cad/` file must bring
  `LICENSES/CERN-OHL-S-2.0.txt`, as the `REUSE.toml` comment and skill
  section 9 say.
- Precedence of annotations: the file relies on "last matching table wins",
  which spec 3.3 states. `**/*.md` matches root files (spec: "`**/` match
  everything including forward slashes"; confirmed by the tool). The ordering
  does what the comment says; F2 and F3 come from what is listed, not from how
  the order is read.

## Notes outside the checklist

- ADR-0017's confirmation still ends "Until then `LICENSE` (CERN-OHL-S-2.0)
  covers the whole repository, as the README says". That condition is now
  past, and the README no longer says it. ADR-0016's context cites the
  CLAUDE.md section "Proposed, to confirm", whose licence item this change
  removes. Both are historical statements that stay true for when they were
  written, and accepted ADRs are not rewritten, so no change is needed.
- `CLAUDE.md`, "Decided by the maintainer", now lists the licences but still
  does not list the skeleton choices (devcontainer base image, EditorConfig,
  GitHub CLI feature, GitHub Actions, gh-actions-lock, Dependabot). ADRs 0001
  to 0003 and 0005 to 0009 now carry the maintainer's confirmation, so adding
  one line there would close the point raised in
  `00-architecture-and-adr-r2.md`.
- This report's file name, `00-licences.md`, was set by the request. The
  naming rule (`<NN>-<skill>[-<suffix>].md`) would give
  `00-project-conventions-licences.md`; rename it if the conventions are
  applied strictly.
- `LICENSES/CC0-1.0.txt` and `LICENSES/CC-BY-SA-4.0.txt` match the SPDX texts
  (headings and length checked). `LICENSES/CC-BY-4.0.txt` goes away with F1.
