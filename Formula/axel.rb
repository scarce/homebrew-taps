# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.195"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.195/axel-0.3.195-aarch64-apple-darwin.tar.gz"
    sha256 "3ff26c67fec3f1c83ef981573112ac62be012ee1fceae5135bbafb345f7eb603"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.195/axel-0.3.195-x86_64-apple-darwin.tar.gz"
    sha256 "3ee954046b68b9080db39579eeb2a2caf6b0e1a27b77fc57b1765b00008d0596"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
