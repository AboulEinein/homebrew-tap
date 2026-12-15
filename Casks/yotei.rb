cask "yotei" do
  version "0.1.2"
  sha256 "e2507107b3851efc40c4f43b020b570cd830d6dca3a5eb1a55731716fd6f2ffa"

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

  caveats <<~EOS
    Yotei is ad-hoc signed (not Apple-notarized), so macOS Gatekeeper will warn on first launch.
    To open it once:
      1. Click Done, open System Settings -> Privacy & Security, scroll down, and click "Open Anyway"
      2. Or run: xattr -cr /Applications/Yotei.app
  EOS
end
