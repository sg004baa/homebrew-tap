class SabiqlRedis < Formula
  desc "A driver-less TUI for browsing Redis keys"
  homepage "https://github.com/sg004baa/sabiql"
  version "3.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-redis-aarch64-apple-darwin.tar.xz"
      sha256 "eb376b89b6f3fc11d1b673fbed5d206f4e40308a1673eb92b67247e50732631e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-redis-x86_64-apple-darwin.tar.xz"
      sha256 "663aecfc22a8c46bb953fccff808630a72df38aa0b1a25e795f81e0474dcebac"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-redis-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da611c2507778726634dd75b34853a226482aa56fb93a1af569471dcd969418b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-redis-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "00034bb6cf0dbf33dfd17f5dfdc1e4ae6537fb6d887d845490a10ecb36fa18f7"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "sabiql-redis"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sabiql-redis"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sabiql-redis"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sabiql-redis"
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
