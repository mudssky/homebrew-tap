cask "melo" do
  arch arm: "aarch64"

  version "2.5.0"
  sha256 "2ceef023ca08523e229f17332e12615e1b2317060169641d0d6c2fef45605ab3"

  url "https://github.com/mudssky/melo/releases/download/v2.5.0/Melo_2.5.0_aarch64.dmg"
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
