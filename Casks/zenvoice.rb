cask "zenvoice" do
  version "2.0.2"
  sha256 "91560135f34513bb8da4ac647151129888e42297cb9a61f17c1d741bfbb0e37b"

  url "https://getzenvoice.com/download/ZenVoice-2.0.2-47.dmg"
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
