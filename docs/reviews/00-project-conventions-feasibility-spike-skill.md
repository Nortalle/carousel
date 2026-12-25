# Review: feasibility-spike skill (project-conventions)

- Date: 2026-12-25
- Reviewer: subagent, skill `project-conventions`
- Inputs: `.claude/skills/feasibility-spike/SKILL.md` (uncommitted), read
  against `.claude/skills/project-conventions/SKILL.md`, `CLAUDE.md`,
  `.claude/skills/framing/SKILL.md`,
  `.claude/skills/architecture-and-adr/SKILL.md`, `docs/00-framing/README.md`,
  `docs/00-framing/scope.md`, `docs/00-framing/risks.md`,
  `docs/00-framing/concept-study.md`, `docs/decisions/README.md`,
  `REUSE.toml`, `CHANGELOG.md`, `.editorconfig`
- Checks run: every risk marked "Spike" (R-01 to R-10, R-14, R-18, R-20) and
  every open question due "End of the spike" (Q-01, Q-02, Q-04, Q-08) traced
  to a rule of the skill; commit types and scopes compared with section 8 of
  `project-conventions`; branch, push and photo rules compared with
  `CLAUDE.md` and sections 3 and 8 of `project-conventions`; ADR statuses in
  `docs/decisions/README.md`; REUSE coverage of `docs/00-framing/spike/`;
  `.editorconfig` checks on the skill file (UTF-8, LF, final newline)
- Verdict: approved with corrections

## Findings

