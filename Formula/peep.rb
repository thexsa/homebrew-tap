class Peep < Formula
  desc "TLS diagnostic tool — peeps into handshakes and certificate chains"
  homepage "https://peepcli.com/"
  version "1.0.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-arm64"
      sha256 "1ccbb5244f0d10d501520a2e6710ed624a700820fab7fd50430aa50273a1d742"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-amd64"
      sha256 "5c0941467e16d872d71100843071b33a178741c6fa12e76aeee58b048e52041f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-arm64"
      sha256 "de80f7f03a2016230abad699f37a8cb5128fd06f80a7dda33191ced8632b901f"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-amd64"
      sha256 "bceb0b7f47ea02aadaef7ed5b34a2b18b576cd1af88076f782f6cf3b4e8207b2"
    end
  end

  resource "manpage" do
    url "https://github.com/thexsa/peep/releases/download/v1.0.0/peep.1"
    sha256 "386ed27d31f8f690fb4fe4beca7122c8211833a8f988d4d21969a35d958b821c"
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
