cask "cliply" do
  arch arm: "arm64"

  version "0.4.1"
  sha256 "3f5a8bc2285d3ed3c00b1d3d6c07fd342d6787e6ec78dade8b805f25c0418e9a"

  url "https://github.com/Cliply/Cliply/releases/download/v#{version}/Cliply-#{version}-#{arch}.dmg",
      verified: "github.com/Cliply/Cliply/"
  name "Cliply"
  desc "Free, open-source desktop video downloader, converter, and compressor"
  homepage "https://cliply.space/"

  livecheck do
    url :url
    strategy :github_latest
  end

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

  caveats <<~EOS
    Cliply is not signed with an Apple Developer certificate yet.
    If macOS blocks the first launch with a Gatekeeper warning, clear the quarantine attribute once:
      xattr -rd com.apple.quarantine /Applications/Cliply.app
  EOS
end
