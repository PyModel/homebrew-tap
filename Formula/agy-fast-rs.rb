class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "1af6b707039322c88da10411b02d1be079ee679ebc40b04e7caa8993ab5a30d4"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "32523bd4b1bf4b3d47cd7562cdf0551974db0bc5864c4a87cb1230d141bf8f00"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f4c3129cd419e9ee98791e6daf60edee31f359047599725df8953e4e0bc10d06"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f77cda16e9dc487191f0b8215467d8605b5f4238f8f72f1c99f264bdcb980bab"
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
