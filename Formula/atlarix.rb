# Rendered by scripts/ci/render-homebrew-formula.mjs on every release and pushed
# to AmariahAK/homebrew-atlarix (Formula/atlarix.rb). Do not edit there.
class Atlarix < Formula
  desc "AI coding agent in your terminal that works with any model"
  homepage "https://atlarix.dev/cli"
  version "15.24.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.5/atlarix-cli-darwin-arm64.tar.gz"
      sha256 "f4df5214c7ceb264fd7acc219b14f26b27bc03f6a91bfd4590ceebae2046b4e6"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.5/atlarix-cli-darwin-x64.tar.gz"
      sha256 "563f2805951ecb2e7cc68db476ed17ddb55c69ef15e76d82589f613548c3f7dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.5/atlarix-cli-linux-arm64.tar.gz"
      sha256 "9c2916e0e2e1d68616337c54731949fd61c31974227b0e6ffc3811975500929c"
    end
    on_intel do
      url "https://github.com/AmariahAK/atlarix-releases/releases/download/v15.24.5/atlarix-cli-linux-x64.tar.gz"
      sha256 "9c77a8aa92d6236db283be860e324642cedaff45c3b492aa373e86020290753d"
    end
  end

  def install
    bin.install "atlarix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlarix --version")
  end
end
