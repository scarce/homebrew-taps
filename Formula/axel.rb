# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.199"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.199/axel-0.3.199-aarch64-apple-darwin.tar.gz"
    sha256 "44989ae67df73e082283b073cea73ebc0783f4694b1b7ae8cc409170c641997b"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.199/axel-0.3.199-x86_64-apple-darwin.tar.gz"
    sha256 "b0d34f495f3e6ec359e378744a738ab1d1355bdc10b10b3f09decd13036e271f"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
