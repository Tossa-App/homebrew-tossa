# Tossa for Homebrew

[Tossa](https://gettossa.app/) sends files between your devices over Wi-Fi.
This repository is the Homebrew tap for the Mac app.

## Install

```
brew install --cask tossa-app/tossa/tossa
```

Or step by step:

```
brew tap tossa-app/tossa
brew trust --cask tossa-app/tossa/tossa
brew install --cask tossa
```

## Update and remove

```
brew upgrade --cask tossa
brew uninstall --cask tossa
```

## Requirements

A Mac with Apple silicon. The app is signed with a Developer ID and notarized by Apple.

You can also download the disk image from the
[latest release](https://github.com/Tossa-App/homebrew-tossa/releases/latest) and drag Tossa into Applications.
