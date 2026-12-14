cask "mxiris-lyricsx" do
  on_big_sur :or_older do
    version "1.8.9,10809999"
    sha256 "dabc2a1b1c9216c186d6b58c8594e18b971e94f3c6f82eb09083750cde5755c8"

    livecheck do
      skip "Legacy version"
    end
  end
  on_ventura :or_older do
    version "1.9.2,10902999"
    sha256 "4235a2b5f6ccba839e15886af58b42c72b54c4992fa645a14e9eadae62d6508a"

    livecheck do
      skip "Legacy version"
    end
  end
  on_sonoma :or_newer do
    version "1.10.0,11000999"
    sha256 "7badb84846f646916283ab50a0620a0c4871a37d27a4e820dfa30f2b4e8eef9c"
    livecheck do
      url "https://mxiris-lyricsx-project.github.io/appcast.xml"
      strategy :sparkle do |items|
        items.find { |item| item.channel.nil? }&.then { |item| "#{item.short_version},#{item.version}" }
      end
    end
  end

  url "https://github.com/MxIris-LyricsX-Project/LyricsX/releases/download/v#{version.csv.first}/LyricsX_#{version.csv.first}+#{version.csv.second}.zip"
  name "LyricsX"
  desc "Lyrics for iTunes, Spotify, Vox and Audirvana Plus"
  homepage "https://github.com/MxIris-LyricsX-Project/LyricsX"

  auto_updates true
  conflicts_with cask: [
    "lyricsx",
    "mxiris-lyricsx@beta",
  ]
  depends_on :macos

  app "LyricsX.app"

  zap trash: [
    "~/Library/Application Support/CrashReporter/LyricsXHelper_*.plist",
    "~/Library/Caches/com.JH.LyricsX",
    "~/Library/HTTPStorages/com.JH.LyricsX*",
    "~/Library/Preferences/com.JH.LyricsX.plist",
    "~/Library/Preferences/com.JH.LyricsX.shared.plist",
    "~/Music/LyricsX",
  ]
end
