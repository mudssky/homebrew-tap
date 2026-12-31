class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.5.0/melo-v2.5.0-darwin-arm64.tar.gz"
      sha256 "1040bb84852cee81b7e78ec6645d6fb5b10de18cada2a53ba651c3ca6b69f5e3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.5.0/melo-v2.5.0-linux-amd64.tar.gz"
      sha256 "5f9d35eea1ac2aaaa4878240f71e29304625d887897259220e6c6138181ccdf3"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.5.0/melo-v2.5.0-linux-arm64.tar.gz"
      sha256 "44160ca27c6923254ec411f9d350bdcfd6fb37d9626a660f75a844d50ccaff49"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.5.0", shell_output("#{bin}/melo --version")
  end
end
