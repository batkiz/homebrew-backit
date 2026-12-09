cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.2+8"
  sha256 arm:   "f7a5b9f1080a20469baab4a116af58ecb9bd9f2f881c584fa2f3115645ff67fd",
         intel: "d186e39ab2e90135c05b823db1f0abe9efbb626b62505b2ada2b759886704934"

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
