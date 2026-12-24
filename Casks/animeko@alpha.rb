cask "animeko@alpha" do
  version "6.5.0-beta01"
  sha256 "ce13119d074a1ecfb395afcf9a8a6f696518ce637b7170135156f4ec3bc99627"

  url "https://d2.myani.org/v#{version}/ani-#{version}-macos-aarch64.dmg"
  name "Animeko"
  desc "一站式在线弹幕追番平台"
  homepage "https://animeko.org/"

  livecheck do
    url "https://danmaku-cn.myani.org/v1/updates/latest?releaseClass=alpha"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  conflicts_with cask: "animeko"
  depends_on arch: :arm64
  depends_on :macos

  app "Ani.app"

  zap trash: [
    "~/Library/Application Support/me.Him188.Ani",
    "~/Library/Caches/me.Him188.Ani",
    "~/Library/Preferences/me.him188.ani.app.desktop.plist",
  ]
end
