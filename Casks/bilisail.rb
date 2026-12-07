cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+7"
  sha256 arm:   "d53a33e26610e2f26aecda3c21906efeae89f5b0a94b0cca87c01d23bc06cd49",
         intel: "67fd257db2c780eece0d2c7b7794b65875ae0a26578a9ca43b59110e32d4e3c2"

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
