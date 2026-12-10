# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.200"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.200/axel-0.3.200-aarch64-apple-darwin.tar.gz"
    sha256 "16bd0dc2b04d371a0ecb0d13c3e6069a86127481efb3c477a5721d68684a8d39"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.200/axel-0.3.200-x86_64-apple-darwin.tar.gz"
    sha256 "37a1c903f3502b068957e810596135b76624578dd0465d0652c98f2767644b9b"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
