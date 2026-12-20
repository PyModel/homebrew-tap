class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "189eeae1e718af77de93f83ef0ea6f236fb924f8a67d82fd9c71134066b8ff34"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "5cf66398ec25f257ebacae7ba22998433a730e805a2b7572ca61a4cdefcd54f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eac143269bd7e26fd25bb6d07be807702a1000621a8de355dd7cb64d54e87b6e"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.7.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c2e656f55e2f3cc44bb847268ba5995453f73a91acb8128c2df58938a0c813d8"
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
