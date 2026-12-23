class AgyFastRs < Formula
  desc "Pure-Rust MCP server and CLI tool accelerator for Google Antigravity"
  homepage "https://pymodel.github.io/agy-fast-rs/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.3/agy-fast-rs-aarch64-apple-darwin.tar.gz"
      sha256 "650b963daab2e322500e1c1f37b9b2c24296059a6cb57e59fc08fc28d27d74be"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.3/agy-fast-rs-x86_64-apple-darwin.tar.gz"
      sha256 "76499ac1e0690d59a64928c1743654675372434a6234b4c2be8938e96a331afe"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.3/agy-fast-rs-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73ca9fa7c92647bd229383615abebb3ba414465054245a51138b2ba72112c3b8"
    else
      url "https://github.com/PyModel/agy-fast-rs/releases/download/v0.9.3/agy-fast-rs-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a744fe9ac27233fa36ec0dbab990d5ee86823ee6f73ac8619ceda0cf6c65d00f"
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
