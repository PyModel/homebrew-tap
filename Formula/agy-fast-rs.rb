class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.4.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "493a081b816f6d09ec60672035ac1718d8e7a3e877ad4f4fed4ac7eb029e60fb"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.4.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "5d89e961d4fb857f6a2055e32e5c95e0957e5ceda27bd774a4db715c2bd70897"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.4.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fe62a953b8c61c198b7159ff48194788183d4771d7026ac2cc74040073d4364a"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.4.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfce3c40436c04a9c7726d822e11707b264fc4f4b1f89fa5cc768d998acab82f"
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
