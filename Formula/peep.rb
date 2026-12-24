class Peep < Formula
  desc "TLS diagnostic tool — peeps into handshakes and certificate chains"
  homepage "https://peepcli.com/"
  version "0.10.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-arm64"
      sha256 "f388b45195a5d00055a96367d98f14cc0d6f80fbee0543969804c8567c085a88"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-amd64"
      sha256 "e027f460dc59eb2bf0bac9dfe201e4b6530d422a54702e9490c1b67587b8f474"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-arm64"
      sha256 "3df1a907a7027204a73286663a51959714c95e9068aec919b329f7e11258e55e"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-amd64"
      sha256 "606329df92fbac4d3fa5c711719ca2045f007fa1f475fd2afe4e9d89d3e74b12"
    end
  end

  resource "manpage" do
    url "https://github.com/thexsa/peep/releases/download/v0.10.1/peep.1"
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
