# homebrew-melodica

Official Homebrew tap for [Melodica](https://github.com/Yi0027/Melodica) — a lightweight audio player for macOS with lyrics and ReplayGain.

## Install

```bash
brew tap yi0027/melodica
brew install --cask yi0027/melodica/melodica
```

## Upgrade

```bash
brew upgrade --cask yi0027/melodica/melodica
```

## Uninstall

```bash
brew uninstall --cask melodica
brew untap yi0027/melodica
```

## Automatic Updates

A GitHub Actions workflow (`.github/workflows/update-cask.yml`) checks [Yi0027/Melodica releases](https://github.com/Yi0027/Melodica/releases) every 5 hours and automatically updates `Casks/melodica.rb` when a new version is published.

### Manual Update Trigger

```bash
gh workflow run update-cask.yml --repo Yi0027/homebrew-melodica
```

To force re-hashing even if the version already matches:

```bash
gh workflow run update-cask.yml --repo Yi0027/homebrew-melodica -f force=true
```
