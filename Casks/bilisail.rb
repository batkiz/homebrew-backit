cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+9"
  sha256 arm:   "2ee2ff6808ff25fde325ac56e76bad1df915e4ddfeaca30a27a988c1369f7f6c",
         intel: "e32279574d8b67754f6e2cfba5146ebea3d67cbc40f98114f51db984dfff95f8"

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
