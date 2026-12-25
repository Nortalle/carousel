# Carousel

Carousel (working name) is an open-source hardware storage system for a
kitchen base cabinet, designed to be built in a fablab with standard screws and
standard materials, and to be repaired part by part.

The starting idea is a horizontal carousel: trays lie flat and travel around an
oval loop, going to the back on one side and coming back to the front on the
other, driven by hand. This is a hypothesis to validate; a vertical paternoster
and full-extension drawers are the alternatives.

> **Status:** repository skeleton. No design yet. Work follows the documented
> step order (framing, feasibility spike, scenarios, design, test strategy,
> implementation), see [CLAUDE.md](CLAUDE.md).

## Repository layout

| Path              | Content                                                   |
| ----------------- | --------------------------------------------------------- |
| `docs/`           | Step documents `00-framing` to `03-testing`               |
| `docs/decisions/` | Architecture decision records (MADR)                      |
| `docs/reviews/`   | Reviewer reports, one per step and skill                  |
| `.claude/skills/` | Project skills (producer guide and reviewer checklist)    |
| `.devcontainer/`  | Pinned development environment; CI builds its Dockerfile  |
| `.github/`        | CI workflows, issue and pull request templates            |

Planned folders (`features/`, `cad/`, `tests/`, `scripts/`, `site/`) are
created at their first use, see the
[project conventions](.claude/skills/project-conventions/SKILL.md).

## Getting started

Open the repository in the devcontainer (VS Code: "Reopen in Container").
OpenSCAD is not installed yet: the feasibility spike chooses its version.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and
[CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## License

Each file declares its licence following the [REUSE specification](https://reuse.software/)
([ADR-0017](docs/decisions/0017-declare-licences-per-file-with-reuse.md));
[`REUSE.toml`](REUSE.toml) maps folders to licences and the texts are in
[`LICENSES/`](LICENSES/).

- Hardware design (OpenSCAD sources and the files made from them):
  [CERN-OHL-S-2.0](LICENSE)
  ([ADR-0014](docs/decisions/0014-license-the-hardware-design-under-cern-ohl-s-2-0.md)).
- Documentation, including `CLAUDE.md` and the project skills: CC-BY-SA-4.0
  ([ADR-0015](docs/decisions/0015-license-the-documentation-under-cc-by-sa-4-0.md)).
- Scripts and site code: GPL-3.0-or-later
  ([ADR-0016](docs/decisions/0016-license-the-scripts-under-gpl-3-0-or-later.md)).
- Configuration files, and issue and pull request templates: CC0-1.0.
- Tests: chosen with the test strategy (Step 3).
