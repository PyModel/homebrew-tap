class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.16.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "79819ff3751e46e585a19f563c102ff86ed828d5f1596ac36053aab9083ec003"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.16.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "033b52f14c13ea87a68e828f10c60426919a3d565d8a4b82a03ebe21ddc480b5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.16.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a381521e44651a44bdd3e45b356bc9bab08843753a51876a923dddb7888fb499"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.16.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c22312d90d61f375d08aef082fd18c168b888da0b52bd9ecd7a59a9bed35318e"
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
