cask "leanbattery" do
  version "0.3.1"
  sha256 "d60d9f7c802475348a16b1a74ddd2036a33ad7a83ee631b91f357251d268b964"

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
