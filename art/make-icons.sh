#!/bin/sh
# Benchtop, by Boyo Labs. Benchtop License: see LICENSE.md.
# Rebuilds icons/ from the SVG files. Needs rsvg-convert, and python3 with Pillow.
set -e
cd "$(dirname "$0")"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
rsvg-convert -w 192 -h 192 benchtop.svg -o icons/icon-192.png
rsvg-convert -w 512 -h 512 benchtop.svg -o icons/icon-512.png
rsvg-convert -w 512 -h 512 benchtop-square.svg -o icons/icon-maskable-512.png
rsvg-convert -w 180 -h 180 benchtop-square.svg -o icons/apple-touch-icon.png
rsvg-convert -w 16 -h 16 favicon-16.svg -o "$T/16.png"
rsvg-convert -w 32 -h 32 benchtop.svg -o "$T/32.png"
rsvg-convert -w 48 -h 48 benchtop.svg -o "$T/48.png"
# Hand Pillow each size as drawn. Otherwise it shrinks one picture to every size, and the
# hand-tuned 16 pixel one is lost.
python3 - "$T" <<'PY'
import sys
from PIL import Image
a, b, c = (Image.open(f"{sys.argv[1]}/{n}.png").convert("RGBA") for n in (16, 32, 48))
c.save("icons/favicon.ico", sizes=[(16, 16), (32, 32), (48, 48)], append_images=[a, b])
PY
