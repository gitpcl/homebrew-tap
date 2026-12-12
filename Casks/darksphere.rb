# Homebrew cask for Darksphere. scripts/release.sh fills in the version,
# checksum and repository and writes the result to build/release/darksphere.rb,
# which goes in a tap repository's Casks/ folder.
cask "darksphere" do
  version "0.9.5"
  sha256 "6bfe3006c21e48ced9d56c779daea6079df19688e3d78db0093a94feb39c2e25"

  url "https://github.com/gitpcl/darksphere-releases/releases/download/v#{version}/Darksphere-#{version}.zip"
  name "Darksphere"
  desc "Custom-zone window tiling with a Liquid Glass overlay"
  homepage "https://darksphere.app"

  depends_on macos: :tahoe

  app "Darksphere.app"
  binary "#{appdir}/Darksphere.app/Contents/SharedSupport/darksphere"

  zap trash: "~/Library/Preferences/com.pedrolopes.darksphere.plist"
end
