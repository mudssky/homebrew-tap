class Melo < Formula
  desc "Personal Hi-Fi music daemon, CLI, TUI, Web UI and MCP server"
  homepage "https://github.com/mudssky/melo"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.2.0/melo-v2.2.0-darwin-arm64.tar.gz"
      sha256 "408ed49e9b3c0662d43bf55329fabe1f7251bdcca08cf275a134578ddd605bbb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/mudssky/melo/releases/download/v2.2.0/melo-v2.2.0-linux-amd64.tar.gz"
      sha256 "fff712a934d719530a8d3f29b82b5fda49aaf9de74e7db40b66cd0ed50b5c33e"
    elsif Hardware::CPU.arm?
      url "https://github.com/mudssky/melo/releases/download/v2.2.0/melo-v2.2.0-linux-arm64.tar.gz"
      sha256 "5060cb42ccf1ba42d1ef9e7ecef9fdb73b6b96d4cb9226df47b1084b88313ae7"
    end
  end

  def install
    bin.install "melo"
  end

  test do
    assert_match "2.2.0", shell_output("#{bin}/melo --version")
  end
end
