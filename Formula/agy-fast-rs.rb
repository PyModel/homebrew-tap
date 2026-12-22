class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.1/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "f68788790515171040f51bfa5dc07d24abc9d9a22f59e8030d5d26932e9db37d"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.1/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "bc1c8ea2f64e51040a7e1441975d5319969b83a28511002107f644a92b7e3c74"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.1/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d9d119fa9c74a4e279c5bcebacd101103b50585f2b7e8d9290dfeaab78b62c99"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.1/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c0e88c6dd4d3e4708ba01bcef4648737f6fd75fbccb16c6abad88d30e541c0e"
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
