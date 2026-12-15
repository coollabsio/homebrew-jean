cask "jean" do
  version "1.1.3"
  sha256 "f969ef0d9fe465c3e356ba7227edbc78f80c2467cda62f2ff68eaccfcfea853a"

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
