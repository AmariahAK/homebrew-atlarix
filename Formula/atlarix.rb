# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.29.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.29.4/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "308492fc61c65645f3d0a530a3c3cd54fb8f19494f8eaac22fe6663644df4851"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.29.4/atlarix-cli-darwin-x64.tar.gz"
      sha256 "4305747d50a46265f9cb32eee7635b750f97b50c3e2f2e66b1f21fc091102258"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.29.4/atlarix-cli-linux-arm64.tar.gz"
      sha256 "ad0b475097c0b1f8f158587eaf7b4c77abdb5990cc8dd123cdb6181c06853b35"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.29.4/atlarix-cli-linux-x64.tar.gz"
      sha256 "1551ef3076dad8e7f8e5ff6ae8b90f6da58cc3595d6a5656c36f494e4e658638"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
