cask "jean" do
  version "1.1.5"
  sha256 "17971a141122201de4f687a2363939e7a480ce15d0471ca9f49ae0127a86cbe3"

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
