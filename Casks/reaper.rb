cask "reaper" do
  version "20261211.184743"
  sha256 "6c3d1dc3713b315b149a353954c9e4e07b5ac9aef1c220512ea1f5c1ccffa3bd"

  url "https://github.com/nclandrei/reaper/releases/download/v20261211.184743/Reaper.zip"
  name "Reaper"
  desc "macOS menu bar process killer with one-click quit"
  homepage "https://github.com/nclandrei/reaper"

  depends_on macos: ">= :sonoma"
  conflicts_with cask: "homebrew/cask/reaper"

  app "Reaper.app"

  zap trash: [
    "~/Library/Preferences/com.nclandrei.reaper.plist",
  ]
end
