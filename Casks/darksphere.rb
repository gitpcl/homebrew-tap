# Homebrew cask for Darksphere. scripts/release.sh fills in the version,
# checksum and repository and writes the result to build/release/darksphere.rb,
# which goes in a tap repository's Casks/ folder.
cask "darksphere" do
  version "0.9.0"
  sha256 "a1de9eae36124724e7542d995b6f6811f5e4839f1f6523b3ef64a2b5fdf76ee5"

  url "https://github.com/gitpcl/darksphere-releases/releases/download/v#{version}/Darksphere-#{version}.zip"
  name "Darksphere"
  desc "Custom-zone window tiling with a Liquid Glass overlay"
  homepage "https://darksphere.app"

  depends_on macos: :tahoe

  app "Darksphere.app"
  binary "#{appdir}/Darksphere.app/Contents/SharedSupport/darksphere"

  zap trash: "~/Library/Preferences/com.pedrolopes.darksphere.plist"
end
