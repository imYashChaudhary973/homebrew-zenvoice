cask "zenvoice" do
  version "1.6.6"
  sha256 "cf59bcbb3be9d52f57f6c4e800be955c78bc131f85f3a06c6051a3fa35898d82"

  url "https://getzenvoice.com/download/ZenVoice-1.6.6-44.dmg"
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
