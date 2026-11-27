# justinberiot/homebrew-tap

```sh
brew tap justinberiot/tap git@github.com:justinberiot/homebrew-tap.git
brew install cordmic          # tagged release
brew install --HEAD cordmic   # latest main
```

Brewfile:

```ruby
tap "justinberiot/tap", "git@github.com:justinberiot/homebrew-tap.git"
brew "justinberiot/tap/cordmic"
```

Link the app once so Finder and Spotlight can open it:

```sh
ln -sfn "$(brew --prefix)/opt/cordmic/Cordmic.app" ~/Applications/Cordmic.app
```

Both repositories are private, so Homebrew uses your SSH key to clone them.
