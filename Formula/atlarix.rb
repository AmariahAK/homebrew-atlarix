# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.36.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "1b00a7c4e50f0059e45874e87982bac715822c674f886b99c56ecdbbdcd84c35"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "f6a538c06d2586004ab17b3f9a8e0ad7123e1f8a1c397741685cded589fd5019"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "09d10268ecfb4e96bed315db07d2574789ef107b50dca01740a30276619ae8da"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.36.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "ba436463a751a1b007dde1cf9c6ad25ae3e64f71bc20fe8b38260d5e4a5bce5b"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
