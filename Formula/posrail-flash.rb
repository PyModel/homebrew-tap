class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.6.5"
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
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/948210223",
          using: PrivateReleaseDownloadStrategy
      sha256 "8c4d0e8a0ba87260fcc99ed1c7c67b62f5460f87a8fe84a8dc9b6a6938b1fea7"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/948210226",
          using: PrivateReleaseDownloadStrategy
      sha256 "3d000ebd38ae581ee548e4bfd2bed0d08815dd9b83bc3956c5d45751448daca7"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/948210225",
          using: PrivateReleaseDownloadStrategy
      sha256 "18823ddd356935a24567320c78aff8666cddfbb03747fa0c8f442b9048d6ddf7"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/948210277",
          using: PrivateReleaseDownloadStrategy
      sha256 "5ce5b28b93806ae13a45355231b6ded150652f7aeaa62b3c1a1cf041063ab19c"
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
