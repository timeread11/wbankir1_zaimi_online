#!/bin/bash
# Script to auto-generate mipmap icons from icon.png

ICON_SRC="icon.png"
RES_DIR="app/src/main/res"

if [ ! -f "$ICON_SRC" ]; then
    echo "Warning: icon.png not found. Skipping icon generation."
    exit 0
fi

mkdir -p "$RES_DIR/mipmap-mdpi"
mkdir -p "$RES_DIR/mipmap-hdpi"
mkdir -p "$RES_DIR/mipmap-xhdpi"
mkdir -p "$RES_DIR/mipmap-xxhdpi"
mkdir -p "$RES_DIR/mipmap-xxxhdpi"

# Square icons
convert "$ICON_SRC" -resize 48x48 "$RES_DIR/mipmap-mdpi/ic_launcher.png"
convert "$ICON_SRC" -resize 72x72 "$RES_DIR/mipmap-hdpi/ic_launcher.png"
convert "$ICON_SRC" -resize 96x96 "$RES_DIR/mipmap-xhdpi/ic_launcher.png"
convert "$ICON_SRC" -resize 144x144 "$RES_DIR/mipmap-xxhdpi/ic_launcher.png"
convert "$ICON_SRC" -resize 192x192 "$RES_DIR/mipmap-xxxhdpi/ic_launcher.png"

# Round icons (adding circular mask)
convert "$ICON_SRC" -resize 48x48 \( +clone -threshold -1 -negate -fill white -draw "circle 24,24 24,0" \) -alpha off -compose copy_opacity -composite "$RES_DIR/mipmap-mdpi/ic_launcher_round.png"
convert "$ICON_SRC" -resize 72x72 \( +clone -threshold -1 -negate -fill white -draw "circle 36,36 36,0" \) -alpha off -compose copy_opacity -composite "$RES_DIR/mipmap-hdpi/ic_launcher_round.png"
convert "$ICON_SRC" -resize 96x96 \( +clone -threshold -1 -negate -fill white -draw "circle 48,48 48,0" \) -alpha off -compose copy_opacity -composite "$RES_DIR/mipmap-xhdpi/ic_launcher_round.png"
convert "$ICON_SRC" -resize 144x144 \( +clone -threshold -1 -negate -fill white -draw "circle 72,72 72,0" \) -alpha off -compose copy_opacity -composite "$RES_DIR/mipmap-xxhdpi/ic_launcher_round.png"
convert "$ICON_SRC" -resize 192x192 \( +clone -threshold -1 -negate -fill white -draw "circle 96,96 96,0" \) -alpha off -compose copy_opacity -composite "$RES_DIR/mipmap-xxxhdpi/ic_launcher_round.png"

echo "Icons generated successfully."
