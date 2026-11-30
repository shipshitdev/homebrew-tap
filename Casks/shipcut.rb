cask "shipcut" do
  arch arm: "arm64", intel: "x64"

  version "0.0.1"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/shipshitdev/shipcut/releases/download/v#{version}/ShipCut-#{version}-#{arch}.dmg"
  name "ShipCut"
  desc "Desktop-first AI video repurposing pipeline"
  homepage "https://shipcut.shipshit.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ShipCut.app"

  postflight_steps do
    # Remove quarantine attribute for unsigned app
    run "/usr/bin/xattr",
        args: ["-cr", "{{appdir}}/ShipCut.app"],
        sudo: false
  end

  zap trash: [
    "~/Library/Application Support/ShipCut",
    "~/Library/Caches/dev.shipshit.shipcut",
    "~/Library/HTTPStorages/dev.shipshit.shipcut",
    "~/Library/Preferences/dev.shipshit.shipcut.plist",
    "~/Library/Saved Application State/dev.shipshit.shipcut.savedState",
  ]
end
