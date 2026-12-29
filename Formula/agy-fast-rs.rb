class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.14.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "04fad64400a48e7de614a55126cbf69fecad8eeeb13436d36cbdb677e6e44a5d"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.14.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "faaecd3cdce5d5cf361d40df6df4234196db4ad66d28d236b3d5e159d4514e48"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.14.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63cb4b710553562d2c9e18382f858cf4f2b92feadc61275f37fef00f57e053c3"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.14.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d4ea31186bf1c53ab0e6505e3ed787ee4d346a1e0b99c23a5bfb8aa769ccd36e"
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
