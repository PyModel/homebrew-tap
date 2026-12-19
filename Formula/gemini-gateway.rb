class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.7.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "b959f552cbad2ad6fa63cf36ecfa68e3ba7a3538c57bf5addc886b0d3ede12ec"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.7.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "38acea1c952cb0dd6d6fb684beffb1a7f0458c84a36b872b88076128a37f4f61"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.7.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "db6bdb33a5e35c6832e4823d318bf516a02adfe5b3811e39f22caedbfd03818b"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.7.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3990e4c30cef89aacb7d4d66f9b4d82aa3c2ec9ec72054a822eb5ca74c696d35"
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
