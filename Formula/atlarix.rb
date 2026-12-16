# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.30.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "87a2e3310a971de67eb3fb3adfbc0ff6eebda2e8b7f1f8537bdf5a25ceda5450"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "9d8613ada368a2cdeab59baf6dbe4bc9073beb8c0d4cba7b1123544265f5079d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "83b6f4a1699b9732fc669e4902df76ca7d2ca381e23b61a8aecc9d7491ff69ae"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.30.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "85591f33c0a942a6ed25abf10f14ac07aaf3d5496d249bd8b90628afcda8806c"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
