class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.2.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "5a26a9c8f100b2c2b4f120d0e7a23ecc1db3af26b0753917e9d9decfb86aecb3"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.2.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "f0dc42406e49c4c5626784bc6138ec80aebd2f8c026f5399476a4eaa00596344"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.2.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e49694f20a56e48e47df0f330e09e43532aa1c201b6685980b6c2f649a39187b"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.2.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6dd80351029a2aaf62c4a76afb81860349dd33b5caa73bd86637d45c63cb99d4"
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
