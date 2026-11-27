# Homebrew cask for Darksphere. scripts/release.sh fills in the version,
# checksum and repository and writes the result to build/release/darksphere.rb,
# which goes in a tap repository's Casks/ folder.
cask "darksphere" do
  version "0.9.1"
  sha256 "a7d4656baf3a549d4cbd00e9a60e61100be6332f051487ef226dbae2a106e214"

  url "https://github.com/gitpcl/darksphere-releases/releases/download/v#{version}/Darksphere-#{version}.zip"
  name "Darksphere"
  desc "Custom-zone window tiling with a Liquid Glass overlay"
  homepage "https://darksphere.app"

  depends_on macos: :tahoe

  app "Darksphere.app"
  binary "#{appdir}/Darksphere.app/Contents/SharedSupport/darksphere"

  zap trash: "~/Library/Preferences/com.pedrolopes.darksphere.plist"
end
