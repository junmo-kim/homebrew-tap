class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.3.1/macvis-v0.3.1-macos-arm64.tar.gz"
  sha256 "2a7219c8f91eff66bb51eac1fbb7dbcc7e94fe9bf03ff9c3fa3ce136993a64fd"
  version "0.3.1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/macvis --version")
  end
end
