#!/usr/bin/env bash
set -euo pipefail

detect_display_size() {
  system_profiler SPDisplaysDataType 2>/dev/null |
    awk '/Resolution:/{print $2, $4; exit}'
}

set_config_key() {
  local file="$1"
  local key="$2"
  local value="$3"

  if grep -qiE "^[[:space:]]*$key[[:space:]]*=" "$file"; then
    perl -0pi -e "s/^[ \\t]*\\Q$key\\E[ \\t]*=.*/$key=$value/mi" "$file"
  else
    printf '%s=%s\n' "$key" "$value" >> "$file"
  fi
}

DISPLAY_SIZE="$(detect_display_size || true)"
read -r DETECTED_WIDTH DETECTED_HEIGHT <<< "$DISPLAY_SIZE"
WIDTH="${FULLSCREEN_WIDTH:-${DETECTED_WIDTH:-1920}}"
HEIGHT="${FULLSCREEN_HEIGHT:-${DETECTED_HEIGHT:-1080}}"
CONFIG_DIR="${OPENXCOM_CONFIG_DIR:-$HOME/Library/Application Support/OpenXcom}"
CONFIG_FILE="${OPENXCOM_CONFIG:-$CONFIG_DIR/options.cfg}"

mkdir -p "$CONFIG_DIR"
touch "$CONFIG_FILE"

set_config_key "$CONFIG_FILE" fullscreen 1
set_config_key "$CONFIG_FILE" displayWidth "$WIDTH"
set_config_key "$CONFIG_FILE" displayHeight "$HEIGHT"

echo "Configured OpenXcom fullscreen: ${WIDTH}x${HEIGHT}"
echo "Config: $CONFIG_FILE"
