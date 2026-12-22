# chatFlow for Homebrew

```
brew tap prestigexofficial/chatflow
brew trust prestigexofficial/chatflow
brew install --cask chatflow
```

`brew trust` is Homebrew's confirmation for sources outside its own list. Homebrew versions before 6.0 do not have it; skip that line there.

Requires a Mac with Apple silicon and macOS 15 or later. chatFlow updates itself after the installation.

- Website: https://chatflow.fast
- What's new: https://chatflow.fast/en/changelog/

`brew uninstall --cask --zap chatflow` also removes settings and caches. Your recordings and voices in `~/Library/Application Support/chatFlow` stay.
