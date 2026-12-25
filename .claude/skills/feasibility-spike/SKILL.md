---
name: feasibility-spike
description: >-
  Plans, runs and reviews the feasibility spike of Carousel, between the
  frozen framing and Step 1: throwaway trials on `spike/<topic>` branches
  that test the framing's riskiest assumptions (toolchain and mechanism), a
  report in `docs/00-framing/spike.md` with raw measurements, and the ADRs and
  answers it proposes. Contains a producer guide and a reviewer checklist.
  Use it when starting the spike, adding a trial, writing or updating the
  spike report, turning spike results into ADRs or answers to open questions,
  and to review the spike plan or report. Triggers: "spike",
  "feasibility spike", "feasibility study", "mock-up", "toolchain trial",
  "test the hypothesis", "review the spike", "spike report", "spike plan",
  "étude de faisabilité", "spike de faisabilité", "maquette",
  "tester l'hypothèse", "essai de la chaîne d'outils", "relis le spike".
---

# Feasibility spike

The spike answers, with evidence, the questions the framing could not answer
on paper, before scenarios are written. It is throwaway work: what it keeps
is knowledge (the report, the measurements, the ADRs), never its code.
Branches, file naming and commits follow the `project-conventions` skill
(sections 3, 5 and 8); ADR content follows the `architecture-and-adr` skill;
IDs and vocabulary come from the framing (`docs/00-framing/`).

## Producer guide

### 1. Inputs and scope

- Read the framing: `README.md` (reference cabinet, reference fablab, design
  load, success criteria thresholds), `concept-study.md` (its recommendation
  lists the hypotheses to start from), `risks.md` and `scope.md`.
- The spike tests every risk whose "Addressed in" says "Spike" and every open
  question due by the end of the spike or blocking Step 1. List them all in
  the plan; none is silently skipped. One that the spike cannot test (for
  example a naming question, or test cuts on machines not yet chosen) is
  listed with the reason and the step or person that takes it over.
- The spike tests; it does not design. It builds only what a hypothesis needs:
  no part IDs (`P-xx`, `H-xx`), no scenarios, no parameters beyond those a
  trial needs. Design ideas it produces go to the report's "For Step 2"
  section.

### 2. Working loop

The `CLAUDE.md` working loop applies twice:

