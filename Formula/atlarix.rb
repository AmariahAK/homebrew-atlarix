# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "eeba6e4d64a402f1622228616a0262b8f57239460a8144ac14f1b035ec931c87"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "10bfe839c1cace12fc95a1b10f2812fb31bac1fb33c891ae62397443c62563e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "0e995dd637b63aea93fa7d895dec9458b16352308ce6994469d4186c335cae20"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "c8a0e0ba4533a4fb168bc8b98fc3c1a449a4b0ba927fe6a8df449f3ea5dc8278"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
