cask "aim" do
  version "0.1.0-canary.15"
  sha256 "5b237021cdc3c45cc473f2a5be60b51756cc5a20691e054a912b0990f80275ba"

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
