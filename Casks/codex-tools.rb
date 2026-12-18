cask "codex-tools" do
  arch arm: "aarch64", intel: "x64"

  version "3.3.3"
  sha256 arm:   "3b5171162c4afb92530599d40cde70ce00e97c76cf6b3117441f108c40f6c390",
         intel: "8a0ee025ec7e943f56a99140ef41af8ff40a47014a6d52e6d6682d05db4ea6e7"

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
