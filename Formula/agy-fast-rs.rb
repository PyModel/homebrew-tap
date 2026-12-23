class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.2/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "295b77fdd821f0d7a3a7bfe34347aaa20dcad76301f9d948270c1a14455df3f0"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.2/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "bbcc27e38f59e658d2274ff89d3a90ad8d37b84ed13683370f6faaf53b4d6bca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.2/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ad20400b4c6cba66da333c24d7386c0fd52b41a119e40a1e0d4df75e1f938470"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.2/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f8f917f1c3ea27531e2a0eb43e948cf22f7496785c95afe4c7c558e177d303f"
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
