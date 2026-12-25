cask "yaagl-pp-os" do
  version "0.4.1"
  sha256 "c29a659e9f7d61560968f346f7ce60dc7b57f7d6d6550fe9737461bf9ecc2a69"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on :macos
  end

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.PP.OS.app.tar.gz"
  name "Yaagl PP OS"
  desc "Yet another anime game launcher for Petit Planet (overseas)"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher/"

  livecheck do
    skip
  end

  auto_updates true

  app "Yaagl PP OS.app"

  zap trash: [
    "~/Library/Application Support/Yaagl PP OS",
    "~/Library/Caches/com.3shain.yaagl.hyg.os",
    "~/Library/WebKit/com.3shain.yaagl.hyg.os",
  ]

  caveats do
    requires_rosetta
  end
end
