cask "chatflow" do
  version "1.0.2,5"
  sha256 "0006039421fa73d43b7fd3a7c39456e6bf3da39893913134b5065431693659fa"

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
