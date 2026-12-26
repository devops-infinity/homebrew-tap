class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.1/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "b5df9b8ac5cf306fc8854a52ccd834bdbe5132d0f2eb2dbec11986b0a6f4ea9f"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.1/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "f5c1590b8c1bab4f667de26e96eafb51125b201d3a3371d0656effdc4ac82306"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.1/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85354665e4f3a67ccf9c8201b6d27ec431cee53998da3b2b7e0d79313b628366"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v10.0.1/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4611d8fad395518735d54fcaf2e44d23f182baa99e06838309714dfed0163ef3"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 10.0.1", shell_output("#{bin}/ownserp --version")
  end
end
