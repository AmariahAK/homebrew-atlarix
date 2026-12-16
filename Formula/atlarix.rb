# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.30.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "8d71af7ed75fbcca60578ac2b6df8fa1fa2663ead4ec1dbcf2108b774bc8ae64"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "5e6bb8f1f983b5f6cffcde79e8069f627cf6ad09bc38133e6b870071be3b87d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "9780c91978433dd4cdd5ddcb666c25d4d6c5ebfa118d9cce181f447bfbd11cbc"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "d6a55ac959605f7c7b22d4ae2e0b8059f1d63cd36b818d3e304cfb68c613e849"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
