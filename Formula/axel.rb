# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.177"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.177/axel-0.3.177-aarch64-apple-darwin.tar.gz"
    sha256 "81078f007ffaa7590df545916f0928b86072e0446467bb13578c5111f34efb36"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.177/axel-0.3.177-x86_64-apple-darwin.tar.gz"
    sha256 "3650a2e088d25f9fd1c7fee26b8b8fc8c364a03e8c12c9277931f7aec7c55322"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
