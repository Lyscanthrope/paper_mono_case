#!/bin/sh
# Regenerate the printable STL and all README preview images with standard OpenSCAD.
#
# Usage:
#   sh v2/render_previews.sh
#   OPENSCAD=/path/to/openscad sh v2/render_previews.sh
#
# PNG export needs a working OpenGL/GLX display. On a desktop just run the
# script. On a headless Linux host, run it under an X server with GLX software
# rendering, for example:
#   xvfb-run -a sh v2/render_previews.sh
# (If Xvfb on your distro lacks GLX, use an Xorg dummy driver with Mesa llvmpipe.)

set -eu

cd "$(dirname "$0")"
OPENSCAD="${OPENSCAD:-openscad}"
IMGSIZE="1200,900"
COLORSCHEME="Tomorrow"

if ! command -v "$OPENSCAD" >/dev/null 2>&1; then
    echo "error: OpenSCAD executable '$OPENSCAD' not found (set OPENSCAD=/path/to/openscad)" >&2
    exit 1
fi

echo "OpenSCAD: $("$OPENSCAD" --version 2>/dev/null || echo "$OPENSCAD")"

echo "1/6 Building printable STL (paper_mono_lite_case.stl)..."
"$OPENSCAD" -o paper_mono_lite_case.stl paper_mono_lite_case.scad

echo "2/6 Exterior cover (preview_closed.png, preview_cover_plate.png)..."
"$OPENSCAD" -o preview_closed.png -D preview_scene=0 \
    --imgsize="$IMGSIZE" --colorscheme="$COLORSCHEME" --projection=ortho \
    --camera=32.4,52.4,0,180,0,0,200 --viewall --autocenter preview.scad
cp preview_closed.png preview_cover_plate.png

echo "3/6 Wordmark close-up (preview_emblem.png)..."
"$OPENSCAD" -o preview_emblem.png -D preview_scene=0 \
    --imgsize="$IMGSIZE" --colorscheme="$COLORSCHEME" --projection=ortho \
    --camera=32.4,52.4,0,180,0,0,220 preview.scad

echo "4/6 Reading orientation (preview_front.png)..."
"$OPENSCAD" -o preview_front.png -D preview_scene=2 \
    --imgsize="$IMGSIZE" --colorscheme="$COLORSCHEME" \
    --camera=32.4,52.4,6,60,0,-30,180 --viewall --autocenter preview.scad

echo "5/6 Carry/protected orientation (preview_protected.png)..."
"$OPENSCAD" -o preview_protected.png -D preview_scene=3 \
    --imgsize="$IMGSIZE" --colorscheme="$COLORSCHEME" \
    --camera=32.4,52.4,6,60,0,-30,180 --viewall --autocenter preview.scad

echo "6/6 Cover interior (preview_cover_inside.png)..."
"$OPENSCAD" -o preview_cover_inside.png -D preview_scene=1 \
    --imgsize="$IMGSIZE" --colorscheme="$COLORSCHEME" \
    --camera=32.4,52.4,6,55,0,25,180 --viewall --autocenter preview.scad

echo "Done: paper_mono_lite_case.stl and preview_*.png regenerated."
