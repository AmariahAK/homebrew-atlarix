# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "7e9e6cae504609c58611e0c18c2bcbccefc5f712cf23b41e36c3d00498c32633"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "c5a4824e4c01009052b1e2f9afc3d1d67f96a6d51f0ede396804d01ee5354e42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "ba396257c80073e0e5e4f5ce2012c29387b23e9e5a8db245f3e94dd26422567a"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "cb82b2da6d651b039d8e7becff09ffb57454788e9c307ebf40dd72138efab773"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
