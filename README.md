# justinberiot/homebrew-tap

Homebrew formulas by Justin Bériot.

## Cordmic

Mute Discord from a global shortcut on your Mac, and while dictating with Hex.
See [justinberiot/cordmic](https://github.com/justinberiot/cordmic).

```sh
brew install justinberiot/tap/cordmic
ln -sfn "$(brew --prefix)/opt/cordmic/Cordmic.app" ~/Applications/Cordmic.app
```

The formula builds Cordmic.app on your Mac (Rust is installed for the build),
so it opens without a Gatekeeper warning. `brew install --HEAD` builds `main`.

Brewfile:

```ruby
tap "justinberiot/tap"
brew "justinberiot/tap/cordmic"
```
