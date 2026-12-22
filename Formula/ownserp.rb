class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.0/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "6cd46b00b00abc02475a78fe9866ae550240efc6a20472517b8d5559e63bf441"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.0/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "9aca1b19d2404e08010e859a7167517f06e03cc67074f4e92b6a3b4f37b62bc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.0/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7a181ff10a598d1c743e7b4ceac589208769cf5a2a146aa0ab41bab1fc2f6d3"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v7.0.0/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ae43d0e6e0b127443c5a1903d7f16c4c92d06cbb47892502b14ac7f26c57881"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 7.0.0", shell_output("#{bin}/ownserp --version")
  end
end
