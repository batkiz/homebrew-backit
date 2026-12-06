cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.19"
  sha256 arm:   "a0504ad1d361cd49bf733033a11d26b14f08298f45f73de75aa1908bf2a55def",
         intel: "86b674fd62e42aadbf352fb98e5aba722fbf297b8567508de094ae4d89ec88c3"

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
