cask "seddoo-share" do
  version "1.1.13"
  sha256 "27ec16fc3a9662a4e6e3290299c06b2300396f760b70edce94aecbb6548734da"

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
