# Homebrew cask for Darksphere. scripts/release.sh fills in the version,
# checksum and repository and writes the result to build/release/darksphere.rb,
# which goes in a tap repository's Casks/ folder.
cask "darksphere" do
  version "0.9.2"
  sha256 "234705de4a975d9bf31eb53c4c9164f1156fcdff85b0e3cb35f19768283efc2f"

  url "https://github.com/gitpcl/darksphere-releases/releases/download/v#{version}/Darksphere-#{version}.zip"
  name "Darksphere"
  desc "Custom-zone window tiling with a Liquid Glass overlay"
  homepage "https://darksphere.app"

  depends_on macos: :tahoe

  app "Darksphere.app"
  binary "#{appdir}/Darksphere.app/Contents/SharedSupport/darksphere"

  zap trash: "~/Library/Preferences/com.pedrolopes.darksphere.plist"
end
