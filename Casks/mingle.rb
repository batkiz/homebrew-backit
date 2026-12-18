cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.23"
  sha256 arm:   "eac2f224181bec9b859ac0b190248f1e238545a7882394f5e7c07174681de995",
         intel: "be1065defbf002215747228fe1775c486a6e5e56845cb3169598414dfa96ef9c"

  url "https://github.com/earayu/Mingle/releases/download/v#{version}/mingle-#{version}-#{arch}.dmg"
  name "Mingle"
  desc "Connect local coding agents to chat apps"
  homepage "https://mingle.build/"

  livecheck do
    url "https://github.com/earayu/Mingle/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Mingle.app"
end
