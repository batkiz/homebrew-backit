cask "codex-tools" do
  arch arm: "aarch64", intel: "x64"

  version "3.2.3"
  sha256 arm:   "4c00296f3cccf8a64f0b7867f6e1b45e2468a1b578e691e6d9dea5d5dc6b7309",
         intel: "91ba5f07575145ee0ac374faa48639dc4a0a92fd075efb526579cc4f4c709015"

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
