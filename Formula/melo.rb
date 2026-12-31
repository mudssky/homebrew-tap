class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.4.0/melo-v2.4.0-darwin-arm64.tar.gz"
      sha256 "724dd856b9894d5ca1e12b441c9047108ed76810c951b2cd6e824d0e297fc350"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.4.0/melo-v2.4.0-linux-amd64.tar.gz"
      sha256 "110d06d859c86af26571e425e70c50dd4f84c36aca51e01c920e37228841746b"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.4.0/melo-v2.4.0-linux-arm64.tar.gz"
      sha256 "4a252bdfb44bfa43364ed2f9c952bb25736f509caed981874e21915059722622"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.4.0", shell_output("#{bin}/melo --version")
  end
end
