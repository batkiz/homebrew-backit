class Irust < Formula
  desc "Interactive Rust REPL"
  homepage "https://github.com/sigmaSd/IRust"
  version "1.77.2"
  license "MIT"

  on_arm do
    url "https://github.com/sigmaSd/IRust/releases/download/irust%40#{version}/irust-aarch64-apple-darwin", using: :nounzip
    sha256 "414b1e087608948f7c012748526e16df16cd7dc6d2f175522b32c571136e55a5"
  end

  on_intel do
    url "https://github.com/sigmaSd/IRust/releases/download/irust%40#{version}/irust-x86_64-apple-darwin", using: :nounzip
    sha256 "5f27b402390ab39f78ee29c66309fc674d0bbef0747868522ce341c2a507dca1"
  end

  livecheck do
    url "https://github.com/sigmaSd/IRust/releases/latest"
    strategy :github_latest
  end

  depends_on :macos
  depends_on "rust"

  def install
    executable = Hardware::CPU.arm? ? "irust-aarch64-apple-darwin" : "irust-x86_64-apple-darwin"
    bin.install executable => "irust"
    chmod 0755, bin/"irust"
  end
end
