# Homebrew Tap for Cliply

Install [Cliply](https://cliply.space) on macOS (Apple Silicon) via Homebrew:

```bash
brew install --cask cliply/tap/cliply
```

To upgrade later:

```bash
brew upgrade --cask cliply/tap/cliply
```

> Note: Cliply is currently unsigned. If macOS Gatekeeper blocks the first launch, run:
> ```bash
> xattr -rd com.apple.quarantine /Applications/Cliply.app
> ```
