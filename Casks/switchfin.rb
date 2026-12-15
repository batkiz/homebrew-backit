cask "switchfin" do
  arch arm: "Silicon", intel: "Intel"

  version "1.0.1"
  sha256 arm:   "3c90e8d4b3cfa938ab43309f34f4550054b4ebfcd21dd25db678ea504b12657d",
         intel: "962d3634b15a7271b2cf82b03a849ef5bad1c3c7289e05272df1250cdc0b765b"

  url "https://github.com/dragonflylee/switchfin/releases/download/#{version}/Switchfin-macOS-#{arch}.dmg"
  name "Switchfin"
  desc "Native Jellyfin client"
  homepage "https://github.com/dragonflylee/switchfin/"

  livecheck do
    url "https://github.com/dragonflylee/switchfin/releases/latest"
    strategy :github_latest
  end

  depends_on :macos

  app "Switchfin.app"
end
