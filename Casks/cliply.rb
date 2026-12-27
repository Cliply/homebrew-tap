cask "cliply" do
  arch arm: "arm64"

  version "0.5.0"
  sha256 "1aa6cdad47d7e29408d83819c8dc31a940d24992e246a85f61c1613d305c5117"

  url "https://github.com/Cliply/Cliply/releases/download/v#{version}/Cliply-#{version}-#{arch}.dmg",
      verified: "github.com/Cliply/Cliply/"
  name "Cliply"
  desc "Free, open-source desktop video downloader, converter, and compressor"
  homepage "https://cliply.space/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Cliply.app"

  zap trash: [
    "~/.config/app-data-7c4f",
    "~/Library/Application Support/cliply-desktop",
    "~/Library/Application Support/Cliply",
    "~/Library/Caches/com.cliply.desktop",
    "~/Library/Caches/com.cliply.desktop.ShipIt",
    "~/Library/Preferences/com.cliply.desktop.plist",
    "~/Library/Saved Application State/com.cliply.desktop.savedState",
  ]

end
