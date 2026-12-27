class Omlxtop < Formula
  desc "See live what oMLX is doing on your Mac"
  homepage "https://github.com/CharlesJUDITH/omlxtop"
  url "https://github.com/CharlesJUDITH/omlxtop/releases/download/v0.1.0/omlxtop_0.1.0_darwin_arm64.zip"
  version "0.1.0"
  sha256 "c051230a787bdbd0785246e6732cea7d3fce4b16dbd0ff918a303dfffc687cd8"
  license "MIT"

  bottle do
    root_url "https://github.com/CharlesJUDITH/omlxtop/releases/download/v0.1.0"
    sha256 cellar: :any_skip_relocation, all: "0f16d015d1d806fcd35ec2a9f7d73ba9803d98a6f9f18aa9c458d09178a5b2ef"
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "omlxtop"
    doc.install "README.md", "THIRD_PARTY_LICENSES.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omlxtop --version")
    assert_match "SAMPLE DATA", shell_output("#{bin}/omlxtop demo --once --dark")
  end
end
