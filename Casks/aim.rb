cask "aim" do
  version "0.1.0-canary.6"
  sha256 "3171f4d096eac2668545c82a0b814527e3f098b10591d9858b79b2dc56d243cd"

  url "https://github.com/nd7-dev/aim/releases/download/v#{version}/Aim-#{version}-arm64.dmg",
      verified: "github.com/nd7-dev/aim/"
  name "Aim"
  desc "Native Metal macOS workspace for running AI coding agents"
  homepage "https://nd7.dev/aim"

  livecheck do
    url "https://nd7.dev/aim/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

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
