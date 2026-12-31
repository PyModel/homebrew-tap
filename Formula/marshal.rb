class Marshal < Formula
  desc "Render concise, accessible coding-agent reports and manage Marshal plugins"
  homepage "https://github.com/PyModel/Marshal"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/Marshal/releases/download/v0.1.0/marshal-aarch64-apple-darwin.tar.gz"
      sha256 "398ed2b7389231e52ba762bdc25417dfd737ef525b4a29bf226195e24d6918e5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PyModel/Marshal/releases/download/v0.1.0/marshal-x86_64-apple-darwin.tar.gz"
      sha256 "bfa30e675ebfb1b0806a9adf9f8f02ebc589474127850ab959be9e6d5dc7563d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/PyModel/Marshal/releases/download/v0.1.0/marshal-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e719f1277a2f9c1305ae386d214531f0c3c5e1fedc5bb6fb82cb60ab1fa7555c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/PyModel/Marshal/releases/download/v0.1.0/marshal-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f76e6333e192f04d49971a3bfb9d5d11a7abdd523e46adffc5df2f2669b70fb1"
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
