class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.1/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "e011d19f6ef8ec39f1035d7a1d5ef7f1e285b702dfa76ac46b6eaeb30c082b62"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.1/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "bf33844e7df372eb2120902b5be523f5103b449e50e2acbddf46b6449df15469"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.1/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae18543fb646cbc9fc26d86cc564cb4131584c5757b802f1add17b880c1dcd90"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.1/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b695a59a27e34281544b1d407edb7de2ab5c5eb5c23ab28fba47f99e05340142"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 9.0.1", shell_output("#{bin}/ownserp --version")
  end
end
