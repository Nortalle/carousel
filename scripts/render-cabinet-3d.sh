#!/bin/sh
# Render the whole unit in 3D (cad/assemblies/cabinet-3d.scad) to
# build/cabinet-3d/: its checks, the frames of an explanatory video, four
# still views, a legend, and a 3D viewer (a self-contained HTML page made
# from a coloured 3MF export); then it captions the frames, sets the legend
# beside them and writes build/cabinet-3d/cabinet-3d.mp4 (ffmpeg and
# ImageMagick, in the devcontainer by ADR-0047).
#
# The video: an orbit round the closed cabinet; two cycles from the front
# right, the flap drawn more see-through; six cycles seen square from
# side A with side A's strip left out, so that both columns and both
# transfers show as in the 2D side view, with a pause at each phase's start;
# side strip A close up without its shaft plate; the flap opening. The crank
# turns at an illustrative speed: the real drive turns it 16 times a column
# step and 4 times a transfer (drive-train-2d.scad).
#
# Run it in the devcontainer, from the repository root:
#   scripts/render-cabinet-3d.sh
# or from the host:
#   docker run --rm -u 1000:1000 -v "$PWD":/w -w /w carousel-dev scripts/render-cabinet-3d.sh
# Argument "video": only caption and encode the frames already rendered.
# FRAMES_PER_CYCLE (default 24, even) sets the video's smoothness; OUT
# (default build/cabinet-3d, always under build/) the output folder.
set -eu

model=cad/assemblies/cabinet-3d.scad
out=${OUT:-build/cabinet-3d}
case "$out" in
  build/?*) ;;
  *) echo "OUT must be a folder under build/: $out" >&2; exit 1 ;;
esac
frames=$out/frames
fpc=${FRAMES_PER_CYCLE:-24}
hold=5          # frames held at the start of each phase in the side view
size=1280,720
legend_width=420
common="--hardwarnings --colorscheme=Tomorrow --imgsize=$size -D run_checks=false"
im=magick   # ImageMagick 7 (ADR-0047)

# The legend, from the model's LEGEND rows: a swatch (or several) and a label a row.
legend_png() {
  rows=$(wc -l < "$out/legend.txt")
  h=$((rows * 24 + 40))
  set -- -size "${legend_width}x$h" xc:'#f7f7f7' -font DejaVu-Sans -pointsize 15 -fill '#1d2330' -annotate +12+24 "Legend"
  y=40
  while IFS='|' read -r hexes alpha kind label; do
    x=12
    for c in $(echo "$hexes" | tr ';' ' '); do
      set -- "$@" -fill "$c" -stroke '#888888' -draw "rectangle $x,$y $((x + 13)),$((y + 13))"
      x=$((x + 16))
    done
    case "$kind" in see) label="$label (see-through)" ;; esac
    set -- "$@" -stroke none -fill '#1d2330' -pointsize 13 -annotate "+$((x + 6))+$((y + 12))" "$label"
    y=$((y + 24))
  done < "$out/legend.txt"
  "$im" "$@" "$out/legend.png"
}

caption_video() {
  if ! command -v ffmpeg > /dev/null || ! command -v "$im" > /dev/null; then
    echo "ffmpeg or ImageMagick missing (ADR-0047 puts both in the devcontainer): frames left in $frames" >&2
    return 1
  fi
  legend_png
  rm -rf "$out/captioned"
  mkdir -p "$out/captioned"
  while IFS='|' read -r name text; do
    "$im" "$frames/$name" -background '#f7f7f7' -gravity west -extent "$((${size%,*} + legend_width))x${size#*,}" \
      "$out/legend.png" -gravity northeast -geometry +0+60 -composite \
      -gravity north -font DejaVu-Sans -fill '#1d2330' -undercolor '#f7f7f7cc' -pointsize 24 -annotate +0+14 " $text " \
      "$out/captioned/$name"
  done < "$out/captions.txt"
  for v in front-right front-right-open side-strip-a top-drive; do
    "$im" "$out/$v.png" -background '#f7f7f7' -gravity west -extent "$((${size%,*} + legend_width))x${size#*,}" \
      "$out/legend.png" -gravity northeast -geometry +0+20 -composite "$out/$v-legend.png"
  done
  ffmpeg -loglevel error -y -framerate 12 -i "$out/captioned/f-%04d.png" -c:v libx264 -pix_fmt yuv420p -crf 22 "$out/cabinet-3d.mp4"
  echo "Wrote $out/cabinet-3d.mp4 and the views with their legend"
}

if [ "${1:-}" = "video" ]; then
  caption_video
  exit 0
fi

rm -rf "$out"
mkdir -p "$frames"

# A checked OpenSCAD run: OpenSCAD exits 0 when an assert fails, so look for
# ERROR and WARNING in its log and, for an .echo, in the file itself.
run() {   # output, then arguments
  target=$1; shift
  openscad "$@" -o "$target" "$model" > "$out/log.txt" 2>&1 || true
  failed=false
  if grep -qE "^(ERROR|WARNING)" "$out/log.txt"; then failed=true; fi
  case "$target" in *.echo) if grep -qE "^(ERROR|WARNING)" "$target"; then failed=true; fi ;; esac
  if [ "$failed" = true ] || [ ! -s "$target" ]; then
    cat "$out/log.txt" >&2
    case "$target" in *.echo) cat "$target" >&2 ;; esac
    echo "render failed: $target" >&2
    exit 1
  fi
}

