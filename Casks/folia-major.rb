cask "folia-major" do
  arch arm: "arm64", intel: "x64"

  version "0.8.4"
  sha256 arm:   "8a48a2d0c4a7ca9f4af88966d1f300cbab2feb2c4ed256550f9df7c22a9a2a3d",
         intel: "777a3b8be9ce5c7c530bbb1e06fed3c105d10ac005ec71b95e69a9d208da1cd1"

  url "https://github.com/chthollyphile/folia-major/releases/download/v#{version}/Folia-#{version}-#{arch}.dmg"
  name "Folia"
  desc "Display synchronized lyrics"
  homepage "https://github.com/chthollyphile/folia-major/"

  livecheck do
    url "https://github.com/chthollyphile/folia-major/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Folia.app"
end
