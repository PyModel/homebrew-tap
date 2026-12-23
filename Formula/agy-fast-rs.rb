class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.1/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "67df024658d4d416305afd477815880d05b5e888407e52aa2b9d66544b4218b9"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.1/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "1646729d1d9c49bc44b3303d213e9cbc5c91059df965a74394fb478d4f2036c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.1/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f3c4a728cc045e35be77cc396bea003ca6db904fbf73c989dd5db443146c8fe"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.1/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c0333dffa4e23aacc612b81f56741e2ebf8960aaa67159a632d18920916758ef"
    end
  end

  def install
    bin.install "agy-fast-mcp"
    bin.install_symlink "agy-fast-mcp" => "agy-fast"
    doc.install "README.md", "CHANGELOG.md", "LICENSE"
  end

  def caveats
    <<~EOS
      Install and enable the Antigravity plugin bundle:
        agy-fast install
        agy-fast doctor

      The plugin has its own copy of the program. After an upgrade, update it with:
        agy-fast update
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy-fast --version")
    assert_match "agy-fast MCP stdio server", shell_output("#{bin}/agy-fast-mcp --help")
  end
end
