cask "seddoo-share" do
  version "1.1.18"
  sha256 "8d1e39b7550ee1a86ca49dbd69198f4fcbb51ac0add51a11d81adc3390e90789"

  url "https://share.seddoo.net/updates/Seddoo-Share_#{version}_aarch64.dmg"
  name "Seddoo Share"
  desc "Share photos, videos and folders directly between family devices"
  homepage "https://seddoo.net/"

  livecheck do
    url "https://share.seddoo.net/updates/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Seddoo Share.app"

  zap trash: [
    "~/.seddoo-share",
    "~/Library/Caches/com.seddoo.share",
    "~/Library/Caches/seddoo-desktop",
    "~/Library/LaunchAgents/Seddoo Share.plist",
    "~/Library/Preferences/com.seddoo.share.plist",
    "~/Library/WebKit/com.seddoo.share",
    "~/Library/WebKit/seddoo-desktop",
  ]
end
