# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.31.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.31.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "72fb7a5c57c05ff45de2315e0b6d7e9673c5e37275e2b73e8998123f6fe16984"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.31.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "1713112f03574f580242d034c12c0b26659c113ece9c0c19151ae1b9fc40662f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.31.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "0a640a389588111a9ab006306588824cc7985ba0a03945723530ee2f85728ed4"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.31.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "0f1094a49721d748cef425dfcefae20daff2584cb1f38d5cef2270b801cb7cf6"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
