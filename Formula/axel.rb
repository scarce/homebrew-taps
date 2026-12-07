# Written by the release workflow in https://github.com/lgalabru/axel; edits here are overwritten.
class Axel < Formula
  desc "Agent orchestration, designed for Rex"
  homepage "https://axel.md"
  version "0.3.191"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.191/axel-0.3.191-aarch64-apple-darwin.tar.gz"
    sha256 "18e2806f4a6655d9b79a84010a780a26e492d608c86837cfae3b8d21481d753e"
  end
  on_intel do
    url "https://github.com/lgalabru/axel/releases/download/v0.3.191/axel-0.3.191-x86_64-apple-darwin.tar.gz"
    sha256 "386500e54dfc68bb1fd095ed9ee352069e3dde309d55db609a3213c297f93154"
  end

  def install
    bin.install "axel"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/axel --version")
  end
end
