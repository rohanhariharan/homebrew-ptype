# homebrew-ptype

Homebrew tap for **[ptype](https://github.com/rohanhariharan/ptype)** — a local‑first AI cockpit.

```bash
brew tap rohanhariharan/ptype
brew install --cask ptype
```

The cask installs the app and clears macOS's quarantine flag for you, so it opens with **no "unidentified developer" or "damaged" dialog** — no notarization needed.

Needs Node.js 20+ (the app runs a local engine):

```bash
brew install node
```

Upgrade later with `brew upgrade --cask ptype`.
