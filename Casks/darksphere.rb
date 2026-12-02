# Homebrew cask for Darksphere. scripts/release.sh fills in the version,
# checksum and repository and writes the result to build/release/darksphere.rb,
# which goes in a tap repository's Casks/ folder.
cask "darksphere" do
  version "0.9.3"
  sha256 "e4b9473791be9bdd9dc55fa46cbc918c505a804c26cb7b79fd76255cdde6fc96"

  url "https://github.com/gitpcl/darksphere-releases/releases/download/v#{version}/Darksphere-#{version}.zip"
  name "Darksphere"
  desc "Custom-zone window tiling with a Liquid Glass overlay"
  homepage "https://darksphere.app"

  depends_on macos: :tahoe

  app "Darksphere.app"
  binary "#{appdir}/Darksphere.app/Contents/SharedSupport/darksphere"

  zap trash: "~/Library/Preferences/com.pedrolopes.darksphere.plist"
end
