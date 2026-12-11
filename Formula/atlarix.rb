# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.26.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "754d6f306b1275daa4440c450f10355a2531f7714d933f62ef101b93260bb12d"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "691130eeae261904d8f8afe8a6354bc08ed42555f9c325d75b3853d73a6e303d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "bbda4f6fe47ace6d85cd91744ff5d7218567c6cd1ee7bd94c913f4467053236f"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "257eafb23d9eaa5dc57f1e76269852a30ae3bd9b48dfb475b7f43d02301e17f0"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
