cask "reaper" do
  version "20261211.071907"
  sha256 "8397d6d476192510a37571cc75e6d55a83ca878f9ffec9760fbe029f1f0b4e48"

  url "https://github.com/nclandrei/reaper/releases/download/v20261211.071907/Reaper.zip"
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