| ID  | Checklist item | Severity | Location | Finding | Proposed correction |
| --- | -------------- | -------- | -------- | ------- | ------------------- |
| F1  | M4 (consistency with `CLAUDE.md`) | major | `.claude/skills/feasibility-spike/SKILL.md:58-60`, `:85-87`, `:149` | Each spike branch must be "pushed so that results can cite commits", and B4 requires "a commit on a pushed spike branch". `CLAUDE.md` ("Ask before creating any remote resource or pushing") and `project-conventions` section 8 ("Never push ... without the maintainer's explicit go") forbid pushing without the maintainer's go. The repository is public (D-05), so pushed spike branches are published. | Branches are local. They are pushed only after the maintainer's explicit go. Until then, evidence cites the branch name and short SHA. B4 becomes "a commit that exists on the named spike branch". |
| F2  | M4 (evidence traceability) | major | `SKILL.md:59-60` | "Never deleted until the spike is frozen" implies that the branches may be deleted after the freeze. But the report, the ADRs and the evidence headers cite commits on those branches, and deleting the branches makes those citations unreachable. | Keep spike branches for good, or tag each final commit (for example `spike/<topic>-final`) before any cleanup. Add the rule to B4 or B5. |
| F3  | M2 | major | `SKILL.md:122-123` | The skill prescribes `docs(spike): ...` commits. `spike` is not a scope of `project-conventions` section 8. | Use `docs(framing): ...` for the report, the measurements and the framing updates, and `docs(decisions): ...` for ADRs. Alternatively, add `spike` to the scopes of `project-conventions` in a separate change. |
| F4  | M2, M4 | major | `SKILL.md:42`, `:107-109`, `:121-123` | The commit rules contradict each other and the conventions. Section 5.5 puts the framing updates "in the same commit as the report". Section 6 says "in commits of their own". `project-conventions` section 3 wants the report and measurements "in a commit of their own", and section 8 says the freezing commit holds the deliverable together with its reviewer report. Neither the reviewer report nor that freezing commit is mentioned. | State the commit sequence once: (a) plan; (b) report and measurements, with the reviewer report in the freezing commit; (c) framing updates; (d) ADRs, each with its scope. |
| F5  | M4 (consistency with the working loop of `CLAUDE.md`) | major | `SKILL.md:40-42`, `:113-126` | The guide commits the plan on `main` "before any trial" with no review and no maintainer validation. Nothing says when the reviewer subagent runs, when the maintainer sees results or gives the go, or what the reviewer reports are named. The pass thresholds are framing estimates that the maintainer owns (Q-04: 20 N, 50 %, 10 kg), so the maintainer should validate them before trials. The ADRs and framing changes the spike makes are not sent to the `architecture-and-adr` and `framing` reviewers. | Add a "Working loop" subsection. (1) Plan, reviewed with this skill (`docs/reviews/00-feasibility-spike-plan.md`). (2) Maintainer validates the hypotheses and thresholds and gives the go. (3) Commit the plan, then run the trials. (4) Report reviewed with this skill (`00-feasibility-spike.md`), ADRs reviewed with `architecture-and-adr`, framing changes reviewed with `framing`. (5) Maintainer validates. (6) Freeze. Committing the plan before the trials still guards against choosing pass criteria after the results. |
| F6  | M1, B2 (layout rule the skill prescribes) | major | `SKILL.md:83-84`, `:168-170` | Mock-up photos are to be committed in `docs/00-framing/spike/`. `project-conventions` section 3 puts photos of prototypes and tests in `<step-folder>/photos/<subject>.jpg`, at most 1600 px. A photo also cannot carry the "header line" that M6 requires of every evidence file, so M6 cannot be answered for photos. | Put photos in `docs/00-framing/photos/<subject>.jpg`, at most 1600 px. Record their provenance (hypothesis, date, who took them) in the report or in an index in `docs/00-framing/spike/README.md`. Limit M6 to text files. |
| F7  | M4 (consistency with `scope.md` and the `framing` skill) | major | `SKILL.md:31-35`, `:115-118`, `:138-140` | The freeze needs answers only to questions that block Step 1, which is only Q-01. Q-02 (project name), Q-04 (estimated values) and Q-08 (toolchain) are also due "End of the spike", but no rule makes them answered or re-dated. Q-02 cannot be tested at all, and parts of Q-04 (2 stock sheets, 300 EUR) cannot be measured in a spike. | At the freeze, each question whose "Answer by" is the spike either becomes a `D-xx` or is re-dated in `scope.md` with a reason, decided by its owner. Add a checklist item for it. |
| F8  | M4 (guide sufficient for this spike) | major | `SKILL.md:61-73`, `:94-95` | The guide only plans for physical mock-ups as checks that need a person. Several trials of this spike also need one. R-06 (extension completion, diagnostics, formatting) and R-10 (graphical preview through `desktop-lite`/noVNC) need someone working in VS Code. R-18 (kerf test cuts) needs the reference machines, and the reference fablab is still open (Q-05, "before Step 2"). R-07 and R-08 concern CI, and running them on GitHub Actions needs a push (F1). Without guidance, the producer could report these as confirmed from automated runs alone. Mock-up hypotheses have no rule for their time box either. | Generalize "pending mock-up" to "pending maintainer check", with instructions (steps, what to observe, pass criterion). Say whether a run in the pinned image counts as evidence for CI behaviour. Tell the producer to hand R-18 to Step 2 explicitly unless a fablab is available. Give mock-ups a time box in the maintainer's hours, or "none". |
| F9  | M4 (consistency with `architecture-and-adr`) | minor | `SKILL.md:101-105`, `:118` | Proposals list "the ADR written or superseded". ADR-0004 (VS Code extension) is already `proposed`. Under the ADR lifecycle a proposed ADR is accepted or rejected, and only accepted ADRs are superseded. ADR-0003 (devcontainer base image) and ADR-0010 may be affected if OpenSCAD is added to the devcontainer. | Name ADR-0004, to be accepted or rejected. Say that accepted ADRs the spike changes (for example ADR-0003) are superseded, never edited. |
| F10 | M4 (guide sufficient) | minor | `SKILL.md:29-35`, `:64-66` | The inputs name `risks.md` and `scope.md` but not `concept-study.md`, whose recommendation already states the three hypotheses for the spike (tray turn, 50 % volume, 20 N). The inputs also omit the framing `README.md`, which holds the reference cabinet, the design load and the K thresholds. The 520 mm usable depth and the 10 kg load are themselves estimates, and the guide does not ask how sensitive a verdict is to them. | Add both files to the inputs, and start the hypothesis list from the concept-study recommendation. Ask model trials to state how close the result is to the threshold, given the estimated depth and load. |
| F11 | m1 (reference accuracy) | minor | `SKILL.md:23-24` | "Section on branches" of `project-conventions` does not exist. The branch rules are in section 3 (File naming) and section 8. | Cite "sections 3 and 8". |
| F12 | m2 of the skill itself (IDs) | minor | `SKILL.md:44-46` | Hypothesis IDs `H1`, `H2` are said to be "local to the spike report". Section 6 then makes them cited from `D-xx`, ADRs and `scope.md`, so they are not local, and they are easily confused with bought items `H-xx`. | Use a prefix that no other ID family uses, in the dashed format of the framing (for example `T-01`). Alternatively, require that every citation outside the report links to it. |
| F13 | M4 (guide sufficient), B3 of `project-conventions` | minor | `SKILL.md:74-88` | R-07 (PNG rendering without a display) and H6-type trials (closed STL, DXF) produce generated files, which may not be committed. The guide does not say what the evidence is then. | Say that the evidence is the command log plus the facts measured on the output: exit code, size, image dimensions, a non-blank check, and a manifold check. The output files themselves are not committed. |
| F14 | M4 (checklist items verifiable yes/no) | minor | `SKILL.md:128-182` | Most items are verifiable. Some are not, or are missing. M6 cannot be applied to photos (F6). M7 and B3 are judgement calls with no criterion. m4 checks the reviewer's own report, not the deliverable, and the producer guide does not mention it (the `framing` skill has a "Review report" section for this). The checklist has no items for: the plan reviewed and validated before the trials (F5), questions due by the spike resolved at the freeze (F7), maintainer checks with instructions (F8), branches kept (F2), and ADR-0004 resolved (F9). | Add those items. For M7, give a test, for example "every OpenSCAD file on a spike branch is cited by a hypothesis". Move the "Checks run" requirement into a "Review report" section of the producer guide. |
| F15 | M5 | minor | `CHANGELOG.md` | The new skill is not in "Unreleased". | Add "`feasibility-spike` skill and its reviewer report" in the commit that adds the skill. |

