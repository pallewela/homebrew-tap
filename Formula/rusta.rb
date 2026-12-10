class Rusta < Formula
  desc "macOS CLI for managing Ubuntu VMs on Apple Silicon via Tart"
  homepage "https://github.com/pallewela/rusta"
  version "1.3.27"
  url "https://github.com/pallewela/rusta/releases/download/v1.3.27/rusta-v1.3.27-aarch64-apple-darwin.tar.gz"
  sha256 "fe94d42f588e86618344fcc7538bc91a25dfd42bb9e0e744316b07dde10ad372"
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
