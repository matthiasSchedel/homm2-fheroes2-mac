#!/usr/bin/env bash
set -euo pipefail

detect_display_size() {
  system_profiler SPDisplaysDataType 2>/dev/null |
    awk '/Resolution:/{print $2, $4; exit}'
}

DISPLAY_SIZE="$(detect_display_size || true)"
read -r DETECTED_WIDTH DETECTED_HEIGHT <<< "$DISPLAY_SIZE"
WIDTH="${FULLSCREEN_WIDTH:-${DETECTED_WIDTH:-1920}}"
HEIGHT="${FULLSCREEN_HEIGHT:-${DETECTED_HEIGHT:-1080}}"
CONFIG_DIR="${FHEROES2_CONFIG_DIR:-$HOME/Library/Application Support/fheroes2}"
CONFIG_FILE="${FHEROES2_CONFIG:-$CONFIG_DIR/fheroes2.cfg}"

mkdir -p "$CONFIG_DIR"
touch "$CONFIG_FILE"

if grep -qiE '^[[:space:]]*video mode[[:space:]]*=' "$CONFIG_FILE"; then
  perl -0pi -e "s/^[ \\t]*video mode[ \\t]*=.*/video mode = $WIDTH $HEIGHT/mi" "$CONFIG_FILE"
else
  printf 'video mode = %s %s\n' "$WIDTH" "$HEIGHT" >> "$CONFIG_FILE"
fi

echo "Configured fheroes2 video mode: ${WIDTH}x${HEIGHT}"
echo "Config: $CONFIG_FILE"
