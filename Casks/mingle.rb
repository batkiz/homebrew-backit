cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.18"
  sha256 arm:   "cff563c1792385de9aea34cb8107a33744d789a74f5184f1e2e0edd064a9f9ff",
         intel: "6f7afa1a145dbab5492edb4653e2dbc9c44c8358ed087a8bc3bc5b879f0c8a3f"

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
