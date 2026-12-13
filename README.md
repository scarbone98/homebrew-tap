# AeroSpace performance fork

This Homebrew tap installs the [scarbone98 fork of AeroSpace](https://github.com/scarbone98/AeroSpace/tree/perf/fast-ax-layout) on Apple Silicon Macs running macOS 13 Ventura or later. The cask includes the window manager, the `aerospace` CLI, shell completions and manual pages.

## Install

If you already have AeroSpace installed, quit it first. The fork uses the same app and CLI paths. If Homebrew manages your existing copy, uninstall its cask before switching. For the upstream cask, run `brew uninstall --cask aerospace`. Keep your AeroSpace configuration.

```sh
brew install --cask scarbone98/tap/aerospace-perf
open /Applications/AeroSpace.app
```

This build is ad-hoc signed and has no Apple notarization. If macOS blocks the app or CLI, review [Apple’s guidance on opening downloaded software](https://support.apple.com/en-us/102445) and verify the [release](https://github.com/scarbone98/AeroSpace/releases) before proceeding.

Enable AeroSpace under **System Settings → Privacy & Security → Accessibility**. If it is missing, click **+**, press **⌘⇧G**, and enter `/Applications/AeroSpace.app`. macOS may ask again after an upgrade.

Run `aerospace --version` to check that the CLI and running app report the same version and commit.

## Update

Quit AeroSpace, then run the following commands. Homebrew installs the version pinned in this tap, so a new source commit alone won't change your installation.

```sh
brew update
brew upgrade --cask scarbone98/tap/aerospace-perf
open /Applications/AeroSpace.app
```

## Uninstall

Quit AeroSpace, then run `brew uninstall --cask scarbone98/tap/aerospace-perf`. Remove the tap with `brew untap scarbone98/tap` if you no longer use it.
