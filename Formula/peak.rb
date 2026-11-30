# Written by PeakInc/source's cli-brew-release.yml (cli/scripts/homebrew-formula.sh). Edits are replaced.
class Peak < Formula
  desc "Run GitHub Actions workflows on Peak's runners from your checkout"
  homepage "https://peak.inc"

  on_macos do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.11.0/peak-0.11.0-darwin-arm64.tar.gz"
      sha256 "f85e2aec20f4fcaee62cd4a01392c3a4eccec5a04c91c6e7b59ee12235a1c0b3"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.11.0/peak-0.11.0-darwin-x64.tar.gz"
      sha256 "3a4ebfbe6a363c00e710f056f3639c135460d7fb7dd79413e50f0abcf2488b58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.11.0/peak-0.11.0-linux-arm64.tar.gz"
      sha256 "d6c422c375430f1cc5eef3befb4f270ce9872acbee0c227630fe85af69bb0262"
    end
    on_intel do
      url "https://github.com/PeakInc/homebrew-tap/releases/download/v0.11.0/peak-0.11.0-linux-x64.tar.gz"
      sha256 "f7423b9bf49f3631541ac869cfa3e21eb0ceae534526f68a83d9f3d518758d7c"
    end
  end

  def install
    bin.install "peak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peak --version")
  end
end
