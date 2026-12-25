# Spike: toolchain (T-06 to T-12)

Throwaway files of the feasibility spike, never merged. Results are reported
in `docs/00-framing/spike.md` on `main`.

- `test_model.scad`, `warn.scad`, `clean.scad`, `planted.scad`,
  `syntax_error.scad`: test files.
- `run_image.sh <image>`: T-06 to T-08 on one candidate; `check.py` checks the
  STL, DXF and PNG in the `spike-check` image (`Dockerfile.check`).
- `route-appimage/`, `route-debian/`: T-12 installation routes;
  `route-appimage/.devcontainer/` adds `desktop-lite` for T-11.
- `Dockerfile.sca2d`: T-09. `lsp_probe.py`: T-10, drives the language server
  bundled in `Leathong.openscad-language-support` 2.0.1.
- `out-a.log`, `out-b.log`, `out-c.log`: outputs of `run_image.sh` on the
  three candidates.
