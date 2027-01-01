cask "zenvoice" do
  version "3.0.1,49"
  sha256 "2a8a834405753f86bc637309686c32c01596af7d9e80db15b34fa7bef3345f80"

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
