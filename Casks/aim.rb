cask "aim" do
  version "0.1.0-canary.17"
  sha256 "31bc0065cfdab4319d39a56e6ce99c2484406d8d7608ae26d945c2160f21ab09"

  url "https://github.com/nd7-dev/aim/releases/download/v#{version}/Aim-#{version}-arm64.dmg"
  name "Aim"
  desc "Native Metal terminal workspace for running AI coding agents"
  homepage "https://nd7.dev/aim"

  livecheck do
    url "https://nd7.dev/aim/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Aim.app"
  binary "#{appdir}/Aim.app/Contents/Resources/bin/aim"
  binary "#{appdir}/Aim.app/Contents/MacOS/nd7"

  zap trash: [
    "~/.config/aim",
    "~/.nd7",
    "~/Library/Application Support/dev.nd7.aim",
    "~/Library/Caches/dev.nd7.aim",
    "~/Library/Preferences/dev.nd7.aim.plist",
    "~/Library/Saved Application State/dev.nd7.aim.savedState",
  ]
end
