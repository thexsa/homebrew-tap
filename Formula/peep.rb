class Peep < Formula
  desc "TLS diagnostic tool — peeps into handshakes and certificate chains"
  homepage "https://peepcli.com/"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-arm64"
      sha256 "89a112717da7bb567ad5f1d764661a8088cfa6c8f1e6186ec57537f56852c217"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-darwin-amd64"
      sha256 "12ee5fc71e7004cedee100584e488da62487074ee90059d668c71082429bc73c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-arm64"
      sha256 "7b99f7ea86532c6c5e4f4a2013774bf5cc5d595a387bbfea8387c0d876b870c1"
    else
      url "https://github.com/thexsa/peep/releases/download/v#{version}/peep-linux-amd64"
      sha256 "dd7e479a78da83fe9c3d16b27050f948e14c034bbbf2845dd86efa806e4604a6"
    end
  end

  resource "manpage" do
    url "https://github.com/thexsa/peep/releases/download/v1.1.0/peep.1"
    sha256 "d627e01fbaaf8247160068d7928e1832c164fbf17d17a19086bca209b3690b6f"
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
