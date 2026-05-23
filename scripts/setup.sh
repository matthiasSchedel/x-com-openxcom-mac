#!/usr/bin/env bash
set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew is required: https://brew.sh" >&2
  exit 1
fi

brew install cmake pkg-config sdl2 sdl2_gfx sdl2_image sdl2_mixer yaml-cpp

src_dir="${OXCE_SRC:-$HOME/src/openxcom-oxce}"
if [[ ! -d "$src_dir/.git" ]]; then
  mkdir -p "$(dirname "$src_dir")"
  git clone https://github.com/MeridianOXC/OpenXcom "$src_dir"
fi

cmake -S "$src_dir" -B "$src_dir/build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$src_dir/build" --parallel

if [[ $# -gt 0 ]]; then
  data_src="$1"
  data_dest="$HOME/Library/Application Support/OpenXcom/UFO"
  if [[ ! -d "$data_src" ]]; then
    echo "Game data directory not found: $data_src" >&2
    exit 1
  fi
  mkdir -p "$data_dest"
  rsync -a "$data_src"/ "$data_dest"/
  echo "Copied X-Com data to $data_dest"
fi

echo "Built OXCE at $src_dir/build"
