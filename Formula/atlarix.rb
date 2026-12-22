# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.35.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.35.2/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "ee6ef543285b3aeadc0f5d45ca9feceaadfbd417777ad1f5d34dfc7894b98604"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.35.2/atlarix-cli-darwin-x64.tar.gz"
      sha256 "f82bbbf9585591d993c190afe74ffd7209243e2710578fbd828d8bce9de35af5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.35.2/atlarix-cli-linux-arm64.tar.gz"
      sha256 "9c5f8cbd8fce8f816b7635933c444020aac2ac4ea00b920c1fa70b4d606f88a3"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.35.2/atlarix-cli-linux-x64.tar.gz"
      sha256 "591e96692136ff5dded8002796262fa33d8d5b95bd923bee67c9956fcb4efb58"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
