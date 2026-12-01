# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.23.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.23.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "297f89352a8ef586a3297c6a51b839e3bd2c477c0075623f83b812d6b037313c"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.23.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "336c196737ee2c19d47d04d6d8a3f042b2b99f400a837dd7e9bc0a1d6f379364"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.23.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "0aba3f68cf451abb8dbd687f702cd3a848b3f250b22676bd14f1bde40821beac"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.23.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "d9460a6f216e63934d34c90b3abbaf3385f36bb8cc01ef29c4b798155db6c977"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
