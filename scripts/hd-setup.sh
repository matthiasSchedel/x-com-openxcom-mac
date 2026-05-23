#!/usr/bin/env bash
set -euo pipefail

WIDTH="${1:-1920}"
HEIGHT="${2:-1080}"
FULLSCREEN="${FULLSCREEN:-false}"
CONFIG="${CONFIG:-$HOME/Library/Application Support/OpenXcom/options.cfg}"

mkdir -p "$(dirname "$CONFIG")"
touch "$CONFIG"

set_yaml() {
  local key="$1"
  local value="$2"
  if grep -q "^$key:" "$CONFIG"; then
    perl -0pi -e "s/^\\Q$key\\E: .*/$key: $value/m" "$CONFIG"
  else
    printf '%s: %s\n' "$key" "$value" >> "$CONFIG"
  fi
}

set_yaml displayWidth "$WIDTH"
set_yaml displayHeight "$HEIGHT"
set_yaml fullscreen "$FULLSCREEN"
set_yaml keepAspectRatio true
set_yaml useHQXFilter false
set_yaml useScaleFilter false
set_yaml useOpenGL true
set_yaml useOpenGLSmoothing false
set_yaml maxFrameSkip 0

echo "Updated $CONFIG for ${WIDTH}x${HEIGHT}, fullscreen=$FULLSCREEN"
