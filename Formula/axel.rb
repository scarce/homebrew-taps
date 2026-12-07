# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.188"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.188/axel-0.3.188-aarch64-apple-darwin.tar.gz"
    sha256 "91ebcf782798d93d4ff6d319174d63802fe3e0801e5bc762a84c3efeb38dade0"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.188/axel-0.3.188-x86_64-apple-darwin.tar.gz"
    sha256 "cdef45aa917902cfd4705cc62291168164ff419e7aaa6889f92fc04b7f526ff0"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
