cask "dandown" do
  arch arm: "aarch64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "3b627cd702b1850e208b52c853be744e9774cb3699311509de7b0a739957cb23",
         intel: "562b8784c50c427a65fe56fe9f0cc0b06829a20b010570dd8820404bb6d675ca"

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
