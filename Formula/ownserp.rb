class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.0/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "7ebc2301d6da857f999c40181522e20aa5c9644585dc72968020c211b0480cba"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.0/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "52358ba243bece383f8c325fa251368c120303d68b9b776a769c2a8702a5664f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.0/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2239fc8bce8104ad8b8131ef4aa504e8113849ad022a40a6ebd1c83c48583455"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.0/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3501e34cb93b6775fb28b005975519b24dfabeb09b844e01d79bc80503525e06"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 10.0.0", shell_output("#{bin}/ownserp --version")
  end
end
