class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.4.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.4.1/melo-v2.4.1-darwin-arm64.tar.gz"
      sha256 "7c6b44d0dc4a32c97efc1ea2c3766201d28254dd2d2c229d73e7859426cd7dba"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.4.1/melo-v2.4.1-linux-amd64.tar.gz"
      sha256 "b238fa6d5f5c384f7a36bf20ada8f43797002d19197f200c526fdfa0975404a0"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.4.1/melo-v2.4.1-linux-arm64.tar.gz"
      sha256 "2cd94f782582e608c3eb873e51bbf438c9dcd356f12925820cc8a60bd7d5fba4"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.4.1", shell_output("#{bin}/melo --version")
  end
end
