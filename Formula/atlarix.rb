# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.28.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.28.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "e60e0c9653e753b379cfc45bf6cd0f9f18665643af661f9231bcea0b8aedb01c"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.28.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "7d47814a076d1ae3da3c507344e1f00dff5bbceb62acb63cb42d848662a3f5cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.28.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "4d52d5e298c5b517160538d4d4caccc276a6eff4268a065e5617197876feac6d"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.28.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "9d0a5458a613296fff05b131eb0388333946047b8fea4a3e3982b4a98b1d8c0d"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
