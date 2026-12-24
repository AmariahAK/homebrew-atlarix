# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.37.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "3f1502c7dfd07f80dbceb81f82078a51bdfa86783b1c696a52266e19df848589"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "613e3f3f1437b3cdce67ab31cd923b4d8d44c8ee90040be0539fb45c2d4d8628"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "ddc6c61523fad95c2e081ce770cea5456ef205e1fe6be6a9dd11c3ee8306a718"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "9736d57aa44d498302d8f2515f9b9951f0eb7da26ab4c0f68a80914129684762"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
