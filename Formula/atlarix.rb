# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.25.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "2afdf93315f523217d7b14ce6f3b41ed1a6243a191b1879cb2d777a7e98ba9dc"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "acede462df7a158ea41f39382f9ffef10b8f66ee688ea0b1543f187a28c3c39d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "05d7576d82aaa0b2a9207f3d47ab4a1ee01ff9ff8e69884d7b4d1423b90b30c6"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "aafaada51898401568594aeb909a4a5ec942dca5232bf3b636d14a58a57cab8c"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
