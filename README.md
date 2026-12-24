# homebrew-forgecue

Official Homebrew tap for **[ForgeCue](https://github.com/KaranocaVe/forgecue)** — a cross-platform Git forge notification client powered by Rust, with a pure SwiftUI native macOS interface (macOS 15+, Liquid Glass on macOS 26+).

## Installation

```bash
brew tap karanocave/forgecue
# On Homebrew 7+, trust the third-party tap before installing:
brew trust karanocave/forgecue

# Native macOS App (Universal arm64 + x86_64, macOS 15+)
brew install --cask forgecue

# Standalone CLI + shell completions (macOS arm64/x86_64 & Linux x86_64)
brew install forgecue-cli
```

Or install directly without tapping first:

```bash
brew install --cask karanocave/forgecue/forgecue
brew install karanocave/forgecue/forgecue-cli
```

### Gatekeeper Note (macOS App)

`ForgeCue.app` is currently ad-hoc signed (`codesign --sign -`). If macOS Gatekeeper warns on first launch, run:

```bash
xattr -dr com.apple.quarantine /Applications/ForgeCue.app
```

(Or right-click `ForgeCue.app` in `/Applications` → **Open**.)

## Upgrade & Uninstall

```bash
# Upgrade
brew upgrade --cask forgecue
brew upgrade forgecue-cli

# Uninstall
brew uninstall --cask forgecue
brew uninstall forgecue-cli
```

To also remove local configuration and caches for the macOS app:

```bash
brew uninstall --cask --zap forgecue
```

## Repository Layout

- `Casks/forgecue.rb` — Native macOS application (`ForgeCue.app`)
- `Formula/forgecue-cli.rb` — Standalone `forgecue` CLI with bash/zsh/fish completions
- `scripts/update-forgecue.sh` — Syncs both Cask and Formula directly from upstream `SHA256SUMS.txt`
- `.github/workflows/update-forgecue.yml` — Automated daily & manual release sync, `brew style`, `brew audit`, and formula tests

## License

MIT — see [LICENSE](LICENSE).
