cask "melo" do
  arch arm: "aarch64"

  version "2.2.0"
  sha256 "0907ec4e3066c61ba44301a5d92b25885208f56f819efbf1690c045601f213a7"

  url "https://github.com/mudssky/melo/releases/download/v2.2.0/Melo_2.2.0_aarch64.dmg"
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
