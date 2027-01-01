class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.6.0/melo-v2.6.0-darwin-arm64.tar.gz"
      sha256 "6a719400440aee76ef449c8d449c59b2ad6acf4af8782e01fa025337499515de"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.6.0/melo-v2.6.0-linux-amd64.tar.gz"
      sha256 "a1725dfcd51b5d44a609a6fd6b4392ba2b9d93a5723b14662600c33259ae57d8"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.6.0/melo-v2.6.0-linux-arm64.tar.gz"
      sha256 "3caf6917700738544ac58cb1e958407897123756176e55a010deca646c65e3a4"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.6.0", shell_output("#{bin}/melo --version")
  end
end
