class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "18744a307d5f2ee27221d4d713563c070e359ea70521c814904d0940894b2da5"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "72f59c4ca9e8377ffeff0f596b8f0f280e859323b42ad73ddb75d9fb17a7d55d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fefcbe5e8d2defdb44471e691d5494ae2659ae51024e043ad8c8f60d103aaabc"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e64ff58d0738cdfebcd6fadf8515115ad487fc1def6178335885ba7a064f1d1"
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
