cask "codex-tools" do
  arch arm: "aarch64", intel: "x64"

  version "3.3.2"
  sha256 arm:   "64bde5ddb9e6988b099ad3a8a7a60fd648ac295ebc471d856f400f28f2cdfb0f",
         intel: "eb0ad46ece43adc427250b423c0536136eace338229b5f9b9072c0ef461e4e81"

  url "https://github.com/170-carry/codex-tools/releases/download/v#{version}/Codex.Tools_#{version}_#{arch}.dmg"
  name "Codex Tools"
  desc "Manage Codex accounts and track usage"
  homepage "https://github.com/170-carry/codex-tools/"

  livecheck do
    url "https://github.com/170-carry/codex-tools/releases/latest"
    strategy :github_latest
  end

  depends_on :macos

  app "Codex Tools.app"
end
