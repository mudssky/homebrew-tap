cask "melo" do
  arch arm: "aarch64"

  version "2.3.0"
  sha256 "6aa0e56f319f197257eb406e65071f4080d1b2186325f4dd6ce0d726924d4786"

  url "https://github.com/mudssky/melo/releases/download/v2.3.0/Melo_2.3.0_aarch64.dmg"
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
