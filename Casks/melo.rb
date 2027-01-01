cask "melo" do
  arch arm: "aarch64"

  version "2.6.0"
  sha256 "a091901eda7f1537c230376cbcce0764f984b65f7acf8db047f270cd4a8f44d1"

  url "https://github.com/mudssky/melo/releases/download/v2.6.0/Melo_2.6.0_aarch64.dmg"
  name "Melo"
  desc "Personal Hi-Fi music player with pure-Rust audio engine and remote daemon support"
  homepage "https://github.com/mudssky/melo"

  depends_on arch: :arm64

  app "Melo.app"

  caveats <<~EOS
    If macOS blocks the unsigned app on first launch, run:
      xattr -rd com.apple.quarantine /Applications/Melo.app
  EOS
end
