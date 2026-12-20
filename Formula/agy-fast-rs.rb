class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.2/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "b584e2358c5a90be2efedbbbe95a5da179f67d4c35f01572c04591793f078388"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.2/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "5062764535ea20026f241b064c6a104b51df376b30f8d498b4eb923802acf609"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.2/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "75fe35f322ca033824c138c64d2f94346bd5b04c49ae0040f536d273141e28cb"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.2/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "204ce9638a5876a08f0ee38404f59425de495f51130f6082ac6ab11c96c63a40"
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
