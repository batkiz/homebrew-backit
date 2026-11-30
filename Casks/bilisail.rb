cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+0"
  sha256 arm:   "6259531e2a5bf10c1e8c987b92a11324a6a750c2f99eb5e3d1c75577ba5a8a08",
         intel: "153e0fdb3ce53fa67b07e8718d17b01565336005f28a0c8fc0c599af0dd9aa2b"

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
