class Anerun < Formula
  desc "Local embeddings and decisions on the Apple Neural Engine"
  homepage "https://github.com/junmo-kim/ANERun"
  url "https://github.com/junmo-kim/ANERun/releases/download/v0.3.7/anerun-v0.3.7-macos-arm64.tar.gz"
  sha256 "1f9ad95e6313fad934f8e6e214697c97bc6b7bd2816d922198faee6d54f42daf"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "anerun"
  end

  def caveats
    <<~EOS
      Install a model before serving it; it is compiled once for your Neural Engine:
        anerun models install --model embeddinggemma-2
        anerun serve --model embeddinggemma-2
      Decision models (valen-*, glide-*, elephant-1) need macOS 27, Xcode 27 and the Metal Toolchain.
    EOS
  end

  test do
    assert_match "anerun #{version}", shell_output("#{bin}/anerun --version")
  end
end
