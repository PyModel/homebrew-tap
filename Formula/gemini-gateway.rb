class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "867d01cec62431e39daaa6406fce5e0f30530e6a0f3ac5d2d5c4083233dcc6bb"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "fa67902223558c63e4322b9bd9e7b5839ea9aa9d0323cf24bfa91f1579576856"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4652bf2c077140e9fbc849d5e0786495c4502ccc1997d45f9c0a951fd5b52182"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.9.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8dfef025aa1549e6525d4661b738577741c8f2ff072cf9b67596bd48a10a0faf"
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
