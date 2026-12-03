# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.175"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.175/axel-0.3.175-aarch64-apple-darwin.tar.gz"
    sha256 "2492eb66b1b5e7e6cf6429384e386b6d3806a36302d2dad1790fd9412971de8b"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.175/axel-0.3.175-x86_64-apple-darwin.tar.gz"
    sha256 "4c4dbfc652eed6d2fe2b844faa424db2ecccd0c084dbbb9c16e12647b2167262"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
