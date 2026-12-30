class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.0.1/melo-v2.0.1-darwin-arm64.tar.gz"
      sha256 "ab2faa8d7df7be5fa778828c30eb1e36e422566bcab1665a053033d2827bfe01"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.0.1/melo-v2.0.1-linux-amd64.tar.gz"
      sha256 "51d2d85ad34b2f2e1ec845ad4bf20f2a5eff4187a2381a1d55c4a2608fe752c3"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.0.1/melo-v2.0.1-linux-arm64.tar.gz"
      sha256 "74f61d408aee5071ed31f4dfcda36ec4ab57bdde8f5e20e5716da3ee7e57c1d5"
    end
  end

  def install
    bin.install "melo"
    bin.install "melo-mcp" if File.exist?("melo-mcp")
  end

  test do
    assert_match "2.0.1", shell_output("#{bin}/melo --version")
  end
end
