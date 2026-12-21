cask "dandown" do
  arch arm: "aarch64", intel: "x64"

  version "0.5.1"
  sha256 arm:   "12229934c2a45438d1b4b81459bfbdaaaf9376756d9a820e84e391461447341c",
         intel: "588f13c75e6ae16a65bb852f79be7317c28e3c2127331efa29cd6ae74c4d023a"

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
