cask "yaagl" do
  version "0.3.21"
  sha256 "1466f47525c108bd8021c0f0cef309e92a09b4adadb5584ffe10066d9e548944"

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
