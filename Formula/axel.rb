# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.171"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.171/axel-0.3.171-aarch64-apple-darwin.tar.gz"
    sha256 "27a31f0ecf573b1dd2a664b0821e019d351e1fce5758d120a533b8e1eb82bab3"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.171/axel-0.3.171-x86_64-apple-darwin.tar.gz"
    sha256 "1415512a127f10a268aef890d28d7ab3720f6a7a792a75e2acd88227f5c4f62d"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
