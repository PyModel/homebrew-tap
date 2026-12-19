class GeminiGateway < Formula
  desc "Pure Rust HTTP/2 Gemini gateway, OpenAI/Anthropic/Vertex API, and MCP server"
  homepage "https://pymodel.github.io/gemini-mcp/"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.8.0/gemini-gateway-aarch64-apple-darwin.tar.gz"
      sha256 "f67499d78669bcfde86f174722be6ac262d0a51443a4f4f5cf3c55d16207ac97"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.8.0/gemini-gateway-x86_64-apple-darwin.tar.gz"
      sha256 "9f669e550cc1377fe291c79fd1571c5ef999df263b61a953c3118b643e1b315b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.8.0/gemini-gateway-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ca154f424c21dce5a6d440be65572487ba2655cb7a8601411e70d9e1f1daf24"
    else
      url "https://github.com/PyModel/gemini-mcp/releases/download/v0.8.0/gemini-gateway-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1ddee01cdcdc0b694f90400f1eeb2b7a788853200c87f7e3fdcde2cf2777c67c"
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
