class Omlxtop < Formula
  desc "See live what oMLX is doing on your Mac"
  homepage "https://github.com/CharlesJUDITH/omlxtop"
  url "https://github.com/CharlesJUDITH/omlxtop/releases/download/v0.1.1/omlxtop_0.1.1_darwin_arm64.zip"
  version "0.1.1"
  sha256 "24c83e0cd71e753a9e654b469d08c937dcdc9b2337606a3817befa4717de15f7"
  license "MIT"

  bottle do
    root_url "https://github.com/CharlesJUDITH/omlxtop/releases/download/v0.1.1"
    sha256 cellar: :any_skip_relocation, all: "8006a766b7c2eff490c09b647b2cf38afb3dd60218ec6c5a64831b4db0a4019b"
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
