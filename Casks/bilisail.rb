cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.3+2"
  sha256 arm:   "44939360f638b21f0273c1144e032672d87d6c474eeb037aed8f3446a8079388",
         intel: "fbe31e5d0068c4bbf6a29abecc2bf96997d2f2b3b5ae2a4776e116d0392d7905"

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
