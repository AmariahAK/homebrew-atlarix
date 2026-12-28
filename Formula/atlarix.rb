# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "570eaf26dea0e662703f2e38835acaa1220bd81d3ac4798a280fcb79cd04ff59"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "1f7d9533a55e0da8810a7d7c4a1bf24b414a3809c9002cf73a09aef9d39d74e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "9c9f64bd430fc8ba03e63a30f1717db6f5d71927fb835794a6ceb775ad97dc25"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.0.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "41582e82f4e600f5af476d635abb221fc1bc47ecb7a97a9f0a50a7a738f63f38"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
