class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.1/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "0eff9212dc65cfb41e83e681128662c8b43341199f6be1a4a613ef41af6cf72a"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.1/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "5318af3b164e61f58efd427831705c706f4e086cce76aaee9e3968e9833dd4b1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.1/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b67e71cb8a6138498972019a36e5ff1c22599072cdb7880a0671a8ed9da1d37c"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.19.1/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "57422924f3f47c3a6b9016d5c79d0d0e5bc98e615d5a4a714cf362fdacbca5d4"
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
