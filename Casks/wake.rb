cask "wake" do
  version "0.10.5"
  sha256 "edcedd0575626c25590d20bcf8d92694c3a7498f7109e4c400abfaa90eb4f364"

  url "https://github.com/iAmCorey/Wake/releases/download/v#{version}/Wake-#{version}-macos.zip"
  name "Wake"
  desc "Browse and resume coding agent sessions"
  homepage "https://github.com/iAmCorey/Wake/"

  livecheck do
    url "https://github.com/iAmCorey/Wake/releases/latest"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Wake.app"
end
