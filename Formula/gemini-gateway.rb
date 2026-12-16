class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  version "0.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.2.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "5c47e352094c4a81bd2a178a3e82c1022cf8ff1b823727de127fbd6545b8e1e3"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.2.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "56c5b8b536ff679124d1863fdbc008c71fce1ede29ed7d3585ede5af992b4606"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.2.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f406c95c93da33517a2ee0b6d71d8d019b53495f169800b368b6e19e86baf71"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.2.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c12acdbbcfd28d19ae940819816999a013b95f66a63a2f77277861cc0ac4781f"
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
