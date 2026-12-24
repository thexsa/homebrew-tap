class Peep < Formula
  desc "TLS diagnostic tool — peeps into handshakes and certificate chains"
  homepage "https://peepcli.com/"
  version "0.10.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-arm64"
      sha256 "8b42e725a3a89f1069368655a63e060710d5479ff6911e0196aac07b47117462"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-amd64"
      sha256 "eccd96729d57811ebfdfa2a56bb66cdac8cbefc7edcb581534ff82ddb740371a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-arm64"
      sha256 "5e36093440d22f3ce023884b8901745dad1b4b42ad7046f478d86dfb5f8e70ad"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-amd64"
      sha256 "235e634cb4e5b1fc3544643e78a78e93a2003c08909a9921db10cb6899a41fb1"
    end
  end

  resource "manpage" do
    url "https://github.com/thexsa/peep/releases/download/v0.10.0/peep.1"
    sha256 "3089d9c6506c948a4a738326e185f14317d62bc5380c1c033115b2b65dcc9b80"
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
