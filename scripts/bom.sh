#!/bin/sh
# Generate the bill of materials, build/bom.md, from the BOM rows that
# cad/assemblies/bill-of-materials.scad echoes. Run it in the devcontainer,
# from the repository root:
#   scripts/bom.sh
# or from the host:
#   docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev scripts/bom.sh
set -eu

model=cad/assemblies/bill-of-materials.scad
mkdir -p build
openscad --hardwarnings -o build/bom.echo "$model"
# OpenSCAD exits 0 when an assert fails: stop on any ERROR line.
if grep -q "^ERROR" build/bom.echo || ! grep -q '^ECHO: "CHECK"' build/bom.echo; then
  echo "A check failed; see build/bom.echo" >&2
  exit 1
fi
{
  echo "# Bill of materials (generated from $model, do not edit)"
  echo
  echo "| ID | Item | Qty | Unit | Stock or standard | Process or source | Alternative |"
  echo "| -- | ---- | --: | ---- | ----------------- | ----------------- | ----------- |"
  # ECHO: "BOM", "P-01", "lug", 24, "pc", "...", "...", ""
  sed -n 's/^ECHO: "BOM", //p' build/bom.echo | sed 's/^"//; s/"$//; s/", "/ | /g; s/", \([0-9.]*\), "/ | \1 | /' | sed 's/^/| /; s/$/ |/'
} > build/bom.md
echo "build/bom.md written"
