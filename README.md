# SteelCrab Homebrew Tap

## Podbag

| Package | Systems | Install |
| --- | --- | --- |
| CLI | macOS on Apple silicon, Linux on x86_64 and arm64 | `brew install steelcrab/tap/podbag` |
| Desktop, with the CLI in it | macOS 13 or later on Apple silicon | `brew install --cask steelcrab/tap/podbag-desktop` |

- Update the CLI with `brew upgrade podbag`. Do not use `podbag upgrade`: it replaces the file that Homebrew manages.
- Podbag Desktop updates itself. It is not notarized by Apple, so [allow it once](https://github.com/SteelCrab/podbag#open-it-the-first-time-on-macos) after the install.
- A [workflow](.github/workflows/update-podbag.yml) looks for a new Podbag release every 6 hours. It publishes the release here after the install tests pass.
- On Linux, run `podbag check` to see which prerequisites are missing.

## Icebox

Install Icebox on Apple silicon with `brew install steelcrab/tap/icebox`. Update it with `brew upgrade icebox`.
