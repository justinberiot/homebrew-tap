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
    # Builds both binaries into an ad-hoc signed Cordmic.app. Homebrew cannot
    # write to ~/Applications, so the app stays in the keg; see caveats.
    system "./scripts/build-app.sh"
    prefix.install "target/release/Cordmic.app"
    bin.install_symlink prefix/"Cordmic.app/Contents/MacOS/cordmic"
    bin.install_symlink prefix/"Cordmic.app/Contents/MacOS/cordmic-menubar"
  end

  def caveats
    <<~EOS
      Link the app so Finder and Spotlight can open it:
        ln -sfn #{opt_prefix}/Cordmic.app ~/Applications/Cordmic.app

      Then open Cordmic from ~/Applications to set it up. Setup authorizes
      Discord and starts Cordmic now and at each login.

      After `brew upgrade cordmic`, Cordmic restarts on the new build by
      itself within a few seconds. macOS may then ask again for Keychain
      access, because every local build has a new ad-hoc signature.
      Choose "Always Allow".
    EOS
  end

  test do
    assert_match "Usage: cordmic", shell_output("#{bin}/cordmic 2>&1", 1)
  end
end
