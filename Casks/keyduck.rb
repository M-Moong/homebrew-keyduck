cask "keyduck" do
  version "1.4.0"
  sha256 "6209de02e35c6b4d27724fd1385a4ce017c9824a1655e8252aaf61a0caf065a6"

  url "https://github.com/M-Moong/keyduck/releases/download/v#{version}/Keyduck_macOS.dmg"
  name "Keyduck"
  desc "Keycap duck that counts your key presses and clicks"
  homepage "https://github.com/M-Moong/keyduck"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :high_sierra

  app "Keyduck.app"

  zap trash: [
    "~/Library/Application Support/com.desktrace.app",
    "~/Library/Caches/com.desktrace.app",
    "~/Library/Preferences/com.desktrace.app.plist",
    "~/Library/WebKit/com.desktrace.app",
  ]
end
