# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.198"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.198/axel-0.3.198-aarch64-apple-darwin.tar.gz"
    sha256 "57ada652ac22e5da52b21dfbf3869f5448703702e49f211f1541889fe26c8be0"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.198/axel-0.3.198-x86_64-apple-darwin.tar.gz"
    sha256 "fd728438aa93a245a8678821abcb0cf4858111ab5b3e0fcfc436260d57e7712e"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
