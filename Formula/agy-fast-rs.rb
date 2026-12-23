class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "93be4c5464250629ec29faa76c27b97489a879477f64293762083154358d8499"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "4473c30a1342ee469101fa7a4ab903d461c374fcbd6f781bda13891f560bfe25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a508641ec6328ebfd6e43dd21aaa07b8e394125e2df508c9a5d598b4d8db39b0"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.10.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "638e599b4e0824f428097a01907594fba381b12d5d2c9de651e133b0f050155b"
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
