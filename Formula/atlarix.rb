# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.24.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.4/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "bfbd7dacf44411552148942150a967dd636ac76529b682dd20f5b31be6b35a0f"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.4/atlarix-cli-darwin-x64.tar.gz"
      sha256 "ec7af7c18cfdd3d21475fcbdea274824c30c8981785956414830225ff475c50c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.4/atlarix-cli-linux-arm64.tar.gz"
      sha256 "e21e7a56f5911494949b3176bc5b91e38d9d8d4b71f78aacf7eaf625c13d4f0d"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.4/atlarix-cli-linux-x64.tar.gz"
      sha256 "6ce188f58e9bda5b394c45cc68ec7dd3007224e33de2f8e96309d30562659014"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
