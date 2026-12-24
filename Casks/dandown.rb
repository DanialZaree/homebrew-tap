cask "dandown" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.1"
  sha256 arm:   "bf5b80d59241f1e3dbfceff40e38c77bd1508f12e7db59586d0e75c1353cca1f",
         intel: "cd481d54acedac047ffbbbcafa8d2f326c62b8a5a13ed6a2544f1399dec52e78"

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
