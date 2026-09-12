cask "cryptbrew-lock" do
  version "1.0,5"
  sha256 "b6190aa324c15a6e28155a8a2207ada45ad9cf2c31d5728d93025c645b0d626f"

  url "https://www.cryptbrew.com/lock/api/download/CryptbrewLock-#{version.csv.first}-b#{version.csv.second}.zip?src=homebrew"
  name "CryptBrew Lock"
  desc "Mac menu-bar lock screen with optional photo-on-failed-auth alerts"
  homepage "https://www.cryptbrew.com/lock/"

  livecheck do
    url "https://www.cryptbrew.com/lock/downloads/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: :big_sur
  depends_on arch: :arm64

  app "CryptbrewLock.app"

  zap trash: [
    "~/Library/Preferences/com.cryptbrew.lock.plist",
    "~/Library/Application Support/CryptbrewLock",
    "~/Library/Caches/com.cryptbrew.lock",
  ]

  caveats <<~EOS
    CryptBrew Lock is Apple silicon only (arm64).
    License (after trial): https://www.cryptbrew.com/lock/
  EOS
end
