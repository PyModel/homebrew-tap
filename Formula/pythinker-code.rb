class PythinkerCode < Formula
  desc "Terminal-native AI engineering agent by PyModel"
  homepage "https://code.pythinker.com"
  version "3.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.2/pythinker-code-darwin-arm64.tar.gz"
      sha256 "78dff7a4d0d263ece00b9b0c1018b26e4b9a92ea50ef2b9247aacf2c69ecd70c"
    else
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.2/pythinker-code-darwin-x64.tar.gz"
      sha256 "8eb0db607662cba3ec42c022d0a303d0c6648c562f4f198d51acc2553a5d6183"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.2/pythinker-code-linux-arm64.tar.gz"
      sha256 "a5d6f673356ddea44ec9ca9b9b8a196ad27ee20cfc689e6aa901b7fb440bafbb"
    else
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.2/pythinker-code-linux-x64.tar.gz"
      sha256 "a88c55332f15506faa88fdd5a18a6ba6854901c785211154731695d9d89f100c"
    end
  end

  def install
    bin.install "pythinker"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pythinker --version").strip
  end
end
