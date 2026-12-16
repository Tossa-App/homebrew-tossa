cask "tossa" do
  version "1.0.0"
  sha256 "ce100327f142ad4f3baefab20b3e967602fe60fd733952a67a86c95075d09d88"

  url "https://github.com/Tossa-App/homebrew-tossa/releases/download/v#{version}/Tossa-#{version}.dmg",
      verified: "github.com/Tossa-App/homebrew-tossa/"
  name "Tossa"
  desc "Send files between your devices over Wi-Fi"
  homepage "https://gettossa.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Tossa.app"

  zap trash: [
    "~/Library/Application Support/Tossa",
    "~/Library/LaunchAgents/app.gettossa.desktop.plist",
  ]
end
