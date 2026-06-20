class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.1.0/macvis-v0.1.0-macos-arm64.tar.gz"
  sha256 "a4c67f3130c33a097ea833516e8d04dc853a935c2303c23ee3fc78fd0b97e9d1"
  version "0.1.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.1.0", shell_output("#{bin}/macvis --version")
  end
end
