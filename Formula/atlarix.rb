# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.22.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "79c5986e51806d3435e03d0bb847401e85824e2647e913c4853d810d8e619a97"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "d1677a1dbfafa3a61b3a69331f125de710fabce4a72c8614cb72aa62e304b0d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "c4dea029400ba608afdfdad817b097099829447154e1ea1808b6a9c57355b73c"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.22.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "b2d4065206e9e7c0d5673b45be0ac91bf82a22f6ce56230f9f04e36b90ab9ea3"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
