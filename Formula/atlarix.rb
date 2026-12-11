# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.26.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "ed7abc472ba9d255831d2ffff7d2c946d80559f2ebc6ef6f391eb7092c551dcb"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "5d3e34c04157e53418625822443004d14c87d21e7a6f69d6224706063c187f8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "a2d2bf99c6ccb2439b2c2643962971fb1fd032b169fa374c614ecbb8324bfe3b"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.26.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "b35d19d7bdbee3a9b528db503f11935e35d27d45d028d79a73ffcbca81dd784f"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
