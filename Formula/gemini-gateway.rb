class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.4.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "7f38927ccdbe8d8a649563d38d329cb1be61c0047b9fb3942d0d8656e72ca7c1"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.4.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "917eda930a16f21536e5c116567fc9b38bf9e5a3b653a840f521a52a9a956451"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.4.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b8cf40df3b172584acd85df11543846d795688e8cfe6aa00f88f4c0b9fb2291"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.4.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9416ef95cd488d176de06b49d7c1494b594075ffd06ff631f1ee665db29c9915"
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
