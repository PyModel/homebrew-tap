class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.10.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "65748572a4f93b6efe6cee149cac0ea0671bd865a0838be8700eebc23b1d23e8"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.10.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "8bc42d24601d71ca52de3ca8f6fc610b25847526503ed7ee3dc1b1b3f22b69cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.10.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8f54041948d9ad340e29cc7377405fc0110ceb2c36e3d9ec736609a8caf21da"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.10.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47cf559f6f7112c75f8c7451566895aaa6a3d6ff692dc02db370ca6cfa5454ab"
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
