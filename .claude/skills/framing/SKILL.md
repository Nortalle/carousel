---
name: framing
description: >-
  Writes and reviews the Step 0 framing of Carousel: vision, users, goals and
  measurable success criteria, constraints, target cabinet and reference
  fablab, scope (in, out, assumptions, decisions, open questions), concept
  study, glossary, risk register, and the Step 0 ADRs it requires. Contains a
  producer guide and a reviewer checklist. Use it when starting Step 0, when
  the scope, the target cabinet, the fablab, the concept or the vocabulary
  changes, and to review a framing deliverable. Triggers: "framing", "Step 0",
  "vision", "scope", "in scope", "out of scope", "success criteria",
  "glossary", "risk register", "concept study", "review the framing",
  "cadrage", "périmètre", "critères de succès", "glossaire",
  "registre des risques", "étude de concepts", "étape 0".
---

# Framing

The framing is the contract for everything that follows: scenarios, design,
tests and implementation may only describe what the framing puts in scope,
with the words its glossary defines. Folder layout, naming and the rule for
when an ADR is needed come from the `project-conventions` skill; ADR content
comes from the `architecture-and-adr` skill.

## Producer guide

### 1. Files

In `docs/00-framing/`. `README.md` links to every other file, and every other
file links back to `README.md`; cross-references to IDs in another file are
links.

| File               | Content                                                              |
| ------------------ | -------------------------------------------------------------------- |
| `README.md`        | Vision, users, goals, success criteria, constraints, target cabinet, reference fablab, links to others |
| `scope.md`         | In scope, out of scope, assumptions, decisions, open questions       |
| `concept-study.md` | The candidate mechanisms compared against the goals                  |
| `glossary.md`      | Domain terms, alphabetical                                           |
| `risks.md`         | Risk register with sources                                           |

The feasibility spike report (`spike.md`) comes later, with the
`feasibility-spike` skill.

### 2. IDs

- Formats: `G-01` (goals), `K-01` (success criteria; not `SC`, which is
  reserved for scenarios), `C-01` (constraints), `IN-01`, `OUT-01`, `AS-01`,
  `D-01`, `Q-01`, `R-01`.
- Like every ID in the project (`project-conventions`, section 6), they are
  sequential, never reused or renumbered; a removed item keeps its ID marked
  as removed.

### 3. Vision, users, goals and criteria (`README.md`)

- Vision: two to four sentences, written for a newcomer, no tool or material
  names unless they are a constraint.
- Users: who uses the object and in which situation. At least: the household
  that stores and takes things in the kitchen, the maker who builds it in a
  fablab, and the person who repairs or adapts it later.
- Goals: each goal is an outcome, not a feature. At least one goal is about
  repairability.
- Success criteria: each one is measurable with a unit and a threshold, or
  observable with a yes/no test, and says how it is checked (model,
  calculation, measurement on a prototype). Examples: "at least 60 % of the
  cabinet's inner volume is usable storage", "turning the trays a full loop
  with 5 kg per tray needs at most 20 N at the handle", "a worn belt is
  replaced in under 15 minutes with at most two tools". At least one success
  criterion measures repairability.

### 4. Constraints (`README.md`)

- Each constraint names its source: the maintainer brief, or a decision `D-xx`
  with its date.
- A constraint that is a tool, material, licence or hosting choice (OpenSCAD,
  CERN-OHL-S-2.0, GitHub Pages, ...) links its ADR, written `accepted` during
  Step 0 (section 8). Later steps do not reopen it; it can only be challenged
  by a new ADR that supersedes it.
- Other constraints (fablab fabrication, standard screws and materials, no
  glue) are stated as requirements on the design, without naming a product.

### 5. Target cabinet and reference fablab (`README.md`)

- Target cabinet: the reference dimensions in millimetres (inner width,
  depth, height, opening width), the range of cabinets the design must adapt
  to, and the front type. Each dimension that varies between cabinets is
  named as a future parameter.
- Reference fablab: the machines the design may rely on (for example CNC
  router, laser cutter, 3D printer) with their working areas in millimetres,
  the stock sheet size and thickness range, the design load per tray and in
  total in kilograms, and a cost target. Each value says whether it comes from
  the maintainer, a source, or is an estimate.
