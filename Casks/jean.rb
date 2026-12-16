cask "jean" do
  version "1.1.4"
  sha256 "97bb21837ccdd1c30786a4e2bc80c00ac36e4984a9b77eecb9cb80957eeb2d4d"

  url "https://github.com/coollabsio/jean/releases/download/v#{version}/jean-#{version}.dmg"
  name "Jean"
  desc "AI Assistant desktop application"
  homepage "https://github.com/coollabsio/jean"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Jean.app"

  zap trash: [
    "~/Library/Application Support/com.jean.desktop",
    "~/Library/Caches/com.jean.desktop",
    "~/Library/Preferences/com.jean.desktop.plist",
    "~/Library/Saved Application State/com.jean.desktop.savedState",
  ]
end
