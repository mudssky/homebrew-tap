cask "melo" do
  arch arm: "aarch64"

  version "2.0.1"
  sha256 "7d3964cc6e52b79a32543a64226706e4a946d518e24512dfa474d05f292a1f44"

  url "https://github.com/mudssky/melo/releases/download/v2.0.1/Melo_2.0.1_aarch64.dmg"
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
