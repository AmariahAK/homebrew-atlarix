# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.37.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "0644ba5ea8adea0c98aef046be74ef174850a7bc5ff8f355073ee3f9128ea200"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "1efe734d991e045b9afd368471caa50a93ddaebf33e5dcd86acab70cdf72382b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "35bcdb40eaf846f75749416bf4b93eaf58043c600ba68f97cf9642a18015d83c"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.37.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "62f1bf6be4f160f6bb06816bad90e97149b9d298b28d0a421995e7900a6e18d0"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
