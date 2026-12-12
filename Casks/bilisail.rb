cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.3+0"
  sha256 arm:   "27ad50470bf368b08e665b2bc049163e936e5f83bb485112685bd4626ae89c47",
         intel: "be5d6175e1b3630b9d00b2b4c85a5e7db3df73c54fadc0818032f4f37b85b46a"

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
