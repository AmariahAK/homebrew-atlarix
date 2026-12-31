# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI agent"
  homepage "https://atlarix.dev/cli"
  version "16.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.1/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "a1c728e40b22ff6a1ea1559f554d7c68bccb89e8679a9de6b0f89634f4d6d8e6"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.1/atlarix-cli-darwin-x64.tar.gz"
      sha256 "1de622a6987c83bcc050c12b1f807be5aedab5df1efbf4b83b6d3530b4ec3724"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.1/atlarix-cli-linux-arm64.tar.gz"
      sha256 "440b89818208b4f500882b6ca03104def42e8a6740753dac13d841b34df07955"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v16.1.1/atlarix-cli-linux-x64.tar.gz"
      sha256 "e5965308c83cf6f4c70d3cc1219e3f192c7aba4816b1e288b995edb1a04fda5e"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
