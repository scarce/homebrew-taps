# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.196"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.196/axel-0.3.196-aarch64-apple-darwin.tar.gz"
    sha256 "c97b25d6b5d2ffe98a613a89c46cca7fe04acf2930595a249a7567eca7cadf34"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.196/axel-0.3.196-x86_64-apple-darwin.tar.gz"
    sha256 "69af13eea362858755f151a4a3621ed2d1bbe2f80549c286226f35b573ba980f"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
