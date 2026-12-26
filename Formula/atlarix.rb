# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "Private AI coding agent"
  homepage "https://atlarix.dev/cli"
  version "15.38.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.38.0/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "c175504e32453ae3655028bdbd310517dc9cda89889ba0a9263661c0bde30d22"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.38.0/atlarix-cli-darwin-x64.tar.gz"
      sha256 "4f1b15ccbac59ed9a6a980603ebfe74af178e0ed3f86bcac19cd815bc8d342ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.38.0/atlarix-cli-linux-arm64.tar.gz"
      sha256 "3108341f4c4827837772619648a57eda8a194e7f36641a486cfcb15485dd8b31"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.38.0/atlarix-cli-linux-x64.tar.gz"
      sha256 "2edf7b9bb3e2cb69020eb4c98d85e2d7e998d5f8222258a71530884242dbc55e"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
