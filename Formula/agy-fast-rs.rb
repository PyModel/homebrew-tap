class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.5.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "207055eaaf1584839f6737b376558b86dd9db7dd6a64f552af333f2d331b5ebb"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.5.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "cc357c6fb0a8e7aeeaab55dcdb2d28af402bb56f72c14412f208136d0d2e5733"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.5.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f095d08c8397b95fea2c5e012e33f04bef05ed4baa674fb0e2b1cd89e29fd31f"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.5.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d925482d62d9f7e4b92096a393d06c38c6e3e102626217c522b02c3420130706"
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
