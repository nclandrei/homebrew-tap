cask "reaper" do
  version "20261211.190625"
  sha256 "f2a66b01bc8c9c69192ff66c7762edf4bd3f853f1fc817aa497d849a43526e6d"

  url "https://github.com/nclandrei/reaper/releases/download/v20261211.190625/Reaper.zip"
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
