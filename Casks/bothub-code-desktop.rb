cask "bothub-code-desktop" do
  version "1.0.3"
  sha256 "a2eb9a29da7a0d5db1860a218c77adaf8ff9eabb459dafa6fa1c85cbc28be54e"

  url "https://github.com/bothubcode/Code/releases/download/v#{version}/bothub-code-desktop-mac-arm64.dmg"
  name "BotHub Code"
  desc "Desktop app for the AI coding agent on BotHub models"
  homepage "https://bothub.chat/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "BotHub Code.app"

  zap trash: [
    "~/Library/Application Support/chat.bothub.code",
    "~/Library/Caches/bothub-code-updater",
    "~/Library/Caches/chat.bothub.code",
    "~/Library/Caches/chat.bothub.code.ShipIt",
    "~/Library/HTTPStorages/chat.bothub.code",
    "~/Library/Logs/BotHub Code",
    "~/Library/Preferences/ByHost/chat.bothub.code.ShipIt.*.plist",
    "~/Library/Preferences/chat.bothub.code.plist",
    "~/Library/Saved Application State/chat.bothub.code.savedState",
  ]
end
