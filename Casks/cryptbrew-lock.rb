cask "cryptbrew-lock" do
  version "1.0,26"
  sha256 "99d7b2283179061b5ce4cf54a17b10a141de564ccc2f43a4974902e75706aee8"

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
