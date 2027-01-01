class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.5.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.5.1/melo-v2.5.1-darwin-arm64.tar.gz"
      sha256 "50bf0e490e164aeb9c29af91f1c7bfc4b17c27fb5b816c130be65797369756d7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.5.1/melo-v2.5.1-linux-amd64.tar.gz"
      sha256 "82269ba6005d0c299e6c78e5e6d56582ec7f9f763378e9165b10b5efd31acbfa"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.5.1/melo-v2.5.1-linux-arm64.tar.gz"
      sha256 "c291b0b648c185196100802fd9e55a04ea13d1bce8d59e8ded71ce159e48ec93"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.5.1", shell_output("#{bin}/melo --version")
  end
end
