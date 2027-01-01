class LeaniRc < Formula
  desc "Lean, state-minimized Ethereum indexing node"
  homepage "https://github.com/smart-byte/leani"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.5/leani-v0.2.0-rc.5-aarch64-apple-darwin.tar.gz"
      sha256 "2669bb9879c9c60cf05e34fc64bcd35c7652f103c0c74b60ea09e374fa107b89"
    else
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.5/leani-v0.2.0-rc.5-x86_64-apple-darwin.tar.gz"
      sha256 "c69bf3a10b16d9e1d77b60dc8bfff5a32aa26e2a3356b7a347f130f2b9c67f6b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.5/leani-v0.2.0-rc.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de35bf727e3bf94f1eeed1a1d3e18358b6cbaf18509dd3b2591716bed2d71aae"
    else
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.5/leani-v0.2.0-rc.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d4d07e695f9621790eb3240d5d8d892c03fa16fbae71c0f2630a2c90310e3f9"
    end
  end

  conflicts_with "leani", because: "both install a `leani` binary"

  def install
    bin.install "leani"
    pkgshare.install "LICENSE", "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/leani --version")
    system bin/"leani", "e2e", "fixture", "--blocks", "16",
           "--data-dir", testpath/"data", "--report", testpath/"fixture.json"
  end
end
