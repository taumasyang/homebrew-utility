cask "animeko" do
  arch arm: "aarch64", intel: "x86_64"
  extension = on_arch_conditional arm: "dmg", intel: "zip"

  on_arm do
    version "6.5.2"
    sha256 "d3898b1477df0739a62731481402e51bc66d54db5f444815eee3f08aa581a9ee"
    livecheck do
      url "https://danmaku-cn.myani.org/v1/updates/latest?releaseClass=stable"
      strategy :json do |json|
        json["version"]
      end
    end
  end
  on_intel do
    version "6.4.1"
    sha256 "67f56ab442aec2a71bad5dfa0f9a8616caeafceb2312ae439621e06abe32227d"
    livecheck do
      skip
    end
  end

  url "https://d2.myani.org/v#{version}/ani-#{version}-macos-#{arch}.#{extension}"
  name "Animeko"
  desc "一站式在线弹幕追番平台"
  homepage "https://animeko.org/"

  auto_updates true
  conflicts_with cask: "animeko@alpha"
  depends_on :macos

  app "Ani.app"

  zap trash: [
    "~/Library/Application Support/me.Him188.Ani",
    "~/Library/Caches/me.Him188.Ani",
    "~/Library/Preferences/me.him188.ani.app.desktop.plist",
  ]
end
