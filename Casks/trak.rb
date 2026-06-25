cask "trak" do
  version "1.1.16"
  sha256 "2559d61a940ed12955fe78bf666aafd48d94cac750ee3b5b51d2e08bfe1ed593"

  url "https://github.com/Saarthak1234/trak/releases/download/v#{version}/Trak-#{version}-arm64.dmg"
  name "Trak"
  desc "A beautiful Electron Desktop application to stream your Spotify playlists completely free"
  homepage "https://github.com/Saarthak1234/trak"

  depends_on formula: "mpv"
  depends_on formula: "yt-dlp"

  app "Trak.app"

  zap trash: [
    "~/Library/Application Support/Trak",
    "~/Library/Preferences/com.trak.desktop.plist",
    "~/Library/Saved Application State/com.trak.desktop.savedState"
  ]
end
