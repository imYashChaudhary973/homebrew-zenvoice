cask "zenvoice" do
  version "2.0.1"
  sha256 "22e3246e3b6741f85b7a7891f8eac4191bbfd27e3e31761a7007a5d6a595b3dc"

  url "https://getzenvoice.com/download/ZenVoice-2.0.1-46.dmg"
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
