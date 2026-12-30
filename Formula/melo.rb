class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.3.0/melo-v2.3.0-darwin-arm64.tar.gz"
      sha256 "bab3e566baaf84b02c12b38501e92463b29d880cee425a14a5209d7decbac01a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.3.0/melo-v2.3.0-linux-amd64.tar.gz"
      sha256 "7409f253b0b1a3ce0a8ca74cd2b5b92eb0304c5074df6c295ecf8c3a5ddd595f"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.3.0/melo-v2.3.0-linux-arm64.tar.gz"
      sha256 "64236a742b4eb025d09d165bb9e7b680157f9ad9e691f1f8cbb4e141d8c813cb"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.3.0", shell_output("#{bin}/melo --version")
  end
end
