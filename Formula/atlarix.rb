# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.27.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "f0c3c6ddacc85b951c47ddb4f2514ca9c84c96612dfb6389ba086b4383855614"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "8c23a3247f909f016b3c195655e34c151dcfcdf32ac2c82be7f4c1ab70cb79ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "465ebd949d0a1b2da9d71e8e64a69b243fda66df30e51b28b6179b63f81a8f14"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "1bc89c948066e8db08885574887db80d4a7d532e7b6920cb2a0317ab398e4313"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
