class Peep < Formula
  desc "TLS diagnostic tool — peeps into handshakes and certificate chains"
  homepage "https://peepcli.com/"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-arm64"
      sha256 "1b8f7abc83ee70c666abcf06e5a14002c498665815fc7c99e100ee0f3ffb8640"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-amd64"
      sha256 "25bf83a87383415a01bc76740b620d1e618b43fad7946699574e000d6de2ba8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-arm64"
      sha256 "9a2a6f1c1023e3d6e527fbcdf97d7d7f40a776d38e733668e5946a6fb37fedcf"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-amd64"
      sha256 "5d711ed4653670bfdefc8a8c84d567bc8f69690d07cd1475fb3459c53fc69617"
    end
  end

  resource "manpage" do
    url "https://github.com/thexsa/peep/releases/download/v1.2.0/peep.1"
    sha256 "3db070060ab821b546f66af9b9ff60235d5d440a45aceabcdcfd5864e5debe1b"
  end

  def install
    binary = Dir["peep-*"].first || "peep"
    bin.install binary => "peep"
    resource("manpage").stage do
      man1.install "peep.1"
    end
  end

  test do
    assert_match "peep", shell_output("#{bin}/peep --help")
    assert_predicate man1/"peep.1", :exist?
  end
end
