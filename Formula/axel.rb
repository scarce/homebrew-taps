# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.178"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.178/axel-0.3.178-aarch64-apple-darwin.tar.gz"
    sha256 "f733d0242aaf702a742a5e72649900e05b0df22d72e7c6a04ef48905b1fd7189"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.178/axel-0.3.178-x86_64-apple-darwin.tar.gz"
    sha256 "ab53ee5109245565a445c22687b40df89845fdfb8f0a8aced83db7189f395732"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
