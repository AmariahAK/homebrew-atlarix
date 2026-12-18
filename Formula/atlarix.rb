# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.32.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.32.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "368662725923d8d56219b1a6eb1143909068c6dacd99ed9d1a25d8af97e42721"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.32.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "3c2c01c52f8cd3343c9fb5c9d044191d359d7166021d1e91af660c0256d2515a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.32.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "b8447b516aed6d5071c8f6191d9d64cecbe4ab3f51d91591e6536ab5f5a8c401"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.32.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "9abc48e84c7bd0425d0d6fa8a23a708e2c993e23d058a1fd1e36ac75c73b17cc"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
