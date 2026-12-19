class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.6.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "41bdbdeb0b8a5ba634931070234a910c8f9186e1128422b92c3ad59543761310"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.6.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "b1f7bd77a64caaecbe0afb0d79adf579bbe64a4086b037fd938135e251c59d09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.6.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "59513e272398202d59a61793347e79721f3d4d6c9eb4365b9d2ef993016470f9"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.6.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3ae40e8a59fb6748af7891b2297bad6ca33b602f66343fa3becbb954e327d63c"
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
