class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.17.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "ffcb6e04efc7d7a2b93f3ed662424e06dbe61492351e9cb26ad4c11c910cb03c"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.17.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "ef366ce2b865e9a58ed4b8019952bb9d9391ac42ab626d06148bdeb931829206"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.17.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e7c0555f0294f4afc34c2887b04fac3e362308fdb0f0325f4e9906dc93ff19d"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.17.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "850e534f0a25febde7a365cc6665be65d9ed72528f1a344dd24423336add66c8"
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
