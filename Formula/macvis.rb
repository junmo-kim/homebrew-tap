class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.3.0/macvis-v0.3.0-macos-arm64.tar.gz"
  sha256 "5eee7649634bf8065197fda83473f73daa557d614b53b6b526b37261ae40b2a7"
  version "0.3.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/macvis --version")
  end
end
