class PosrailFlash < Formula
  desc "POS Rail verification, safety guard and agent memory tools"
  homepage "https://pymodel.com"
  version "0.4.0"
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

    def _curl_opts
      super.merge(secrets: [@token].compact)
    end
  end

  livecheck do
    skip "Releases are private; scripts/release.sh updates this formula"
  end

  on_macos do
    on_arm do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/921386815",
          using: PrivateReleaseDownloadStrategy
      sha256 "d8a44c0d4806da2f1512ce5c263e588c03bf204144a2f7bc65b4e88028b82299"
    end
    on_intel do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/921386813",
          using: PrivateReleaseDownloadStrategy
      sha256 "6e9cce8dfbdf0c2d2690fbd93e2ce87ebda9f8d785d3d7dac5859b81e62556a6"
    end
  end

  on_linux do
    on_arm do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/921386816",
          using: PrivateReleaseDownloadStrategy
      sha256 "66c5e86c47aaf9bafdbaae46078ddb2ec6ca1872bfcc5f1e3817ffe47c6e57f2"
    end
    on_intel do
      url "https://api.github.com/repos/elkaix/flash-project/releases/assets/921386868",
          using: PrivateReleaseDownloadStrategy
      sha256 "060d7b5f5ce44c53f798f203f99de2656d986580cbca114e432725fd42341ba9"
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
