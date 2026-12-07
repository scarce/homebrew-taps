# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.189"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.189/axel-0.3.189-aarch64-apple-darwin.tar.gz"
    sha256 "01a07d07d9240533962f261b12e91066129a9fa275e72cae4492af02a230255f"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.189/axel-0.3.189-x86_64-apple-darwin.tar.gz"
    sha256 "a319346246006fabaad274eb2ab407ef149ef497e633354d34278f90b9397a41"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
