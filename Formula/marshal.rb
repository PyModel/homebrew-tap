class Marshal < Formula
  desc "Render concise, accessible coding-agent reports and manage Marshal plugins"
  homepage "https://github.com/PyModel/Marshal"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/Marshal/releases/download/v0.3.0/marshal-aarch64-apple-darwin.tar.gz"
      sha256 "b772b017f1fd1a00b2b8688dc795f455dd05b760a3ae9b1dd427b0abe6dcb76e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PyModel/Marshal/releases/download/v0.3.0/marshal-x86_64-apple-darwin.tar.gz"
      sha256 "ed35845da56fe88234055a3ef8420c7ec81ccec6fb75269cbead7a53890cc12d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/Marshal/releases/download/v0.3.0/marshal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a472b946d9fa9b71c04981a9971252732ab7ae2f8f308bbbea1a93182117cfb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PyModel/Marshal/releases/download/v0.3.0/marshal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e9045db02b3c86dca13c365d3eb370aeb3c003937bd4a2f0b78a4e25ea1d64f2"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "marshal"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "marshal"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "marshal"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "marshal"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
