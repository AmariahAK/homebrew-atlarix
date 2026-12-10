# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.25.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.5/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "ceef0f6703b93971029c4e6a20fb93af9c04e3eccd3de3a0170102bf09888164"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.5/atlarix-cli-darwin-x64.tar.gz"
      sha256 "c8629cb705c997e6177843260f1c850db3531dae7a9ac6185aa16c4dafc3e9e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.5/atlarix-cli-linux-arm64.tar.gz"
      sha256 "86fe285374d5afe3f571358722744ac19f1f1fb8e7adbdb6dceccbbb08e31080"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.25.5/atlarix-cli-linux-x64.tar.gz"
      sha256 "f60cf156b19353a79f1cad435ab423db8968d32dcf54ac16e7d799ceeedabea9"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
