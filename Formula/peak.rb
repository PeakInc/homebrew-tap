# Written by PeakInc/source's cli-brew-release.yml (cli/scripts/homebrew-formula.sh). Edits are replaced.
class Peak < Formula
  desc "Run GitHub Actions workflows on Peak's runners from your checkout"
  homepage "https://peak.inc"

  on_macos do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.12.0/peak-0.12.0-darwin-arm64.tar.gz"
      sha256 "edfd0b555ffc7cc18ca3249d8379ed174da502d68e711abcdb78a9438a006e03"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.12.0/peak-0.12.0-darwin-x64.tar.gz"
      sha256 "5fc44990056d0f4173809a4514846425156eb713e8782d8414d11d24449a1ac7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.12.0/peak-0.12.0-linux-arm64.tar.gz"
      sha256 "108097c8561fc12951378eaeee7370ac82214e00d89789a29ea6cefea260fecc"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.12.0/peak-0.12.0-linux-x64.tar.gz"
      sha256 "bb29e7c3fe90b7343422b6f89e4ca616230bbab14e3427a9821c5d34b1e77516"
    end
  end

  def install
    bin.install "peak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peak --version")
  end
end