run "$out/checks.echo" --hardwarnings
if ! grep -q "CHECK" "$out/checks.echo"; then echo "no check ran; see $out/checks.echo" >&2; exit 1; fi
grep '^ECHO: "LEGEND"' "$out/checks.echo" | sed -e 's/^ECHO: "LEGEND", //' -e 's/", /|/g' -e 's/, "/|/g' -e 's/"//g' > "$out/legend.txt"

n=0
: > "$out/captions.txt"
frame() {   # camera, caption, then -D arguments
  cam=$1; text=$2; shift 2
  name=$(printf "f-%04d.png" "$n")
  # shellcheck disable=SC2086
  run "$frames/$name" $common --camera="$cam" "$@"
  echo "$name|$text" >> "$out/captions.txt"
  n=$((n + 1))
}
lerp() { awk "BEGIN { printf \"%.3f\", $1 + ($2 - ($1)) * $3 }"; }
phase_of() { awk "BEGIN { printf \"%.4f\", $1 / $fpc }"; }
label() { awk "BEGIN { print ($1 < 0.5) ? \"phase 1: the columns step, front down, back up\" : \"phase 2: the top and bottom transfers\" }"; }
crank=0

# 1. An orbit round the closed cabinet, from the front left to side A.
k=0
while [ "$k" -lt 48 ]; do
  u=$(awk "BEGIN { printf \"%.4f\", $k / 47 }")
  frame "300,300,470,66,0,$(lerp 235 345 "$u"),2700" "Carousel: a stepwise paternoster in a kitchen base cabinet, turned by hand"
  k=$((k + 1))
done

# 2. Two cycles from the front right, the flap more see-through.
c=0
while [ "$c" -lt 2 ]; do
  f=0
  while [ "$f" -lt "$fpc" ]; do
    t=$(phase_of "$f")
    frame "300,300,470,66,0,300,2600" "From the front: cycle $((c + 1)), $(label "$t")" -D "cycle=$c" -D "phase=$t" -D "crank_angle=$crank" -D "flap_see=true"
    crank=$((crank + 30))
    f=$((f + 1))
  done
  c=$((c + 1))
done

# 3. Six cycles seen square from side A, its strip and the carcass left
#    out, a pause at each phase's start.
c=0
while [ "$c" -lt 6 ]; do
  f=0
  while [ "$f" -lt "$fpc" ]; do
    t=$(phase_of "$f")
    reps=1
    if [ "$f" -eq 0 ] || [ "$f" -eq $((fpc / 2)) ]; then reps=$hold; fi
    r=0
    while [ "$r" -lt "$reps" ]; do
      frame "300,300,480,90,0,0,2500" "From side A, its strip left out: cycle $((c + 1)) of 6, $(label "$t")" \
        -D "cycle=$c" -D "phase=$t" -D "crank_angle=$crank" -D "show_carcass=false" -D "show_strip=[false,true]" -D "flap_see=true"
      r=$((r + 1))
    done
    crank=$((crank + 30))
    f=$((f + 1))
  done
  c=$((c + 1))
done

# 4. Side strip A close up, the carcass and the shaft plates left out, over two cycles.
c=0
while [ "$c" -lt 2 ]; do
  f=0
  while [ "$f" -lt "$fpc" ]; do
    t=$(phase_of "$f")
    frame "290,40,480,84,0,6,2050" "Side strip A, its shaft plate left out: column loops, transfer loops, worm, gears, handle" \
      -D "cycle=$c" -D "phase=$t" -D "crank_angle=$crank" -D "show_carcass=false" -D "show_plates=false"
    crank=$((crank + 30))
    f=$((f + 1))
  done
  c=$((c + 1))
done

# 5. The flap opens on the tray at the top front place, then stays open.
k=0
while [ "$k" -lt 30 ]; do
  a=$(awk "BEGIN { v = $k / 20; if (v > 1) v = 1; printf \"%.1f\", 180 * v }")
  frame "120,300,560,72,0,285,1900" "The flap opens down: the tray at the top front place is in reach" -D "flap_angle=$a"
  k=$((k + 1))
done

# Still views.
# shellcheck disable=SC2086
run "$out/front-right.png" $common --camera=300,300,470,66,0,300,2600
# shellcheck disable=SC2086
run "$out/front-right-open.png" $common --camera=300,300,470,66,0,300,2600 -D show_carcass=false
# shellcheck disable=SC2086
run "$out/side-strip-a.png" $common --camera=290,40,480,84,0,6,2050 -D show_carcass=false -D show_plates=false -D phase=0.75
# shellcheck disable=SC2086
run "$out/top-drive.png" $common --camera=420,110,720,62,0,30,800 -D show_carcass=false

# The 3D viewer: a coloured 3MF, made into one HTML page with the legend.
run "$out/cabinet-3d.3mf" --hardwarnings --backend=manifold -D run_checks=false
python3 -I scripts/cabinet-3d-viewer.py "$out/cabinet-3d.3mf" "$out/viewer.html" "$out/legend.txt"
rm -f "$out/log.txt"
echo "Wrote $n frames, 4 views and $out/viewer.html"

caption_video
