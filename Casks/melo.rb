cask "melo" do
  arch arm: "aarch64"

  version "2.4.0"
  sha256 "32c8cc50f9842aa788d1acb58c3fbd2c59552d9b27fdd06a0656954a53cdefe1"

  url "https://github.com/mudssky/melo/releases/download/v2.4.0/Melo_2.4.0_aarch64.dmg"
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
