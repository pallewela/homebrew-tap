class Rusta < Formula
  desc "macOS CLI for managing Ubuntu VMs on Apple Silicon via Tart"
  homepage "https://github.com/pallewela/rusta"
  version "1.3.28"
  url "https://github.com/pallewela/rusta/releases/download/v1.3.28/rusta-v1.3.28-aarch64-apple-darwin.tar.gz"
  sha256 "6b02fe586fd998f1644a283f6b4e065a5622736aba6884bac3b4abeb49367951"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "rusta"
  end

  test do
    assert_match "macOS CLI", shell_output("#{bin}/rusta --help")
  end
end
