# Homebrew Tap for Aim & nd7

Official Homebrew tap for [Aim](https://nd7.dev/aim) — a native Metal-accelerated macOS workspace for AI coding agents built on `nd7`.

## Install Aim (macOS Apple Silicon, macOS 26+)

```sh
brew install --cask nd7-dev/tap/aim
```

This installs **Aim.app** into `/Applications` (Apple Developer ID signed, notarized, with Sparkle 2 automatic updates) and links the `aim` and `nd7` CLIs onto your `PATH`.

Verify your setup anytime:

```sh
aim doctor
```

## Upgrade / Uninstall

```sh
brew upgrade --cask nd7-dev/tap/aim
brew uninstall --cask nd7-dev/tap/aim
```
