class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.4.0/macvis-v0.4.0-macos-arm64.tar.gz"
  sha256 "4df6dcbbe5b88598d0b863e0faf084285096e99a3d25beff58fb0bb61f84a800"
  version "0.4.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/macvis --version")
  end
end
