# SkyImplied Homebrew Tap

Official Homebrew tap for [QuickDoc](https://github.com/SkyImplied/QuickDoc).

## Install

```bash
brew tap SkyImplied/tap
brew install --cask quickdoc
```

Or install directly in one command:

```bash
brew install --cask SkyImplied/tap/quickdoc
```

> Note: On Homebrew 7+, Homebrew may ask you to trust third-party taps first (`brew trust skyimplied/tap`).

## Upgrade

```bash
brew upgrade --cask quickdoc
```

## Uninstall

```bash
brew uninstall --cask quickdoc
```

To also remove local configuration and extension data:

```bash
brew uninstall --cask --zap quickdoc
```

## Notes

- QuickDoc is currently ad-hoc signed (not notarized with an Apple Developer ID). If macOS reports an unverified developer, allow it in **System Settings > Privacy & Security**, or install with `--no-quarantine`.
- After installing, open `QuickDoc.app` and enable `QuickDocFinderSync` in **System Settings > Privacy & Security > Login Items & Extensions** (or **Extensions**).
