class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.6.0/macvis-v0.6.0-macos-arm64.tar.gz"
  sha256 "8143d36932059f04988b9802d7c8b3c507602e25f30d6780bcc64bae124e4959"
  version "0.6.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/macvis --version")
  end
end
