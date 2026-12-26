cask "chatflow" do
  version "1.0.4,7"
  sha256 "f4f46b1d1171885b7103f9d5b543b00efb1722149f03c9677c9d7ce22db8bea8"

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
