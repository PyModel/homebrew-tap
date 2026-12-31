class Marshal < Formula
  desc "Render concise, accessible coding-agent reports and manage Marshal plugins"
  homepage "https://github.com/PyModel/Marshal"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/Marshal/releases/download/v0.2.0/marshal-aarch64-apple-darwin.tar.gz"
      sha256 "1d7887745ee013d3ea720afe29a8680351adc2d6eedfcede2274350508399be9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PyModel/Marshal/releases/download/v0.2.0/marshal-x86_64-apple-darwin.tar.gz"
      sha256 "8186a2f13a593730b25b2124cf00685905397c0d0e3541815d8cfa0c55322551"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/Marshal/releases/download/v0.2.0/marshal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "188cefeb2c64378322c37142598e1809952fc43c380ff108fc55ac4a3e8b9c62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PyModel/Marshal/releases/download/v0.2.0/marshal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fea53c08688058d1858c9d378d9cacc7016088dfe230f9d2e58a6fe902acfa24"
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
