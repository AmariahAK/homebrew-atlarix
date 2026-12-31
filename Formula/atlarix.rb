# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.1.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "e9f73d8a614794cd3c0d4747eb947b60c1b2faa9fd11f8e3496491f1663f4721"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "0489d15debdace1c30c60fa571e9617362f6cea589bcc347deadd77c1c00888f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "1a8fce24b07421b8e364d254965b2dcf3b33e272a1c3e3a9098165b42e5bb80e"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "6b13329d9ba66e1fabd0e09b632aea263c7a4470baea237f0058fe96e3d396cb"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
