cask "switchfin" do
  arch arm: "Silicon", intel: "Intel"

  version "1.0.0"
  sha256 arm:   "e0b560aab17092cb0ba7115ef826fe8f6d602d68b880f250fbd78e440b3e530f",
         intel: "e9e1dc1364fd80867d17fb2af4398985ba27320325fd750a93aba7e1a8878b60"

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
