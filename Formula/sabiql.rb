class Sabiql < Formula
  desc "Fast, safe-by-design, Vim-first DB TUI with ER diagrams"
  homepage "https://github.com/sg004baa/sabiql#readme"
  version "3.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-aarch64-apple-darwin.tar.xz"
      sha256 "6a9d46175ffdf9869b5c6c1ff600cefaa75b81695b00eb44a269a4c49fa831b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-x86_64-apple-darwin.tar.xz"
      sha256 "fd79702baacc29e185f9c33448fb795f449e9c3a4cbb4a309bc91e6571e3621c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "316298f66277a0ab63b0c2d2b5eba996d4c05e2ea41fe83618f80562680099a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/sg004baa/sabiql/releases/download/v3.4.0/sabiql-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5ddca44328c87c9c702f4be67a2a9a15ae847a674951e4ecc5b9c52e7e1cc4e3"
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
      bin.install "sabiql"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "sabiql"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "sabiql"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "sabiql"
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
