class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.18.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "bd20f64dc1b0b294d5a95bfcc814fdc33fa8d49a22fd35c0b7c7090084429907"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.18.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "995febeed3f19bafc9b4392bd5045a214495014c0008e8c266f090b94b8db629"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.18.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5273f4baef258be42eefe409986e67171f4be713aee33e68f933e5fd51a21201"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.18.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3390f53b35d7e5caf1fa307c0bbe6f6123fdf3ba266d5eba8606265db8d764aa"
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
