class Talechime < Formula
  desc "Local speech synthesis, continuous listening and JSON Lines worker"
  homepage "https://github.com/yexiyue/talechime"
  version "0.8.1"
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/yexiyue/talechime/releases/download/talechime-v0.8.1/talechime-aarch64-apple-darwin.tar.xz"
    sha256 "5ff3a643de1ddf2097e6d1445e23eddaa86286df55edf2958bc247873f0d4595"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/yexiyue/talechime/releases/download/talechime-v0.8.1/talechime-x86_64-unknown-linux-gnu.tar.xz"
    sha256 "019acbdf5bf344a40bfd5f38c875160b830d005d9b6839edbe7c36d5609fcf50"
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":     {},
    "x86_64-pc-windows-gnu":    {},
    "x86_64-unknown-linux-gnu": {},
  }.freeze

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
      bin.install "talechime"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "talechime"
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
