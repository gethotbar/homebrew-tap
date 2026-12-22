cask "hotbar" do
  version "1.0.3"
  sha256 "ff01c7ed330ea0319d07c28a8cc2c7b685d572f1bb6fec01ec9becab873a9118"

  url "https://updates.gethotbar.app/Hotbar-#{version}.dmg"
  name "Hotbar"
  desc "Dock shelf of app icons that flips between pages as you scroll"
  homepage "https://gethotbar.app/"

  livecheck do
    url "https://updates.gethotbar.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Hotbar.app"

  uninstall quit: "app.hotbar.Hotbar"

  zap trash: [
    "~/Library/Application Support/Hotbar",
    "~/Library/Caches/app.hotbar.Hotbar",
    "~/Library/HTTPStorages/app.hotbar.Hotbar",
    "~/Library/Preferences/app.hotbar.Hotbar.plist",
    "~/Library/Saved Application State/app.hotbar.Hotbar.savedState",
  ]
end
