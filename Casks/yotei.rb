cask "yotei" do
  version "0.1.0"
  sha256 "45538a3afc3c39d79b6a4d61f476a5b787677d8b31a44ac663c21da1e45c4069"

  url "https://github.com/AboulEinein/yotei/releases/download/v#{version}/Yotei-#{version}-arm64.dmg"
  name "Yotei"
  desc "Lightweight native macOS menu bar calendar with Calendar Sets and privacy-first ticker"
  homepage "https://github.com/AboulEinein/yotei"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"
  depends_on arch: :arm64

  app "Yotei.app"

  zap trash: [
    "~/Library/Application Support/Yotei",
    "~/Library/Caches/com.adham.yotei",
    "~/Library/Preferences/com.adham.yotei.plist",
  ]
end
