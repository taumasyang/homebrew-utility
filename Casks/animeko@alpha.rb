cask "animeko@alpha" do
  version "6.6.0-beta01"
  sha256 "e83f41a6f7f630f346559c0d2901dff79a98b703c10cad314d201455964a0629"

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
  depends_on macos: :ventura

  app "Ani.app"

  zap trash: [
    "~/Library/Application Support/me.Him188.Ani",
    "~/Library/Caches/me.Him188.Ani",
    "~/Library/Preferences/me.him188.ani.app.desktop.plist",
  ]
end
