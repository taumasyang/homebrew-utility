cask "yaagl" do
  version "0.4.1"
  sha256 "4fe4cec6762f8c1c7b2774e88994f6aa5d1852fff6c9d8c148602ba2580417d9"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on :macos
  end

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.app.tar.gz"
  name "Yaagl"
  desc "Yet another anime game launcher for Genshin Impact"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher/"

  auto_updates true

  app "Yaagl.app"

  zap trash: [
    "~/Library/Application Support/Yaagl",
    "~/Library/Caches/com.3shain.yaagl",
    "~/Library/WebKit/com.3shain.yaagl",
  ]

  caveats do
    requires_rosetta
  end
end
