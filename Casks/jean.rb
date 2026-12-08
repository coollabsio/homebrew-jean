cask "jean" do
  version "1.1.0"
  sha256 "3669f5fb14606a13ca8700d046a41111d75a7bb6c8f7901e94840723a39cf9d4"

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
