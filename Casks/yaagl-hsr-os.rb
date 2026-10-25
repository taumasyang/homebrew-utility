cask "yaagl-hsr-os" do
  version "0.4.0"
  sha256 "ce71055e881db9ccbbbab7b9804f754b7187a779bc5ab3556480c56cf00f30d4"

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
