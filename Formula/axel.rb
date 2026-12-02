# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.172"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.172/axel-0.3.172-aarch64-apple-darwin.tar.gz"
    sha256 "f12ea6f5a578555ba72226142e74b8302676d23e93c049b9c91ac322ee42a5e6"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.172/axel-0.3.172-x86_64-apple-darwin.tar.gz"
    sha256 "9c587f1125f59c39ba8229a58d7cd26716564296b7d07c00eb6be9b3fc354255"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
