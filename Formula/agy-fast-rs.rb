class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.2/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "1902e29a162b5107195be256312f5d2e014fe5ca606a9e1627d8d48fc2610c2e"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.2/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "2e40f6d959f34665f02100a92be5f9da0daa873c88d66b9825f417be00aa2be4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.2/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c65e866470a04e1104cf083aa5ecb1b2a5902356124a1680d11c17a4074a457"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.2/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1fbbf49df9c66aea4bace1b63ee8b1672d55b44bcbbfddaf71c8878a0d9ff916"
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
