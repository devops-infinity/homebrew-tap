class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v3.0.0/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "4486757488276c34c995f00ffd393e9592488f91a364e8e82c36130dde2d5b34"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v3.0.0/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "12db3b59ad7ea63b77f6f14c49c93ec2e8adb2d39f3dd4efbed0ca97d44def16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v3.0.0/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d207df3cfd9f64a75e0d40c0f2137cc9e0e49215300ca2e36bd9e98c9ece2605"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v3.0.0/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cbf7e8b238df1a020d7ca5da153b97f7beecceaf9db419991028a0b666c7679"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 3.0.0", shell_output("#{bin}/ownserp --version")
  end
end
