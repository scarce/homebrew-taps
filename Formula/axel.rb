# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.174"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.174/axel-0.3.174-aarch64-apple-darwin.tar.gz"
    sha256 "bb1e74a808fbe11541641d7a5168c4a0877e25752a1bc7afc9d7f1b94a483cc4"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.174/axel-0.3.174-x86_64-apple-darwin.tar.gz"
    sha256 "6b4666dc3f7b5da7c6c66703fed83c6e2a548514085bfcfa9e5aa45289a03219"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
