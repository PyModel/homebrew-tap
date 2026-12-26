class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.1/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "d09e7a7a9335a853d6d74118f71814772e2499a540699e739e313c8c3b089c61"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.1/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "524d57ae113ab4b37864ae6b64193abed0ee601749385b872404e7642c00d35b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.1/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f78611ea2678bea5fe148ae1f561c756d290972d9659049c629240ede308c955"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.1/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "511c4ff5f2879e34cd25d911fed4dba95dc88ea260d0f68b1ac97ebe90662682"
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
