cask "trak" do
  version "1.1.16"
  sha256 "614576bf3d29d71533793f78ddc8db05e1dea0238e3029c605f1e46bf0759040"

  url "https://github.com/Saarthak1234/trak/releases/download/v#{version}/Trak-#{version}-arm64.dmg"
  name "Trak"
  desc "A beautiful Electron Desktop application to stream your Spotify playlists completely free"
  homepage "https://github.com/Saarthak1234/trak"

  depends_on formula: "mpv"
  depends_on formula: "yt-dlp"

  app "Trak.app", target: File.expand_path("~/Desktop/Trak.app")

  postflight do
    system_command "xattr",
                   args: ["-cr", File.expand_path("~/Desktop/Trak.app")],
                   sudo: false,
                   must_succeed: false
  end
  zap trash: [
    "~/Library/Application Support/Trak",
    "~/Library/Preferences/com.trak.desktop.plist",
    "~/Library/Saved Application State/com.trak.desktop.savedState"
  ]
end
