cask "yaagl-pp" do
  version "0.4.1"
  sha256 "3085803430f5aa9a47cd6c493da3685392b5599c994fde59eb08266b5d805cbf"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on :macos
  end

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.PP.app.tar.gz"
  name "Yaagl PP"
  desc "Yet another anime game launcher for Petit Planet"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher/"

  livecheck do
    skip
  end

  auto_updates true

  app "Yaagl PP.app"

  zap trash: [
    "~/Library/Application Support/Yaagl PP",
    "~/Library/Caches/com.3shain.yaagl.hyg.cn",
    "~/Library/WebKit/com.3shain.yaagl.hyg.cn",
  ]

  caveats do
    requires_rosetta
  end
end
