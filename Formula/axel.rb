# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.176"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.176/axel-0.3.176-aarch64-apple-darwin.tar.gz"
    sha256 "6bd56e3b73fa2ed12998cd6f00b97a83a8e5e54998f959c2df122376bc0022dc"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.176/axel-0.3.176-x86_64-apple-darwin.tar.gz"
    sha256 "fb640aa35988f1116186125c37eca2013f0c33e818f1130bbebc2da149e3ff29"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
