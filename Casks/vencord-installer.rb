cask "vencord-installer" do
  version "1.5.3"
  sha256 "8b9a0e1a102cce838b528368ec1627bdd8a028a6727787dfa1654d89ed9f27af"

  url "https://github.com/Vencord/Installer/releases/download/v#{version}/VencordInstaller.dmg"
  name "VencordInstaller"
  desc "Installer for Vencord, a Discord client mod"
  homepage "https://github.com/Vencord/Installer"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "VencordInstaller.app"

  zap trash: [
    "~/Library/Preferences/dev.vendicated.vencordinstaller.plist",
    "~/Library/Saved Application State/dev.vendicated.vencordinstaller.savedState",
  ]
end
