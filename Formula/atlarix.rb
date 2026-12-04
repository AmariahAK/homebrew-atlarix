# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.24.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.6/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "8e058424a57c70ab08776a803f94ee96aff04679b132b532fa0f5d89492ca436"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.6/atlarix-cli-darwin-x64.tar.gz"
      sha256 "9f7ffe6a9a757fda66ce757682b045fde9249ff0dc9828360fcaea9300edfc0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.6/atlarix-cli-linux-arm64.tar.gz"
      sha256 "31b3f1ddf5167f89dd3bd50264748cf1d2e157eadcf5cb2811732816cd038822"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.6/atlarix-cli-linux-x64.tar.gz"
      sha256 "79484b8135576d9cfc0491da173009a7578b278835542e9af91d8405b4040049"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
