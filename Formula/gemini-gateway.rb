class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.5.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "7fc4daceda53fd28ba557fcff04d03d21b80d94f71020b4e6cd09cd2f9954a1e"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.5.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "991a75fe0eec8b9055dc8d0b7f924865bdca6d0a16e3b93ebac944041896b261"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.5.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90bdd64f6a7b8f15568fe9641ee1aa78491449f071278b3b57eff3f401b1937a"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.5.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0eb4543a82178548639f80530638c9f5cc079ba764ebfbb2c61228267908148c"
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
