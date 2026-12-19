# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.33.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.33.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "ea5641cd4990b3d57397a999eaa3a12ed0544da61a91a0accd0f7a8aadabd0d6"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.33.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "eb4d47dbac65ca12bf3aa795baa0f115edf8b736c0ab762ae6c458861b5c0f37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.33.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "85ab814dc86b4ee583a20e4116d56e9465c6ac17b69f3fe3aa743d06a279b838"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.33.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "46de977601cf80b2964f6679ac7ee8fecd8bbcb600ee3ab519e72226e823e724"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
