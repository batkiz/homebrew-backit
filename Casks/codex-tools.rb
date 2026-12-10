cask "codex-tools" do
  arch arm: "aarch64", intel: "x64"

  version "3.3.1"
  sha256 arm:   "2aa732592d5b1f28c1c9fe01700c8b513d14972354fa0a74878fe7da23081e94",
         intel: "f4d22db570c69a187017f87fe90e257084369a70cfc01e4b7d94bc40c2f571ea"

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
