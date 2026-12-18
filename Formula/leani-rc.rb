class LeaniRc < Formula
  desc "Lean, state-minimized Ethereum indexing node"
  homepage "https://github.com/smart-byte/leani"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.4/leani-v0.2.0-rc.4-aarch64-apple-darwin.tar.gz"
      sha256 "1beae938214994cd34abbf24539ae2de876e5dff3fbacc68d5ee19a94be1a074"
    else
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.4/leani-v0.2.0-rc.4-x86_64-apple-darwin.tar.gz"
      sha256 "4afeb0e44007c4ad8f34e02b97ffc7828ddd68b6e03e71dd498dbdbf1ce1890f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.4/leani-v0.2.0-rc.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "65476af5468e3d66e4b70f66fe97124860fb4a9075ae4d310d8bf4d71f1a38dc"
    else
      url "https://github.com/smart-byte/leani/releases/download/v0.2.0-rc.4/leani-v0.2.0-rc.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d6db4e5cbd1e0d81cb5d4b97edddcca4f2bd75ee5553a1d93129b5621725b30"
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
