class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "bfa8b7c5d9c88ab3ef3245d1e9cef5548509025c057b2f83927ff59497f65a28"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "5a50a8729f2b46b5e6dfc085e651c3a40e0751e93ad29dd79e2af458c2dc4ad3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11e6954652d49050c68326e31561ecb853df5bbf1af6c4150bce0c3f33f26e6f"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c82de0eb3a803880567baacd3442233a380f75eb2454b3aa194d27fe0b2598c5"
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
