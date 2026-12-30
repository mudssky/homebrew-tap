class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.1.0/melo-v2.1.0-darwin-arm64.tar.gz"
      sha256 "01fffb0234c335802db1931030aedf33c1b77f0519849a955aa6655fe09dfb51"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.1.0/melo-v2.1.0-linux-amd64.tar.gz"
      sha256 "a78b3ab0c46ea24f47cdc556ceeec406078d34408c1b9dfd205786a5e8a38603"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.1.0/melo-v2.1.0-linux-arm64.tar.gz"
      sha256 "c9621bcfd28e12d3d5a8ea62343277bf42aaa838fbedf60f8bef4470be2bfff6"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.1.0", shell_output("#{bin}/melo --version")
  end
end
