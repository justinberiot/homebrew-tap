class Cordmic < Formula
  desc "Menu bar indicator, global shortcut and CLI for Discord's microphone mute"
  homepage "https://github.com/justinberiot/cordmic"
  # The repository is private, so Homebrew clones it with your git credentials
  # (SSH key or credential helper) instead of downloading a release tarball.
  url "git@github.com:justinberiot/cordmic.git", tag: "v0.1.0", using: :git
  version "0.1.0"
  head "git@github.com:justinberiot/cordmic.git", branch: "main", using: :git

  depends_on "rust" => :build
  depends_on :macos

  def install
    # Builds both binaries into Cordmic.app, signed with "Cordmic Self-Signed"
    # if create-signing-identity.sh created it, else ad-hoc. Homebrew cannot
    # write to ~/Applications, so the app stays in the keg; see caveats.
    system "./scripts/build-app.sh"
    prefix.install "target/release/Cordmic.app"
    bin.install_symlink prefix/"Cordmic.app/Contents/MacOS/cordmic"
    bin.install_symlink prefix/"Cordmic.app/Contents/MacOS/cordmic-menubar"
    prefix.install "scripts/create-signing-identity.sh"
  end

  def caveats
    <<~EOS
      Link the app so Finder and Spotlight can open it:
        ln -sfn #{opt_prefix}/Cordmic.app ~/Applications/Cordmic.app

      Then open Cordmic from ~/Applications to set it up. Setup authorizes
      Discord and starts Cordmic now and at each login.

      After `brew upgrade cordmic`, Cordmic restarts on the new build by
      itself within a few seconds. To stop macOS asking again for Keychain
      access after each upgrade, create a stable signing identity once:
        #{opt_prefix}/create-signing-identity.sh
    EOS
  end

  test do
    assert_match "Usage: cordmic", shell_output("#{bin}/cordmic 2>&1", 1)
  end
end
