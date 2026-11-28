class PythinkerCode < Formula
  desc "Terminal-native AI engineering agent by PyModel"
  homepage "https://code.pythinker.com"
  version "3.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.1/pythinker-code-darwin-arm64.tar.gz"
      sha256 "51a41c85380534a8ffb7a27d781418048ae64078fad8cd0681d0e96cafb12e98"
    else
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.1/pythinker-code-darwin-x64.tar.gz"
      sha256 "7abccea3f96b6bbad6d1e3d74d0733616830fda5637643245c33a61c2fffd5b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.1/pythinker-code-linux-arm64.tar.gz"
      sha256 "cb46c03be55718647b365d0073eec04ab8c7c30d9256a40a17fcd926f552f884"
    else
      url "https://github.com/PyModel/pythinker-code/releases/download/%40pymodel%2Fpythinker-code%403.0.1/pythinker-code-linux-x64.tar.gz"
      sha256 "82e11e859014fb72b2058c3bccf43f3d2e4471fc4169f55f9348b1e027f8dd86"
    end
  end

  def install
    bin.install "pythinker"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/pythinker --version").strip
  end
end
