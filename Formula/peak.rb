# Written by PeakInc/source's cli-brew-release.yml (cli/scripts/homebrew-formula.sh). Edits are replaced.
class Peak < Formula
  desc "Run GitHub Actions workflows on Peak's runners from your checkout"
  homepage "https://peak.inc"

  on_macos do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.0/peak-0.13.0-darwin-arm64.tar.gz"
      sha256 "e5872318061ddf9fced75fd04825b4cfe4f7d87a93ffbffde022226fc66cda1b"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.0/peak-0.13.0-darwin-x64.tar.gz"
      sha256 "8a7365da9c611cd7fe73f790ec01cba33652a818bb12b4a3a2212cb700e93744"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.0/peak-0.13.0-linux-arm64.tar.gz"
      sha256 "3fb86ec15922ba8e84b2e1a7fc7b6e19e49b4022aec12081665f2479b5c6b843"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.0/peak-0.13.0-linux-x64.tar.gz"
      sha256 "2058aae87ac690d5e457ec6390bb5f3da9314c185b13b13fa9e9f089df5b1e15"
    end
  end

  def install
    bin.install "peak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peak --version")
  end
end