## Checklist results

| Item | Result (pass, fail, n/a) | Note |
| ---- | ------------------------ | ---- |
| B1  | pass | English throughout; French only in `Triggers:` |
| B2  | pass | The skill file is at `.claude/skills/feasibility-spike/SKILL.md`. The photo location it prescribes is raised under M1 (F6) |
| B3  | pass | No generated file. The skill keeps renders out of the repository |
| B4a | n/a | No scenarios |
| B4b | n/a | Covers no scenario or part |
| B5  | pass | The skill makes no tool choice; it sends choices to ADRs |
| B6  | pass | No secret or personal data |
| M1  | fail | F6. The skill's own folder and file names are correct |
| M2  | fail | F3, F4 (prescribed commit scope and grouping) |
| M3  | pass | Examples in mm |
| M4  | fail | Shape is correct (folder equals `name`; description says what and when; `Triggers:` list in English and French; producer guide; numbered checklist grouped by severity; not a model skill). Content is inconsistent with `CLAUDE.md`, the conventions and the framing: F1, F2, F5, F7, F8; minor F9, F10, F12 to F14 |
| M5  | fail | F15 |
| M6  | pass | Nothing out of scope |
| M7  | n/a | No third-party material |
| M8  | n/a | No IDs reused |
| M9  | n/a | No bill of materials |
| M10 | n/a | No traceability matrix yet |
| M11 | pass | The skill forbids merging spike branches |
| m1  | pass | No relative links. The cross-reference in F11 is wrong but is not a link |
| m2  | n/a | No placeholder README |
| m3  | n/a | No photos. Photo rule in F6 |
| m4  | pass | UTF-8, LF, final newline |
| m5  | n/a | Applies to this report |

## Notes outside the checklist

- `docs/00-framing/spike.md` and `docs/00-framing/spike/README.md` already
  exist (untracked) before this skill has been reviewed. The plan in
  `spike.md` says it was "Committed on 2026-12-25, before any trial", but it
  is not committed. These files were not reviewed here. Once the skill is
  corrected, the plan should be checked against it, in particular F5, F8 and
  F12.
- If the spike leads to renaming the project (Q-02), renaming the public
  GitHub repository (D-05) is a remote action that needs the maintainer's
  go.
- The skill fits the spike description in `CLAUDE.md` (throwaway work on
  `spike/<topic>` branches that are never merged, results in
  `docs/00-framing/spike.md`, toolchain and mechanism topics, models and
  mock-ups). It also matches the hand-off in the `framing` skill (an answered
  question becomes a `D-xx`, the mechanism choice gets an ADR). The
  "pending mock-up" verdict and the pre-registered pass criteria are good
  safeguards.
