#!/bin/bash
# Builds the images of the README (docs/assets/readme/) from the screenshots of
# the docs (docs/assets/screenshots/, light on the left half, dark on the
# right half). Run it from the root of the repository after the screenshots
# changed. Needs ImageMagick 7 (`magick`).
#
# Where each image is used in README.md (absolute raw.githubusercontent.com
# URLs on `main`, so they also show on pub.dev):
#
# | Image                                   | README section                  | Made from                                  |
# |-----------------------------------------|---------------------------------|--------------------------------------------|
# | docs/assets/readme/hero.png             | under the title, links to the   | 9 docs screenshots (see `hero_mosaic`)     |
# |                                         | live demo                       |                                            |
# | docs/assets/readme/demos/<slug>.png     | "Built with impaktfull_ui"      | the demos of the example app, rendered by  |
# |                                         |                                 | example/tool/readme_screenshots.dart       |
# | docs/assets/readme/tour/<name>.png      | "Components" (the table)        | 8 docs screenshots (see the tour below)    |
# | docs/assets/readme/building-blocks.png  | "Building blocks"               | login, register and licenses               |
#
# The scene of a docs screenshot that one of these images is cut from says so
# in a "README:" comment in test/src/docs/screenshots/. Keep the two in step
# when you change the lists below.
set -euo pipefail

SRC=docs/assets/screenshots
OUT=docs/assets/readme
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$OUT"

W=720  # width of a tile
G=32   # gutter
P=56   # padding of the canvas
R=28   # corner radius of a tile

# tile <name> <l|d> [<crop of the half>] [<size>]: the light or dark half of a
# screenshot as a rounded, bordered tile of width W (or that fits in <size>).
tile() {
  local name=$1 side=$2 crop=${3:-} size=${4:-${W}x}
  local img="$SRC/$name.png"
  local w h half x border
  w=$(magick identify -format "%w" "$img")
  h=$(magick identify -format "%h" "$img")
  half=$((w / 2))
  x=0
  border="#DEDEE2"
  if [ "$side" = d ]; then
    x=$half
    border="#26262B"
  fi
  local crop_args=()
  if [ -n "$crop" ]; then crop_args=(-crop "$crop" +repage); fi
  magick "$img" -crop "${half}x${h}+${x}+0" +repage ${crop_args[@]+"${crop_args[@]}"} \
    -resize "$size" \
    \( +clone -alpha extract -fill black -colorize 100 -fill white \
    -draw "roundrectangle 0,0 %[fx:w-1],%[fx:h-1] $R,$R" \) \
    -alpha off -compose CopyOpacity -composite \
    \( +clone -alpha transparent -fill none -stroke "$border" -strokewidth 2 \
    -draw "roundrectangle 1,1 %[fx:w-2],%[fx:h-2] $R,$R" \) \
    -compose Over -composite "$TMP/${name}_${side}.png"
}

