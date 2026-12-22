# chatFlow for Homebrew

chatFlow is an app for Mac and Windows that lets you write faster, whether by voice or by typing. You dictate into any program, completely locally if you wish, and as you type, chatFlow suggests sentences you have already written yourself. It also comes with your own dictionary with text snippets, flashcards that you open by voice command, translation, voice memos in your own trained voice, and a screenshot editor that edits images by voice command. Homebrew installs the Mac version.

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
