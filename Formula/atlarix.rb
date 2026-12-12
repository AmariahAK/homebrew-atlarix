# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.27.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "fddd81dc6c0c82e8d39e56f34822834b4f9c559537fcc1729440483d1cc8bd41"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "23da08e01ca131e34477b6b6adf22110ad74c1714ea36c816df6450d575d126b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "26a33b80ca3c13008ff3c07cff1872704b76e3dcbe3371003f39087df1ef2e8d"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.27.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "a76179eac3b56c297432584a0afbc6034ed36e4654f01a0cb6801794d36db12a"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
