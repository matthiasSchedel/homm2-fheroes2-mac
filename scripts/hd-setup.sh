#!/usr/bin/env bash
set -euo pipefail

CFG="${CFG:-$HOME/Library/Preferences/fheroes2/fheroes2.cfg}"
mkdir -p "$(dirname "$CFG")"
touch "$CFG"

set_cfg() {
  local key="$1"
  local value="$2"
  if grep -q "^$key =" "$CFG"; then
    perl -0pi -e "s/^\\Q$key\\E = .*/$key = $value/m" "$CFG"
  else
    printf '%s = %s\n' "$key" "$value" >> "$CFG"
  fi
}

set_cfg "videomode" "0x0:0x0"
set_cfg "fullscreen" "on"
set_cfg "v-sync" "on"
set_cfg "screen scaling type" "${SCALING:-linear}"

echo "Updated $CFG for fullscreen desktop scaling"
