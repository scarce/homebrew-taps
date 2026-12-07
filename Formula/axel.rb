# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.185"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.185/axel-0.3.185-aarch64-apple-darwin.tar.gz"
    sha256 "4d47b73ef3671182e0f9ab37445bbe1f2042ffbce0666783aba3c18d1e3e2ef3"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.185/axel-0.3.185-x86_64-apple-darwin.tar.gz"
    sha256 "5512ce7aa7ae29f50578e677878b3433f4cc87fbc5bf3a18dd5d5c6528f3a5dd"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
