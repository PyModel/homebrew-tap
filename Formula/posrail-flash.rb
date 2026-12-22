class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.3.0"
  license :cannot_represent

  class PrivateReleaseDownloadStrategy < CurlDownloadStrategy
    SIGN_IN = <<~EOS.freeze
      Flash releases are private. Sign in with an account that can read them:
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
    rescue CurlDownloadStrategyError => e
      raise if e.message.include?(SIGN_IN)

      raise CurlDownloadStrategyError.new(@url, "#{e.message}\n#{SIGN_IN}")
    end
  end

  livecheck do
    skip "Releases are private; scripts/release.sh updates this formula"
  end

  on_macos do
    on_arm do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/873513109",
          using: PrivateReleaseDownloadStrategy
      sha256 "47cf4486e9a63ef7a3a710f77ff3cff0df335350caf55555caa71221b5170a2c"
    end
    on_intel do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/873513108",
          using: PrivateReleaseDownloadStrategy
      sha256 "10c57daa284bf77cb2a369ab47307cbecb8449cf923558a0252934b9fc5a1d12"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/873513097",
          using: PrivateReleaseDownloadStrategy
      sha256 "915f2b18a8fd9568801901ae5e6e724923a38ab808974446a832ec9dc8c7b327"
    end
    on_intel do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/873513136",
          using: PrivateReleaseDownloadStrategy
      sha256 "e79ee00bda15ed0f3b6dba40e5010bda729293a1c78e50f5688a715333633015"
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
