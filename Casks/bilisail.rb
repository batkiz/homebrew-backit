cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+2"
  sha256 arm:   "0cd4742c5eec50dfc31890b344e10bba3d011532d16fd0e313fff85e131666a4",
         intel: "b567e81b96de73c0a780c35168acac01eb6d5336c1a5c0a1043ccaf86c462a22"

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
