class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.2.0/macvis-v0.2.0-macos-arm64.tar.gz"
  sha256 "8e9514427e17e1b42ede31b23429c5492312e3e70d0399ce17b783246d9e32ec"
  version "0.2.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/macvis --version")
  end
end
