class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.6.8"
  license :cannot_represent

  class PrivateReleaseDownloadStrategy < CurlDownloadStrategy
    SIGN_IN = <<~EOS.freeze
      Flash releases are private. Sign in with an account that can read
      https://github.com/PyModel/flash-releases:
        gh auth login
      or set HOMEBREW_GITHUB_API_TOKEN to a token with the `repo` scope.
    EOS

    def initialize(url, name, version, **meta)
      gh = which("gh", ORIGINAL_PATHS) || "gh"
      @token = Homebrew::EnvConfig.github_api_token.presence || GitHub::API.github_cli_token(executable: gh)
      headers = ["Accept: application/octet-stream"]
      headers << "Authorization: token #{@token}" if @token
      super(url, name, version, headers:, **meta)
    end

    def fetch(timeout: nil)
      raise CurlDownloadStrategyError.new(@url, SIGN_IN) unless @token

      super
    rescue CurlDownloadStrategyError, Errno::ENOENT => e
      raise if e.message.include?(SIGN_IN)

      reason = e.is_a?(Errno::ENOENT) ? "No file arrived. If you are signed in, check the network." : e.message
      raise CurlDownloadStrategyError.new(@url, "#{reason}\n#{SIGN_IN}")
    end

    def _curl_opts
      super.merge(secrets: [@token].compact)
    end
  end

  livecheck do
    skip "Releases are private; scripts/release.sh updates this formula"
  end

  on_macos do
    on_arm do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/952676856",
          using: PrivateReleaseDownloadStrategy
      sha256 "ab7c74f107af7d71d124c7137cbfe44c36497a054120dd2f8c108e9f7610708a"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/952676905",
          using: PrivateReleaseDownloadStrategy
      sha256 "23d364ba08d8663d291a5d6705c3cdf82e2b646739ec894bb26012b862518c79"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/952676862",
          using: PrivateReleaseDownloadStrategy
      sha256 "217c59d4d4559a92ef9c618b4f6ef9c1a0933b909c4d0393cd2831df3b1c464d"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/952676911",
          using: PrivateReleaseDownloadStrategy
      sha256 "29ec5d3e18309ec4e40f6f6b7e8eb23dd8804f46695f6726031aac6edf79b2ae"
    end
  end

  conflicts_with "flash", because: "both install a `flash` command"

  def install
    bin.install "flash", "flash-mcp", "flash-hook"
    bin.install_symlink "flash" => "posrail-flash"
    doc.install "README.md", "LICENSE", "THIRD-PARTY-NOTICES.md", "WORDNET-LICENSE"
  end

  test do
    %w[flash posrail-flash flash-mcp flash-hook].each do |command|
      assert_match version.to_s, shell_output("#{bin}/#{command} --version")
    end
  end
end
