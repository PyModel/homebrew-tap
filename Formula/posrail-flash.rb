class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.6.2"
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
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/932623067",
          using: PrivateReleaseDownloadStrategy
      sha256 "326d0d0dba75e8ae26be6a3c6170c0803f2d81935e819a0951c332817a26a469"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/932623065",
          using: PrivateReleaseDownloadStrategy
      sha256 "575181b623e265121393fc561e1e045e36d2c8e2b1b403d1956757832ddb5f31"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/932623066",
          using: PrivateReleaseDownloadStrategy
      sha256 "ac3a55452918cd93ad160c3c828c38d396a09cee39ae180a16a300ef2bd3d05b"
    end
    on_intel do
      url "https://api.github.com/repos/PyModel/flash-releases/releases/assets/932623116",
          using: PrivateReleaseDownloadStrategy
      sha256 "602c3ac9ea4666aaafe4a08882f5c4c5dceaf1f464208b2814645065da68d778"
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
