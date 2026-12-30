class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.15.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "ec31ea25c478d931ca2627fe976a1a910392950fc4e78b2fc11d074f6ddcb7a1"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.15.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "f7155ae93252f172fcc2b2a7c82ffbcc74ef40446a0d64f4d98952ee5f080a18"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.15.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28905d99011909a29fc3cb7f3b257f8b312edd4789276690c9f1f42f24c2e989"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.15.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c126ad37018617ea719f5f83ba7d980c5dc5f88e7aed8a92d666d8a2e084f94f"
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
