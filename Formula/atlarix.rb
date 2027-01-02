# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.2.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "f0deca0b19f5fc805222c6100924c7992dcbbc81d16e0ab5799a23e93d539c27"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "24d1dbcd5c6826636d304952b0d54b07c358c1b7bd54683da4085e2f225bfa21"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "5adb07315ac87ad971aa759d3b5006db8269fb47790b93ffb096aedbe4813112"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "f035e58c8d08b421591e39f6978aef0da508cfa78ff1069a794fb4c2c67d161a"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
