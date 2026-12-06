cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+6"
  sha256 arm:   "0ab0944ffb6f69a538324a86c7e686250525455c9eafc74a78b4649dea7c058c",
         intel: "56de91142ca6b199fbb1bd356c2feeeeb1e1ae78c795d0f6054d048d8fff3b20"

  url "https://github.com/CKopoer/BiliSail/releases/download/v#{version}/BiliSail-#{version}-macos-#{arch}.dmg"
  name "BiliSail"
  desc "Watch Bilibili videos and live streams"
  homepage "https://github.com/CKopoer/BiliSail/"

  livecheck do
    url "https://github.com/CKopoer/BiliSail/releases/latest"
    regex(/^v?(\d+(?:\.\d+)+(?:\+\d+)?)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "BiliSail.app"
end
