cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.17"
  sha256 arm:   "f07e065b447e28bce4c1bb05cb325caaa5a0c5bcbc604d248a22a30ef589f6ba",
         intel: "832186076cc00733e6ffdfde1f0574c6caa2e91e15a397718e864d235c8153df"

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
