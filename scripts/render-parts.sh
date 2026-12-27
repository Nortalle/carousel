#!/bin/sh
# Render the part models and the tray assemblies to build/parts/: a PNG
# of each, and the DXF cut files of the sheet parts. It makes the folder
# first, and stops when a model prints an ERROR or a WARNING (OpenSCAD
# exits 0 when an assert fails). Run it in the devcontainer, from the
# repository root:
#   scripts/render-parts.sh
# or from the host:
#   docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev scripts/render-parts.sh
set -eu

out=build/parts
mkdir -p "$out"
view="--viewall --autocenter --colorscheme=Tomorrow"

render() {   # model, output, extra arguments
  model=$1; target=$2; shift 2
  if ! openscad --hardwarnings "$@" -o "$target" "$model" > "$out/log.txt" 2>&1 || grep -qE "ERROR|WARNING" "$out/log.txt"; then
    cat "$out/log.txt" >&2
    echo "render failed: $model" >&2
    exit 1
  fi
}

render cad/parts/lug.scad "$out/lug.png" $view --imgsize=1200,900 --camera=0,0,0,55,0,35,0
render cad/parts/frame-bracket.scad "$out/frame-bracket.png" $view --imgsize=1000,800 --camera=0,0,0,60,0,40,0
render cad/parts/top-lug-rail.scad "$out/top-lug-rail.png" $view --imgsize=1400,700 --camera=0,0,0,300,0,20,0
render cad/parts/runner-rail.scad "$out/runner-rail.png" $view --imgsize=1400,700 --camera=0,0,0,300,0,20,0
render cad/parts/runner-rail.scad "$out/runner-rail-end.png" $view --imgsize=1000,800 --camera=0,0,0,330,0,35,0 -D end_view=true
render cad/parts/side-frame.scad "$out/side-frame.png" $view --imgsize=1400,900 --projection=o --camera=0,0,0,0,0,0,0
render cad/assemblies/tray-side-3d.scad "$out/tray-side-3d.png" $view --imgsize=1600,1000 --camera=0,0,0,62,0,235,0
render cad/parts/tray-box.scad "$out/tray-box.png" $view --imgsize=1400,1000 --camera=0,0,0,60,0,220,0 -D explode=25
render cad/parts/top-frame.scad "$out/top-frame.png" $view --imgsize=1400,900 --camera=0,0,0,55,0,215,0
render cad/assemblies/tray-3d.scad "$out/tray-3d.png" $view --imgsize=1600,1100 --camera=0,0,0,58,0,215,0
render cad/parts/side-frame.scad "$out/side-frame.dxf" -D flat=true
render cad/parts/runner-rail.scad "$out/runner-rail.dxf" -D flat=true
for op in cut mark pocket; do
  render cad/parts/tray-box.scad "$out/tray-box-$op.dxf" -D flat=true -D "op=\"$op\""
done
render cad/parts/shaft-plate.scad "$out/shaft-plate.png" $view --imgsize=1300,1900 --projection=o --camera=0,0,0,0,0,0,0
for p in relief track pads; do
  render cad/parts/shaft-plate.scad "$out/shaft-plate-$p.dxf" -D "part=\"$p\""
done
for p in plate coupler-block tension-block disc bridge; do
  for op in cut mark; do
    render cad/parts/shaft-plate.scad "$out/shaft-plate-$p-$op.dxf" -D "part=\"$p\"" -D "op=\"$op\""
  done
done
rm -f "$out/log.txt"
echo "$out written"
