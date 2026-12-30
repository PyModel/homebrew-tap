class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.7.1"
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
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/973043103",
          using: PrivateReleaseDownloadStrategy
      sha256 "620d585a193010a0b176d74a3b050c51a37ee162c64072574d14b24c3599ee48"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/973043184",
          using: PrivateReleaseDownloadStrategy
      sha256 "8b60608a61c9ac8f968ca16a3f08b51943a5784a5f40b36a17936101c8e71d88"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/973043111",
          using: PrivateReleaseDownloadStrategy
      sha256 "c13e0972a051d461d3242175219b22ea09306cfe569482a59c1d3fdcd4d682ed"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/973043201",
          using: PrivateReleaseDownloadStrategy
      sha256 "dcb1ac53efefa62ad77e49cf623d2ad36ce08e7576b6e5d739343f9d57464a6f"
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
