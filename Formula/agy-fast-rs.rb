class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.3.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "31f822e67774eea6757c9eb419a46224ee5f28c7070cf61553184a98476b8342"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.3.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "ccb4798e47426a71af5d7673aec97480b7efc506e0312d841e826f592e49f1a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.3.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81468c8ce64203a1722a775238cc951f35f0bee80eccf36f1a3a22252135d787"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.3.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "debabbd774731a8f3b5f229cda62ed96f831b36fd179fc129799ac8b88f2c652"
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
