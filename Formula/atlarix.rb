# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.25.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.3/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "1ba18e67d80007255a70e39d01a6eee1b06f9362e646473bb7878dd3ab432500"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.3/atlarix-cli-darwin-x64.tar.gz"
      sha256 "4ef52455fd0721fe1d1e42181fbce53a7e2e55b3c16e6f0b812a33f3a816c4de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.3/atlarix-cli-linux-arm64.tar.gz"
      sha256 "c2dbfac6097830d041102ebd03294e9af11cdf7b80d057ea1e7d3f352ca85d10"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.3/atlarix-cli-linux-x64.tar.gz"
      sha256 "dcf2cdb1fd8d5e6d189a92a9cb47786cca279a10066aa4f3d4c1bc8162c9ce62"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
