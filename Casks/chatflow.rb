cask "chatflow" do
  version "1.0.1,4"
  sha256 "f85b4792aa7f02ae1351dfdb13570c48672ee65d9ecc1fb36c26a2f7c4c05e94"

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
