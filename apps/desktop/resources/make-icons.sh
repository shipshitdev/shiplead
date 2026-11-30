#!/usr/bin/env bash
# Generate macOS ICNS and Linux PNG from icon.svg.
# Run from: apps/desktop/resources/

set -euo pipefail

cd "$(dirname "$0")"

SVG="icon.svg"
ICONSET="icon.iconset"

convert_svg() {
  local size=$1
  local out=$2

  if command -v rsvg-convert >/dev/null 2>&1; then
    rsvg-convert -w "$size" -h "$size" "$SVG" -o "$out"
  elif command -v magick >/dev/null 2>&1; then
    magick -background none "$SVG" -resize "${size}x${size}" "$out"
  elif command -v convert >/dev/null 2>&1; then
    convert -background none "$SVG" -resize "${size}x${size}" "$out"
  else
    echo "Install librsvg or ImageMagick to generate icon assets."
    exit 1
  fi
}

mkdir -p "$ICONSET"

convert_svg 16 "$ICONSET/icon_16x16.png"
convert_svg 32 "$ICONSET/icon_16x16@2x.png"
convert_svg 32 "$ICONSET/icon_32x32.png"
convert_svg 64 "$ICONSET/icon_32x32@2x.png"
convert_svg 128 "$ICONSET/icon_128x128.png"
convert_svg 256 "$ICONSET/icon_128x128@2x.png"
convert_svg 256 "$ICONSET/icon_256x256.png"
convert_svg 512 "$ICONSET/icon_256x256@2x.png"
convert_svg 512 "$ICONSET/icon_512x512.png"
convert_svg 1024 "$ICONSET/icon_512x512@2x.png"

iconutil -c icns "$ICONSET" -o icon.icns
convert_svg 512 icon.png

rm -rf "$ICONSET"

echo "Generated icon.icns and icon.png from $SVG"
