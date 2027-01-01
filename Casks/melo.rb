cask "melo" do
  arch arm: "aarch64"

  version "2.5.1"
  sha256 "a625e1fc3205a5d75137b81c0830fefde36354eb9b662295b7bbd54c33cce302"

  url "https://github.com/mudssky/melo/releases/download/v2.5.1/Melo_2.5.1_aarch64.dmg"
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
