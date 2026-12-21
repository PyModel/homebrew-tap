class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.1/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "af6694511866c12137e627509d3ea3ab58573a30d4574a712185468b240ad575"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.1/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "b6fcdf9b17acfdba3880782b18c89c6937243269ae3e3cce25d8f9da844ca543"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.1/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2af176a55ef0836366c0765a2c5be90f531bb76f43ab93b679ea5fabf8b6fce"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.8.1/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "766d5cc31ab9d0d583f43adfc0b41917ef21b01e79883a8f907720e0f29b0e5c"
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
