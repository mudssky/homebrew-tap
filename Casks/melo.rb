cask "melo" do
  arch arm: "aarch64"

  version "2.1.0"
  sha256 "8bbc84fddcc050ca5298e4e35646d0181d30873e8d1be9cca6915e4c1f3a477a"

  url "https://github.com/mudssky/melo/releases/download/v2.1.0/Melo_2.1.0_aarch64.dmg"
  name "Melo"
  desc "Personal Hi-Fi music player with pure-Rust audio engine and remote daemon support"
  homepage "https://github.com/mudssky/melo"

  depends_on arch: :arm64

  app "Melo.app"

  caveats <<~EOS
    If macOS blocks the unsigned app on first launch, run:
      xattr -cr /Applications/Melo.app
  EOS
end
