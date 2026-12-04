# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.24.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "18887a569d843c676186a5b895d2e10b0d0dc0c3861c69d2002c36ebdd977bfc"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "62378328a9ef90685a9a35085e27f8209da0d3d53ed4a68c373dcee82c7039d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "e36791fb9ed470b86519c3bba404e6aaedd34585f581656400a177a4f5856f28"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "0be5c412aa9bae79083584f6c5f3c5aaaa40b1fe28b56cc9afb99a5188e7bf17"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