1. Write the plan (section 3) in `docs/00-framing/spike.md`.
2. Have it reviewed with this skill by a separate subagent; report
   `docs/reviews/00-feasibility-spike-plan.md`. Show the maintainer the plan
   and the review; the thresholds the plan uses are maintainer-owned
   estimates ([Q-04](../../../docs/00-framing/scope.md#open-questions)).
3. On the maintainer's go, commit the plan with its review
   (`docs(framing): plan the feasibility spike`). No trial commit comes
   before it.
4. Run the trials (sections 4 to 6).
5. Write the report (section 7), the ADRs and the framing updates.
6. Have them reviewed by separate subagents: the report with this skill
   (`00-feasibility-spike.md`), the ADRs with `architecture-and-adr`
   (`00-architecture-and-adr-spike.md`), the framing updates with `framing`
   (`00-framing-spike.md`). Show the maintainer the results, renders
   included, and the reviews.
7. Freeze (section 8) on the maintainer's validation.

### 3. Plan (`docs/00-framing/spike.md`, section "Plan")

For each trial:

- ID `T-01`, `T-02`, ... (sequential, never reused, so that `D-xx` entries
  and ADRs can cite them), the hypothesis to test, the risks (`R-xx`) and
  questions (`Q-xx`) it covers, as links.
- The method: model, calculation, toolchain trial, physical mock-up or
  maintainer check, and the branch `spike/<topic>` it runs on.
- The pass criterion, decided before the trial, with a unit and threshold or
  a yes/no observation (for example "no overlap between any two trays at 360
  positions of one loop, with 10 mm clearance", "`openscad` exits non-zero on
  a file with one warning").
- A time box: hours of work for trials run by the producer; a date for
  trials that need the maintainer or a maker. When it runs out, the trial is
  reported as inconclusive with what was learned.

### 4. Running trials

- Each topic has its own branch `spike/<topic>`, created from `main`. Spike
  branches are pushed only when the maintainer allows pushing (`CLAUDE.md`);
  until then results cite the branch name and the short commit SHA. Spike
  branches are never merged and never deleted: the final commit of each is
  tagged `spike-<topic>-final` so that cited commits stay reachable.
- Toolchain trials run in the devcontainer or in the exact image under test,
  pinned by digest, never on the host alone. Record the exact versions (image
  digest, `openscad --version`, extension version) and the commands. A run of
  the pinned image on the producer's machine counts as evidence for CI
  behaviour (exit codes, headless rendering), since CI runs the same image; a
  CI run on a pushed spike branch is better evidence when pushing is allowed.
- Model trials (collision, usable volume, fit in the cabinet) use the
  reference cabinet and the design load of the framing, state their
  assumptions (clearances, tray wall thickness, number of positions checked),
  and say how close the result is to its threshold and how it changes if an
  estimated input (usable depth, design load) is off by 10 %. A calculation
  that a later automated check could reuse is described in enough detail to
  be rewritten in Step 4; its code stays on the branch.
- Trials that need a person (physical mock-ups and test cuts built by the
  maintainer or a maker, editor features or a graphical preview checked by
  the maintainer) get instructions in the report: what to build or open,
  with dimensions, what to measure or look for, the tool, and the pass
  criterion. Until the result is reported, the trial is "pending maintainer
  check", never confirmed from a model alone.
- Renders, STL, DXF and animations are generated files: shown to the
  maintainer while the spike runs, generated from a cited spike commit, never
  committed (`project-conventions` section 5).

### 5. Evidence

- Raw measurements and outputs go in `docs/00-framing/spike/` as text files
  (CSV, command logs, measurement sheets), each starting with a header line
  naming the trial, the spike branch and commit, the date and how it was
  produced.
- For a generated file, the evidence kept is the log and the measured facts:
  exit code, file size, bounding box or dimensions, manifold check result,
  non-blank check for an image.
- Photos of mock-ups go in `docs/00-framing/photos/<subject>.jpg`
  (`project-conventions` section 3), and `docs/00-framing/spike/README.md`
  lists each one with the trial, the date and who took it.
- Every result in the report cites its evidence: a file in
  `docs/00-framing/spike/`, a photo, a commit on a spike branch (branch name
  and short SHA, or full URL once pushed), or a source with a date or version
  for a fact found rather than measured.

### 6. ADRs

- Each toolchain or mechanism choice the spike makes is an ADR written with
  the `architecture-and-adr` skill, `proposed` until the maintainer accepts
  it: OpenSCAD version and installation, preview, headless rendering,
  linting, mechanism.
- ADR-0004 (VS Code extension) is already `proposed`: the spike moves it to
  `accepted` or `rejected`. An accepted ADR the spike contradicts (for
  example ADR-0003 on the base image) is superseded by a new ADR, never
  edited.

### 7. Report (`docs/00-framing/spike.md`)

Sections, in this order:

1. **Summary**: the verdict of each trial in one table (confirmed, refuted,
   inconclusive, pending maintainer check) and what the spike proposes.
2. **Plan**: as in section 3, unchanged once committed; a change of plan is
   added below it with its date and reason.
3. **Results**: one subsection per trial: what was done, the versions, the
   result against the pass criterion and its margin, the evidence, and what
   remains uncertain.
4. **Proposals**: for each open question covered, a proposed answer with the
   trials that support it, saying which arguments rest on models only; the
   ADRs written, accepted, rejected or superseded (section 6).
5. **Updates to the framing**: risks to close, re-rate or add, success
   criteria or estimates to change, each made in the framing files and listed
   here.
6. **For Step 2**: design ideas and constraints the trials revealed.
7. **Instructions for maintainer checks**: for every trial pending a
   maintainer check.

### 8. Freezing the spike

- The spike is frozen when every trial has a verdict ("pending maintainer
  check" counts only if the maintainer accepts going on without it), every
  open question due by the end of the spike is either answered (it becomes a
  `D-xx` in `scope.md`) or re-dated with a reason, and the ADRs for the
  toolchain and the mechanism are accepted. The mechanism choice also gets
  its `D-xx`, as the `framing` skill requires.
- Commit sequence on `main`: the plan with its review (section 2, step 3);
  then, at the freeze, `docs(decisions): ...` for the ADRs with their review,
  and `docs(framing): ...` for the report, `docs/00-framing/spike/`, photos,
  the framing updates and the remaining reviews, with a `CHANGELOG.md` entry.
  Nothing else from a spike branch reaches `main`.
- If the spike shows the devcontainer needs OpenSCAD, that change is made on
  `main` in its own commit (`build(devcontainer): ...`) after its ADR is
  accepted, never merged from a spike branch.
- Renaming the project (open question Q-02) is a remote change to the GitHub
  repository: it needs the maintainer's go.

### 9. Review report

The spike reviewer's report adds a "Checks run" line under "Inputs": the
trial or calculation re-run and its result.

## Reviewer checklist

For the plan review, answer B1, B2, M5 (instructions only), M8, M9 and m1 to
m3, and n/a for the rest. For the report review, read
`docs/00-framing/spike.md`, `docs/00-framing/spike/`, the photos, the ADRs the
spike wrote or changed, the framing files it updated, and the spike branches
it cites (`git log`, `git show`); re-run at least one toolchain trial or
calculation from its cited commit and compare the result. Answer each item
pass, fail or n/a.

### Blocking

1. B1 The plan lists every risk marked "Spike" and every open question due by
   the end of the spike or blocking Step 1, each covered by a trial or
   handed to a named later step or person with a reason.
2. B2 Every trial has a pass criterion with a unit and threshold or a yes/no
   observation, and a time box; the plan commit is older than the first
   commit on any spike branch (compare commit dates).
3. B3 Every verdict follows from its evidence against its pass criterion; no
   trial that needs a physical measurement or a person's check is
   "confirmed" without that result.
4. B4 Every result cites evidence that exists: a file or photo on `main`, a
   commit reachable from a `spike-<topic>-final` tag, or a dated source; the
   re-run trial gives the reported result.
5. B5 No spike branch is merged into `main`, and the files on `main` that
   came from the spike are only the report, `docs/00-framing/spike/`,
   photos, ADRs, framing updates and reviews.

### Major

6. M1 Toolchain results give exact versions (image digest, tool and
   extension versions) and the commands run, in the devcontainer or the
   image under test.
7. M2 Model trials use the reference cabinet and the design load of the
   framing, state their assumptions (clearances, wall thickness, positions
   checked), and give the margin to the threshold and the effect of a 10 %
   change in estimated inputs.
8. M3 Each open question covered has a proposed answer with its supporting
   trials, saying which arguments rest on models only; each toolchain or
   mechanism choice has an ADR, `proposed` until accepted; ADR-0004 is
   accepted or rejected; no accepted ADR is edited instead of superseded.
9. M4 Every risk, estimate or success criterion the results change is
   updated in the framing files and listed in "Updates to the framing".
10. M5 Every trial pending a maintainer check has instructions with what to
    build or open, dimensions, what to measure or look for, the tool and the
    pass criterion.
11. M6 Each text file in `docs/00-framing/spike/` starts with its header line
    (trial, branch and commit, date, how produced); each photo is listed in
    `docs/00-framing/spike/README.md`; no render, STL, DXF or animation is
    committed.
12. M7 No file on `main` from the spike defines a part ID, a scenario or a
    parameter; design ideas are only in "For Step 2".
13. M8 At the freeze, every open question due by the end of the spike is a
    `D-xx` or is re-dated with a reason, and every spike branch has its
    `spike-<topic>-final` tag.
14. M9 The plan starts from the hypotheses of the concept study's
    recommendation and uses the thresholds of the framing's success criteria.

### Minor

15. m1 The report has the sections of the producer guide, in order.
16. m2 Framing IDs and terms are used as defined in the glossary; trial IDs
    are `T-xx`; IDs referenced across files are links.
17. m3 Trials that hit their time box are reported as inconclusive with what
    was learned.
