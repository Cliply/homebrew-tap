# Homebrew Tap for Cliply

Install [Cliply](https://cliply.space) on macOS (Apple Silicon) via Homebrew:

```bash
brew tap cliply/tap
brew install --cask cliply/tap/cliply
```

> If Homebrew 5+ prompts about trusting a third-party tap, run `brew trust cliply/tap` once before installing.

To upgrade later:

```bash
brew upgrade --cask cliply/tap/cliply
```

> Note: Cliply is currently unsigned. If macOS Gatekeeper blocks the first launch, run:
> ```bash
> xattr -rd com.apple.quarantine /Applications/Cliply.app
> ```
