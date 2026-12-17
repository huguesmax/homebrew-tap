cask "seddoo-share" do
  version "1.1.15"
  sha256 "81e23814d103ed83759bea3dcb1953ac4941c11f3fe39fe4dd2f51672b054f9f"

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
