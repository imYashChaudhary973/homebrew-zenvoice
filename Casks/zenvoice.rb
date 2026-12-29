cask "zenvoice" do
  version "2.0.2,47"
  sha256 "91560135f34513bb8da4ac647151129888e42297cb9a61f17c1d741bfbb0e37b"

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
