cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.24"
  sha256 arm:   "68f956b1b78c7f43fa1df733fa45ce537ea1ab5036f565c18507d1a072e0a982",
         intel: "2fe66a5a8330e1e3896d01c66a12554b194809d052c82c5d54c4aaed8bab0ed3"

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
