cask "yotei" do
  version "0.1.1"
  sha256 "6f14787695e663a10de346a3cbff710aa39b269fc82a0d78d63cbe241ca0e86c"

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
