cask "cryptbrew-lock" do
  version "1.0,25"
  sha256 "ad741a39ba488d95a6935921ac9373ba1392fe4c8f38987b75850b664b0aaa17"

  url "https://www.cryptbrew.com/lock/downloads/CryptbrewLock-#{version.csv.first}-b#{version.csv.second}.zip"
  name "CryptBrew Lock"
  desc "Menu-bar lock screen with optional photo-on-failed-auth alerts"
  homepage "https://www.cryptbrew.com/lock/"

  livecheck do
    url "https://www.cryptbrew.com/lock/downloads/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "CryptBrew Lock.app"

  zap trash: [
    "~/Library/Application Support/CryptbrewLock",
    "~/Library/Caches/com.cryptbrew.lock",
    "~/Library/Preferences/com.cryptbrew.lock.plist",
  ]

  caveats <<~EOS
    CryptBrew Lock is Apple silicon only (arm64).
    License (after trial): https://www.cryptbrew.com/lock/
  EOS
end
