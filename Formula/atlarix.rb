# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.34.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.34.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "9dfa23eab7147f977edd70e9650dee78fcf5e5bda30fdc1d7c7ee8de8a557f9a"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.34.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "7a2f5af5edfe594fefbb3735546558543ed4eea95a4c551c8ceebc322074d6d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.34.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "f6c7c22fb4414beaf4917c40aab167eecc87c0acee1f6fb87edbf0f096aa73a0"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.34.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "a7873ddf0f8eb8981a79540e78e720977e50053d809d819742435724c6431ce0"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
