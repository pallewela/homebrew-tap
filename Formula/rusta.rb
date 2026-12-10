class Rusta < Formula
  desc "macOS CLI for managing Ubuntu VMs on Apple Silicon via Tart"
  homepage "https://github.com/pallewela/rusta"
  version "1.3.26"
  url "https://github.com/pallewela/rusta/releases/download/v1.3.26/rusta-v1.3.26-aarch64-apple-darwin.tar.gz"
  sha256 "a39ba1d14fc85f415f23cddf98d5f3517e5d4994385d8dcba3fefc52d696adf0"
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
