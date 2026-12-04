cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+5"
  sha256 arm:   "32fd090652f2e40ec4e981476631d53d13f09ad8200fbf65c7d4eabc7e84980a",
         intel: "8bb98eaa30afb314899edaf82e615673e7098cff31c5655498bf08cb5a4e394c"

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
