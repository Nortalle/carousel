# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and the meaning of a version number for this hardware design is still an open
question (Q-07 in `docs/00-framing/scope.md`).

## [Unreleased]

### Changed
- ADR-0030 and D-17 (part answer to Q-04): a 1:15 module 2 worm, a 125 mm crank and a 1:1.5 transfer ratio, each motion sized to 85 % of K-03; K-01 set at 70 s (61.2 s in the model); new drive-train model checking K-01, K-03 for both motions, the worm's lead angle and torque rating; top transfer loads with the load at the tray front and the lip friction moment (side view); SC-04 with the load at the tray front; risks R-27, R-28 and R-30, sources S-81 and S-82.
- ADR-0029 and D-16 (part answer to Q-04): side strips of 84 mm, trays of about 346 mm, items of about 126 mm with no carrier room, a 15 mm tray front wall, K-02 lowered to 24 % on a fixed base; the plan-view model checks K-02 (SC-11) and the strip; risk R-29 and scenario SC-52 (items in a moving tray); the architecture-and-adr skill covers ADRs decided by Claude under the maintainer's delegation.
- `.gitignore` ignores core dumps (`core`, `core.<pid>`).
- Stiffness requirements of the top transfer supports (support sag, tab give) in the tilt checks; tilt allowance and lug lead-in 4 mm, items of 125.7 mm; review 02-openscad-modeling-transfer-supports-r3 and its producer's corrections.

### Added
- Top lug rail on two standoffs placed clear of every moving part (a post under its back end, a flat bar under its front part), with their check; producer's corrections to review 02-openscad-modeling-transfer-supports-r2; runner layer drawn apart in the plan view.
- ADR-0028: transferring trays carried in the side strips, on a runner rail (bottom), a back-lug rail and a lip (top); side-view checks of the supports, tilt, lip play and sliding forces; runner layer in the plan view; tray height keeps 3 mm for the top transfer tilt.
- Side-view model with two lugs per tray side and four column loops per side (F1-A2), pins on one-attachment brackets followed over seven cycles, and checks of lugs against pins, transfer loops and shaft brackets; review 02-openscad-modeling-two-lug-side-view.

- Repository skeleton: folder layout, community files, CERN-OHL-S-2.0
  licence, devcontainer, GitHub templates, a CI job that builds the
  devcontainer image, and the GitHub Actions lockfile with its verification.
- `CLAUDE.md` recording the project rules.
- `project-conventions` skill (producer guide and reviewer checklist) and its
  reviewer reports.
- `framing` and `architecture-and-adr` skills, and their reviewer report.
- Step 0 framing: vision, goals, success criteria, constraints, target
  cabinet, reference fablab, scope, concept study, glossary and risk
  register, with their reviewer reports.
- ADRs 0001 to 0017, recording every choice made before Step 0 and the
  licences for documentation and scripts.
- Per-file licence declarations: `REUSE.toml` and `LICENSES/`.
- `feasibility-spike` skill, and the feasibility spike plan.
- Feasibility spike results (trials T-01 to T-19), with their evidence, and
  the proposed ADRs 0018 (OpenSCAD 2026.11 from the release AppImage) and
  0019 (warnings as the model gate, without sca2d).
- Answer to Q-01: the mechanism is a stepwise paternoster with
  counter-moving columns and top and bottom transfers (D-08, ADR-0020
  accepted), confirmed after the T-19 review counted carrier room, with 4
  places a column (6 trays).
- Step 1 scenarios: 44 Gherkin scenarios in `features/`, their overview in
  `docs/01-scenarios/README.md`, and their reviewer report; the term "Drive"
  in the glossary.
- K-01 raised to about 60 s, to confirm (D-13); ADR-0021 (selector lever) and
  ADR-0022 (self-locking worm gear) accepted; risks R-27 and R-28.
- ADR-0023 (guards and handle lock) and ADR-0024 (transparent drop-down flap
  at the top place, D-14 replacing D-02) accepted; opening worktop added as
  front option G; scenario SC-51.
- Side-view 2D kinematic model in `cad/` with its checks and render script;
  ADR-0025 (fork-dog transfer loops) accepted; trays of 218 mm with a low
  front wall (D-15); the openscad-modeling skill notes that a failed assert
  exits 0.
- Plan-view model of the side strips (`side-strip-plan-2d.scad`): options A
  and A2 of F1 need 66 to 74 and 48 to 56 mm per side, not 20 mm; F1
  recommendation changed to A2, provisional; sources S-74 to S-77.
- ADR-0026 accepted: two offset loops per side (F1-A2). ADR-0027 accepted:
  08B roller chain for the column and transfer loops, stock parts only; the
  place pitch becomes 13 links (165.1 mm), the stroke 20 links (254 mm), the
  dogs as short as the lug allows; sources S-78 to S-80.
- Step 2: `docs/02-design/mechanism.md` with functions F1 to F6, their
  options and recommendations, and its reviewer report; the
  architecture-and-adr skill covers design documents.
- Accessibility: goal G-09, criteria K-16 to K-19, capability IN-16,
  assumption AS-07, OUT-15, risks R-25 and R-26, sources S-60 to S-63, and
  scenarios SC-45 to SC-50 for a seated user.
- `gherkin-scenarios` skill (producer guide and reviewer checklist) and its
  reviewer report.
- `openscad-modeling` skill (producer guide and reviewer checklist) and its
  reviewer report.
- Answer to Q-02: the project keeps the name "Carousel" (D-09).
- 25 mm closing gaps and a 28 % usable-volume target (D-10, K-02).
- ADR-0018 (OpenSCAD 2026.11-RC1 AppImage) and ADR-0019 (warnings as the
  model gate) accepted (D-11).
- The devcontainer installs OpenSCAD 2026.11-RC1 from the release AppImage,
  and CI checks its version (ADR-0018).
