cask "zenvoice" do
  version "3.0.0,48"
  sha256 "3e3c9da8a2ba749ed1e1d0bda08b034dc0f1c7d483b157e64691aeccbe465f1d"

  url "https://getzenvoice.com/download/ZenVoice-#{version.csv.first}-#{version.csv.second}.dmg"
  name "ZenVoice"
  desc "Offline dictation with local speech models"
  homepage "https://getzenvoice.com/"

  livecheck do
    url "https://getzenvoice.com/updates/2026-11/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ZenVoice.app"

  zap trash: [
    "~/Library/Application Support/com.zenvoice.app",
    "~/Library/Application Support/ZenVoice",
    "~/Library/Caches/com.zenvoice.app",
    "~/Library/Caches/com.zenvoice.app.sparkle",
    "~/Library/Caches/zenvoice-cli",
    "~/Library/HTTPStorages/com.zenvoice.app",
    "~/Library/Preferences/com.zenvoice.app.plist",
  ]
end