# ---------------------------------------------------------------------------
# hero.png: README, under the title (links to the live demo)
# ---------------------------------------------------------------------------
# hero <l|d> <background>: three staggered columns of tiles.
CW=$((P * 2 + W * 3 + G * 2))
CH=1240
hero_mosaic() {
  local side=$1 bg=$2
  local columns=(
    "login:780x780+0+360 metric: segmented-control:"
    "date-picker: notification: button:"
    "chat: bar-chart: input-field:"
  )
  local offsets=(40 -150 -70)
  local args=()
  local c entry name crop x y h
  for c in 0 1 2; do
    y=${offsets[$c]}
    x=$((P + c * (W + G)))
    for entry in ${columns[$c]}; do
      name=${entry%%:*}
      crop=${entry#*:}
      tile "$name" "$side" "$crop"
      args+=("$TMP/${name}_${side}.png" -geometry "+${x}+${y}" -composite)
      h=$(magick identify -format "%h" "$TMP/${name}_${side}.png")
      y=$((y + h + G))
    done
  done
  magick -size "${CW}x${CH}" "xc:$bg" "${args[@]}" "$TMP/hero_${side}.png"
}

hero_mosaic l "#ECECEF"
hero_mosaic d "#000000"
# Light on the top left, dark on the bottom right, split on a diagonal.
magick "$TMP/hero_l.png" \
  \( "$TMP/hero_d.png" \
  \( -size "${CW}x${CH}" xc:black -fill white \
  -draw "polygon $((CW * 60 / 100)),0 ${CW},0 ${CW},${CH} $((CW * 40 / 100)),${CH}" \) \
  -alpha off -compose CopyOpacity -composite \) \
  -compose Over -composite \
  -resize 1600x -strip +dither -colors 256 "PNG8:$OUT/hero.png"
echo "Wrote $OUT/hero.png"

# ---------------------------------------------------------------------------
# building-blocks.png: README, "Building blocks"
# ---------------------------------------------------------------------------
# The building blocks: tall tiles side by side.
blocks=("login:l:780x1160+0+300" "register:d:780x1160+0+276" "licenses:l:780x1160+0+0")
args=()
x=$P
for entry in "${blocks[@]}"; do
  IFS=: read -r name side crop <<<"$entry"
  tile "$name" "$side" "$crop"
  args+=("$TMP/${name}_${side}.png" -geometry "+${x}+${P}" -composite)
  x=$((x + W + G))
done
h=$(magick identify -format "%h" "$TMP/login_l.png")
magick -size "${CW}x$((h + P * 2))" "xc:#ECECEF" "${args[@]}" \
  -resize 1600x -strip +dither -colors 256 "PNG8:$OUT/building-blocks.png"
echo "Wrote $OUT/building-blocks.png"

# ---------------------------------------------------------------------------
# tour/<name>.png: README, "Components" (a table of thumbnails, each linked to
# the docs page of its component)
# ---------------------------------------------------------------------------
# The tour: a thumbnail per highlighted component, its light and its dark
# tile in cells of the same size, so the table of the README has even rows.
mkdir -p "$OUT/tour"
for entry in button: input-field: date-picker: notification: metric: \
  sidebar-navigation: pie-chart: table:1290x500+0+0; do
  name=${entry%%:*}
  crop=${entry#*:}
  tile "$name" l "$crop" 640x400
  tile "$name" d "$crop" 640x400
  magick \
    \( -size 720x480 "xc:#ECECEF" "$TMP/${name}_l.png" -gravity center -composite \) \
    \( -size 720x480 "xc:#000000" "$TMP/${name}_d.png" -gravity center -composite \) \
    +append -resize 960x -strip +dither -colors 256 "PNG8:$OUT/tour/$name.png"
done
echo "Wrote $OUT/tour/"

# ---------------------------------------------------------------------------
# demos/<slug>.png: README, "Built with impaktfull_ui" (each linked to the demo
# in the live demo, /#/demos/<slug>)
# ---------------------------------------------------------------------------
# The demos of the example app (example/lib/src/demos): every demo rendered
# on its own at 1440 by 900 by example/tool/readme_screenshots.dart (it loads
# the photos of the demos from the network), light on the top left and dark
# on the bottom right, as a rounded tile.
DEMOS="$TMP/demos"
(cd example && flutter test tool/readme_screenshots.dart \
  --dart-define=SHOT_DIR="$DEMOS" >/dev/null)
mkdir -p "$OUT/demos"
DW=1440
DH=900
DR=24
for slug in brewline fernbank tandem harbor; do
  magick "$DEMOS/$slug.png" \
    \( "$DEMOS/${slug}_dark.png" \
    \( -size "${DW}x${DH}" xc:black -fill white \
    -draw "polygon $((DW * 62 / 100)),0 ${DW},0 ${DW},${DH} $((DW * 38 / 100)),${DH}" \) \
    -alpha off -compose CopyOpacity -composite \) \
    -compose Over -composite \
    \( +clone -alpha extract -fill black -colorize 100 -fill white \
    -draw "roundrectangle 0,0 $((DW - 1)),$((DH - 1)) $DR,$DR" \) \
    -alpha off -compose CopyOpacity -composite \
    \( +clone -alpha transparent -fill none -stroke "#DEDEE2" -strokewidth 2 \
    -draw "roundrectangle 1,1 $((DW - 2)),$((DH - 2)) $DR,$DR" \) \
    -compose Over -composite "$TMP/demo_$slug.png"
  magick -size "$((DW + P * 2))x$((DH + P * 2))" "xc:#ECECEF" \
    "$TMP/demo_$slug.png" -geometry "+${P}+${P}" -composite \
    -resize 1200x -strip +dither -colors 256 "PNG8:$OUT/demos/$slug.png"
done
echo "Wrote $OUT/demos/"
