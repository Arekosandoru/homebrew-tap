# Areko Homebrew tap

```sh
brew tap arekosandoru/tap
brew trust --cask arekosandoru/tap/runtray
brew install --cask arekosandoru/tap/runtray
```

Homebrew only loads casks from taps you trust, hence the `brew trust` line.

| Cask | App |
|---|---|
| `runtray` | [Runtray](https://areko.app/runtray): terminal commands and runbooks in the Mac menu bar |

Runtray updates itself (Sparkle), so `brew upgrade` is not needed for it.
