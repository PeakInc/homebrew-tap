# Written by PeakInc/source's cli-brew-release.yml (cli/scripts/homebrew-formula.sh). Edits are replaced.
class Peak < Formula
  desc "Run GitHub Actions workflows on Peak's runners from your checkout"
  homepage "https://peak.inc"

  on_macos do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.2/peak-0.13.2-darwin-arm64.tar.gz"
      sha256 "dac5a0770e7906cf82c57641a9c944607611146a17c7b452d59496e444907092"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.2/peak-0.13.2-darwin-x64.tar.gz"
      sha256 "68c6e2a5db3ac114d07d5c2aa35a256beff64601cdd2e78bee17e4592c1e40d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.2/peak-0.13.2-linux-arm64.tar.gz"
      sha256 "5be91587560cf0a11a3e1ecf69748357832dd891879b230ca3173698bb28d285"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.2/peak-0.13.2-linux-x64.tar.gz"
      sha256 "bb1a5837eeb7a39860c4db0e0a460415b7445c05d94cd374f8fcc6a01ffccf42"
    end
  end

  def install
    bin.install "peak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peak --version")
  end
end
