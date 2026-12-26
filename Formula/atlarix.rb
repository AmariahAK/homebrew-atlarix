# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI coding agent"
  homepage "https://atlarix.dev/cli"
  version "15.37.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.3/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "9c5d44e6d353410aee4776547b81963e71940bdd9e4eddb23af23022c06f3d72"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.3/atlarix-cli-darwin-x64.tar.gz"
      sha256 "f79cab2c89202850273743d1d674389c2aa110e3e765144098d44939da4404ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.3/atlarix-cli-linux-arm64.tar.gz"
      sha256 "29cc6f99d2501db4c648f4e02d26cf3e57962dc3ec40f48cddada584763a7649"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.3/atlarix-cli-linux-x64.tar.gz"
      sha256 "d293437cdbe0d1eda7b547b2aeb2303027d938b8cca02480616574d0503a63c7"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
