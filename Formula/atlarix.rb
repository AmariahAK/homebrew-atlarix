# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.25.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "c152a6e616aacd00c0aa19c4ebd31d8cb0624ec89a57d23c9869f4c684a361e7"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "c6cb407bef9b7ac19dae8b908b1f5a4b1a77143e647874b3ffc60d0a3e2a0612"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "5caccdba6f126efbed041f32ade40b06e5b6210ea8c385a285f4f4ba411ea0d1"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "27401eef2efa8a85f373efcf061ef9f0bdd1dc4bcc3d5118168bb4cb83c7a417"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
