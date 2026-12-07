cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.20"
  sha256 arm:   "0c5a6db70d233ef31d70c30582db7945bdbd199ee377ff6db181798b9cae33b8",
         intel: "3076a08c7a0c9880a3785d1b9c0175e909c893193c559989a9708f64bc0e2532"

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
