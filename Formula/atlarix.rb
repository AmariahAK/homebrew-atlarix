# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.25.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "bd4443ae7869a105c62a1964f6ce5d10a23ac889fb1cac8687f5810cebf827bc"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "4876248c75fdd438d0737841a00c6ee2c5deecc04cda196c0b8696345c37094f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "d70ad1d28922bb3f78de3e0ca7f61ba2d76bb5230ace54440501316f03c84fc3"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "7a23d21950fb7d489c817907f5ce2f9a1ec29e428538fc7220d85d7f1baf9271"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
