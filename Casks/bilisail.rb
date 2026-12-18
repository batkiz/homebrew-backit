cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.3+7"
  sha256 arm:   "097f791ff966a88722166a5182c929ff89ec86ae6e8aa59c620de8fc7d45c412",
         intel: "8e51f89ff1030fcd096db2aaee942ede932838883bf42c4db44b345c8e56350a"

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
