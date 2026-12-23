cask "seddoo-share" do
  version "1.1.19"
  sha256 "222fb48a216c0fba97ff54c1136865043817c25b08ffa591607f269c77cb5cba"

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
