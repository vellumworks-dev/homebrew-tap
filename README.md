# VellumWorks Homebrew Tap

Official Homebrew tap for [Markwell](https://vellumworks.dev/) — an offline-first Markdown reader, visual/split editor, and native vector PDF exporter.

## Install

```bash
brew install --cask --no-quarantine vellumworks-dev/tap/markwell
```

Or tap first:

```bash
brew tap vellumworks-dev/tap
brew install --cask --no-quarantine markwell
```

> **Note:** `v1.0.0` is currently unsigned while Apple notarization is pending. `--no-quarantine` avoids the macOS Gatekeeper warning on first launch (or run `xattr -cr /Applications/Markwell.app`).

## Upgrade

```bash
brew upgrade --cask markwell
```
