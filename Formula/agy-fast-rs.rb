class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "41b4ecc8d6d2ef6e6b496af8f6f8f9f76099d4ab319df0d2082278f306f76244"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "619df94b28753a41818791cdba1815d428133b5f09b2e0ca5f0b6c1d758080b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cea8dc7621745afea59c5a01eb5a024bdb635779da4d8cd45732bc7ca9324b6b"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89cbb896bd5b521dcfbe09baeae09993dc235acfaa4138c5415cb1928c4672c5"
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
