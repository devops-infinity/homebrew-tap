class Ownpg < Formula
  desc "OwnPG serves PostgreSQL DBA tools to AI clients over the Model Context Protocol, one database and one schema per run"
  homepage "https://github.com/devops-infinity/ownpg-releases"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v1.0.0/ownpg-aarch64-apple-darwin.tar.gz"
      sha256 "424627fc08f3a1e3c9c7adf198f4bdb139505599bfb4697f2b59bd0a7e96faab"
    end
    if Hardware::CPU.intel?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v1.0.0/ownpg-x86_64-apple-darwin.tar.gz"
      sha256 "e398a3101e5070b8beb846a977a46b319e59a60fee609bd2e2e0b577945ea10b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v1.0.0/ownpg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f0e63ae20ba256d618e0cedf7a81485b372a96ba88485eee1bdfe42112b1c243"
    end
    if Hardware::CPU.intel?
      url "https://github.com/devops-infinity/ownpg-releases/releases/download/v1.0.0/ownpg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b7eddc9647a62190db695014a076eebb0f5a08a77b5bf8bd687f2ec640aa152"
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
