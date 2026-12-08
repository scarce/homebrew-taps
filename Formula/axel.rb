# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.197"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.197/axel-0.3.197-aarch64-apple-darwin.tar.gz"
    sha256 "b630346b2cc2123fbc4f67c3d9725d51711fa3d387549660c90b920da430290b"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.197/axel-0.3.197-x86_64-apple-darwin.tar.gz"
    sha256 "54d9479a3b717ec5ef93990731b2bfbc865a948312f54e54f0bc47c38c99b3a1"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
