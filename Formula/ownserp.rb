class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v8.0.0/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "482c0d7c755f69afa527ab6f6742458e00b1fa8077aef8f11b9aa9b0e2933ad8"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v8.0.0/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "853d58f4bc5c3df91e0a6cc232b338093b8ade3f8110c8486ab63dca91efc36b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v8.0.0/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "90d7478e6d83fe6dbcee73ba0fb30bfad303503881211da5cc73f80feeaa6038"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v8.0.0/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b080c9c1ae5c116c47ab7975da52f7dc2eded51e91c639f1864be920bde8b966"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 8.0.0", shell_output("#{bin}/ownserp --version")
  end
end
