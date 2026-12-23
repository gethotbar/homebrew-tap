cask "hotbar" do
  version "1.0.5"
  sha256 "f9df37ddd5e806fce566364c4fe52df28f8b4d39752f7ad988815a9274c73030"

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
