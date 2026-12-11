cask "reaper" do
  version "20261211.194107"
  sha256 "5540dd845768bf577aff9e5ae9ad5846d0c3f2011af4bb2d94bc3b370f752f6d"

  url "https://github.com/nclandrei/reaper/releases/download/v20261211.194107/Reaper.zip"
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
