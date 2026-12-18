cask "leanbattery" do
  version "0.3.0"
  sha256 "4046d773c11eddef2aa46acd6e849eb8c2b4150bc1f17dd106d2d4f4d24dad9f"

  url "https://github.com/mattivilola/lean-battery/releases/download/v#{version}/LeanBattery.dmg"
  name "LeanBattery"
  desc "Ultra-lean macOS menu bar battery guard for runaway CPU and stale helpers"
  homepage "https://github.com/mattivilola/lean-battery"

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "LeanBattery.app"
  binary "#{appdir}/LeanBattery.app/Contents/MacOS/LeanBattery", target: "leanbattery"

  zap trash: [
    "~/Library/Preferences/com.mattivilola.leanbattery.plist",
    "~/Library/Caches/com.mattivilola.leanbattery",
    "~/.config/leanbattery",
  ]
end
