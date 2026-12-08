cask "codex-tools" do
  arch arm: "aarch64", intel: "x64"

  version "3.3.0"
  sha256 arm:   "3490cd9058026575f5336b24528e90d7d112c87285032e53bb13565db2e598f3",
         intel: "fbae63304fafc9961ac98778e6cdb95e629fa093e459b3be20588bcfd42381db"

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
