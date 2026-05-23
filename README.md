# Heroes of Might & Magic II on Apple Silicon Mac

Notes and helper script for running **Heroes of Might & Magic II** through the
native arm64 fheroes2 engine on an Apple Silicon Mac.

This is not a fully-playable campaign claim. The verified result is the main
menu rendered in a real macOS window during the r7 orchestrator run.

Tested 2026-05-23 on macOS 15.6.1 Sequoia, M-series Mac, Homebrew fheroes2.
Do not assume the same result on macOS 16+, Intel Macs, or non-Homebrew builds.

![fheroes2 main menu on macOS](screenshots/main-menu.png)

## Status

| Aspect | State |
|---|---|
| Native arm64 engine | Working |
| Demo data install | Working |
| Main menu rendered | Working |
| Scenario start | Not proven |
| Full original game data | Not included |

## TL;DR

```sh
brew install fheroes2
fheroes2-install-demo
open -a fheroes2
```

Or run:

```sh
./scripts/setup.sh
```

## Fullscreen / native resolution

fheroes2 can use a modern display mode instead of the default small window:

```sh
./scripts/configure-fullscreen.sh
```

The script writes `video mode = <width> <height>` to:

```text
~/Library/Application Support/fheroes2/fheroes2.cfg
```

It detects the first macOS display resolution when possible and falls back to
`1920x1080`. Override with:

```sh
FULLSCREEN_WIDTH=2560 FULLSCREEN_HEIGHT=1600 ./scripts/configure-fullscreen.sh
```

You can also set this from fheroes2 itself with `Settings -> Video`.

## Prerequisites

1. Apple Silicon Mac.
2. Homebrew.
3. Official demo data installed by `fheroes2-install-demo`, or your own Heroes
   of Might & Magic II data files.

No commercial game files are included in this repository. The demo-data path is
fully free and was the path proven in r7.

## Known caveats

| Caveat | Current state |
|---|---|
| Gameplay | Not proven beyond the menu in this repo |
| Full campaign | Requires data from a copy you are allowed to use |
| Engine version drift | Homebrew may update fheroes2 after this test |

## Repo layout

```text
.
|-- LICENSE
|-- README.md
|-- screenshots/
|   `-- main-menu.png
`-- scripts/
    `-- setup.sh
```

## License

MIT for the script and documentation. This repo does not redistribute Heroes of
Might & Magic II assets or fheroes2.
