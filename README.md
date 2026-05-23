# X-Com: UFO Defense on Apple Silicon Mac

Notes and helper script for running **X-Com: UFO Defense** through OpenXcom
Extended on an Apple Silicon Mac.

This is not a fully-playable campaign claim. The verified result is the main
menu rendered in a real macOS window with OXCE 8.6.1 built from source during
the r7 orchestrator run.

Tested 2026-05-23 on macOS 15.6.1 Sequoia, M-series Mac, OpenXcom Extended
8.6.1 source build. Do not assume the same result on macOS 16+, Intel Macs, or
future OXCE builds.

![OpenXcom Extended main menu on macOS](screenshots/main-menu.png)

## Status

| Aspect | State |
|---|---|
| Native arm64 source build | Working |
| OXCE 8.6.1 launch | Working |
| Main menu rendered | Working |
| Tactical mission | Not proven |
| Original assets | Not included |

## TL;DR

```sh
./scripts/setup.sh /path/to/XCOM
```

The r7 recipe built from `github.com/MeridianOXC/OpenXcom` and used X-Com data
from XTC Abandonware. Bring your own data and verify rights yourself.

## Prerequisites

1. Apple Silicon Mac.
2. Homebrew.
3. X-Com: UFO Defense data files from a copy you are allowed to use.

No game assets are included in this repository.

## Install

```sh
./scripts/setup.sh /path/to/XCOM
```

The script installs build dependencies, clones the OXCE source, builds it under
`~/src/openxcom-oxce`, and copies supplied game data to:

```text
~/Library/Application Support/OpenXcom/UFO
```

Expected result: OpenXcom Extended reaches the main menu.

## HD / Modern Resolution Path

OXCE is already the modern engine route. Keep the v1 source build and edit the
OpenXcom `options.cfg` display settings for a larger window or fullscreen:

| Setting | Purpose |
|---|---|
| `displayWidth` / `displayHeight` | Output resolution in pixels. OpenXcom scales the base resolution to this size. |
| `fullscreen` | Use fullscreen instead of a window. Windowed is safer on macOS. |
| `keepAspectRatio` | Letterbox rather than stretch if the display shape differs. |
| `useHQXFilter` / `useScaleFilter` | Optional smoothing; leave off for crisp pixels. |

Source: UFOpaedia's OpenXcom video/options documentation:
<https://www.ufopaedia.org/index.php/Video_Options_(OpenXcom)> and
<https://www.ufopaedia.org/index.php?title=Options_(OpenXcom)>.

Apply a 1920x1080 windowed high-res config:

```sh
./scripts/hd-setup.sh 1920 1080
```

For a Retina fullscreen experiment:

```sh
FULLSCREEN=true ./scripts/hd-setup.sh 3840 2160
```

This only edits `~/Library/Application Support/OpenXcom/options.cfg`; it does
not touch game data or the OXCE source build.

## Known caveats

| Caveat | Current state |
|---|---|
| Gameplay | Not proven beyond the menu in this repo |
| Source build time | Depends on local Homebrew/CMake state |
| Asset rights | Bring your own copy and verify rights yourself |

## Repo layout

```text
.
|-- LICENSE
|-- README.md
|-- screenshots/
|   `-- main-menu.png
`-- scripts/
    |-- hd-setup.sh
    `-- setup.sh
```

## License

MIT for the script and documentation. This repo does not redistribute X-Com
assets or OpenXcom Extended.
