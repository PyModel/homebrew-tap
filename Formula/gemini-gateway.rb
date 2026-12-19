class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.1/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "1c21592d3998a62648e5f4012feb2f0b7f1f4ea5123252598d880f9701441f4f"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.1/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "2d6fc30cf23e84e864d2dead06d77d990e7e580b6249786282d0340b9f887b40"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.1/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90593de78d6065e7da9518d3b212cace17894357e13ec7fea6768fade8ed12b2"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.1/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44e6de5a0526cb5ffa123bf8c99d90586da757bb2ccee5e169841b8d6268df43"
    end
  end

  def install
    bin.install "gemini-gateway"
    doc.install "README.md", "CHANGELOG.md", "LICENSE", ".env.example"
  end

  def caveats
    <<~EOS
      Configure your Google OAuth client profile before adding accounts:
        export GATEWAY_OAUTH_CLIENT_ID=...
        export GATEWAY_OAUTH_CLIENT_SECRET=...
      Or pipe a validated JSON profile into `gemini-gateway import-profile`.

      Quick start:
        gemini-gateway init
        gemini-gateway start --daemon
        open http://127.0.0.1:47821/admin/
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gemini-gateway --version")
  end
end
