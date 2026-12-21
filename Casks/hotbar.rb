cask "hotbar" do
  version "1.0.1"
  sha256 "24aed50a5458c59e03d5c866f053fbaf19df0f59fcb6b8b4beb1a76371051aa6"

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
