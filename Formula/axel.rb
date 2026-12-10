# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.201"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.201/axel-0.3.201-aarch64-apple-darwin.tar.gz"
    sha256 "078f0dbde92727119a3915bcd6155ac91d9d00285730359f7d8d1b7341fcadc5"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.201/axel-0.3.201-x86_64-apple-darwin.tar.gz"
    sha256 "3e23fb0fc97e9248e7b94e0ad95eede34fefcee3581cf921cb4d82fb5fbbe051"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
