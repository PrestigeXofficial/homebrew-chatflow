cask "chatflow" do
  version "1.0.3,6"
  sha256 "1cf422f18d97b03b5b7908ae1e38a943d7affecf90281385df3703e4551a0f95"

  url "https://dl.chatflow.fast/updates/macos/chatFlow-#{version.csv.first}-#{version.csv.second}.dmg"
  name "chatFlow"
  desc "Write faster by voice or keyboard: dictation, typing suggestions, snippets"
  homepage "https://chatflow.fast/"

  livecheck do
    url "https://prestigexofficial.github.io/chatflow-updates/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "chatFlow.app"

  zap trash: [
    "~/Library/Caches/words.not.keys",
    "~/Library/HTTPStorages/words.not.keys",
    "~/Library/Preferences/words.not.keys.plist",
    "~/Library/Saved Application State/words.not.keys.savedState",
  ]
end
