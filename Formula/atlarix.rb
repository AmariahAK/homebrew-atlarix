# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.24.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.3/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "0307f5be5d2e6ffcabde22a4731aeeaa81ae68e46b3654250e117a42adad8f55"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.3/atlarix-cli-darwin-x64.tar.gz"
      sha256 "311775e689c7cc0ddf06ed088afc3d45855f8184335522b185f97fbe8072b4b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.3/atlarix-cli-linux-arm64.tar.gz"
      sha256 "7286a852cfd638e40dbcec7e8771533de9c01957bc5649a756047ad799117531"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.3/atlarix-cli-linux-x64.tar.gz"
      sha256 "8f408a3042af9d60913efb0b2e33b334c084f74cfe42be7b988cc3515010e6d8"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
