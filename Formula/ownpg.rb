class Ownpg < Formula
  desc "OwnPG serves PostgreSQL DBA tools to AI clients over the Model Context Protocol, for the full life of a database"
  homepage "https://github.com/devops-infinity/ownpg-releases"
  version "7.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v7.0.0/ownpg-aarch64-apple-darwin.tar.gz"
      sha256 "1f6e73df96258300c69c056fafc713d952d7cfd6590ee69c6a33e4eaddafefd8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v7.0.0/ownpg-x86_64-apple-darwin.tar.gz"
      sha256 "5aa51d84614c4b4e17d3a7d4a6925baa2ad9e2451b0a3684cb801c2b054e3639"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v7.0.0/ownpg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f2fa8d4db7ebdfb561bdc7fe13039383b70626e2b0ff8437a936af680b421f98"
    end
    if Hardware::CPU.intel?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v7.0.0/ownpg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "380e8c4d2d81cba878003b9510f5052185832b57d7b45bc02dffe178b07885a9"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-pc-windows-gnu": {},
    "aarch64-unknown-linux-gnu": {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static": {}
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
      bin.install "ownpg"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "ownpg"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "ownpg"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ownpg"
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
