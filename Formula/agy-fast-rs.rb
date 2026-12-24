class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.11.0/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "9a7ae4db736eb86dbd0869a8435cfb8f9659c1059a02004bd8863df23ab323f4"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.11.0/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "70b5899fc6e071361233649b1cf3b7ef18ac1589e5ba06e471f6890e019f9ae1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.11.0/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0fe2699a04f555617eab79a00e2b248c12a85f79085409e861cd1acca043a419"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.11.0/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1cce39e238e3ddd755930b1a1833ef8998e40d4ad7b1d663e252e6ce5c5d004a"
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
