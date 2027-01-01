# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "d28c9075f8d126b3e14af3e548c3175603c3d6f46287549258d5815c9c5e585f"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "feac0fe6e6adce60b61e556ed893cad0ae2f6b0075a0fda41da2016d137cf28c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "67eabefc068836a8f0a63314b8230c4d3ae0f6c5cdd5490cf33e290c05825757"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.2.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "bcea9da5e2291dd49c974cbab40e9cb4d3d6778ae7c2b3c573c1b0b847bf8cdf"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
