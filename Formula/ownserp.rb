class Ownserp < Formula
  desc "MCP server and REST API for the Serper.dev search API, over stdio and HTTP"
  homepage "https://github.com/devops-infinity/ownserp"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v5.0.0/ownserp-aarch64-apple-darwin.tar.gz"
      sha256 "189982ccd6023193eb7a78090afea0d1d8848bf8f11deb2e09610bfeb5115916"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v5.0.0/ownserp-x86_64-apple-darwin.tar.gz"
      sha256 "dc16d9cf9b6fd2567e82bcae7f9b0bfdadd6fac0e5549ccb0eb617d29231770a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/devops-infinity/ownserp/releases/download/v5.0.0/ownserp-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a9593f4d46a7d9f95cddd22d134f87db4fb27815718044b2ec68869b5108a1c8"
    end

    on_intel do
      url "https://github.com/devops-infinity/ownserp/releases/download/v5.0.0/ownserp-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0ecdd639a9c792f33f5e5526eca90dab0d98cf754102066cfb591614ea0da7cd"
    end
  end

  def install
    bin.install "ownserp"
  end

  test do
    assert_match "OwnSERP 5.0.0", shell_output("#{bin}/ownserp --version")
  end
end
