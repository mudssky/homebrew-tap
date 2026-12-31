cask "melo" do
  arch arm: "aarch64"

  version "2.4.1"
  sha256 "4b532a28cf0c284f6b18fa6ff763538d85682f84f1f71b3afe4540d58f56f5d2"

  url "https://github.com/mudssky/melo/releases/download/v2.4.1/Melo_2.4.1_aarch64.dmg"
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
