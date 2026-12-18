class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.6.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "3e41887d438250f2b16726d38438d11583011a2468bd41cc9a8774ff2c09c240"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.6.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "6f901a1ac85630cb755d04346b6e61cab2dd9c814f5d7c2d11f9f44b74b9470f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.6.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b941c1e4eb1a20be295c05e267cab0ee2ed23cc65bc991b547efe3db0284f758"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.6.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "749c982af3c126b712b78e8383aac4e8b607ce8890505edac23c8e7f904bce46"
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
