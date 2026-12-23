cask "zenvoice" do
  version "2.0.0"
  sha256 "a8042445cbbad293e9373fa006245427ec8d14ac3e5b0c12f8d1e0b594caa069"

  url "https://getzenvoice.com/download/ZenVoice-2.0.0-45.dmg"
  name "ZenVoice"
  desc "Offline dictation with local speech models"
  homepage "https://getzenvoice.com"

  auto_updates true

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "ZenVoice.app"

  zap trash: [
    "~/Library/Application Support/ZenVoice",
    "~/Library/Caches/ZenVoice",
    "~/Library/Preferences/com.zenvoice.app.plist",
  ]
end
