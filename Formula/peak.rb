# Written by PeakInc/source's cli-brew-release.yml (cli/scripts/homebrew-formula.sh). Edits are replaced.
class Peak < Formula
  desc "Run GitHub Actions workflows on Peak's runners from your checkout"
  homepage "https://peak.inc"

  on_macos do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.1/peak-0.13.1-darwin-arm64.tar.gz"
      sha256 "015954c4bda782ae92cedba3a236a55868921973d442c14d30b9142e0e51cbdb"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.1/peak-0.13.1-darwin-x64.tar.gz"
      sha256 "ccc4117c8dd7de052572c30f061dc31f562704b9973fc917cc2141abeca9cf36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.1/peak-0.13.1-linux-arm64.tar.gz"
      sha256 "ddd582f2a609773589b5592d2e3ad036d188d4036481b365fa684e6ab384a84f"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.13.1/peak-0.13.1-linux-x64.tar.gz"
      sha256 "c2b264e26af34d63cdd23c63d992ac0c6c162e32695fc168d9ca7765506957d9"
    end
  end

  def install
    bin.install "peak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peak --version")
  end
end
