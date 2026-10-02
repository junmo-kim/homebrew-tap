class Macvis < Formula
  desc "Zero-token, on-device vision for AI agents — OCR, pixel targeting, face grouping"
  homepage "https://github.com/junmo-kim/mac-local-vision"
  url "https://github.com/junmo-kim/mac-local-vision/releases/download/v0.5.0/macvis-v0.5.0-macos-arm64.tar.gz"
  sha256 "47ee2376301028554d62dfd77592d940ccf36d285b31149d424df2768950922d"
  version "0.5.0"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "macvis"
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/macvis --version")
  end
end
