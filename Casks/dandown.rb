cask "dandown" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.0"
  sha256 arm:   "7fa8112b0b82e887d92a7b752ad36bc6cc860b7d18d35b8c5b77c6395955160f",
         intel: "21190fe8e334c5f39c39434c7b624e4db2741239a473ca19bde2b6db66181f4f"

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
