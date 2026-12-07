# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.187"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.187/axel-0.3.187-aarch64-apple-darwin.tar.gz"
    sha256 "3fac1103f7e10ce717d496f92f1229fbe9cd106ea0f160550ea035204afaee38"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.187/axel-0.3.187-x86_64-apple-darwin.tar.gz"
    sha256 "1ba7e3f84eddf6a0140a8b624f3ee60ddde70414fd1233daa64a2853ba14d695"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
