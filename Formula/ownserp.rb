class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.0/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "f84a17e853845d4b0cf6d604ddadda9233de3d4aab21e3c349d91025ae2d359b"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.0/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "35daf0a759a0d28203ecbf3f17082a5de2cad32d95d24e5aa1ddf84c21ffcb88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.0/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1c7d7d142427d3056cabb291921356cfcb1c4a519f6cd2e9f955daa71a76bb79"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v9.0.0/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "61b19e5a584ae5edf5a834f58d906d61698c025a76c8e6973c928424296ead6c"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 9.0.0", shell_output("#{bin}/ownserp --version")
  end
end
