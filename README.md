# Cryptbrew Homebrew tap

![Cryptbrew](assets/cryptbrew-orb-256.jpg)


Install [CryptBrew Lock](https://www.cryptbrew.com/lock/) with Homebrew:

```bash
brew tap cryptbrew/tap
brew trust cryptbrew/tap   # Homebrew 6+ third-party taps
brew install --cask cryptbrew-lock
```

The cask downloads the notarized ZIP from `www.cryptbrew.com` (not from this repo).

## Updating a release

1. Publish the new ZIP under `https://www.cryptbrew.com/lock/downloads/` (versioned name + `CryptbrewLock.zip`).
2. Update `version` and `sha256` in `Casks/cryptbrew-lock.rb`.
3. Commit and push this tap.

```bash
shasum -a 256 CryptbrewLock-1.0-bN.zip
```

## Uninstall

```bash
brew uninstall --cask cryptbrew-lock
```
