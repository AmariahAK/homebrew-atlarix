# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.22.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "9b08ce563f900a26047ce372feda2c5317e15439450301807d0ee42b689d9cdc"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "4cb9640e4a64a5e2e28dc028b697d268eda4a9bd0767e45be404a2135b0feec4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "5238c3a1ff8fb59998f60cea233364b749975726d06b29987b1aad499cd04c8e"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "f5216c09a174939eba768802de318e8490cc682cb737b367d338b96e725a1daf"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
