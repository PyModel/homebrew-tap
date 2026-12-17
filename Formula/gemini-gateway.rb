class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  version "0.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.3.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "ecd7df681fe83d574a2265e86c13e192c539fd1da4eced08d1675c7ae9fa4056"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.3.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "d519e0113df93d6e6de0f31db8f9c5f47eca813035d19b1c21dfe5c052927e9d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.3.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f0c29e26a107af07ba53447df5270871172f914138a4f32bcff52b6c7513b09"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.3.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dbc953870076d589310dabda52faf66e33bd46b99e3ba3ae8250a3db5439ff2"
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
