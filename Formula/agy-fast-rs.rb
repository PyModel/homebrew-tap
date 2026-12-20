class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.1/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "d4153f61d8bdc73488a14f56b0f4fe561c8ce088ccecd74d4d9e01d05fc0e708"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.1/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "041ca3a42d3cae2e0089f9a1642af4dbcd86c10a174fadb0506d0e95df0c960a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.1/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d87121486fdb697470af158ea38dd8509aa4052a43972c84cdc6492f13b6c27"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.1/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5effb89add7a6c03230d641411f3bd82e70d8d1cbd243a946f43097c66977d18"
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
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy-fast --version")
    assert_match "agy-fast MCP stdio server", shell_output("#{bin}/agy-fast-mcp --help")
  end
end
