cask "mingle" do
  arch arm: "arm64", intel: "amd64"

  version "0.4.21"
  sha256 arm:   "ee024274ae69bac4709c953e0e8c96213d94ac2afd5e679ac5d5597a7ba52078",
         intel: "13717b3a47e5f3018556c310c276f64a299b45a28d045d30c8f220eae1be355f"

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
