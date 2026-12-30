cask "chatflow" do
  version "1.0.5,8"
  sha256 "4268b87688211c09be17d8e8c85e935c40864c49b9c6d8f53b44e5ba99491817"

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