- Carry over every input already noted in `docs/00-framing/README.md` before
  the framing ("Inputs gathered", "Open questions noted"): each one becomes a
  constraint, decision, assumption, scope item or open question, and the
  placeholder text is replaced.

### 6. Scope (`scope.md`)

- In scope (`IN-xx`): each item a capability, phrased so that a later scenario
  can be traced to it.
- Out of scope (`OUT-xx`): each with a one-line reason. Write down what a
  reader would plausibly expect but will not get.
- Assumptions (`AS-xx`): each one says what happens if it turns out false.
- Decisions taken during framing (`D-xx`): each one says what the maintainer
  decided, the date, and where it is recorded (scope item, constraint or ADR).
  A decision that `project-conventions` section 7 says needs an ADR is
  recorded in one. An answered open question becomes a decision; its old
  number is never reused.
- Open questions (`Q-xx`): columns: question (with a proposal), owner (a
  person or role who decides, not a step), answer by (a moment such as "end
  of the spike" or "before Step 2"), and "Blocks Step 1" (yes or no). A
  question that blocks Step 1 must be answered by the end of the spike. The
  framing is frozen only when every question that blocks Step 1 is assigned
  to the spike.
- Standards and labels the maintainer listed as references (DIN SPEC 3105-1,
  OSHWA certification, Open Know-How, ...): each one is placed as a goal,
  constraint, in-scope or out-of-scope item.
- Each item of the "Proposed, to confirm" list of `CLAUDE.md` (repairability
  rules, references, automated checks, manual protocol, site, licences) is
  placed as a goal, constraint, decision, in-scope or out-of-scope item, open
  question or risk.
- Keep it "just enough": nothing in scope that no goal needs.

### 7. Concept study (`concept-study.md`)

- Candidates: every mechanism the maintainer named (horizontal carousel,
  vertical paternoster, full-extension drawers) and any other well-known
  solution for a standard (non-corner) base cabinet that a reader would
  expect (for example pull-out baskets or a tall pull-out), each described in
  a few sentences with a sketch or a simple figure.
- Criteria: taken from the goals and success criteria (usable volume, access,
  effort, repairability, fabrication difficulty, cost, safety, cleaning), each
  with how it is estimated.
- A comparison table, candidate by criterion, with numbers where a rough
  calculation gives them (for example usable volume for the reference cabinet)
  and their method; estimates are labelled as estimates.
- A recommendation, or the open question `Q-xx` that the spike must settle,
  with the hypotheses the spike would test. Once settled, the concept choice
  is recorded in an ADR, not only as a `D-xx`.

### 8. Decisions and ADRs (`docs/decisions/`)

- Step 0 writes, with the `architecture-and-adr` skill, an ADR for every
  choice of the provisional list in `docs/decisions/README.md` (one decision
  per ADR: a bundled entry becomes several ADRs) and for the licences of the
  documentation and of the scripts. By the end of Step 0 the provisional list
  is empty.
- Licence ADRs weigh at least: compatibility with CERN-OHL-S-2.0, the OSHWA
  certification requirements, and DIN SPEC 3105-1.

### 9. Glossary (`glossary.md`)

- One table, alphabetical: term, definition, notes (synonyms to avoid, related
  terms).
- Define every domain term used in the framing with a specific meaning
  (tray, loop, carcass, front, kerf, wear part, ...). Generic words stay out.
- One term per concept, one concept per term. Later documents must use these
  terms and no synonyms.
- Fabrication and mechanical terms are included only if the framing relies on
  them, with a plain-language definition.

### 10. Risks (`risks.md`)

- Table: ID, risk, likelihood (low, medium, high), impact (low, medium, high),
  mitigation or next action, step where it is addressed, sources.
- Every factual claim about tools, software versions, materials, bought parts,
  standards or fablab machines cites a current source that actually supports
  it: URL plus a date or version (publication date, or "checked YYYY-MM-DD").
  Bug reports and forum threads need a URL. An own measurement is either
  recorded in the repository with its method or labelled "unpublished".
  Claims that could not be confirmed are marked **unconfirmed**. Estimates are
  labelled as estimates.
- A risk is something that may happen; a known limitation is a constraint or an
  out-of-scope item instead.
- Mark "Spike" in "Addressed in" for every risk that a model, a calculation, a
  physical mock-up or a toolchain trial can settle; the feasibility spike
  after the framing (see `CLAUDE.md`) tests them.
- Check the register against the spike topics in `CLAUDE.md` ("Order of
  work", Step 0): each topic is either a risk, a decision, or explicitly
  settled.
- Include safety risks (pinching between moving trays, a tray falling, load
  on the carcass) and hygiene risks (spills, cleaning) when the scope makes
  them possible.

### 11. Review report

The framing reviewer's report adds a "Checks run" line under "Inputs": the
sources checked and the estimate redone.

## Reviewer checklist

Read the framing files, the ADRs written in Step 0, the skills they refer to,
`CLAUDE.md` and the documents they link to. Check sources on the web. Redo at
least one numeric estimate of the concept study. Answer each item pass, fail
or n/a.

### Blocking

1. B1 The five files exist in `docs/00-framing/`; `README.md` links to each of
   them and each links back.
2. B2 Every goal is an outcome, every in-scope item serves at least one goal,
   every goal is served by at least one in-scope item, and every goal has at
   least one success criterion.
3. B3 Every success criterion is measurable (unit and threshold) or
   observable (yes/no test) as written, and says how it is checked.
4. B4 No item appears both in scope and out of scope, no assumption contradicts
   a constraint, and the five files do not contradict each other.
5. B5 Every open question with "Blocks Step 1: yes" is assigned to the spike.
6. B6 Every factual claim about tools, software, materials, bought parts,
   standards or machines, in any framing file, cites a source with a date or
   version that supports the claim (spot-check at least five), or is marked
   unconfirmed or estimated.
7. B7 The provisional list in `docs/decisions/README.md` is empty, and ADRs
   exist for the licences of the documentation and of the scripts.

### Major

8. M1 Every domain term used with a specific meaning is in the glossary, which
   is alphabetical, has no duplicate concepts and no term with two meanings;
   the documents use no synonyms of glossary terms.
9. M2 Out-of-scope items each have a true reason; assumptions each say what
   happens if false; decisions each give what, date and where recorded; open
   questions each have a proposal, an owner who decides, a moment and a
   "Blocks Step 1" value.
10. M3 Every constraint names its source; no tool, material or mechanism
    choice is presented as a constraint unless that source is the maintainer;
    every constraint or decision that section 7 of `project-conventions` says
    needs an ADR links one.
11. M4 Nothing in scope goes beyond what the goals need ("just enough").
12. M5 Each risk has likelihood, impact, mitigation and the step that addresses
    it, and "Spike" where a model, calculation, mock-up or trial can settle
    it; no known limitation is listed as a risk; every spike topic of
    `CLAUDE.md` is a risk, a decision or explicitly settled.
13. M6 Capabilities a reader would plausibly expect (load and unload, bring an
    item to the front, hold a position, clean, build, install in the cabinet,
    adapt to another cabinet, repair a wear part, download the files) are each
    either in scope or out of scope.
14. M7 The concept study describes, with a sketch or figure, every candidate
    named by the maintainer and the other expected ones, compares them on
    criteria taken from the goals, states the method of its numbers, and ends
    with a recommendation or a question assigned to the spike.
15. M8 The target cabinet gives reference dimensions in millimetres, the range
    of cabinets, the front type, and names every dimension that varies; the
    reference fablab gives machines with working areas, stock sheet size and
    thickness range, design loads and a cost target, each with its origin.
16. M9 At least one goal and one success criterion are about repairability,
    and every item of the "Proposed, to confirm" list of `CLAUDE.md` is placed.
17. M10 The risk register covers pinching between moving parts, a tray
    falling, the load on the carcass, and spills and cleaning, or the scope
    makes each impossible.
18. M11 Every input noted in `docs/00-framing/README.md` before the framing is
    carried into a constraint, decision, assumption, scope item or question,
    and no placeholder text remains.

### Minor

19. m1 The vision has two to four sentences, names no tool or material unless
    it is a constraint, and does not contradict the scope; the users include
    the household, the maker and the repairer.
20. m2 IDs follow the formats of section 2, are sequential and unique, and IDs
    referenced across files are links.
21. m3 Each standard or label the maintainer listed as a reference is placed
    as a goal, constraint, in-scope or out-of-scope item.
22. m4 The review report has a "Checks run" line.
