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

## Prerequisites

1. Apple Silicon Mac.
2. Homebrew.
3. Official demo data installed by `fheroes2-install-demo`, or your own Heroes
   of Might & Magic II data files.

No commercial game files are included in this repository. The demo-data path is
fully free and was the path proven in r7.

## HD / Modern Resolution Path

The fheroes2 recipe is already the modern-resolution path. Keep the v1 setup,
then tune the native fheroes2 config:

| Setting | Path | Note |
|---|---|---|
| Fullscreen / desktop scaling | `~/Library/Preferences/fheroes2/fheroes2.cfg` | `videomode = 0x0:0x0` lets fheroes2 use automatic desktop sizing; `fullscreen = on` enables fullscreen. |
| Scaling quality | same config | `screen scaling type = linear` smooths scaled output; use `nearest` for sharp pixels. |
| Native build status | Homebrew formula or upstream release | Homebrew runs natively on Apple Silicon; upstream release `1.1.16` publishes a macOS x86-64 zip, so Homebrew/source is the cleaner arm64 route. |
| HD assets | Community packs | Optional fan-made asset packs exist, but this repo does not install them automatically because pack licenses and target directories vary. |

Apply the local 4K/Retina-friendly config:

```sh
./scripts/hd-setup.sh
```

This preserves the data install and only edits the fheroes2 preferences file.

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
    |-- hd-setup.sh
    `-- setup.sh
```

## License

MIT for the script and documentation. This repo does not redistribute Heroes of
Might & Magic II assets or fheroes2.
