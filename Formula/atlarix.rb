# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.24.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.7/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "a34d7108f1cea881ba84232d16368f4f8c9a6798da1908c2bb6ca9e32e887129"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.7/atlarix-cli-darwin-x64.tar.gz"
      sha256 "d7ab02876cf04d1a596f2ae1133946851b67dee6f3a6b3cd07ecea2a92c544ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.7/atlarix-cli-linux-arm64.tar.gz"
      sha256 "297b087985228ef1b25c58889bc2dd59ffc84566e9662eb535e234919ae7fe77"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.7/atlarix-cli-linux-x64.tar.gz"
      sha256 "2c44355a85443d6fad5aec1350891dd8f56508a8f313131ea42d5628403d7a74"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
