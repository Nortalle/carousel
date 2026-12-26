---
name: architecture-and-adr
description: >-
  Writes and reviews architecture decision records (MADR) in docs/decisions/
  and the Step 2 design documents in docs/02-design/ (functions, options,
  recommendations).
  Contains a producer guide and a reviewer checklist. Use it whenever a tool,
  software version, material, bought-part family, mechanism, licence,
  hosting or structural choice is made or challenged, when a provisional
  choice gets its ADR, when an ADR is superseded, and to review ADRs.
  Triggers: "ADR", "decision record", "MADR", "record this decision",
  "why did we choose", "supersede", "review the ADRs", "mechanism design",
  "design options", "conception du mécanisme",
  "décision d'architecture", "enregistrer cette décision", "pourquoi ce choix",
  "remplacer une décision".
---

# Architecture and ADRs

File naming, numbering and the rule for when an ADR is required come from the
`project-conventions` skill (section 7). This skill covers the content of
ADRs. The Step 2 design documents follow section 5.

## Producer guide

### 1. One decision per ADR

- Copy `docs/decisions/adr-template.md` to `NNNN-short-title.md`, with the next
  free number. The title states the decision ("Use CERN-OHL-S-2.0 for the
  hardware design"), not the topic ("Licence").
- One decision per file. Related decisions link to each other.
- Front matter: `status`, `date` (ISO, the date of the last status change)
  and, when the maintainer decided, `decision-makers: maintainer`. A new ADR
  is `proposed`; it becomes `accepted` only when the maintainer validates it.
  A choice the maintainer has already decided is written `accepted` directly,
  with `decision-makers: maintainer`, and its context says so with the date
  of the decision. When the maintainer has delegated design choices to
  Claude, a choice Claude makes on its own recommendation is also written
  `accepted`, with `decision-makers: Claude on its own recommendation` and
  the date of the delegation; its body says so in its first lines, names any
  maintainer decision it reverses, and the maintainer is told, so that they
  can challenge it with a new ADR.

### 2. Content

- Context: the problem and why it must be decided now, in a few sentences, with
  links to the framing (goals, constraints, risks), scenarios, `CLAUDE.md` or
  the `project-conventions` skill. A tooling decision that serves no product
  goal says so and links the process constraint it serves.
- Decision drivers: the criteria that separate the options, taken from goals,
  constraints and risks where possible. For a material or a bought part,
  repairability and availability (standard, sold by several suppliers) are
  drivers unless the ADR says why not.
- Considered options: at least two real options, including "do nothing" or the
  status quo when it is plausible, and every well-known current alternative.
  No straw men. Check what changed recently: a new release can make a past
  best practice obsolete.
- One decision per ADR: a title of the form "Use X, with Y", or options that
  vary along two independent axes, usually hide two decisions.
- Decision outcome: the chosen option and the reason, tied to the drivers. If
  the chosen option does not fully meet a driver, the gap is a consequence.
  For a maintainer decision, the drivers and options still say what was
  weighed, so that a later reader can challenge it.
- Consequences: good and bad, honestly. Include costs the project accepts.
- Confirmation: how compliance is checked (CI job, assert in the model, test,
  step of the manual protocol, review item). Prefer an automatic check.
- Pros and cons per option.
- More information: sources. Every factual claim about a tool, version,
  material, bought part, licence or standard cites a current source (URL and
  date or version).

### 3. Lifecycle

- In the working loop, an ADR is written `proposed`, reviewed, and set to
  `accepted` or `rejected` in the commit that freezes it once the maintainer
  decides. A `rejected` ADR is kept, so that the option is not proposed again
  without new arguments.
- `deprecated` means the decision no longer applies and nothing replaces it
  (for example a tool the project stopped using); `superseded by NNNN` means a
  later ADR replaces it.
- Never rewrite an accepted ADR's decision. To change it, write a new ADR and
  mark the old one `superseded by NNNN` (and the new one links back).
- Typos and broken links can be fixed in place.
- Keep the index table in `docs/decisions/README.md` up to date: number, title,
  status. Remove a choice from the provisional list once its ADR exists.

### 4. Size

Keep ADRs short: one page is the norm. A long ADR usually hides two decisions.

### 5. Step 2 design documents (`docs/02-design/`)

- `docs/02-design/README.md` is the index: the design documents, the open
  design choices and the ADRs they lead to.
- `mechanism.md` describes the mechanism as functions (what each sub-system
  must do, traced to `SC-xx`, `K-xx` and `R-xx`), then, for each function
  still open, the options with a sketch or rough figures, the criteria, a
  recommendation and what would refute it. A function is decided only by an
  ADR; the document links it and does not repeat it.
- Rough figures (forces, strokes, pitches, turns of the handle) show their
  inputs and formula and say "estimate"; values the framing fixes are cited by
  ID, not copied without a link.
- A recommendation that rests on geometry not yet modelled says so and names
  the model or mock-up that will check it.
- Parts (`P-xx`), bought items (`H-xx`) and parameters get their documents
  once the functions are decided; they are not invented in `mechanism.md`.

## Reviewer checklist

Read the ADRs, `docs/decisions/README.md`, the documents they link to, and the
repository files their confirmations refer to. Check sources on the web or with
`gh api`. Answer each item pass, fail or n/a, per ADR when relevant.

### Blocking

1. B1 Each ADR records exactly one decision, and its title states it.
2. B2 Each ADR lists at least two real options, no well-known current
   alternative is missing, and the outcome names one of them.
3. B3 The outcome's justification refers to the decision drivers, and the
   chosen option meets each driver it claims, or the gap is a stated
   consequence.
4. B4 Every claim the outcome depends on cites a current source, with a date or
   version, that still supports it.
5. B5 No ADR contradicts a framing constraint or another non-superseded ADR.

### Major

6. M1 Consequences include at least one honest downside or cost, and every
   known gap of the chosen option.
7. M2 Each ADR has a confirmation, and it is true in the repository today (or
   the ADR says when it will be).
8. M3 Front matter has a valid status and an ISO date; new ADRs are
   `proposed`, except maintainer decisions, which are `accepted`, carry
   `decision-makers: maintainer` and say so in their context with the date,
   and choices delegated to Claude, which are `accepted`, carry
   `decision-makers: Claude on its own recommendation` and name any
   maintainer decision they reverse.
9. M4 The index in `docs/decisions/README.md` lists every ADR with its status,
   and the provisional list contains no choice that has an ADR.
10. M5 The context links to the goals, constraints, risks, scenarios,
    `CLAUDE.md` or `project-conventions` rules the decision serves.
11. M6 No accepted decision was rewritten in place; each superseded ADR says
    `superseded by NNNN` and the new ADR links back; rejected ADRs are kept.
12. M7 An ADR about a material or a bought part has repairability and
    availability among its drivers, or says why not.

### Major (design documents)

13. M8 Every function of `mechanism.md` traces to at least one `SC-xx`,
    `K-xx` or `R-xx`, and every open function lists its criteria, at least
    two options with rough figures, a recommendation and what would refute it.
14. M9 Every rough figure shows its inputs and formula and is marked as an
    estimate; framing values are cited by ID; geometry not yet modelled is
    named with the model or mock-up that will check it; no `P-xx` or `H-xx`
    is invented before its function is decided; `docs/02-design/README.md`
    lists the documents, the open choices and the ADRs they lead to.

### Minor

15. m1 Each ADR fits in about one page.
16. m2 Names and numbers follow the project-conventions skill.
17. m3 Each option has its pros and cons.
18. m4 Claims the outcome does not depend on are sourced; links are canonical
    (no redirects) and dated.
