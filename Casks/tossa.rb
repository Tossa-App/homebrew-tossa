cask "tossa" do
  version "1.1.0"
  sha256 "fa4c64a0ad2d283419681e8e2f7c3a9526667d82ef116ede806ed899016d370f"

  url "https://github.com/Tossa-App/homebrew-tossa/releases/download/v#{version}/Tossa-#{version}.dmg"
  name "Tossa"
  desc "Send files between your devices over Wi-Fi"
  homepage "https://gettossa.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tossa.app"

  uninstall quit: "app.gettossa.mac"

  zap trash: [
    "~/Library/Application Support/Tossa Mac",
    "~/Library/Application Support/Tossa",
    "~/Library/LaunchAgents/app.gettossa.desktop.plist",
    "~/Library/Preferences/app.gettossa.mac.plist",
  ]
end
