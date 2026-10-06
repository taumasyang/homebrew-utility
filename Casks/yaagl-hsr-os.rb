cask "yaagl-hsr-os" do
  version "0.3.21"
  sha256 "c472a2c4c53648b1af20ff5f0d4b8366a9e9e7393dd8b1a362f5c9e9a160629c"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on :macos
  end

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.HSR.OS.app.tar.gz"
  name "Yaagl HSR OS"
  desc "Yet another anime game launcher for Honkai: Star Rail (overseas)"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher/"

  livecheck do
    skip
  end

  auto_updates true

  app "Yaagl HSR OS.app"

  zap trash: [
    "~/Library/Application Support/Yaagl HSR OS",
    "~/Library/Caches/com.3shain.yaagl.hkrpg.os",
    "~/Library/WebKit/com.3shain.yaagl.hkrpg.os",
  ]

  caveats do
    requires_rosetta
  end
end
