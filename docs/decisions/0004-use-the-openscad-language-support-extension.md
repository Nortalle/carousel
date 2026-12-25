---
status: proposed
date: 2026-12-25
---

# Use the OpenSCAD Language Support extension in VS Code

## Context and problem statement

The maintainer requires a VS Code extension for OpenSCAD in the devcontainer ([C-07](../00-framing/README.md#constraints)). The skeleton lists `Leathong.openscad-language-support`; the spike checks it ([R-06](../00-framing/risks.md)).

## Decision drivers

- Completion, diagnostics and formatting without a separate OpenSCAD install
- Maintained and available on the VS Code Marketplace and Open VSX
- Preview through the OpenSCAD GUI once installed

## Considered options

- `Leathong.openscad-language-support`
- `Antyos.openscad`
- No extension

## Decision outcome

Chosen option: "`Leathong.openscad-language-support`", because it bundles a language server (completion, go-to-definition, hover, rename; the spike found it publishes no diagnostics) and a formatter, and also launches the external OpenSCAD for preview. It stays proposed until the spike confirms it works in the devcontainer.

### Consequences

- Good, because it works before OpenSCAD is installed
- Bad, because its last release is 2.0.1 of 2025-05-28 and its inline preview is unreleased
- Bad, because preview still needs the OpenSCAD GUI and a display

### Confirmation

`.devcontainer/devcontainer.json` lists the extension; the spike report records whether completion, diagnostics, formatting and preview work.

## Pros and cons of the options

### Leathong.openscad-language-support

- Good, because LSP and formatter bundled (version 2.0.1, GPL-3.0)
- Bad, because releases have stalled since May 2025

### Antyos.openscad

- Good, because more installs, recent repository activity, export button
- Bad, because no language server; needs OpenSCAD for everything but highlighting

### No extension

- Good, because nothing to maintain
- Bad, because contradicts the maintainer's brief

## More information

Marketplace: https://marketplace.visualstudio.com/items?itemName=Leathong.openscad-language-support (2.0.1, 2025-05-28); repository: https://github.com/Leathong/openscad-support-vscode; Antyos: https://github.com/Antyos/vscode-openscad (1.3.2, 2025-01-30). All checked 2026-12-25.
