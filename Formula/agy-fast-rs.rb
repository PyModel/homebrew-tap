class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.13.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "c84fbf0b7eb46c837342bc36f69c78ed14fef83f9584385e8bcf8f687569d437"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.13.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "db3c7c63c9017c5888b4fa93149672221bbb5d51b85b2796deb6b70e0cb0342b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.13.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64519518f6305683cc3d31fd34fd159e86bc426f9ec3294bcd3163ec374a040b"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.13.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc3de89ed9b0b28cbab8e45fdf337a52345ad08f401194627c23225bb2df9333"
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
