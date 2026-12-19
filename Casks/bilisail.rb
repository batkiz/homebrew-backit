cask "bilisail" do
  arch arm: "arm64", intel: "x64"

  version "1.3.3+9"
  sha256 arm:   "ae15305dd832e73d045a74a1a4e79b4ca06bc3aee17ae375db821ac69c7c6f32",
         intel: "81ed3398834243d3fbdef54e61e9e2e5a704c887078ad04d2d6d33092e6c2820"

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
