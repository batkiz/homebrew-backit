cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.22"
  sha256 arm:   "c0305521e0a826a5a8d30eba8c044529190bb01f9e017167ecad25c8cdd9d9fd",
         intel: "f4fc4110f51ceb0de8a9b15ac57a399118d0a534ff9cddafb44105bb7f9dd220"

  url "https://github.com/earayu/Mingle/releases/download/v#{version}/mingle-#{version}-#{arch}.dmg"
  name "Mingle"
  desc "Connect local coding agents to chat apps"
  homepage "https://mingle.build/"

  livecheck do
    url "https://github.com/earayu/Mingle/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mingle.app"
end
