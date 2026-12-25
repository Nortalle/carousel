#!/bin/sh
# T-06 to T-08 on candidate (a): the openscad/openscad snapshot image.
# Usage: run_image.sh <image@digest> ; writes logs to out/
IMG="$1"; mkdir -p out
R="docker run --rm -u $(id -u):$(id -g) -v $PWD:/w -w /w $IMG"
echo "== version"; $R openscad --version 2>&1
echo "== T-06 render (manifold)"
start=$(date +%s.%N); $R openscad --backend=manifold -o out/tray.stl test_model.scad >out/render.log 2>&1; rc=$?
echo "exit $rc, seconds $(echo "$(date +%s.%N) - $start" | bc)"; grep -E "Status|Genus|Facets" out/render.log
$R openscad -D outline=true -o out/outline.dxf test_model.scad >out/dxf.log 2>&1; echo "dxf exit $?"
echo "== T-07 hardwarnings"
$R openscad --hardwarnings -o out/w.stl warn.scad >out/warn.log 2>&1; echo "warn.scad exit $?"
$R openscad --hardwarnings -o out/c.stl clean.scad >out/clean.log 2>&1; echo "clean.scad exit $?"
echo "== T-08 png without xvfb"
$R openscad --imgsize=800,600 --render -o out/tray-noxvfb.png test_model.scad >out/png1.log 2>&1; echo "exit $?"; tail -2 out/png1.log
echo "== T-08 png with xvfb-run"
$R xvfb-run -a openscad --imgsize=800,600 --render -o out/tray-xvfb.png test_model.scad >out/png2.log 2>&1; echo "exit $?"; tail -2 out/png2.log
echo "== checks"
docker run --rm -v $PWD:/w -w /w spike-check python -I check.py out/tray.stl out/outline.dxf $(ls out/*.png 2>/dev/null)
