class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.1/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "01afc516c05236e44dc394f75180b93cd07149e21d6cf68e2270f58f9184452b"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.1/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "9edade76660e4ded2961d7a66dec6ae098eae61fe4a51b84f2a7fddc218a4d82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.1/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a19d73dda8c33594a7719f15902d32cc288a864ecf9d1af240b52628d9743b29"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.1/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1e49696206f6e95f2b38f881421ba0c72247426349df51532a3a14220e7645c"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 7.0.1", shell_output("#{bin}/ownserp --version")
  end
end
