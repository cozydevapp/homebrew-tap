cask "cozydev" do
  version "1.0.0"
  sha256 "671801510a7808b18bd9eca2a7ca1b942df5674fc45095957d354ff371152c32"

  url "https://github.com/cozydevapp/cozydev/releases/download/v#{version}/cozydev.dmg"
  name "cozydev"
  desc "Terminal for AI coding agents with an animated scene behind the text"
  homepage "https://cozydev.io/"

  livecheck do
    url "https://updates.cozydev.io/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "cozydev.app"

  uninstall quit: "io.cozydev.cozydev"

  zap trash: [
    "~/.local/state/cozydev",
    "~/Library/Application Support/cozydev",
    "~/Library/Caches/io.cozydev.cozydev",
    "~/Library/HTTPStorages/io.cozydev.cozydev",
    "~/Library/Preferences/io.cozydev.cozydev.plist",
    "~/Library/Saved Application State/io.cozydev.cozydev.savedState",
  ]
end
