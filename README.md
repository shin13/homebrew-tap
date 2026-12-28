# shin13/homebrew-tap

Personal Homebrew tap for macOS apps and CLI tools.

## Available Casks

### YTK ([shin13/yt-archive-kit](https://github.com/shin13/yt-archive-kit))

Self-contained native macOS 14+ (Apple Silicon) app for archiving YouTube videos, Shorts, playlists, and MP3 audio.

```bash
# Install (Homebrew may prompt `brew trust shin13/tap` on first use)
brew install --cask shin13/tap/ytk

# First launch (ad-hoc signed release)
xattr -dr com.apple.quarantine /Applications/YTK.app

# Upgrade
brew update && brew upgrade --cask ytk

# Uninstall (keep app data)
brew uninstall --cask ytk

# Uninstall and remove app data
brew uninstall --cask --zap ytk
```
