cask "dandown" do
  arch arm: "aarch64", intel: "x64"

  version "0.3.0"
  sha256 arm:   "1c8f5c741d215e958747ffd9a7870ea3ea0974f2ab83481b8a013552b75d60f1",
         intel: "c416cf2532453fa660580fa43abb61cf06faa57cdf0a9f77f24db198a6568632"

  url "https://github.com/DanialZaree/danDown/releases/download/v#{version}/danDown.Beta._#{version}_#{arch}.dmg",
      verified: "github.com/DanialZaree/danDown/"
  name "danDown"
  desc "Fast, crash-resistant cross-platform download manager built with Rust and Tauri"
  homepage "https://dandown.tech"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "danDown (Beta).app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/danDown (Beta).app"],
                   sudo: false
    system_command "/usr/bin/codesign",
                   args: ["--force", "--deep", "--sign", "-", "#{appdir}/danDown (Beta).app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/com.dandown.app",
    "~/Library/Caches/com.dandown.app",
    "~/Library/Preferences/com.dandown.app.plist",
    "~/Library/Saved Application State/com.dandown.app.savedState",
  ]
end
