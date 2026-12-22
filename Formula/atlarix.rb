# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.36.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "1173a9abc2d2d3c62362dff1e1a35d91008a00fbed7746f712b80691e07237e2"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "e4fcd0e884372556f2b72b96947f5e7ec17dbfce0d7465db29e7959a8c4a84c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "16c495d41f2b28b2081e2cc4a7fbaf8fc8e3a57b658d258ec42ea1fc358c0870"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "550c18932074a81cb36f6f9ede232143a14ba8124491ee53df112bd274356d08"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
