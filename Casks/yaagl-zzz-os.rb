cask "yaagl-zzz-os" do
  version "0.3.21"
  sha256 "0020f284e18d0b5dc9cba9f11e1debb34442b65a42e435b371f08db280081085"

  on_arm do
    depends_on macos: :sequoia
  end
  on_intel do
    depends_on :macos
  end

  url "https://github.com/yaagl/yet-another-anime-game-launcher/releases/download/#{version}/Yaagl.ZZZ.OS.app.tar.gz"
  name "Yaagl ZZZ OS"
  desc "Yet another anime game launcher for Zenless Zone Zero (overseas)"
  homepage "https://github.com/yaagl/yet-another-anime-game-launcher/"

  livecheck do
    skip
  end

  auto_updates true

  app "Yaagl ZZZ OS.app"

  zap trash: [
    "~/Library/Application Support/Yaagl ZZZ OS",
    "~/Library/Caches/com.3shain.yaagl.nap.os",
    "~/Library/WebKit/com.3shain.yaagl.nap.os",
  ]

  caveats do
    requires_rosetta
  end
end
