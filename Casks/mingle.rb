cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.16"
  sha256 arm:   "404701e974d9185fcc5f7db4376a98d713f02328d0305a50e3cf0b161399fd9b",
         intel: "19bccf03ca14b0617ee559a30365139be08c3874e85db588ff6b9dc8ee091a3c"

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
