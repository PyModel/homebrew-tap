class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.2/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "43782b81077820347215917f2e0f6f3250544630c9b65f545b0620c400b46437"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.2/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "ac540a209ca4d848cd63f037c4f13ad30b14868dbbbac9d3dd4e97d9ea7fbb2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.2/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2e3f2ccd34dc01a2e0a5951b466a419ace4d5fc49ef717712147a2652a99432"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.12.2/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89d3b65656d52456844e26b84ff9ac6e72f6c087c4885e5aa92a6967daf6ad9f"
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
