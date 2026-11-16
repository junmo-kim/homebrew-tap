class Aneembed < Formula
  desc "EmbeddingGemma 2 text and image embeddings on the Apple Neural Engine"
  homepage "https://github.com/junmo-kim/ANEEmbed"
  url "https://github.com/junmo-kim/ANEEmbed/releases/download/v0.1.1/aneembed-v0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "a06414bf1c7e0caeda770fcdde4193f1eeca01d73dbff88cd42d634762f793f4"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "aneembed"
  end

  def caveats
    <<~EOS
      Install the model (about 900 MB; compiled once for the Neural Engine, a few minutes):
        aneembed models install
      After upgrading aneembed, run it again or let the first start recompile:
        aneembed models warm
    EOS
  end

  test do
    assert_match "aneembed 0.1.1", shell_output("#{bin}/aneembed --version")
  end
end
