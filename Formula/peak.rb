# Written by PeakInc/source's cli-brew-release.yml (cli/scripts/homebrew-formula.sh). Edits are replaced.
class Peak < Formula
  desc "Run GitHub Actions workflows on Peak's runners from your checkout"
  homepage "https://peak.inc"

  on_macos do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.3/peak-0.13.3-darwin-arm64.tar.gz"
      sha256 "edffc769414d3c49a6a67a9e651e20782f5a675becb55ddaa30d86bb670147eb"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.3/peak-0.13.3-darwin-x64.tar.gz"
      sha256 "15c856738e2039bdbed603c8533580f3ffa5abd4e36961dfad382fd736e3c5ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.3/peak-0.13.3-linux-arm64.tar.gz"
      sha256 "ab3841c17da56820b180e4c4d6f31221883b98838c131052f383656c0dcd6bd8"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.3/peak-0.13.3-linux-x64.tar.gz"
      sha256 "9c99c5ab9b95d85b6012cbc5e9d289c6da728ecf3a9a542a835b97fa25845f4e"
    end
  end

  def install
    bin.install "peak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peak --version")
  end
end
