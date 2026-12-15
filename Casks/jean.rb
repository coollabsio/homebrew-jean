cask "jean" do
  version "1.1.2"
  sha256 "89a025b0e0542904d088bd35f4a6ad5abf69ce60ad2131f1463a77eb1e45d6d4"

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
