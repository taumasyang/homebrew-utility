cask "yaagl-hsr" do
  version "0.3.21"
  sha256 "9c27e181a1720bd4876a10d67a48ff73edf7bc21be168eb9f1843b5f4ce1c5b9"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on :macos
  end

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.HSR.app.tar.gz"
  name "Yaagl HSR"
  desc "Yet another anime game launcher for Honkai: Star Rail"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher/"

  livecheck do
    skip
  end

  auto_updates true

  app "Yaagl HSR.app"

  zap trash: [
    "~/Library/Application Support/Yaagl HSR",
    "~/Library/Caches/com.3shain.yaagl.hkrpg.cn",
    "~/Library/WebKit/com.3shain.yaagl.hkrpg.cn",
  ]

  caveats do
    requires_rosetta
  end
end
