class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.6.3"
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
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/936278264",
          using: PrivateReleaseDownloadStrategy
      sha256 "1775753a9ba3cc8c89712644543ed43cd0becdc2896c912e0a037fea3e3d9add"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/936278259",
          using: PrivateReleaseDownloadStrategy
      sha256 "5b8ccfbf62351f1d8218aa2ca75541d117eae10993c1dbd57077e221d3977ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/936278256",
          using: PrivateReleaseDownloadStrategy
      sha256 "25f8d73c3b7f5ababcf4ac0ba428bd8d6902ca103cce3f68b4e99275133daa12"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/936278311",
          using: PrivateReleaseDownloadStrategy
      sha256 "8560efc02234e9cf804d952b28bdefb9f1655c67e32ca60ebe4a1277fb077294"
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
