cask "hotbar" do
  version "1.0.4"
  sha256 "acbfc451e01e6295e2a2e5e0cd16d2baa7820a9f2afd7dd39e5e3ab1fba4e7ff"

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
